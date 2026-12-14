{% set  pesan %}
    hello_world as title_pesan
{% endset %}

{% set c = 5 %}
    
select 
    cast({{c}} as int) * 5 as set_simple
    , {{ pesan }}