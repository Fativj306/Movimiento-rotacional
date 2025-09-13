m = 10;
%r = 0.05;
k = 100;

function dx = practica4(t, x, m, k)
    dx = zeros(2,1);
    dx(1) = x(2);
    dx(2) = (-2 * k * x(1)) / (3 * m);
end 

x0 = [0; 2];
[t, x] = ode45(@(t,x) practica4(t, x, m, k), [0 10], x0);

figure;
subplot(2,1,1);
plot(t, x(:,1), 'b', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('Desplazamiento (rad)');
legend('\theta');
title('Movimiento rotacional del disco');
grid on;

subplot(2,1,2);
plot(t, x(:,2), 'r', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('Velocidad angular (rad/s)');
legend('\thetȧ');
title('Velocidad angular del sistema');
grid on;