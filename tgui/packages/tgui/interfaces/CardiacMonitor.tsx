import { useBackend, useSharedState } from '../backend';
import { toFixed } from 'tgui-core/math';
import { AnimatedNumber, Blink, Box, LabeledList, Section, Flex, Button, Chart, Tabs, ProgressBar, Slider } from 'tgui-core/components';
import { Window } from "../layouts";

type InputData = {
  name: string;
  status: string;
  pulse: number;
  systolic_pressure: number;
  diastolic_pressure: number;
  mean_pressure: number;
  saturation: number;
  rhythm: string;
  breath_rate: number;
  etco2: number;
  tpvr: number;
  mcv: number;
  pulse_alarm: number;
  oxygen_alarm: number;
  pressure_alarm: number;
  breath_alarm: number;
  heart_alarm: number;
  muted: boolean;
  history: History;
  bodytemperature: number;
  setpoint_preset: string;
  setpoint_bpm_lowlow: number;
  setpoint_bpm_low: number;
  setpoint_bpm_hi: number;
  setpoint_bpm_hihi: number;
  setpoint_oxy_low: number;
  setpoint_oxy_lowlow: number;
  setpoint_map_lowlow: number;
  setpoint_map_low: number;
  setpoint_map_hi: number;
  setpoint_map_hihi: number;
  setpoint_breath_lowlow: number;
  setpoint_breath_low: number;
  setpoint_breath_hi: number;
  setpoint_breath_hihi: number;
  do_heart_alarm: boolean;
}

type History = {
  bpm: number[];
  saturation: number[];
  pressure: number[];
};

export const CardiacMonitor = (props: any) => {
  const { act, data } = useBackend<InputData>();
  const [mainTab, setMainTab] = useSharedState('main', "Main");
  return (
    <Window width={800} height={800}>
      <Window.Content>
        <Tabs>
          <Tabs.Tab
            key = "Main"
            selected={mainTab === "Main"}
            onClick={() => setMainTab("Main")}>
            Main
          </Tabs.Tab>
          <Tabs.Tab
            key = "Setpoints"
            selected={mainTab === "Setpoints"}
            onClick={() => setMainTab("Setpoints")}>
            Setpoints
          </Tabs.Tab>
        </Tabs>
        <Section>
          {mainTab == "Main" && <MainTab></MainTab>}
          {mainTab == "Setpoints" && <SetpointsTab></SetpointsTab>}
        </Section>
      </Window.Content>
    </Window>
  );
};

