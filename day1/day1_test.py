import cocotb
from cocotb.triggers import Timer, RisingEdge

@cocotb.test()
async def day1_test(dut):
    while dut.done.value == 0:
        await RisingEdge(dut.clk)
    
    assert dut.day1_answer.value == 3