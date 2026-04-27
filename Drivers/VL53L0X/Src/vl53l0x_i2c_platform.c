#include "main.h" // <-- Includes your board's HAL functions
#include "vl53l0x_api.h"
#include "vl53l0x_platform.h" // Make sure this header file is also correct

// Your I2C handle, declared in main.c by CubeMX
extern I2C_HandleTypeDef hi2c2;

// The 8-bit I2C address (7-bit address 0x29 shifted left)
#define VL53L0X_I2C_ADDRESS (0x29 << 1)


VL53L0X_Error VL53L0X_WriteMulti(VL53L0X_DEV Dev, uint8_t index, uint8_t *pdata, uint32_t count) {
    if (HAL_I2C_Mem_Write(&hi2c2, VL53L0X_I2C_ADDRESS, index, I2C_MEMADD_SIZE_8BIT, pdata, count, HAL_MAX_DELAY) == HAL_OK) {
        return VL53L0X_ERROR_NONE;
    }
    return VL53L0X_ERROR_CONTROL_INTERFACE;
}

VL53L0X_Error VL53L0X_ReadMulti(VL53L0X_DEV Dev, uint8_t index, uint8_t *pdata, uint32_t count) {
	if (HAL_I2C_Mem_Read(&hi2c2, VL53L0X_I2C_ADDRESS, index, I2C_MEMADD_SIZE_8BIT, pdata, count, HAL_MAX_DELAY) == HAL_OK) {
    }
    return VL53L0X_ERROR_CONTROL_INTERFACE;
}

VL53L0X_Error VL53L0X_WrByte(VL53L0X_DEV Dev, uint8_t index, uint8_t data) {
    return VL53L0X_WriteMulti(Dev, index, &data, 1);
}

VL53L0X_Error VL53L0X_WrWord(VL53L0X_DEV Dev, uint8_t index, uint16_t data) {
    uint8_t buffer[2];
    buffer[0] = (uint8_t)(data >> 8);
    buffer[1] = (uint8_t)(data & 0x00FF);
    return VL53L0X_WriteMulti(Dev, index, buffer, 2);
}

VL53L0X_Error VL53L0X_WrDWord(VL53L0X_DEV Dev, uint8_t index, uint32_t data) {
    uint8_t buffer[4];
    buffer[0] = (uint8_t)(data >> 24);
    buffer[1] = (uint8_t)(data >> 16);
    buffer[2] = (uint8_t)(data >> 8);
    buffer[3] = (uint8_t)(data & 0x00FF);
    return VL53L0X_WriteMulti(Dev, index, buffer, 4);
}

VL53L0X_Error VL53L0X_RdByte(VL53L0X_DEV Dev, uint8_t index, uint8_t *pdata) {
    return VL53L0X_ReadMulti(Dev, index, pdata, 1);
}

VL53L0X_Error VL53L0X_RdWord(VL53L0X_DEV Dev, uint8_t index, uint16_t *pdata) {
    uint8_t buffer[2];
    VL53L0X_Error status = VL53L0X_ReadMulti(Dev, index, buffer, 2);
    if (status == VL53L0X_ERROR_NONE) {
        *pdata = (uint16_t)((buffer[0] << 8) | buffer[1]);
    }
    return status;
}

VL53L0X_Error VL53L0X_RdDWord(VL53L0X_DEV Dev, uint8_t index, uint32_t *pdata) {
    uint8_t buffer[4];
    VL53L0X_Error status = VL53L0X_ReadMulti(Dev, index, buffer, 4);
    if (status == VL53L0X_ERROR_NONE) {
        *pdata = (uint32_t)((buffer[0] << 24) | (buffer[1] << 16) | (buffer[2] << 8) | buffer[3]);
    }
    return status;
}

VL53L0X_Error VL53L0X_PollingDelay(VL53L0X_DEV Dev) {
    HAL_Delay(1); // 1ms polling delay
    return VL53L0X_ERROR_NONE;
}
