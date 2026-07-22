{% macro generate_audit_columns() %}

    current_timestamp() as LOAD_TS,
    current_user()      as LOADED_BY

{% endmacro %}