from lambdalib.lambdalib import Lambda


class Clkdffrq(Lambda):
    def __init__(self):
        name = 'la_clkdffrq'
        super().__init__(name, __file__)


if __name__ == "__main__":
    d = Clkdffrq()
    d.write_fileset(f"{d.name}.f", fileset="rtl")
