{% macro learn_logging() %}
    {{ log("Hello World!", info=True) }}
--  {{ log("Call your dad!", info=True) }} --> This will be put to the screen
    {# log("Call your dad!", info=True) #} --> This won't be executed
{% endmacro %}
