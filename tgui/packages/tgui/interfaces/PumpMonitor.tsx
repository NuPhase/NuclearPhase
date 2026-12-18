import { toFixed } from 'tgui-core/math';
import { formatSiUnit } from "tgui-core/format";
import {
  Flex,
  RoundGauge,
  Section,
  Box,
  Dropdown,
  NoticeBox,
  LabeledControls,
  Divider,
} from 'tgui-core/components';

import { useBackend, useSharedState } from '../backend';
import { Window } from '../layouts';

const formatTemp = value => {
  return toFixed(value) + 'K';
};

const formatPower = value => {
    if (value < 1000000) {
    return toFixed(value/1000) + 'kW';
    }
    return toFixed(value/1000000, 1) + 'MW';
};

const formatFlow = value => {
    if (value < 1000) {
    return toFixed(value, 1) + 'kg/s';
    }
    return toFixed(value*0.001, 1) + 't/s';
};

const formatPressure = value => {
  if (value < 1000) {
    return toFixed(value) + ' kPa';
  }
  return formatSiUnit(value * 1000, 1, 'Pa');
};

type Data = {
    title: string;
    pumpList: Pump[];
};

type Pump = {
  id: string;
  found: boolean; // did we actually find the pump
  mode: string;
  curMassFlow: number;
  maxMassFlow: number;
  currentRPM: number;
  targetRPM: number;
  curPressureDelta: number;
  maxPressureDelta: number;
  curPowerDraw: number;
  maxPowerDraw: number;
  inletPressure: number;
  exitPressure: number;
  inletTemperature: number;
  outletTemperature: number;
}

export const PumpMonitor = (props) => {
  const { act, data } = useBackend<Data>();

  return (
    <Window title="Pump Monitoring" width={680} height={720}>
      <Window.Content>
        <Section title={data.title}>
            <Flex wrap>
                {data.pumpList.map((Pump) => (
                    <PumpFlexItem Pump = {Pump}></PumpFlexItem>
                ))}
            </Flex>
        </Section>
      </Window.Content>
    </Window>
  );
};

const PumpFlexItem = (props) => {
    const { act } = useBackend<Data>();
    const { Pump } = props;
    return (
        <Flex.Item width={18} px={1} py={1}>
            <Box align="center">{Pump.id}</Box>
            {!Pump.found ? <NoticeBox>NO CONNECTION</NoticeBox> :
            <Box>
                <Dropdown
                onSelected={(value) => act('changePumpMode', { targetMode: (value), id: (Pump.id) })}
                options = {["OFF", "IDLE", "MAX"]}
                selected = {Pump.mode}
                ></Dropdown>
                <LabeledControls>
                    <LabeledControls.Item label = "Flow">
                        <RoundGauge
                        size={3}
                        value={Pump.curMassFlow}
                        minValue={0}
                        maxValue={Pump.maxMassFlow}
                        format={formatFlow}
                        ></RoundGauge>
                    </LabeledControls.Item>
                    <LabeledControls.Item label = "RPM">
                        <RoundGauge
                        size={3}
                        value={Pump.currentRPM}
                        minValue={0}
                        maxValue={3300}
                        ranges={{
                        "good": [Pump.targetRPM-200, Pump.targetRPM+200],
                        "average": [0, Pump.targetRPM-250],
                        "bad": [Pump.targetRPM+200, 3300]
                        }}
                        ></RoundGauge>
                    </LabeledControls.Item>
                </LabeledControls>
                <Divider></Divider>
                <LabeledControls pl={1.5}>
                    <LabeledControls.Item label = "Pressure Delta" width={4}>
                        <RoundGauge
                        size={1.8}
                        value={Pump.curPressureDelta}
                        maxValue={Pump.maxPressureDelta}
                        format={formatPressure}
                        ranges={{
                        "good": [0, Pump.maxPressureDelta*0.8],
                        "average": [Pump.maxPressureDelta*0.8, Pump.maxPressureDelta]
                        }}
                        alertAfter={Pump.maxPressureDelta*0.8}
                        ></RoundGauge>
                    </LabeledControls.Item>
                    <LabeledControls.Item label = "Suction Pressure">
                        <RoundGauge
                        size={1.8}
                        value={Pump.inletPressure}
                        maxValue={500}
                        format={formatPressure}
                        ranges={{
                        "good": [100, 500],
                        "average": [20, 100],
                        "bad": [0, 20],
                        }}
                        ></RoundGauge>
                    </LabeledControls.Item>
                    <LabeledControls.Item label = "Exhaust Pressure">
                        <RoundGauge
                        size={1.8}
                        value={Pump.outletPressure}
                        maxValue={Pump.maxPressureDelta}
                        format={formatPressure}
                        ></RoundGauge>
                    </LabeledControls.Item>
                </LabeledControls>
                <Divider></Divider>
                <LabeledControls>
                    <LabeledControls.Item label = "Motor Draw">
                        <RoundGauge
                        size={1.8}
                        value={Pump.curPowerDraw}
                        maxValue={Pump.maxPowerDraw}
                        format={formatPower}
                        ></RoundGauge>
                    </LabeledControls.Item>
                    <LabeledControls.Item label = "Suction Temp">
                        <RoundGauge
                        size={1.8}
                        value={Pump.inletTemperature}
                        maxValue={2750}
                        format={formatTemp}
                        ></RoundGauge>
                    </LabeledControls.Item>
                    <LabeledControls.Item label = "Exhaust Temp">
                        <RoundGauge
                        size={1.8}
                        value={Pump.outletTemperature}
                        maxValue={2750}
                        format={formatTemp}
                        ></RoundGauge>
                    </LabeledControls.Item>
                </LabeledControls>
            </Box>
            }
        </Flex.Item>
    )
};