#!/data/data/com.termux/files/usr/bin/bash

R='\033[1;31m'
G='\033[1;32m'
Y='\033[1;33m'
B='\033[1;34m'
P='\033[1;35m'
C='\033[1;36m'
W='\033[1;37m'
M='\033[1;95m'
N='\033[0m'

declare -A player
player[balance]=5000
player[level]=1
player[exp]=0
player[wins]=0
player[losses]=0
player[total_bet]=0
player[name]="Гость"
player[vip]=0

show_casino_logo() {
    clear
    echo -e "${R}██████████████████████████████████████████████████${N}"
    echo -e "${R}██${C}                                            ${R}██${N}"
    echo -e "${R}██${C}   ██████╗ █████╗ ███████╗██╗███╗   ██╗ ██████╗${R}██${N}"
    echo -e "${R}██${C}  ██╔════╝██╔══██╗██╔════╝██║████╗  ██║██╔═══██╗${R}██${N}"
    echo -e "${R}██${C}  ██║     ███████║███████╗██║██╔██╗ ██║██║   ██║${R}██${N}"
    echo -e "${R}██${C}  ██║     ██╔══██║╚════██║██║██║╚██╗██║██║   ██║${R}██${N}"
    echo -e "${R}██${C}  ╚██████╗██║  ██║███████║██║██║ ╚████║╚██████╔╝${R}██${N}"
    echo -e "${R}██${C}   ╚═════╝╚═╝  ╚═╝╚══════╝╚═╝╚═╝  ╚═══╝ ╚═════╝ ${R}██${N}"
    echo -e "${R}██${C}                                            ${R}██${N}"
    echo -e "${R}██████████████████████████████████████████████████${N}"
    echo -e "${Y}           TERMUX CASINO • v2.0${N}"
    echo ""
}

print_header() {
    local text="$1"
    echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
    echo -e "${R}║${P}           $text           ${R}║${N}"
    echo -e "${R}╚════════════════════════════════════════════════╝${N}"
}

show_profile() {
    clear
    echo -e "${C}╔════════════════════════════════════════════════╗${N}"
    echo -e "${C}║${P}                    ПРОФИЛЬ                     ${C}║${N}"
    echo -e "${C}╠════════════════════════════════════════════════╣${N}"
    
    echo -e "${C}║${W} 👤 Игрок: ${G}${player[name]}${N}"
    
    local rank="Новичок"
    if [[ ${player[level]} -ge 10 ]]; then
        rank="${R}🌟 ВИП${N}"
        player[vip]=1
    elif [[ ${player[level]} -ge 5 ]]; then
        rank="${M}💎 ПРО${N}"
    fi
    
    echo -e "${C}║${W} 🏆 Ранг: $rank${N}"
    
    local progress_bar=""
    local progress=$((player[exp] * 20 / 100))
    for ((i=0; i<20; i++)); do
        if [[ $i -lt $progress ]]; then
            progress_bar+="${G}█${N}"
        else
            progress_bar+="${W}░${N}"
        fi
    done
    
    echo -e "${C}║${W} 📊 Уровень: ${G}${player[level]}${N}"
    echo -e "${C}║${W}   [${progress_bar}] ${player[exp]}/100${N}"
    
    echo -e "${C}║${W} 💰 Баланс: ${G}${player[balance]}${Y}₿${N}"
    echo -e "${C}║${W} 🎯 Побед/Поражений: ${G}${player[wins]}${W}/${R}${player[losses]}${N}"
    echo -e "${C}║${W} 📈 Общий оборот: ${G}${player[total_bet]}${Y}₿${N}"
    
    echo -e "${C}╠════════════════════════════════════════════════╣${N}"
    echo -e "${C}║${Y}          🛠️  Разработка:                   ${C}║${N}"
    echo -e "${C}║${W}     • ${C}Создатель: @HugoID203            ${C}║${N}"
    echo -e "${C}║${W}     • ${C}Канал: @Hugo_Adapter             ${C}║${N}"
    echo -e "${C}║${W}     • ${C}Версия: v2.0                     ${C}║${N}"
    echo -e "${C}║${Y}          🎮 Достижения:                    ${C}║${N}"
    
    if [[ ${player[wins]} -ge 50 ]]; then
        echo -e "${C}║${W}     • ${G}🎖️  Мастер азарта (50+ побед)${N}"
    fi
    if [[ ${player[balance]} -ge 10000 ]]; then
        echo -e "${C}║${W}     • ${G}💰 Богач (10к+ баланс)${N}"
    fi
    if [[ ${player[vip]} -eq 1 ]]; then
        echo -e "${C}║${W}     • ${R}🌟 VIP статус${N}"
    fi
    if [[ ${player[total_bet]} -ge 50000 ]]; then
        echo -e "${C}║${W}     • ${P}💼 Крупный игрок${N}"
    fi
    
    echo -e "${C}╠════════════════════════════════════════════════╣${N}"
    echo -e "${C}║${W} [1] ${Y}✏️  Сменить имя                     ${C}║${N}"
    echo -e "${C}║${W} [2] ${Y}🔙 Назад                           ${C}║${N}"
    echo -e "${C}╚════════════════════════════════════════════════╝${N}"
    
    echo -ne "${Y}Выбор: ${N}"
    read profile_choice
    
    case $profile_choice in
        1)
            echo -ne "${Y}Новое имя: ${N}"
            read new_name
            if [[ -n "$new_name" ]]; then
                player[name]="$new_name"
                echo -e "${G}✅ Имя изменено на: ${player[name]}${N}"
                save_game
                sleep 1
            fi
            show_profile
            ;;
        2)
            return
            ;;
        *)
            echo -e "${R}❌ Неверный выбор!${N}"
            sleep 1
            show_profile
            ;;
    esac
}

