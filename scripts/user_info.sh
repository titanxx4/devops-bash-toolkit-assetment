#!/bin/bash
mkdir -p ../logs
validate_age() {
if [[ $1 =~ ^[0-9]+$ ]]; then
return 0
else 
return 1
fi
}

get_age_category() {
local age=$1 
if [ $age -lt 18 ]; then
echo "minor"
elif [ $age -le 65 ]; then
echo "adult"
else
echo "senior"
fi
}

while true; do
read -p "enter your name: " name
if [ -n "$name" ]; then
break
else
echo "error: name cannot be empty. please try again."
fi
done

while true; do
read -p "enter your age: " age
if validate_age "$age"; then
break
else
echo "error: age must be a numeric value. please try again."
fi
done

while true; do
read -p "enter your country: " country
if [ -n "country" ]; then
break
else
echo "error: country cannot be empty. please try again."
fi
done

category=$(get_age_category $age)
greeting="hello $name! you are $age year old from $country."
category_message="age category: $category"

echo "greeting"
echo "$category_message"

log_file="../logs/user_info.log"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] $greeting $category_message" >> "$log_file"
echo "information saved to $log_file"


