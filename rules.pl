% rule(Id, Type, Pattern, Note)
:- dynamic rule/4.

% ------- Đạo hàm ---------
rule(d_const, derivative, "d(c) = 0", "Đạo hàm của hằng số bằng 0").
rule(d_var, derivative, "d(x)= 1", "Đạo hàm của biến x bằng 1").
rule(d_other_var, derivative, "d(y)/d(x) = 0 (y >< x)", "Đạo hàm của y theo x bằng 0 khi y khác x").
rule(d_power, derivative, "d(x^n) = n*x^(n-1)", "Đạo hàm của x^n bằng n*x^(n-1) với n thuộc tập Z, n khác 0").
rule(d_sum, derivative, "d(u + v)= d(u) + d(v)", "Đạo hàm của tổng bằng tổng các đạo hàm").
rule(d_product, derivative, "d(u * v)= d(u) * v + u * d(v)", "Đạo hàm của tích bằng tổng các đạo hàm").
rule(d_quotient, derivative, "d(u / v)= (d(u) * v - u * d(v)) / v^2", "Đạo hàm của thương").
rule(d_chain, derivative, "d(f(g(x)))= d(f(g(x))) * d(g(x))", "Đạo hàm của hàm hợp bằng đạo hàm của hàm trong ngoặc nhân với đạo hàm của hàm trong ngoặc").
rule(d_exponential, derivative, "d(e^u)= e^u * d(u)", "Đạo hàm của e^u bằng e^u * d(u)").
rule(d_logarithm, derivative, "d(ln(u))= 1/u * d(u)", "Đạo hàm của ln(u) bằng 1/u * d(u)").
rule(d_sin, derivative, "d(sin(u))= cos(u) * d(u)", "Đạo hàm của sin(u) bằng cos(u) * d(u)").
rule(d_cos, derivative, "d(cos(u))= -sin(u) * d(u)", "Đạo hàm của cos(u) bằng -sin(u) * d(u)").

% ------- Tích phân --------
rule(int_const, integral, "int(c)dx = c*x", "Tích phân của hằng số bằng hằng số nhân x").
rule(int_var, integral, "int(x)dx = x^2/2", "Tích phân của x bằng x^2/2").
rule(int_reverse_var, integral, "int(1/x)dx = ln|x|", "Tích phân của 1/x").
rule(int_power, integral, "int(x^n)dx = x^(n+1)/(n+1), n >< -1", "Tích phân của x^n bằng x^(n+1)/(n+1)").
rule(int_pow_linear, integral, "int((ax + b)^n)dx = (ax + b)^(n+1)/(a(n+1)), n >< -1", "Tích phân lũy thừa của hàm tuyến tính").
rule(int_exponential, integral, "int(e^x)dx = e^x", "Tích phân của e^x bằng e^x").
rule(int_reciprocal, integral, "int(1/x)dx = ln(x)", "Tích phân của 1/x bằng ln(x)").
rule(int_reciprocal_linear, integral, "int(1/(ax + b))dx = ln|ax + b|/a", "Tích phân của 1/(ax + b) bằng ln(ax + b)/a").
rule(int_ax, integral, "int(a^x)dx = a^x/ln(a)", "Tích phân của a^x bằng a^x/ln(a)").
rule(int_sin, integral, "int(sin(x))dx = -cos(x)", "Tích phân của sin(x) bằng -cos(x)").
rule(int_cos, integral, "int(cos(x))dx = sin(x)", "Tích phân của cos(x) bằng sin(x)").
rule(int_sin_linear, integral, "int(sin(ax + b))dx = -cos(ax + b)/a", "Tích phân sin với đối số tuyến tính").
rule(int_cos_linear, integral, "int(cos(ax + b))dx = sin(ax + b)/a", "Tích phân cos với đối số tuyến tính").

