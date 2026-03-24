public class FrequencyHelper {

    public static List<Date> generateDates(Date startDate, Date endDate, String frequency){

        List<Date> dates = new List<Date>();

        Date currentDate = startDate;

        while(currentDate <= endDate){

            dates.add(currentDate);

            if(frequency == 'Weekly'){
                currentDate = currentDate.addDays(7);
            }
            else if(frequency == 'Monthly'){
                currentDate = currentDate.addMonths(1);
            }
            else if(frequency == 'Yearly'){
                currentDate = currentDate.addYears(1);
            }
            else{
                break;
            }
        }

        return dates;
    }
}