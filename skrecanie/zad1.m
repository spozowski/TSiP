clc; clear; clear all;

syms a y z G th Mx

strFunp=(y+3^0.5*a/6)*(z+3^-0.5*y-a/3)*(z-3^-0.5*y+a/3)

var = vpa(strFunp)

strFunpS = expand(strFunp)
%stała h
cst = (2*G*th)*(diff(strFunpS,y,2)+diff(strFunpS,z,2))^-1

strFunAn = simplify(cst*strFunpS) % funkcja naprężeń, zależna od th


