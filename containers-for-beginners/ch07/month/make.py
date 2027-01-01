"""Write a web page with the days of this month."""
import calendar
from pathlib import Path

month = calendar.HTMLCalendar().formatmonth(2027, 1)
Path("index.html").write_text(f"<h1>My month</h1>{month}")
print("index.html is ready")