slots_game() {
    local bet=$1
    player[total_bet]=$((player[total_bet] + bet))
    
    echo -e "\n${Y}╔════════════════════════════════════════════════╗${N}"
    echo -e "${Y}║${W}           🎰 ВРАЩЕНИЕ СЛОТОВ...           ${Y}║${N}"
    echo -e "${Y}╚════════════════════════════════════════════════╝${N}"
    
    local symbols=("🍒" "🍋" "🔔" "⭐" "💎" "7️⃣" "👑" "🎯" "🔥" "🌟")
    
    echo -e "\n${R}🌀 ${P}🌀 ${G}🌀 ${N}"
    sleep 0.3
    echo -e "${P}🌀 ${G}🌀 ${R}🌀 ${N}"
    sleep 0.3
    echo -e "${G}🌀 ${R}🌀 ${P}🌀 ${N}"
    sleep 0.3
    
    local s1=${symbols[$RANDOM % ${#symbols[@]}]}
    local s2=${symbols[$RANDOM % ${#symbols[@]}]}
    local s3=${symbols[$RANDOM % ${#symbols[@]}]}
    
    echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
    echo -e "${R}║${W}        ${P}[ ${Y}$s1${P} ] [ ${Y}$s2${P} ] [ ${Y}$s3${P} ]        ${R}║${N}"
    echo -e "${R}╚════════════════════════════════════════════════╝${N}"
    
    local win=0
    local multiplier=1
    
    if [[ "$s1" == "7️⃣" && "$s2" == "7️⃣" && "$s3" == "7️⃣" ]]; then
        multiplier=100
        echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
        echo -e "${R}║${P}        🔥 МЕГА ДЖЕКПОТ 777! 🔥        ${R}║${N}"
        echo -e "${R}╚════════════════════════════════════════════════╝${N}"
    elif [[ "$s1" == "💎" && "$s2" == "💎" && "$s3" == "💎" ]]; then
        multiplier=50
        echo -e "\n${C}╔════════════════════════════════════════════════╗${N}"
        echo -e "${C}║${P}        💎 АЛМАЗНАЯ ТРОЙКА! 💎         ${C}║${N}"
        echo -e "${C}╚════════════════════════════════════════════════╝${N}"
    elif [[ "$s1" == "👑" && "$s2" == "👑" && "$s3" == "👑" ]]; then
        multiplier=30
        echo -e "\n${Y}╔════════════════════════════════════════════════╗${N}"
        echo -e "${Y}║${P}        👑 КОРОЛЕВСКАЯ УДАЧА! 👑         ${Y}║${N}"
        echo -e "${Y}╚════════════════════════════════════════════════╝${N}"
    elif [[ "$s1" == "$s2" && "$s2" == "$s3" ]]; then
        multiplier=10
        echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
        echo -e "${G}║${P}          🎯 ТРИ В РЯД! 🎯            ${G}║${N}"
        echo -e "${G}╚════════════════════════════════════════════════╝${N}"
    elif [[ "$s1" == "$s2" || "$s2" == "$s3" || "$s1" == "$s3" ]]; then
        multiplier=2
        echo -e "\n${Y}╔════════════════════════════════════════════════╗${N}"
        echo -e "${Y}║${P}          ✨ ПАРА УДАЧИ! ✨             ${Y}║${N}"
        echo -e "${Y}╚════════════════════════════════════════════════╝${N}"
    else
        echo -e "\n${W}╔════════════════════════════════════════════════╗${N}"
        echo -e "${W}║${P}        ☁️  Попробуй еще раз...           ${W}║${N}"
        echo -e "${W}╚════════════════════════════════════════════════╝${N}"
    fi
    
    win=$((bet * multiplier))
    
    if [[ $multiplier -gt 1 ]]; then
        player[balance]=$((player[balance] + win))
        player[wins]=$((player[wins] + 1))
        player[exp]=$((player[exp] + 5))
        echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
        echo -e "${G}║${P}        🏆 Выигрыш: ${win}₿              ${G}║${N}"
        echo -e "${G}╚════════════════════════════════════════════════╝${N}"
    else
        player[balance]=$((player[balance] - bet))
        player[losses]=$((player[losses] + 1))
        player[exp]=$((player[exp] + 1))
        echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
        echo -e "${R}║${P}        💸 Проигрыш: ${bet}₿               ${R}║${N}"
        echo -e "${R}╚════════════════════════════════════════════════╝${N}"
    fi
    
    level_up_check
}

dice_game() {
    local bet=$1
    player[total_bet]=$((player[total_bet] + bet))
    
    echo -e "\n${Y}╔════════════════════════════════════════════════╗${N}"
    echo -e "${Y}║${W}            🎲 БРОСОК КУБИКОВ...             ${Y}║${N}"
    echo -e "${Y}╚════════════════════════════════════════════════╝${N}"
    
    sleep 0.5
    
    local player_dice=$((RANDOM % 6 + 1))
    local casino_dice=$((RANDOM % 6 + 1))
    
    echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
    echo -e "${G}║${W}         🎲 Твой кубик: ${Y}$player_dice${W}              ${G}║${N}"
    echo -e "${G}║${W}         🎲 Кубик казино: ${Y}$casino_dice${W}           ${G}║${N}"
    echo -e "${G}╚════════════════════════════════════════════════╝${N}"
    
    if [[ $player_dice -gt $casino_dice ]]; then
        player[balance]=$((player[balance] + bet))
        player[wins]=$((player[wins] + 1))
        player[exp]=$((player[exp] + 10))
        echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
        echo -e "${G}║${P}        🎯 Ты выиграл ${bet}₿                ${G}║${N}"
        echo -e "${G}╚════════════════════════════════════════════════╝${N}"
    elif [[ $player_dice -lt $casino_dice ]]; then
        player[balance]=$((player[balance] - bet))
        player[losses]=$((player[losses] + 1))
        player[exp]=$((player[exp] + 2))
        echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
        echo -e "${R}║${P}        💥 Ты проиграл ${bet}₿               ${R}║${N}"
        echo -e "${R}╚════════════════════════════════════════════════╝${N}"
    else
        echo -e "\n${Y}╔════════════════════════════════════════════════╗${N}"
        echo -e "${Y}║${P}          🤝 Ничья! Ставка возвращена         ${Y}║${N}"
        echo -e "${Y}╚════════════════════════════════════════════════╝${N}"
        player[exp]=$((player[exp] + 5))
    fi
    
    level_up_check
}

coin_flip() {
    local bet=$1
    local choice=$2
    player[total_bet]=$((player[total_bet] + bet))
    
    echo -e "\n${Y}╔════════════════════════════════════════════════╗${N}"
    echo -e "${Y}║${W}          🪙 ПОДБРАСЫВАЕМ МОНЕТУ...           ${Y}║${N}"
    echo -e "${Y}╚════════════════════════════════════════════════╝${N}"
    
    sleep 0.7
    
    local coin=$((RANDOM % 2))
    local result=""
    
    if [[ $coin -eq 0 ]]; then
        result="орел"
        echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
        echo -e "${G}║${P}          🦅 Выпал ОРЕЛ!                ${G}║${N}"
        echo -e "${G}╚════════════════════════════════════════════════╝${N}"
    else
        result="решка"
        echo -e "\n${Y}╔════════════════════════════════════════════════╗${N}"
        echo -e "${Y}║${P}          🐍 Выпала РЕШКА!               ${Y}║${N}"
        echo -e "${Y}╚════════════════════════════════════════════════╝${N}"
    fi
    
    if [[ "$choice" == "$result" ]]; then
        player[balance]=$((player[balance] + bet))
        player[wins]=$((player[wins] + 1))
        player[exp]=$((player[exp] + 8))
        echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
        echo -e "${G}║${P}         🎊 Ты угадал! +${bet}₿              ${G}║${N}"
        echo -e "${G}╚════════════════════════════════════════════════╝${N}"
    else
        player[balance]=$((player[balance] - bet))
        player[losses]=$((player[losses] + 1))
        player[exp]=$((player[exp] + 2))
        echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
        echo -e "${R}║${P}        😔 Не повезло... -${bet}₿            ${R}║${N}"
        echo -e "${R}╚════════════════════════════════════════════════╝${N}"
    fi
    
    level_up_check
}

roulette_game() {
    local bet=$1
    local choice=$2
    player[total_bet]=$((player[total_bet] + bet))
    
    echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
    echo -e "${R}║${W}            🎡 ВРАЩАЕМ РУЛЕТКУ...             ${R}║${N}"
    echo -e "${R}╚════════════════════════════════════════════════╝${N}"
    
    echo -e "${R}🔴 ${W}⚫ ${R}🔴 ${W}⚫ ${R}🔴 ${W}⚫ ${R}🔴 ${W}⚫${N}"
    sleep 0.2
    echo -e "${W}⚫ ${R}🔴 ${W}⚫ ${R}🔴 ${W}⚫ ${R}🔴 ${W}⚫ ${R}🔴${N}"
    sleep 0.2
    echo -e "${R}🔴 ${W}⚫ ${R}🔴 ${W}⚫ ${R}🔴 ${W}⚫ ${R}🔴 ${W}⚫${N}"
    sleep 0.2
    
    local number=$((RANDOM % 37))
    local color=""
    local parity=""
    
    if [[ $number -eq 0 ]]; then
        color="${G}ЗЕЛЕНЫЙ${N}"
        echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
        echo -e "${G}║${P}       🎯 Выпало: ${number} (ЗЕЛЕНЫЙ)          ${G}║${N}"
        echo -e "${G}╚════════════════════════════════════════════════╝${N}"
    elif [[ $number -le 10 ]]; then
        if [[ $((number % 2)) -eq 1 ]]; then
            color="${R}КРАСНЫЙ${N}"
        else
            color="${W}ЧЕРНЫЙ${N}"
        fi
        echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
        echo -e "${R}║${P}       🎯 Выпало: ${number} (${color})${P}          ${R}║${N}"
        echo -e "${R}╚════════════════════════════════════════════════╝${N}"
    elif [[ $number -le 18 ]]; then
        if [[ $((number % 2)) -eq 0 ]]; then
            color="${R}КРАСНЫЙ${N}"
        else
            color="${W}ЧЕРНЫЙ${N}"
        fi
        echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
        echo -e "${R}║${P}       🎯 Выпало: ${number} (${color})${P}          ${R}║${N}"
        echo -e "${R}╚════════════════════════════════════════════════╝${N}"
    else
        if [[ $((number % 2)) -eq 1 ]]; then
            color="${R}КРАСНЫЙ${N}"
        else
            color="${W}ЧЕРНЫЙ${N}"
        fi
        echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
        echo -e "${R}║${P}       🎯 Выпало: ${number} (${color})${P}          ${R}║${N}"
        echo -e "${R}╚════════════════════════════════════════════════╝${N}"
    fi
    
    if [[ $((number % 2)) -eq 0 ]]; then
        parity="четное"
    else
        parity="нечетное"
    fi
    
    local win=0
    local multiplier=1
    
    case $choice in
        "красный"|"черный")
            if [[ "$choice" == "красный" && "$color" == *"КРАСНЫЙ"* ]] || [[ "$choice" == "черный" && "$color" == *"ЧЕРНЫЙ"* ]]; then
                multiplier=2
                echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
                echo -e "${G}║${P}            🎉 Цвет угадан!                ${G}║${N}"
                echo -e "${G}╚════════════════════════════════════════════════╝${N}"
            fi
            ;;
        "четное"|"нечетное")
            if [[ "$choice" == "$parity" ]]; then
                multiplier=2
                echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
                echo -e "${G}║${P}         🎉 Четность угадана!             ${G}║${N}"
                echo -e "${G}╚════════════════════════════════════════════════╝${N}"
            fi
            ;;
        "зеро")
            if [[ $number -eq 0 ]]; then
                multiplier=36
                echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
                echo -e "${R}║${P}       🎉 ЗЕРО! МЕГА ВЫИГРЫШ!              ${R}║${N}"
                echo -e "${R}╚════════════════════════════════════════════════╝${N}"
            fi
            ;;
        "1-12"|"13-24"|"25-36")
            if [[ $number -ge 1 && $number -le 12 && "$choice" == "1-12" ]] ||
               [[ $number -ge 13 && $number -le 24 && "$choice" == "13-24" ]] ||
               [[ $number -ge 25 && $number -le 36 && "$choice" == "25-36" ]]; then
                multiplier=3
                echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
                echo -e "${G}║${P}          🎉 Диапазон угадан!              ${G}║${N}"
                echo -e "${G}╚════════════════════════════════════════════════╝${N}"
            fi
            ;;
        [0-9]|[0-9][0-9])
            if [[ $number -eq $choice ]]; then
                multiplier=36
                echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
                echo -e "${R}║${P}       🎉 ТОЧНОЕ ЧИСЛО! ДЖЕКПОТ!            ${R}║${N}"
                echo -e "${R}╚════════════════════════════════════════════════╝${N}"
            fi
            ;;
    esac
    
    win=$((bet * multiplier))
    
    if [[ $multiplier -gt 1 ]]; then
        player[balance]=$((player[balance] + win))
        player[wins]=$((player[wins] + 1))
        player[exp]=$((player[exp] + 15))
        echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
        echo -e "${G}║${P}          💰 Выигрыш: ${win}₿                 ${G}║${N}"
        echo -e "${G}╚════════════════════════════════════════════════╝${N}"
    else
        player[balance]=$((player[balance] - bet))
        player[losses]=$((player[losses] + 1))
        player[exp]=$((player[exp] + 3))
        echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
        echo -e "${R}║${P}          💸 Проигрыш: ${bet}₿                  ${R}║${N}"
        echo -e "${R}╚════════════════════════════════════════════════╝${N}"
    fi
    
    level_up_check
}

blackjack() {
    local bet=$1
    player[total_bet]=$((player[total_bet] + bet))
    
    local player_cards=()
    local dealer_cards=()
    
    deal_card() {
        local cards=("A" "2" "3" "4" "5" "6" "7" "8" "9" "10" "J" "Q" "K")
        echo "${cards[$RANDOM % ${#cards[@]}]}"
    }
    
    card_value() {
        case $1 in
            "A") echo 11 ;;
            "K"|"Q"|"J") echo 10 ;;
            *) echo $1 ;;
        esac
    }
    
    player_cards+=($(deal_card))
    player_cards+=($(deal_card))
    dealer_cards+=($(deal_card))
    
    echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
    echo -e "${G}║${P}          ♠️ ♣️  БЛЭКДЖЭК  ♥️ ♦️           ${G}║${N}"
    echo -e "${G}╚════════════════════════════════════════════════╝${N}"
    
    echo -e "\n${W}╔════════════════════════════════════════════════╗${N}"
    echo -e "${W}║${P}      Твои карты: ${Y}${player_cards[0]} ${player_cards[1]}${P}          ${W}║${N}"
    echo -e "${W}║${P}      Карта дилера: ${Y}${dealer_cards[0]} ?${P}              ${W}║${N}"
    echo -e "${W}╚════════════════════════════════════════════════╝${N}"
    
    while true; do
        echo -ne "${Y}[1] Взять  [2] Хватит: ${N}"
        read action
        
        if [[ $action == "1" ]]; then
            player_cards+=($(deal_card))
            echo -e "\n${B}╔════════════════════════════════════════════════╗${N}"
            echo -e "${B}║${P}      Новая карта: ${Y}${player_cards[-1]}${P}                 ${B}║${N}"
            echo -e "${B}╚════════════════════════════════════════════════╝${N}"
            
            local player_sum=0
            for card in "${player_cards[@]}"; do
                player_sum=$((player_sum + $(card_value $card)))
            done
            
            if [[ $player_sum -gt 21 ]]; then
                echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
                echo -e "${R}║${P}      💥 Перебор! ${player_sum} очков               ${R}║${N}"
                echo -e "${R}╚════════════════════════════════════════════════╝${N}"
                player[balance]=$((player[balance] - bet))
                player[losses]=$((player[losses] + 1))
                player[exp]=$((player[exp] + 3))
                return
            fi
        else
            break
        fi
    done
    
    dealer_cards+=($(deal_card))
    local dealer_sum=0
    for card in "${dealer_cards[@]}"; do
        dealer_sum=$((dealer_sum + $(card_value $card)))
    done
    
    local player_sum=0
    for card in "${player_cards[@]}"; do
        player_sum=$((player_sum + $(card_value $card)))
    done
    
    echo -e "\n${W}╔════════════════════════════════════════════════╗${N}"
    echo -e "${W}║${P}      Карты дилера: ${Y}${dealer_cards[0]} ${dealer_cards[1]} = ${dealer_sum}${P}  ${W}║${N}"
    echo -e "${W}║${P}      Твои карты: ${Y}${player_cards[*]} = ${player_sum}${P}    ${W}║${N}"
    echo -e "${W}╚════════════════════════════════════════════════╝${N}"
    
    if [[ $player_sum -gt $dealer_sum ]] || [[ $dealer_sum -gt 21 ]]; then
        player[balance]=$((player[balance] + bet))
        player[wins]=$((player[wins] + 1))
        player[exp]=$((player[exp] + 15))
        echo -e "\n${G}╔════════════════════════════════════════════════╗${N}"
        echo -e "${G}║${P}         🎴 Ты победил! +${bet}₿                ${G}║${N}"
        echo -e "${G}╚════════════════════════════════════════════════╝${N}"
    elif [[ $player_sum -eq $dealer_sum ]]; then
        echo -e "\n${Y}╔════════════════════════════════════════════════╗${N}"
        echo -e "${Y}║${P}                🤝 Ничья!                  ${Y}║${N}"
        echo -e "${Y}╚════════════════════════════════════════════════╝${N}"
        player[exp]=$((player[exp] + 5))
    else
        player[balance]=$((player[balance] - bet))
        player[losses]=$((player[losses] + 1))
        player[exp]=$((player[exp] + 3))
        echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
        echo -e "${R}║${P}        🎩 Дилер выиграл! -${bet}₿              ${R}║${N}"
        echo -e "${R}╚════════════════════════════════════════════════╝${N}"
    fi
    
    level_up_check
}

level_up_check() {
    if [[ ${player[exp]} -ge 100 ]]; then
        player[level]=$((player[level] + 1))
        player[exp]=0
        local bonus=$((player[level] * 100))
        player[balance]=$((player[balance] + bonus))
        
        echo -e "\n${C}╔════════════════════════════════════════════════╗${N}"
        echo -e "${C}║${P}      🎉 Уровень повышен! Ты теперь ${player[level]} уровня!   ${C}║${N}"
        echo -e "${C}║${P}            🎁 Бонус: +${bonus}₿                  ${C}║${N}"
        echo -e "${C}╚════════════════════════════════════════════════╝${N}"
        
        sleep 2
    fi
}

save_game() {
    echo "${player[name]}:${player[balance]}:${player[level]}:${player[exp]}:${player[wins]}:${player[losses]}:${player[total_bet]}:${player[vip]}" > /data/data/com.termux/files/home/.casino_save
    echo -e "${G}💾 Игра сохранена!${N}"
    sleep 1
}

load_game() {
    if [[ -f /data/data/com.termux/files/home/.casino_save ]]; then
        IFS=':' read -r name balance level exp wins losses total_bet vip < /data/data/com.termux/files/home/.casino_save
        player[name]="$name"
        player[balance]=$balance
        player[level]=$level
        player[exp]=$exp
        player[wins]=$wins
        player[losses]=$losses
        player[total_bet]=$total_bet
        player[vip]=$vip
        return 0
    fi
    return 1
}

show_casino_logo

if load_game; then
    echo -e "${G}💾 Сохранение загружено!${N}"
    sleep 1
else
    echo -ne "${C}Введи свое имя: ${N}"
    read -r player_name
    player[name]="$player_name"
    save_game
fi

while true; do
    show_casino_logo
    
    echo -e "${P}═══════════════════ ИНФО ═══════════════════${N}"
    echo -e "${W}👤 ${G}${player[name]}${N} ${W}│ 💰 ${G}${player[balance]}${Y}₿${N} ${W}│ 🏆 ${G}${player[level]}${N}${W} ур.${N}"
    echo -e "${P}═══════════════════ ИГРЫ ═══════════════════${N}"
    echo -e "${W}[1] ${Y}🎰 Слоты${N}"
    echo -e "${W}[2] ${Y}🎲 Кости${N}"
    echo -e "${W}[3] ${Y}🪙 Орел/Решка${N}"
    echo -e "${W}[4] ${Y}🎡 Рулетка${N}"
    echo -e "${W}[5] ${Y}♠️  Блэкджек${N}"
    echo -e "${W}[6] ${Y}👤 Профиль${N}"
    echo -e "${W}[7] ${Y}💾 Сохранить${N}"
    echo -e "${W}[8] ${Y}🚪 Выход${N}"
    echo -e "${P}════════════════════════════════════════════${N}"
    echo -e "${W}      🛠️ Создатель: ${R}@HugoID203${N}"
    echo -e "${W}      📢 Канал: ${R}@Hugo_Adapter${N}"
    echo -e "${P}════════════════════════════════════════════${N}"
    
    if [[ ${player[balance]} -le 0 ]]; then
        echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
        echo -e "${R}║${P}   💀 Ты банкрот! Получаешь 1000₿ на новый старт!  ${R}║${N}"
        echo -e "${R}╚════════════════════════════════════════════════╝${N}"
        player[balance]=1000
        save_game
        sleep 2
        continue
    fi
    
    echo -ne "${C}Выбор (1-8): ${N}"
    read choice
    
    case $choice in
        1|2|3|4|5)
            echo -ne "${Y}Ставка (мин 10, макс ${player[balance]}): ${N}"
            read bet
            
            if ! [[ "$bet" =~ ^[0-9]+$ ]]; then
                echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
                echo -e "${R}║${P}              ❌ Только числа!                 ${R}║${N}"
                echo -e "${R}╚════════════════════════════════════════════════╝${N}"
                sleep 1
                continue
            fi
            
            if [[ $bet -lt 10 ]] || [[ $bet -gt ${player[balance]} ]]; then
                echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
                echo -e "${R}║${P}            ❌ Неверная ставка!                ${R}║${N}"
                echo -e "${R}╚════════════════════════════════════════════════╝${N}"
                sleep 1
                continue
            fi
            
            case $choice in
                1) slots_game $bet ;;
                2) dice_game $bet ;;
                3)
                    echo -ne "${Y}Орел или Решка? ${N}"
                    read coin_choice
                    if [[ "$coin_choice" != "орел" && "$coin_choice" != "решка" ]]; then
                        echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
                        echo -e "${R}║${P}       ❌ Только 'орел' или 'решка'!           ${R}║${N}"
                        echo -e "${R}╚════════════════════════════════════════════════╝${N}"
                        sleep 1
                        continue
                    fi
                    coin_flip $bet "$coin_choice"
                    ;;
                4)
                    echo -e "\n${P}══════════════ СТАВКИ НА РУЛЕТКУ ══════════════${N}"
                    echo -e "${W}[1] ${Y}🔴 Красное${N}"
                    echo -e "${W}[2] ${Y}⚫ Черное${N}"
                    echo -e "${W}[3] ${Y}🔢 Четное${N}"
                    echo -e "${W}[4] ${Y}🔣 Нечетное${N}"
                    echo -e "${W}[5] ${Y}💚 Зеро (0)${N}"
                    echo -e "${W}[6] ${Y}📊 1-12${N}"
                    echo -e "${W}[7] ${Y}📊 13-24${N}"
                    echo -e "${W}[8] ${Y}📊 25-36${N}"
                    echo -e "${W}[9] ${Y}🎯 Конкретное число${N}"
                    echo -e "${P}══════════════════════════════════════════════${N}"
                    echo -ne "${Y}Выберите тип ставки: ${N}"
                    read roulette_choice
                    
                    case $roulette_choice in
                        1) roulette_game $bet "красный" ;;
                        2) roulette_game $bet "черный" ;;
                        3) roulette_game $bet "четное" ;;
                        4) roulette_game $bet "нечетное" ;;
                        5) roulette_game $bet "зеро" ;;
                        6) roulette_game $bet "1-12" ;;
                        7) roulette_game $bet "13-24" ;;
                        8) roulette_game $bet "25-36" ;;
                        9)
                            echo -ne "${Y}Введите число (0-36): ${N}"
                            read number_choice
                            if [[ $number_choice -ge 0 && $number_choice -le 36 ]]; then
                                roulette_game $bet "$number_choice"
                            else
                                echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
                                echo -e "${R}║${P}     ❌ Число должно быть от 0 до 36!          ${R}║${N}"
                                echo -e "${R}╚════════════════════════════════════════════════╝${N}"
                            fi
                            ;;
                        *) 
                            echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
                            echo -e "${R}║${P}              ❌ Неверный выбор!                 ${R}║${N}"
                            echo -e "${R}╚════════════════════════════════════════════════╝${N}"
                            ;;
                    esac
                    ;;
                5) blackjack $bet ;;
            esac
            save_game
            sleep 2
            ;;
        6)
            show_profile
            ;;
        7)
            save_game
            ;;
        8)
            save_game
            clear
            echo -e "${C}╔════════════════════════════════════════════════╗${N}"
            echo -e "${C}║${P}                                                       ${C}║${N}"
            echo -e "${C}║${P}         👋 До новых встреч, ${player[name]}!             ${C}║${N}"
            echo -e "${C}║${P}                                                       ${C}║${N}"
            echo -e "${C}╠════════════════════════════════════════════════╣${N}"
            echo -e "${C}║${W}              🎮 Casino By @HugoID203               ${C}║${N}"
            echo -e "${C}║${W}            📢 Канал: @Hugo_Adapter                ${C}║${N}"
            echo -e "${C}║${P}                                                       ${C}║${N}"
            echo -e "${C}╚════════════════════════════════════════════════╝${N}"
            sleep 2
            exit 0
            ;;
        *)
            echo -e "\n${R}╔════════════════════════════════════════════════╗${N}"
            echo -e "${R}║${P}              ❌ Неверный выбор!                 ${R}║${N}"
            echo -e "${R}╚════════════════════════════════════════════════╝${N}"
            sleep 1
            ;;
    esac
done
