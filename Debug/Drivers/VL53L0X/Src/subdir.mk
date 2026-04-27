################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/VL53L0X/Src/vl53l0x_api.c \
../Drivers/VL53L0X/Src/vl53l0x_api_calibration.c \
../Drivers/VL53L0X/Src/vl53l0x_api_core.c \
../Drivers/VL53L0X/Src/vl53l0x_api_ranging.c \
../Drivers/VL53L0X/Src/vl53l0x_api_strings.c \
../Drivers/VL53L0X/Src/vl53l0x_platform.c 

OBJS += \
./Drivers/VL53L0X/Src/vl53l0x_api.o \
./Drivers/VL53L0X/Src/vl53l0x_api_calibration.o \
./Drivers/VL53L0X/Src/vl53l0x_api_core.o \
./Drivers/VL53L0X/Src/vl53l0x_api_ranging.o \
./Drivers/VL53L0X/Src/vl53l0x_api_strings.o \
./Drivers/VL53L0X/Src/vl53l0x_platform.o 

C_DEPS += \
./Drivers/VL53L0X/Src/vl53l0x_api.d \
./Drivers/VL53L0X/Src/vl53l0x_api_calibration.d \
./Drivers/VL53L0X/Src/vl53l0x_api_core.d \
./Drivers/VL53L0X/Src/vl53l0x_api_ranging.d \
./Drivers/VL53L0X/Src/vl53l0x_api_strings.d \
./Drivers/VL53L0X/Src/vl53l0x_platform.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/VL53L0X/Src/%.o Drivers/VL53L0X/Src/%.su Drivers/VL53L0X/Src/%.cyclo: ../Drivers/VL53L0X/Src/%.c Drivers/VL53L0X/Src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32L4S5xx -c -I../Core/Inc -I../Drivers/VL53L0X/Inc -I../Drivers/STM32L4xx_HAL_Driver/Inc -I../Drivers/STM32L4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32L4xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-VL53L0X-2f-Src

clean-Drivers-2f-VL53L0X-2f-Src:
	-$(RM) ./Drivers/VL53L0X/Src/vl53l0x_api.cyclo ./Drivers/VL53L0X/Src/vl53l0x_api.d ./Drivers/VL53L0X/Src/vl53l0x_api.o ./Drivers/VL53L0X/Src/vl53l0x_api.su ./Drivers/VL53L0X/Src/vl53l0x_api_calibration.cyclo ./Drivers/VL53L0X/Src/vl53l0x_api_calibration.d ./Drivers/VL53L0X/Src/vl53l0x_api_calibration.o ./Drivers/VL53L0X/Src/vl53l0x_api_calibration.su ./Drivers/VL53L0X/Src/vl53l0x_api_core.cyclo ./Drivers/VL53L0X/Src/vl53l0x_api_core.d ./Drivers/VL53L0X/Src/vl53l0x_api_core.o ./Drivers/VL53L0X/Src/vl53l0x_api_core.su ./Drivers/VL53L0X/Src/vl53l0x_api_ranging.cyclo ./Drivers/VL53L0X/Src/vl53l0x_api_ranging.d ./Drivers/VL53L0X/Src/vl53l0x_api_ranging.o ./Drivers/VL53L0X/Src/vl53l0x_api_ranging.su ./Drivers/VL53L0X/Src/vl53l0x_api_strings.cyclo ./Drivers/VL53L0X/Src/vl53l0x_api_strings.d ./Drivers/VL53L0X/Src/vl53l0x_api_strings.o ./Drivers/VL53L0X/Src/vl53l0x_api_strings.su ./Drivers/VL53L0X/Src/vl53l0x_platform.cyclo ./Drivers/VL53L0X/Src/vl53l0x_platform.d ./Drivers/VL53L0X/Src/vl53l0x_platform.o ./Drivers/VL53L0X/Src/vl53l0x_platform.su

.PHONY: clean-Drivers-2f-VL53L0X-2f-Src

