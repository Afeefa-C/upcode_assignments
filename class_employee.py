#class Employee(parent class)
class Employee:
    def __init__(self,id,name,place,address,phone):
        self.id=id
        self.name=name
        self.place=place
        self.address=address
        self.phone=phone

    def _displayinfo(self):
        print("Employee ID:",self.id)
        print("Employee Name:",self.name)
        print("Employee Place:",self.place)
        print("Employee Address:",self.address)
        print("Employee Phone Number:",self.phone)

emp=Employee(100,"Athif","Qatar","Souq waqif",10001)
emp._displayinfo()
print()

#class Permanent Employee(child class of Employee)
class PermanentEmployee(Employee):
    def __init__(self, id, name, place, address, phone,joining_date,designation,salary):
        super().__init__(id, name, place, address, phone)
        
        self.joining_date=joining_date
        self.designation=designation
        self.salary=salary

    def _displaypermntinfo(self):
        self._displayinfo()
        print("Joining Date:",self.joining_date)
        print("Designation:",self.designation)
        print("Salary:",self.salary,"AED")

emp1=PermanentEmployee(101,"Aflah","UAE","Dubai",10004,"1/01/2026","Civil Engineer",10000)
emp1._displaypermntinfo() 
print()

#class Contract Employee(child class of Employee)
class ContractEmployee(Employee):
    def __init__(self, id, name, place, address, phone,start_date,contract_end_date,hourly_rate):
        super().__init__(id, name, place, address, phone)

        self.start_date=start_date
        self.contract_end_date=contract_end_date
        self.hourly_rate=hourly_rate

    def _displaycontractinfo(self):
        self._displayinfo()
        print("Contract Start Date:",self.start_date)
        print("Contract End Date:",self.contract_end_date)
        print("Hourly Rate:",self.hourly_rate,"AED")

emp2=ContractEmployee(102,"Arif","UAE","Abudabi",10005,"05/01/2026","05/07/2026",40)
emp2._displaycontractinfo()
print()