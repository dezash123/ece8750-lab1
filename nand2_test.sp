.global vdd
.global gnd

vpwr0 vdd 0 dc 1.8v
vpwr1 gnd 0 dc 0.0v

.inc models.sp
.inc nand2.spice

va a 0 PWL 0 0 1.5n 0 2n 1.8 4.5n 1.8 5n 0 8.5n 0 9n 1.8 10.5n 1.8 11n 0
vb b 0 PWL 0 0 2.5n 0 3n 1.8 5.5n 1.8 6n 0 10n 0 10.5n 1.8 12.5n 1.8 13n 0

.print tran file=nand2_test.plot format=gnuplot v(a) v(b) v(out)

.tran 1p 25n
.end
