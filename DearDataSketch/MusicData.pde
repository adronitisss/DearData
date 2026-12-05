//every song entry on notepad file
class SongEntry {
  String date;
  String title;
  String artist;
  boolean isTameImpala;

  SongEntry(String date, String title, String artist) {
    this.date = date;
    this.title = title;
    this.artist = artist;
    this.isTameImpala = artist.toLowerCase().contains("tame impala");
  }
}

//represent the songs that were listened to on each day
class DayLog {
  String date;
  ArrayList<SongEntry> songs = new ArrayList<SongEntry>();

  DayLog(String date) {
    this.date = date;
  }

  int tameImpalaCount() {
    int count = 0;
    for (SongEntry s : songs) {
      if (s.isTameImpala) count++;
    }
    return count;
  }
}

//loads and organises notepad file data
class MusicData {
  ArrayList<DayLog> days = new ArrayList<DayLog>();

  MusicData(String filename) {
    loadFromFile(filename);
  }

  void loadFromFile(String filename) {
    String[] lines = loadStrings(filename);
    if (lines == null || lines.length == 0) return;

    for (int i = 0; i < lines.length; i++) {
      String line = trim(lines[i]);
      if (line.length() == 0) continue;

      //skip header row
      if (i == 0 && line.toLowerCase().startsWith("number")) continue;

      String[] cols = parseCSVLine(line);
      if (cols.length >= 3) {
        String date = trim(cols[0]);
        String song = trim(cols[1]);
        String artist = trim(cols[2]);

        DayLog day = getOrCreateDay(date);
        day.songs.add(new SongEntry(date, song, artist));
      }
    }
  }

  //creates a new chronological order daylog
  DayLog getOrCreateDay(String date) {
    for (DayLog d : days) {
      if (d.date.equals(date)) return d;
    }
    DayLog newDay = new DayLog(date);
    days.add(newDay);
    return newDay;
  }

  //parses CSV lines without breaking on commas inside double quotes
  String[] parseCSVLine(String line) {
    ArrayList<String> tokens = new ArrayList<String>();
    String current = "";
    boolean inQuotes = false;

    for (int i = 0; i < line.length(); i++) {
      char c = line.charAt(i);
      if (c == '"') {
        inQuotes = !inQuotes;
      } else if (c == ',' && !inQuotes) {
        tokens.add(current);
        current = "";
      } else {
        current += c;
      }
    }
    tokens.add(current);
    return tokens.toArray(new String[0]);
  }
}