const MainTab = (props: any) => {
  const { act, data } = useBackend<InputData>();
  const bpmData = data.history.bpm.map((value, i) => [i, value]);
  const saturationData = data.history.saturation.map((value, i) => [i, value]);
  const pressureData = data.history.pressure.map((value, i) => [i, value]);
  const maxBpmValue = Math.max(1, ...data.history.bpm);
  const maxSaturationValue = Math.max(0, ...data.history.saturation);
  const maxPressureValue = Math.max(1, ...data.history.pressure);
  return (
    <Box>
        <Section fontSize = {1.5}>
          <Flex>
            <Flex.Item width="30%">
              <Box textColor = {data.pulse_alarm > 0 ? "#211e1e" : "#ed1c1c"} mb = {1} backgroundColor = {data.pulse_alarm == 2 ? "#ed1c1c" : data.pulse_alarm == 1 ? "yellow" : null}>
                {data.pulse_alarm > 0 ? <Blink time = {100}>ECG BPM</Blink> : "ECG BPM"}
                <Box textAlign = "left" fontSize = {5} maxWidth = {150} maxHeight = {100}>
                  {data.pulse ? <AnimatedNumber value={data.pulse}></AnimatedNumber> : '--'}
                </Box>
                {data.pulse_alarm > 0 ? <Blink time = {300}>LEAD MAIN</Blink> : "LEAD MAIN"}
              </Box>
              <Box textColor = {data.oxygen_alarm > 0 ? "#041b29" : "blue"} mb = {1} backgroundColor = {data.oxygen_alarm == 2 ? "#ed1c1c" : data.oxygen_alarm == 1 ? "yellow" : null}>
              {data.oxygen_alarm > 0 ? <Blink time = {100}>SpO2%</Blink> : "SpO2%"}
                <Box textAlign = "left" fontSize = {5} maxWidth = {150} maxHeight = {100}>
                  <AnimatedNumber value={data.saturation}></AnimatedNumber>%
                </Box>
                {data.oxygen_alarm > 0 ? <Blink time = {300}>LEAD OXY</Blink> : "LEAD OXY"}
              </Box>
              <Box textColor = {data.pressure_alarm > 0 ? "#211e1e" : "green"} mb = {1} backgroundColor = {data.pressure_alarm == 2 ? "#ed1c1c" : data.pressure_alarm == 1 ? "yellow" : null}>
                BP mmHg
                <Box textAlign = "left" fontSize = {5} maxWidth = {150} maxHeight = {100} mr = {1}>
                  <AnimatedNumber value={data.systolic_pressure}></AnimatedNumber>/<AnimatedNumber value={data.diastolic_pressure}></AnimatedNumber><br></br>
                  <Box fontSize = {3} mb = {1}>
                    (<AnimatedNumber value={data.mean_pressure}></AnimatedNumber>)
                  </Box>
                </Box>
                SYS/DIA<br></br>
                MAP
              </Box>
              <Box textColor = {data.breath_alarm > 0 ? "#211e1e" : "white"} backgroundColor = {data.breath_alarm == 2 ? "#ed1c1c" : data.breath_alarm == 1 ? "yellow" : null}>
                RR: <AnimatedNumber value={data.breath_rate}></AnimatedNumber>/m
              </Box>
              <Box>
                Temp: {toFixed(data.bodytemperature-273.15, 1)}C     EtCO2: {toFixed(data.etco2, 1)}mmHg
              </Box>
            </Flex.Item>
            <Flex.Item width="70%">
              <Box height="125px" position="relative" overflow="visible">
                <Chart.Line
                fillPositionedParent
                p={1}
                data={bpmData}
                rangeX={[0, bpmData.length - 1]}
                rangeY={[20, maxBpmValue]}
                strokeColor="rgb(150, 39, 39)"
                fillColor="rgba(150, 39, 39, 0.5)"
                />
              </Box>
              <Box height="125px" position="relative" overflow="visible">
                <Chart.Line
                fillPositionedParent
                p={1}
                data={saturationData}
                rangeX={[0, saturationData.length - 1]}
                rangeY={[0, maxSaturationValue]}
                strokeColor="rgb(39, 143, 150)"
                fillColor="rgba(39, 128, 150, 0.5)"
                />
              </Box>
              <Box height="125px" position="relative" overflow="visible">
                <Chart.Line
                fillPositionedParent
                p={1}
                data={pressureData}
                rangeX={[0, pressureData.length - 1]}
                rangeY={[20, maxPressureValue]}
                strokeColor="rgb(150, 148, 39)"
                fillColor="rgba(143, 150, 39, 0.5)"
                />
              </Box>
            </Flex.Item>
          </Flex>
        </Section>
        <Section title = "Advanced Data" fontSize = {1.3}>
          <LabeledList>
            <LabeledList.Item label = "AutoECG">
              <Box bold = {data.heart_alarm == 2} textColor = {data.heart_alarm == 2 ? "#ed1c1c" : data.heart_alarm == 1 ? "yellow" : "white"}>
              {data.rhythm}
              </Box>
            </LabeledList.Item>
            <LabeledList.Item label = "TPVR">
              <AnimatedNumber value={data.tpvr}></AnimatedNumber> N·s·m-5
            </LabeledList.Item>
            <LabeledList.Item label = "MCV">
              <AnimatedNumber value={data.mcv}></AnimatedNumber> L/m
            </LabeledList.Item>
          </LabeledList>
        </Section>
        <Section title = "Configuration">
          <Button
          color = "yellow"
          tooltip = "Temporarily mutes the alarms on this monitor."
          disabled = {data.muted}
          onClick = {() => act('mute_alarms')}
          >MUTE ALARMS
          </Button>
        </Section>
    </Box>
  );
};

