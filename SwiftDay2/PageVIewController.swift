//
//  PageVIewController.swift
//  SwiftDay2
//
//  Created by Alaa Ayman on 05/05/2026.
//

import UIKit

class PageVIewController: UIPageViewController {
    var  arrayContainer = [UIViewController]()
    var pageControl : UIPageControl?
    override func viewDidLoad() {
        super.viewDidLoad()
       
        self.delegate = self
        self.dataSource = self
        let v1 = self.storyboard?.instantiateViewController(withIdentifier: "firstPage");
        let v2 = self.storyboard?.instantiateViewController(withIdentifier: "secondPage");
        let v3 = self.storyboard?.instantiateViewController(withIdentifier: "thirdPage")
        arrayContainer.append(v1!)
        arrayContainer.append(v2!)
        arrayContainer.append(v3!)
        // Do any additional setup after loading the view.
        if let v1 = arrayContainer.first{
            setViewControllers([v1], direction: .forward, animated: true, completion: nil)
        }
        addPageControl()
    }
   
    func addPageControl(){
        pageControl = UIPageControl(frame: CGRect(x: 0, y: UIScreen.main.bounds.maxY-100, width: UIScreen.main.bounds.width, height: 100))
        pageControl?.currentPage = 0
        pageControl?.numberOfPages = arrayContainer.count
        pageControl?.pageIndicatorTintColor = .black
        pageControl?.currentPageIndicatorTintColor = .white
        view.addSubview(pageControl!)
        
    }
  
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
extension PageVIewController : UIPageViewControllerDelegate , UIPageViewControllerDataSource{
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        guard let currIndex = arrayContainer .index(of: viewController)
        else{
            return nil;
        }
        let prevIndex = currIndex - 1
        guard prevIndex >= 0 else{
            return nil
        }
        return arrayContainer[prevIndex]
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        guard let currIndex = arrayContainer .index(of: viewController)
        else{
            return nil;
        }
        let nextIndex = currIndex + 1
        guard nextIndex < arrayContainer.count  else{
            return nil
        }
        return arrayContainer[nextIndex]
    }
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        let pageContentViewController = pageViewController.viewControllers![0]
        self.pageControl?.currentPage = arrayContainer.firstIndex(of: pageContentViewController)!
    }
    
    
}
