"""Native audio-clock sequencing and UI-only telemetry.

Gen owns every musical boundary. The message poll only displays its state.
Saved controls and the original performance routes remain separate.
"""
import json
from pathlib import Path

PARAMETERS = json.loads((Path(__file__).parent / 'sequencer_spec.json').read_text())['schema']
OUTPUTS = ['note', 'gate', 'trigger', 'velocity', 'lane1_raw', 'lane2_raw',
           'active', 'step', 'tick', 'phase', 'interval_samples', 'epoch']


class SequencerHost:
    def __init__(self, p, controller, controls):
        command = p.obj('r #0-sequencer-command', ins=0, varname='sequencer_command_receive')
        p.wire(command, controller)
        self.gen = p.obj('gen~ sequencer_core', ins=1, outs=12, types=['signal'] * 12,
                         varname='sequencer_audio_core')
        for key in PARAMETERS:
            setter = p.obj('prepend ' + key, varname='sequencer_parameter_' + key)
            p.wire(controls[key], setter)
            p.wire(setter, self.gen)

        route = p.obj('route run arm', outs=3, varname='sequencer_runtime_route')
        p.wire(controller, route, so=5)
        run = p.obj('unpack 0 0 48.', outs=3, types=['int', 'int', 'float'],
                    varname='sequencer_runtime_unpack')
        # A stop must reach the audio thread before its changed epoch. Otherwise
        # an MSP vector between the unpack outlets can restart the old clock.
        run_order = p.obj('t l l', outs=2, types=['list', 'list'],
                          varname='sequencer_run_preflight')
        p.wire(route, run_order)
        p.wire(run_order, run)
        run_flag = p.obj('unpack 0', varname='sequencer_run_stop_flag')
        run_stop = p.obj('sel 0', outs=2, types=['bang', 'int'],
                         varname='sequencer_run_stop_select')
        stop_zero = p.box('message', text='0', varname='sequencer_stop_before_epoch')
        p.wire(run_order, run_flag, so=1)
        p.wire(run_flag, run_stop)
        p.wire(run_stop, stop_zero)
        arm = p.obj('unpack 0 0 48.', outs=3, types=['int', 'int', 'float'],
                    varname='sequencer_arm_unpack')
        arm_preflight = p.obj('t l 0', outs=2, types=['list', 'int'],
                              varname='sequencer_arm_preflight')
        p.wire(route, arm_preflight, so=1)
        p.wire(arm_preflight, arm)
        # unpack emits right-to-left: base note and epoch precede activation.
        for index, key in [(2, 'seq_base_note'), (1, 'seq_epoch')]:
            setter = p.obj('prepend ' + key, varname='sequencer_runtime_' + key)
            p.wire(run, setter, so=index)
            p.wire(arm, setter, so=index)
            p.wire(setter, self.gen)
        active_order = p.obj('t i i', outs=2, types=['int', 'int'],
                             varname='sequencer_activation_order')
        p.wire(run, active_order)
        active_param = p.obj('prepend seq_active', varname='sequencer_runtime_active')
        p.wire(active_order, active_param)
        p.wire(stop_zero, active_param)
        p.wire(arm_preflight, active_param, so=1)
        p.wire(active_param, self.gen)
        # Arm installs the articulation before PLAY, while the sample clock
        # remains stopped. Only the later run command starts musical output.
        arm_order = p.obj('t i 0', outs=2, types=['int', 'int'],
                          varname='sequencer_arm_order')
        p.wire(arm, arm_order)
        p.wire(arm_order, active_param, so=1)
        mode_pair = p.obj('pak 0 0', ins=2, varname='sequencer_mode_pair')
        p.wire(active_order, mode_pair, so=1)
        p.wire(arm_order, mode_pair)
        p.wire(controls['mode'], mode_pair, di=1)
        self.mode = p.obj('expr ($i1!=0)*($i2>0)+($i1==0)*$i2', ins=2,
                          varname='sequencer_effective_mode')
        p.wire(mode_pair, self.mode)

        signals = {}
        for outlet, name in enumerate(OUTPUTS):
            signal = p.obj('*~ 1.', ins=2, types=['signal'],
                           varname='sequencer_' + name + '_signal')
            p.wire(self.gen, signal, so=outlet)
            signals[name] = signal
        self.note, self.gate, self.trigger = (signals[key] for key in ['note', 'gate', 'trigger'])
        self.velocity, self.active = signals['velocity'], signals['active']
        self.lanes = [signals['lane1_raw'], signals['lane2_raw']]
        self.signals = signals

        # Poll all outlets coherently for display. This path has no return
        # connection to the Gen parameters or any musical performance signal.
        poll = p.obj('qmetro 20', types=['bang'], varname='sequencer_telemetry_poll')
        p.wire(p.obj('loadmess 1'), poll)
        order = p.obj('t ' + ' '.join(['b'] * 12), outs=12, types=['bang'] * 12,
                      varname='sequencer_telemetry_order')
        p.wire(poll, order)
        packet = p.obj('pack ' + ' '.join(['0.'] * 12), ins=12,
                       varname='sequencer_telemetry_packet')
        for outlet, name in enumerate(OUTPUTS):
            sample = p.obj('snapshot~', ins=2, types=['float'],
                           varname='sequencer_telemetry_' + name)
            p.wire(signals[name], sample)
            p.wire(order, sample, so=outlet)
            p.wire(sample, packet, di=outlet)
        message = p.obj('prepend sequencer_telemetry', varname='sequencer_telemetry_message')
        p.wire(packet, message)
        p.wire(message, controller)
