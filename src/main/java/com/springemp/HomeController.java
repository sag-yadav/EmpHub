package com.springemp;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.view.RedirectView;

import com.springemp.Model.Attendencedata;
import com.springemp.Model.CompletedData;
import com.springemp.Model.Employee;
import com.springemp.Model.ProjectData;
import com.springemp.dao.ProjectDao;
import com.springemp.service.AttendenceService;
import com.springemp.service.CompletedService;
import com.springemp.service.EmployeeService;


@Controller
public class HomeController 
{
	//emp data
    @Autowired
    private EmployeeService employeeService;

    
    @GetMapping("/signup")
    public String signup() {
        return "Signup";  
        }

    @RequestMapping(path="/processSignup", method=RequestMethod.POST)
    public RedirectView handleForm(@ModelAttribute Employee employee,HttpServletRequest request)
	{
		System.out.println(employee);
		 employeeService.InsertData(employee);
		RedirectView redirectView=new RedirectView();
		redirectView.setUrl(request.getContextPath()+"/getAll");
		return redirectView;
	}
	    
    
	@RequestMapping("/getAll")
	public ModelAndView getAllData(Model model)
	{
		List<Employee> s=employeeService.getAllData();
		System.out.println(s);
		ModelAndView modelAndView = new ModelAndView();
		modelAndView.setViewName("welcome");
		modelAndView.addObject("s", s);
		return modelAndView;
	}

    
//admin login

    @GetMapping("login")
    public String showLoginForm() {
        return "login";  
    }

    @RequestMapping(value="/LoginAction", method=RequestMethod.POST)
    public String loginAction(@RequestParam("email") String email,
                              @RequestParam("pass") String pass, Model model)
    {
        if ("admin@gmail.com".equals(email) && "1234".equals(pass)) {
            model.addAttribute("email", email);
            return "Signup"; 
        } 
        else if ("manager@gmail.com".equals(email) && "0987".equals(pass)) {
            model.addAttribute("email", email);
            return "ProjAssign";   // manager goes here
        } 
        else {
            model.addAttribute("msg", "Invalid username or password!");
            return "error";  // back to login page with error
        }
    }
	
  //delete employee
  	@RequestMapping("/delete/{id}")
  	public RedirectView deleteData(@PathVariable("id") int id,HttpServletRequest request)
  	{
  		this.employeeService.deleteData(id);
  		RedirectView redirectView=new RedirectView();
  		redirectView.setUrl(request.getContextPath()+"/getAll");
  		return redirectView;
  	}
  	
  	//update employee
  	
  		@RequestMapping("/update/{id}")
  		public String updateData(@PathVariable("id") int id,Model model)
  		{
  			Employee employee=this.employeeService.getSingleData(id);
  			 model.addAttribute("s", employee);
  			return "update_form";
  					
  		}
  		
  		 @RequestMapping(path="/processForm", method=RequestMethod.POST)
  		  public RedirectView handleForm1(@ModelAttribute Employee employee,HttpServletRequest request)
  			{
  				System.out.println(employee);
  				 employeeService.updateData(employee);
  				RedirectView redirectView=new RedirectView();
  				redirectView.setUrl(request.getContextPath()+"/getAll");
  				return redirectView;
  			}
    
	//attendance
	 @Autowired
	    private AttendenceService attendenceService;
	
	 
    @GetMapping("/attend")
    public String attend() {
        return "Attendence";  
        }
	 @RequestMapping(path="/processattendence", method=RequestMethod.POST)
	 public RedirectView handleForm(@ModelAttribute Attendencedata data,HttpServletRequest request)
		{
			System.out.println(data);
			 attendenceService.insertData(data);
			RedirectView redirectView=new RedirectView();
			redirectView.setUrl(request.getContextPath()+"/getAttendence");
			return redirectView;
		}

@RequestMapping("/getAttendence")
public ModelAndView getAllData1(Model model)
{
	List<Attendencedata> a =attendenceService.getAllData();
	System.out.println(a);
	ModelAndView modelAndView = new ModelAndView();
	modelAndView.setViewName("attendwelcome");
	modelAndView.addObject("a", a);
	return modelAndView;
}
	 
		//delete attendance
			@RequestMapping("/deleteAttend/{id}")
			public RedirectView deleteData1(@PathVariable("id") int id,HttpServletRequest request)
			{
				this.attendenceService.deleteData1(id);
				RedirectView redirectView=new RedirectView();
				redirectView.setUrl(request.getContextPath()+"/getAttendence");
				return redirectView;
			}
			
		//update attendance
			
