.global vdd
.global gnd

vpwr0 vdd 0 dc 1.8v
vpwr1 gnd 0 dc 0.0v

.inc models.sp
.inc or8.spice

* Staggered PWL stimuli for a..h (two high windows each), similar cadence to your NOR2 example.
va a 0 PWL 0 0 1.5n 0 2n 1.8 4.5n 1.8 5n 0 8.5n 0 9n 1.8 10.5n 1.8 11n 0
vb b 0 PWL 0 0 2.5n 0 3n 1.8 5.5n 1.8 6n 0 10n 0 10.5n 1.8 12.5n 1.8 13n 0
vc c 0 PWL 0 0 3.5n 0 4n 1.8 6.5n 1.8 7n 0 11.5n 0 12n 1.8 14n 1.8 14.5n 0
vd d 0 PWL 0 0 4.5n 0 5n 1.8 7.5n 1.8 8n 0 13n 0 13.5n 1.8 15.5n 1.8 16n 0
ve e 0 PWL 0 0 5.5n 0 6n 1.8 8.5n 1.8 9n 0 14.5n 0 15n 1.8 17n 1.8 17.5n 0
vf f 0 PWL 0 0 6.5n 0 7n 1.8 9.5n 1.8 10n 0 16n 0 16.5n 1.8 18.5n 1.8 19n 0
vg g 0 PWL 0 0 7.5n 0 8n 1.8 10.5n 1.8 11n 0 17.5n 0 18n 1.8 20n 1.8 20.5n 0
vh h 0 PWL 0 0 8.5n 0 9n 1.8 11.5n 1.8 12n 0 19.5n 0 20n 1.8 22n 1.8 22.5n 0

.print tran file=or8_test.plot format=gnuplot v(a) v(b) v(c) v(d) v(e) v(f) v(g) v(h) v(out)

.tran 1p 25n
.end
