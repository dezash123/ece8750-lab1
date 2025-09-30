.global vdd
.global gnd

vpwr0 vdd 0 dc 1.8v
vpwr1 gnd 0 dc 0.0v

.inc models.sp

.inc inv.spice

vtst in 0 PWL 0 0 1.5n 0 2n 1.8 4.5n 1.8 5n 0 8.5n 0 9n 1.8 10.5n 1.8 11n 0

.print tran file=inv_test.plot format=gnuplot v(in) v(out)

.tran 1p 25n

.end
