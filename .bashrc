#
# ~/.bashrc
#
export GOPATH=~/Repositories/go
export PATH=$PATH:$GOPATH/bin

# If not running interactively, don't do anything
[[ $- != *i* ]] && return


alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# echo "┌─────────────────────────────────────────────────────────────────────────────────────────┐"
# echo "│ Recordatorios (Pasarlo a TO-DO cuando lo comienze)                                      │"
# echo "├─────────────────────────────────────────────────────────────────────────────────────────┤"
# echo "│ - Crear nuevos keymaps para replicar las funcionalidades de  los widgets de waybar      │"  
# echo "│ - Hacer con AGS un widget de tiempo compatible para waybar                              │"
# echo "└─────────────────────────────────────────────────────────────────────────────────────────┘"
# echo "┌─────────────────────────────────────────────────────────────────────────────────────────┐"
# echo "│ Lista de tareas:  : Sin completar, 󰥔 : En Proceso,  :Completado, 󰈜 : Cancelado        │"
# echo "├─────────────────────────────────────────────────────────────────────────────────────────┤"
# echo "│ -  Organiszar las carpetas de software y hardware                                      │" 
# echo "│ -  Escribir unas pautas para la estructura de roadmaps para ir mas directo a mi obj    │" 
# echo "│ -  Hacer el roadmapa matematicas, fisica, etc...                                       │" 
# echo "└─────────────────────────────────────────────────────────────────────────────────────────┘"
# echo "┌─────────────────────────────────────────────────────────────────────────────────────────┐"
# echo "│ Realizacion Gym y estudio:  :Ninguno 󰇦 :Solo gym  :Solo estudio  :Segun el horario   │"
# echo "├─────────────────────────────────────────────────────────────────────────────────────────┤"
# echo "│        1 2 3 4 5 6 7 8 9  1 2 3 4 5 6 7 8 9  1 2 3 4 5 6 7 8 9  1 2 3 4 5 6 7 8 9  │"
# echo "│ Lun │                                          │"
# echo "│ Mar │                                          │"
# echo "│ Mié │                                          │"
# echo "│ Jue │                                          │"
# echo "│ Vie │                                          │"
# echo "│ Sáb │                                          │"
# echo "│ Dom │                                          │" 
# echo "└─────────────────────────────────────────────────────────────────────────────────────────┘"
# echo "┌─────────────────────────────────────────────────────────────────────────────────────────┐"
# echo "│ Cumpli los horarios:  :no,  :2 de 3,  :Todos,  :Cumplimento perfecto                │"
# echo "├─────────────────────────────────────────────────────────────────────────────────────────┤"
# echo "│        1 2 3 4 5 6 7 8 9  1 2 3 4 5 6 7 8 9  1 2 3 4 5 6 7 8 9  1 2 3 4 5 6 7 8 9  │"
# echo "│ Lun │                                          │"
# echo "│ Mar │                                          │"
# echo "│ Mié │                                          │"
# echo "│ Jue │                                          │"
# echo "│ Vie │                                          │"
# echo "│ Sáb │                                          │"
# echo "│ Dom │                                          │" 
# echo "└─────────────────────────────────────────────────────────────────────────────────────────┘"
# echo "┌─────────────┬────────────┬────────────┬──────────┬────────────┬───────────┬─────────────┐"
# echo "│ 1: Progreso │ 2: Cambios │ 3: Habitos │ 4: Metas │ 5: Horario │ 6: Tareas │ 7: Sistema  │"
# echo "├───────────┬─┴─────────┬──┴──────┬─────┴──────────┴────┬───────┴───────────┴─────────────┤"
# echo "│ 8: Diario │ 9: Neovim │ 10: Gym │ 0: Limpiar terminal │                                 │"
# echo "└───────────┴───────────┴─────────┴─────────────────────┴─────────────────────────────────┘"
#
#  read -p "Ejecutar: " entrada 
#
#  case "$entrada" in
#    1)
#      nvim ~/.bashrc  
#      ;;
#    2)
#      nvim ~/Notes/Cambios.md.md
#      ;;
#    3)
#      nvim ~/Notes/Habitos.md.md
#      ;;
#    4)
#      nvim ~/Notes/Metas.md
#      ;;
#    5)
#      nvim ~/Notes/Horario.md
#      ;;
#    6)
#      nvim ~/Notes/TODO.md
#      ;;
##    7)
#      nvim ~/Notes/Sistema.md
#      ;;
#    8)
#      nvim ~/Notes/Diario.md
#      ;;
#    9)
#      nvim
#      ;;
#    10)
#      nvim ~/Notes/Gimnacio.md
#      ;;
#    0)
#      clear
#      ;;
#    
#    *)
#      echo "Opción inválida."
#      ;;
#  esac
#fi
#
#
0(){
  clear
}

1(){
  nvim ~/.bashrc  
}

2(){
  nvim ~/Notes/Cambios.md.md
}

3(){
  nvim ~/Notes/Habitos.md.md
}

4(){
  nvim ~/Notes/Metas.md
}

5(){
  nvim ~/Notes/Horario.md
}

6(){
  nvim ~/Notes/TODO.md
}

7(){
  nvim ~/Notes/Sistema.md
}

8(){
  nvim ~/Notes/Diario.md
}

9(){
  nvim 
}

10(){
  nvim ~/Notes/Gimnacio.md
}

