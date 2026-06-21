package com.springemp;

import java.util.ArrayList;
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
import com.springemp.Model.Employee;
import com.springemp.service.AttendenceService;
import com.springemp.service.EmployeeService;

@Controller
public class App {
	

	
	@RequestMapping("/index")
	public ModelAndView index()
	{
		ModelAndView modelAndView=new ModelAndView();
		modelAndView.addObject("name", "deepak");
		modelAndView.addObject("email", "deepak@gmail.com");
		modelAndView.addObject("phone", "0986319942");
		modelAndView.setViewName("index");
		return modelAndView;
	}

/*

@GetMapping("/signup")
public String signup()
{
return "Signup";
}
@RequestMapping(path="/processSignup", method=RequestMethod. POST)
public String handleSignup (@RequestParam("name") String name,
@RequestParam("email") String email,
@RequestParam("phone") String phone, Model model)
{
model.addAttribute("name", name);
model.addAttribute("email", email);
model.addAttribute("phone", phone);
return"index";
}*/

}