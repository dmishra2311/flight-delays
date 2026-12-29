select *
from read_csv_auto("{{ var('raw_path') }}/ontime_*.csv",
                   union_by_name = true,
                   filename = true)