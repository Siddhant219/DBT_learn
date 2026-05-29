{% set apples = ["Gala", "Fuji", "Honeycrisp", "Red Delicious", "Granny Smith", "McIntosh", "Pink Lady", "Braeburn", "Cortland", "Empire"] %}

{% for apple in apples %}
    {% if apple != "McIntosh" %}
        {{ apple }} is a great apple!
    {% else %}
        I hate {{ apple }} apples!
    {% endif %}
{% endfor %}