				@RequestMapping("/updateAttend/{id}")
				public String updateData1(@PathVariable("id") int id,Model model)
				{
					Attendencedata data=this.attendenceService.getSingleData(id);
					 model.addAttribute("a", data);
					return "update_attendence";
							
				}
				
				 @RequestMapping(path="/processattend", method=RequestMethod.POST)
				  public RedirectView handleForm1(@ModelAttribute Attendencedata data,HttpServletRequest request)
					{
						System.out.println(data);
						 attendenceService.updateData(data);
						RedirectView redirectView=new RedirectView();
						redirectView.setUrl(request.getContextPath()+"/getAttendence");
						return redirectView;
					}
		
				 
				 //project to give
				 
				 @Autowired
				 private ProjectDao projectDao;
				    @GetMapping("/projassign")
				    public String projassign() {
				        return "ProjAssign";  
				        }
				    
					 @RequestMapping(path="/projassign", method=RequestMethod.POST)
					 public RedirectView handleForm(@ModelAttribute ProjectData project,HttpServletRequest request)
						{
							System.out.println(project);
							projectDao.saveProject(project);
							RedirectView redirectView=new RedirectView();
							redirectView.setUrl(request.getContextPath()+"/getProject");
							return redirectView;
						}
@RequestMapping("/getProject")
public ModelAndView getAllProject(Model model)
{
	List<ProjectData> p =projectDao.getAllProjects();
	System.out.println(p);
	ModelAndView modelAndView = new ModelAndView();
	modelAndView.setViewName("getproject");
	modelAndView.addObject("p", p);
	return modelAndView;
}
//update project data
@RequestMapping("/projupdate/{id}")
public String updateData2(@PathVariable("id") int id,Model model)
{
	ProjectData project=this.projectDao.getProject(id);
	 model.addAttribute("p", project);
	return "Update_project";
			
}
 @RequestMapping(path="/prossesupdateproj", method=RequestMethod.POST)
  public RedirectView handleForm1(@ModelAttribute ProjectData project,HttpServletRequest request)
	{
		System.out.println(project);
		projectDao.updateProject(project);
		RedirectView redirectView=new RedirectView();
		redirectView.setUrl(request.getContextPath()+"/getProject");
		return redirectView;
	}
//delete project
	@RequestMapping("/deleteproject/{id}")
	public RedirectView deleteData2(@PathVariable("id") int id,HttpServletRequest request)
	{
		this.projectDao.deleteProject(id);
		RedirectView redirectView=new RedirectView();
		redirectView.setUrl(request.getContextPath()+"/getProject");
		return redirectView;
	}
	

	//completed project data
	
	 @Autowired
	private CompletedService completedService;
	 @GetMapping("/processcompleted")
	    public String completed() {
	        return "ProjCompleted";  
	        }

	    @RequestMapping(path="/processcompleted", method=RequestMethod.POST)
	    public RedirectView handleForm(@ModelAttribute CompletedData project1,HttpServletRequest request)
		{
			System.out.println(project1);
			 completedService.insertData(project1);
			RedirectView redirectView=new RedirectView();
			redirectView.setUrl(request.getContextPath()+"/getCompleted");
			return redirectView;
		}
		    
	    
		@RequestMapping("/getCompleted")
		public ModelAndView getAllData2(Model model)
		{
			List<CompletedData> c=completedService.getAllData();
			System.out.println(c);
			ModelAndView modelAndView = new ModelAndView();
			modelAndView.setViewName("get_complproj");
			modelAndView.addObject("c", c);
			return modelAndView;
		}
		//delete completed project
		
		@RequestMapping("/deleteCompleted/{id}")
		public RedirectView deleteData3(@PathVariable("id") int id,HttpServletRequest request)
		{
			this.completedService.deleteData(id);
			RedirectView redirectView=new RedirectView();
			redirectView.setUrl(request.getContextPath()+"/getCompleted");
			return redirectView;
		}
	 
		//update completed
		
		@RequestMapping("/updatecompleted/{id}")
		public String updateData3(@PathVariable("id") int id,Model model)
		{
			CompletedData project1=this.completedService.getSingleData(id);
			 model.addAttribute("c", project1);
			return "updatedcomp";
					
		}
		
		 @RequestMapping(path="/updatecompleted", method=RequestMethod.POST)
		  public RedirectView handleForm2(@ModelAttribute CompletedData project1,HttpServletRequest request)
			{
				System.out.println(project1);
				 completedService.updateData(project1);
				RedirectView redirectView=new RedirectView();
				redirectView.setUrl(request.getContextPath()+"/getCompleted");
				return redirectView;
			}
		
}

