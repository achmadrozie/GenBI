{# Jinja context lab. Run: dbt parse | dbt compile -s ctx_probe | dbt compile -s ctx_probe --target <other> --vars '{lab_n: 3}' #}
{{ log("[probe] execute=" ~ execute ~ " | target.name=" ~ target.name ~ " | type=" ~ target.type ~ " | schema=" ~ target.schema ~ " | threads=" ~ target.threads, info=True) }}

{% set q %}
    select count(*) as n from {{ ref('stg_zomato__restaurant') }}
{% endset %}

{% set LAB_ENV %}
    LAB_ENV = 'hello'
{% endset %}
{% set res = run_query(q) %}
{{ log("[probe] run_query result type=" ~ ("None" if res is none else "Table") ~ " | execute=" ~ execute, info=True) }}

{% if execute %}
    {% set n = res.columns[0].values()[0] %}
{% else %}
    {% set n = -1 %}
{% endif %}

select
    '{{ model.unique_id }}' as model_unique_id
    , '{{ model.resource_type }}' as model_resource_type
    , '{{ this }}' as this_relation
    , '{{ this.identifier }}' as this_identifier
    , '{{ target.name }}' as target_name
    , '{{ var("lab_n", 1) }}' as lab_n
    , '{{ env_var(LAB_ENV, "not_set") }}' as lab_env
    , {{ n }} as restaurant_rows
    , {{ is_incremental() }} as is_incr
    , '{{ invocation_id[:8] }}' as inv_prefix
