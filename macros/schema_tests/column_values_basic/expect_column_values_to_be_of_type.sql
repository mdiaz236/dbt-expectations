{%- test expect_column_values_to_be_of_type(model, column_name=None, column_type=None, arguments=None) -%}

{# Support both traditional parameter passing and arguments key #}
{%- if arguments is not none -%}
    {%- set column_name = arguments.column_name -%}
    {%- set column_type = arguments.column_type -%}
{%- endif -%}

{{ dbt_expectations.test_expect_column_values_to_be_in_type_list(model, column_name, [column_type]) }}
{%- endtest -%}

