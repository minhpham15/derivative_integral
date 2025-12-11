% rule(Id, Type, Pattern, Note)
:- dynamic rule/4.

% ------- Đạo hàm ---------
rule(d_const, derivative, "d(c) = 0", "Đạo hàm của hằng số bằng 0").
rule(d_var, derivative, "d(x)= 1", "Đạo hàm của biến x bằng 1").
rule(d_other_var, derivative, "d(y)/d(x) = 0 (y >< x)", "Đạo hàm của y theo x bằng 0 khi y khác x").
rule(d_power, derivative, "d(x^n) = n*x^(n-1)", "Đạo hàm của x^n bằng n*x^(n-1) với n thuộc tập Z, n khác 0").
rule(d_sum, derivative, "d(u + v)= d(u) + d(v)", "Đạo hàm của tổng bằng tổng các đạo hàm").
rule(d_product, derivative, "d(u * v)= d(u) * v + u * d(v)", "Đạo hàm của tích bằng tổng các đạo hàm").
rule(d_reciprocal, derivative, "d(1/x) = -1/x^2", "Đạo hàm của 1/x bằng -1/x^2").
rule(d_quotient, derivative, "d(u / v)= (d(u) * v - u * d(v)) / v^2", "Đạo hàm của thương").
rule(d_exponential, derivative, "d(e^u)= e^u * d(u)", "Đạo hàm của e^u bằng e^u * d(u)").
rule(d_logarithm, derivative, "d(ln(u))= 1/u * d(u)", "Đạo hàm của ln(u) bằng 1/u * d(u)").
rule(d_sin, derivative, "d(sin(u))= cos(u) * d(u)", "Đạo hàm của sin(u) bằng cos(u) * d(u)").
rule(d_cos, derivative, "d(cos(u))= -sin(u) * d(u)", "Đạo hàm của cos(u) bằng -sin(u) * d(u)").
rule(d_const_mul, derivative, "d(k * u)= k * d(u)", "Đạo hàm của k * u bằng k * d(u)").
rule(d_ax, derivative, "d(a^x)= a^x * ln(a)", "Đạo hàm của a^x bằng a^x * ln(a)").
rule(d_sqrt, derivative, "d(sqrt(u))= d(u) / (2*sqrt(u))", "Đạo hàm của căn bậc 2 của u bằng d(u) chia cho (2*sqrt(u))").

% ------- Nguyên hàm, Tích phân --------
rule(intg_const, integral, "integral(c)dx = c*x + C", "Nguyên hàm của hằng số bằng hằng số nhân x").
rule(intg_const_mul, integral, "integral(k * u)dx = k * integral(u)dx", "Nguyên hàm của k * u bằng k * nguyên hàm của u").
rule(intg_const_div, integral, "integral(u / k)dx = integral(u)dx / k", "Nguyên hàm của u / k bằng nguyên hàm của u chia cho k").
rule(intg_var, integral, "integral(x)dx = x^2/2 + C", "Nguyên hàm của x bằng x^2/2").
rule(intg_reverse_var, integral, "integral(1/x)dx = ln|x| + C", "Nguyên hàm của 1/x").
rule(intg_power, integral, "integral(x^n)dx = x^(n+1)/(n+1) + C, n >< -1", "Nguyên hàm của x^n bằng x^(n+1)/(n+1)").
rule(intg_pow_linear, integral, "integral((ax + b)^n)dx = (ax + b)^(n+1)/(a(n+1)) + C, n >< -1", "Nguyên hàm lũy thừa của hàm tuyến tính").
rule(intg_exponential, integral, "integral(e^x)dx = e^x + C", "Nguyên hàm của e^x bằng e^x").
rule(intg_reciprocal, integral, "integral(1/x)dx = ln(x) + C", "Nguyên hàm của 1/x bằng ln(x)").
rule(intg_reciprocal_linear, integral, "integral(1/(ax + b))dx = ln|ax + b|/a", "Nguyên hàm của 1/(ax + b) bằng ln(ax + b)/a").
rule(intg_ax, integral, "integral(a^x)dx = a^x/ln(a) + C", "Nguyên hàm của a^x bằng a^x/ln(a)").
rule(intg_sin, integral, "integral(sin(x))dx = -cos(x) + C", "Nguyên hàm của sin(x) bằng -cos(x)").
rule(intg_cos, integral, "integral(cos(x))dx = sin(x) + C", "Nguyên hàm của cos(x) bằng sin(x)").
rule(intg_sin_linear, integral, "integral(sin(ax + b))dx = -cos(ax + b)/a + C", "Nguyên hàm sin với đối số tuyến tính").
rule(intg_cos_linear, integral, "integral(cos(ax + b))dx = sin(ax + b)/a + C", "Nguyên hàm cos với đối số tuyến tính").
rule(intg_sqrt, integral, "integral(sqrt(x))dx = (2/3) * x^(3/2) + C", "Nguyên hàm của căn bậc 2 của x bằng (2/3) * x^(3/2)").
rule(intg_1_sqrt, integral, "integral(1/sqrt(x))dx = 2*sqrt(x) + C", "Nguyên hàm của 1/sqrt(x) bằng 2*sqrt(x)").
rule(intg_1_ksqrt, integral, "integral(1/(k*sqrt(x)))dx = (2/k)*sqrt(x) + C", "Nguyên hàm của 1/(k*sqrt(x)) bằng (2/k)*sqrt(x)").
rule(intg_k_sqrt, integral, "integral(k/sqrt(x))dx = 2*k*sqrt(x) + C", "Nguyên hàm của k/sqrt(x) bằng 2*k*sqrt(x)").

