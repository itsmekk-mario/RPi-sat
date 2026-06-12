# Add CubeSat software team sensor modules

## Summary

- Add Raspberry Pi 5 integration entrypoint and shared hardware config.
- Add GPS, DHT11, BMP280, MPU-6050, BH1750 sensor modules.
- Add LED and buzzer output modules.
- Make every module safe to import and run without connected hardware.
- Return structured error data instead of stopping the whole program when a sensor, GPIO library, or I2C/UART device is unavailable.

## Files

- `main.py`
- `config.py`
- `requirements.txt`
- `sensors/gps.py`
- `sensors/dht11.py`
- `sensors/bmp280.py`
- `sensors/mpu6050.py`
- `sensors/bh1750.py`
- `output/led.py`
- `output/buzzer.py`

## Verification

```bash
python3 -m py_compile main.py config.py sensors/*.py output/*.py
python3 main.py
```

`python3 main.py` is expected to return error objects on non-Raspberry Pi environments without sensor/GPIO libraries installed. The integration requirement is that the program continues running and reports those errors.
