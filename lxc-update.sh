for ct  in  $(pct list); do

    if [[awk '{print $2}' == 'running']]; then
        pct exec $(awk '{print $1}') -- apt update 
        pct exec $(awk '{print $1}') -- apt upgrade -y
    fi
    
done

for ct  in  $(pct list | awk '$2 == "running" {print $1}'); do

    echo ct
    
done


