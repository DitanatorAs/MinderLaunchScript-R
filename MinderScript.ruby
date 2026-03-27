# Переменные для окраски текста
GREEN = "\e[32m"
YELLOW = "\e[33m"
RED = "\e[31m"
RESET = "\e[0m"

puts "#{GREEN}Launch Minder...#{RESET}"

system("wsl minder")

# Проверка на успешное завершение работы minder
if $?.exitstatus == 0 || $?.exitstatus == 130
  puts "#{YELLOW}Minder close. Closing of the WSL...#{RESET}"
  system("wsl --shutdown")
  puts "#{GREEN}WSL stoped.#{RESET}"
else
  puts "#{RED}Minder closing with error (code: #{$?.exitstatus}).#{RESET}"
end