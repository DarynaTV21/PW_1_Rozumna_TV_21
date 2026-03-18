class Calculations {
  static double round(double val, int decimals) {
    return double.parse(val.toStringAsFixed(decimals));
  }

  // ================== CALC 1 ==================
  static String calc1({
    required double hp,
    required double cp,
    required double sp,
    required double np,
    required double op,
    required double wp,
    required double ap,
  }) {
    double krs = 100 / (100 - wp);
    double krg = 100 / (100 - wp - ap);

    double hS = hp * krs;
    double cS = cp * krs;
    double sS = sp * krs;
    double nS = np * krs;
    double oS = op * krs;
    double aS = ap * krs;

    double hG = hp * krg;
    double cG = cp * krg;
    double sG = sp * krg;
    double nG = np * krg;
    double oG = op * krg;

    double qrn = (339 * cp + 1030 * hp - 108.8 * (op - sp) - 25 * wp) / 1000;
    double qrg = (qrn + 0.025 * wp) * (100 / (100 - wp - ap));
    double qd = (qrn + 0.025 * wp) * (100 / (100 - wp));

    return '''
Коефіцієнт переходу від робочої до сухої маси = ${round(krs, 3)}
Коефіцієнт переходу від робочої до горючої маси = ${round(krg, 3)}

Склад сухої маси палива:
Hc = ${round(hS, 2)} %
Cc = ${round(cS, 2)} %
Ss = ${round(sS, 2)} %
Ns = ${round(nS, 2)} %
Os = ${round(oS, 2)} %
As = ${round(aS, 2)} %

Склад горючої маси палива:
Hc = ${round(hG, 2)} %
Cc = ${round(cG, 2)} %
Ss = ${round(sG, 2)} %
Ns = ${round(nG, 2)} %
Os = ${round(oG, 2)} %

Нижча теплота згоряння:
Робоча маса = ${round(qrn, 3)} МДж/кг
Суха маса = ${round(qd, 3)} МДж/кг
Горюча маса = ${round(qrg, 3)} МДж/кг
''';
  }

  // ================== CALC 2 ==================
  static String calc2({
    required double hg,
    required double cg,
    required double sg,
    required double og,
    required double vg,
    required double wg,
    required double ag,
    required double qg,
  }) {
    double solut1 = (100 - wg - ag) / 100;
    double solut2 = (100 - wg) / 100;

    double cg2 = cg * solut1;
    double hg2 = hg * solut1;
    double og2 = og * solut1;
    double sg2 = sg * solut1;
    double ag2 = ag * solut2;
    double vg2 = vg * solut2;

    double q = qg * ((100 - wg - ag2) / 100) - 0.025 * ag;

    return '''
Склад робочої маси мазуту становитиме:

Hp = ${round(hg2, 2)} %
Cp = ${round(cg2, 2)} %
Sp = ${round(sg2, 2)} %
Op = ${round(og2, 2)} %
Vp = ${round(vg2, 2)} %
Ap = ${round(ag2, 2)} %

Нижча теплота згоряння мазуту та робочої маси за заданим складом компонентів палива становить:

${round(q, 2)} %
''';
  }
}