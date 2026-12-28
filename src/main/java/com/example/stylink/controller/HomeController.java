package com.example.stylink.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

// トップページ（"/"）の表示を制御するコントローラー。
// 初期環境構築の動作確認用として作成した仮実装。
@Controller
public class HomeController {

	@GetMapping("/")
	public String index(Model model) {
		model.addAttribute("siteName", "stylink");
		return "index";
	}
}