const SetpointsTab = (props: any) => {
  const { act, data } = useBackend<InputData>();
  return (
    <Box>
      <LabeledList>
        <LabeledList.Item label = "Preset">
          <Button
            selected={data.setpoint_preset == "Default"}
            onClick = {() => act('set_preset', { setpointPreset: "Default" })}
          >Default</Button>
          <Button
            selected={data.setpoint_preset == "Bypass"}
            onClick = {() => act('set_preset', { setpointPreset: "Bypass" })}
          >Bypass</Button>
          <Button
            selected={data.setpoint_preset == "Disabled"}
            onClick = {() => act('set_preset', { setpointPreset: "Disabled" })}
          >Disabled</Button>
          <Button
            selected={data.setpoint_preset == "Death Care"}
            onClick = {() => act('set_preset', { setpointPreset: "Death Care" })}
          >Death Care</Button>
        </LabeledList.Item>
        <LabeledList.Item label = "BPM Low-Low">
          <Slider
            value={data.setpoint_bpm_lowlow}
            minValue={0}
            maxValue={60}
            color="red"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "bpm_lowlow", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Item label = "BPM Low">
          <Slider
            value={data.setpoint_bpm_low}
            minValue={data.setpoint_bpm_lowlow}
            maxValue={60}
            color="red"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "bpm_low", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Item label = "BPM High">
          <Slider
            value={data.setpoint_bpm_hi}
            minValue={data.setpoint_bpm_low}
            maxValue={120}
            color="red"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "bpm_hi", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Item label = "BPM High-High">
          <Slider
            value={data.setpoint_bpm_hihi}
            minValue={data.setpoint_bpm_hi}
            maxValue={300}
            color="red"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "bpm_hihi", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Divider></LabeledList.Divider>
        <LabeledList.Item label = "SAT Low-Low">
          <Slider
            value={data.setpoint_oxy_lowlow}
            minValue={0}
            maxValue={100}
            color="teal"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "oxy_lowlow", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Item label = "SAT Low">
          <Slider
            value={data.setpoint_oxy_low}
            minValue={data.setpoint_oxy_lowlow}
            maxValue={100}
            color="teal"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "oxy_low", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Divider></LabeledList.Divider>
        <LabeledList.Item label = "MAP Low-Low">
          <Slider
            value={data.setpoint_map_lowlow}
            minValue={0}
            maxValue={200}
            color="yellow"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "map_lowlow", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Item label = "MAP Low">
          <Slider
            value={data.setpoint_map_low}
            minValue={data.setpoint_map_lowlow}
            maxValue={200}
            color="yellow"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "map_low", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Item label = "MAP High">
          <Slider
            value={data.setpoint_map_hi}
            minValue={data.setpoint_map_low}
            maxValue={200}
            color="yellow"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "map_hi", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Item label = "MAP High-High">
          <Slider
            value={data.setpoint_map_hihi}
            minValue={data.setpoint_map_hi}
            maxValue={200}
            color="yellow"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "map_hihi", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Divider></LabeledList.Divider>
        <LabeledList.Item label = "BR Low-Low">
          <Slider
            value={data.setpoint_breath_lowlow}
            minValue={0}
            maxValue={40}
            color="white"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "breath_lowlow", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Item label = "BR Low">
          <Slider
            value={data.setpoint_breath_low}
            minValue={data.setpoint_breath_lowlow}
            maxValue={40}
            color="white"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "breath_low", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Item label = "BR High">
          <Slider
            value={data.setpoint_breath_hi}
            minValue={data.setpoint_breath_low}
            maxValue={40}
            color="white"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "breath_hi", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Item label = "BR High-High">
          <Slider
            value={data.setpoint_breath_hihi}
            minValue={data.setpoint_breath_hi}
            maxValue={45}
            color="white"
            onChange = {(_, value) => act('set_setpoint', { setpointType: "breath_hihi", setpointValue: (value) })}
          ></Slider>
        </LabeledList.Item>
        <LabeledList.Divider></LabeledList.Divider>
        <LabeledList.Item label = "AutoECG">
          <Button
          color="red"
          selected={data.do_heart_alarm}
          onClick = {() => act('set_setpoint', { setpointType: "do_heart_alarm", setpointValue: (0) })}
          >Alarm</Button>
        </LabeledList.Item>
      </LabeledList>
    </Box>
  );
};