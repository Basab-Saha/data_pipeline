{% macro discounted_price(price, discount) %}
    {{ price }} * (1 - {{ discount }})
{% endmacro %}