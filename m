Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509762;
	b=FeiwsYlN0WT0gCsSIYRkTOhKlEULLeJ/erRZ7bp9/MmyXyp51VIwKIWH0Vm1s3BcxuzN
	 EaANdMxPywn0dyUzuO9bbB3vvWk2td5xJ5cXxlMKZsetSVpWjTtw8nex2+SXxh2xc36yR
	 eOQH4RLzQWhKIslP9b1g2L3M1jC1BZAw5VpOYkj8ZskLpe7+c7JuP/6zHDw21bkCMArCQ
	 9DFKwqlLg0RUD4FT9FWUOPZA5YVoh2/w+dU18AcroKGMBuhLHz9Ay16eK8afswGPpCDkY
	 WKdo87J0yS2o4IkTsBZDX8xhgx7+xAiVxOO6rq0qnhTtoiTrRAESyUyjaOYbkbvjlwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EttMi2Fth7JC5im3zeM4aIIPCIP0NrGTfJs9O6bYHww=;
	b=5tzidAVFXpaWIt9165DM1gHeG9bpcl3+O036QD64YCvKInQY1ctfFqYXP5W22Wtdek5X
	 U79dRhR7nluJZYMoSt6xXbzBTsp0keKPzXByZhgENJXMT/pLl+CTeeqdZKPQUTBtAJf2N
	 wb5rCP75ddRBJlFXzB1Px7DVzZ9wzKeLFPshU96AZZDDSK+wFA4N+6eiDoj1q1h2zvgYk
	 ZjhQZxrstTBrCk6mlGtj7Cu850SXcAUqlGDnyNvpPRVTwwcPnYqfpfIjIM1IkiFVx06Yu
	 QXC6EbyfUMeOHNWdhhLHxyad0+Aaaq+0abqj+17zRvO3SDvZl9b/mSNUV4pqrLo4esg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJogud4q;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26610606A31D
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 12:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26610606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJogud4q
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4779805e9.2
        for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 04:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509760; x=1798114560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EttMi2Fth7JC5im3zeM4aIIPCIP0NrGTfJs9O6bYHww=;
        b=DJogud4qdRPQAtjDmXEJS2WLEpV+0Sy1FEI2a5UT7HnQSSvtaxB59SDq1WOgzwy/rw
         hPoEvHCDmLmLom26Fs16BeZ4SBlwfeuN7b5SW23pknQwXuh1wOhciVmaTqwysvnKsBr5
         5ylNHlE7GnetwVxHNgKa9/mHN6LtEczfwUt0zUZ+M7f17Nc938gJentYDnZxlwGtFrms
         taPBpxVkKy/jTz3tEKaZr4RiO5Bm3b/9oXDWLz+0omg9zKE2cXqMaA/DTmkeloqnXUWE
         4/wCeuAgcceCJobZdGph/xLYTmxVTrTMw4j/HfqtDdE+DRnhFUBagY/vSPyf3nnhccDS
         1viQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509760; x=1798114560;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EttMi2Fth7JC5im3zeM4aIIPCIP0NrGTfJs9O6bYHww=;
        b=THu0U60suwxkLjFy5q2OV7obU2/knrMoPirbp7QeZd12ztRxoUC8bFpXfnSjiRMg+F
         ZgS5uqk9NkI97Vk5w1nR7UjOMGM4+yjbaIAz5rzsdgm28zha2z0mf/Usfii7CK7uUXKo
         fg2F6UOvkPovm2wdTK8Ky0NRBXuto09/FYZYzu3uu3u672I0hdGWaLgb3SUzMILtF8H/
         xuhGAgXc22gjEK999JtwiNs1EJnZGPfEnMcUlqmi4LepROUfs1ZwmEC6BqDpw3q77M0t
         HKK+U5GBqy671fLFJ/x15gt9LjdAeh9/KyML/w/ofkWxnwcKoTnqfNo+coL2z5bGJmm3
         N40Q==
X-Forwarded-Encrypted: i=1; AL+hErESPMghtqAY8kqGUOVdm95skSbUNeKFJ/vbsyMAcYKUw13dtWRRnaIb5tGAtoxoqi8390C/pZNaNS2GWJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD+CbgfZcEe/jcJTDA6oDZb85CWuplGCWpXrn5tXCELlsOHfUx
	oC0iILSbhuzw6gaNcGIDIIfVR5bfm4qzSOzldKqFl3KHBZkCj4b8ttbf
X-Gm-Gg: AZFdTZeyh0EbkqgH6dSNhy1ZGJ9DJP44k0KCVNlFQF8lgH6F7Yb2E8psGM38k89vQvQ
	scNcESxNcTKu+1JD+AJ4DNEtn5GluxL1v/J7p30jDcmIqadiavy1AoYR7utMk/9+v2f5EijMZs4
	03EvhGh3vkBEUF/jxAajaVy3JBSLRVRpdhtBzLRLNQ4N8ndSd6EGS8xRVPIGKEnMVXGTAdLbK17
	z9lCVds1NrhOdPLOq2DrQJbgM+z2ZIBuV8eFTRzFaeNirSY80x3wVI8aTYev1n1fzRtFWMzdfrv
	EzQHSudVyiGIrLDcQf/YbMz2c13dmIImNi7kkN4UJmhwpnNKqWFg8c3Ua/cIaMrd5gH3j1pAgbc
	w+wiuUSpwOQRWdjr10kpzkjLbAQMJqx4FVtIW03SuX5pgaV3O3CUfjRIy7T7bIBnvpXdJ9XCe4n
	WcR70Jqm1Aw2gSo//T/Awhohote4DxW3ySorj5pcxJvTVBnvgD8ppFPJLvIex3QyrUxKJFIxZ1F
	dz1X/QYJXXeH9IkCLN7NX5NTqrZqDoVddAViLTkhP8dyYcJSzgt9lbnV62m4ZEu1lZqqFVnhzq2
	A3RlgpOFakDi/bW2FSiAhD2jpE8EQ8WhUWDPOjOmHtcJ/RSWZTdV8g==
X-Received: by 2002:a05:600c:3e8c:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bd9df4b883mr29322595e9.1.1797509760348;
        Thu, 17 Dec 2026 04:16:00 -0800 (PST)
Received: from talel-fedora ([197.14.137.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93498e43sm101634545e9.4.2026.12.17.04.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:15:59 -0800 (PST)
From: Talel Zighni <talelzigni24@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: julianbraha@gmail.com,
	linux-kbuild@vger.kernel.org,
	Talel Zighni <talelzigni24@gmail.com>
Subject: [PATCH v2] kconfig: menuconfig: add search history
Date: Thu, 17 Dec 2026 13:15:27 +0100
Message-ID: <20261217121527.17096-1-talelzigni24@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the ability to navigate query (/) history in menuconfig.
Keep a small static history of 32 entries, allowing the use of Up
and Down arrow keys in the search prompt to cycle through previous
searches while preserving any partially typed input. TAB continues
to navigate to the Ok and Help buttons.
Empty and duplicate searched are not added

Signed-off-by: Talel Zighni <talelzigni24@gmail.com>
---
 scripts/kconfig/lxdialog/dialog.h   |  9 ++++
 scripts/kconfig/lxdialog/inputbox.c | 82 +++++++++++++++++++++++++++--
 scripts/kconfig/mconf.c             | 26 +++++++--
 3 files changed, 111 insertions(+), 6 deletions(-)

diff --git a/scripts/kconfig/lxdialog/dialog.h b/scripts/kconfig/lxdialog/dialog.h
index f6c2ebe6d..f71a012ff 100644
--- a/scripts/kconfig/lxdialog/dialog.h
+++ b/scripts/kconfig/lxdialog/dialog.h
@@ -24,6 +24,7 @@
 #define TAB 9
 #define MAX_LEN 2048
 #define BUF_SIZE (10*1024)
+#define INPUT_HISTORY_MAX 32
 #define MIN(x,y) (x < y ? x : y)
 #define MAX(x,y) (x > y ? x : y)
 
@@ -143,6 +144,11 @@ struct dialog_list {
 	struct dialog_list *next;
 };
 
+struct input_history {
+	char *entries[INPUT_HISTORY_MAX];
+	int len; /* the number of used entries */
+};
+
 extern struct dialog_list *item_cur;
 extern struct dialog_list item_nil;
 extern struct dialog_list *item_head;
@@ -201,3 +207,6 @@ int dialog_checklist(const char *title, const char *prompt, int height,
 		     int width, int list_height);
 int dialog_inputbox(const char *title, const char *prompt, int height,
 		    int width, const char *init);
+int dialog_inputbox_hist(const char *title, const char *prompt, int height,
+			 int width, const char *init,
+			 const struct input_history *history);
diff --git a/scripts/kconfig/lxdialog/inputbox.c b/scripts/kconfig/lxdialog/inputbox.c
index 5e4a13172..e05b16bef 100644
--- a/scripts/kconfig/lxdialog/inputbox.c
+++ b/scripts/kconfig/lxdialog/inputbox.c
@@ -25,15 +25,54 @@ static void print_buttons(WINDOW * dialog, int height, int width, int selected)
 	wrefresh(dialog);
 }
 
+static void inputbox_set_text(WINDOW *dialog, int box_y, int box_x,
+			      int box_width, char *instr, const char *text,
+			      int *len, int *pos, int *show_x, int *input_x)
+{
+	int i;
+
+	snprintf(instr, MAX_LEN + 1, "%s", text ? text : "");
+	*len = strlen(instr);
+	*pos = *len;
+
+	if (*len >= box_width) {
+		*show_x = *len - box_width + 1;
+		*input_x = box_width - 1;
+	} else {
+		*show_x = 0;
+		*input_x = *len;
+	}
+
+	wattrset(dialog, dlg.inputbox.atr);
+	wmove(dialog, box_y, box_x);
+	for (i = 0; i < box_width; i++) {
+		if (i < *len - *show_x)
+			waddch(dialog, instr[*show_x + i]);
+		else
+			waddch(dialog, ' ');
+	}
+	wmove(dialog, box_y, box_x + *input_x);
+	wrefresh(dialog);
+}
+
+int dialog_inputbox(const char *title, const char *prompt, int height, int width,
+		    const char *init)
+{
+	return dialog_inputbox_hist(title, prompt, height, width, init, NULL);
+}
+
 /*
  * Display a dialog box for inputing a string
  */
-int dialog_inputbox(const char *title, const char *prompt, int height, int width,
-		    const char *init)
+int dialog_inputbox_hist(const char *title, const char *prompt, int height,
+			 int width, const char *init,
+			 const struct input_history *history)
 {
 	int i, x, y, box_y, box_x, box_width;
 	int input_x = 0, key = 0, button = -1;
 	int show_x, len, pos;
+	int hist_idx = history ? history->len : 0;
+	char saved_input[MAX_LEN + 1] = "";
 	char *instr = dialog_input_result;
 	WINDOW *dialog;
 
@@ -110,9 +149,46 @@ int dialog_inputbox(const char *title, const char *prompt, int height, int width
 
 		if (button == -1) {	/* Input box selected */
 			switch (key) {
-			case TAB:
 			case KEY_UP:
+				if (!history)
+					break;
+				if (!history->len)
+					continue;
+				if (hist_idx == history->len)
+					snprintf(saved_input,
+						 sizeof(saved_input), "%s",
+						 instr);
+				if (hist_idx > 0) {
+					hist_idx--;
+					inputbox_set_text(dialog, box_y, box_x,
+							  box_width, instr,
+							  history->entries[hist_idx],
+							  &len, &pos, &show_x,
+							  &input_x);
+				}
+				continue;
 			case KEY_DOWN:
+				if (!history)
+					break;
+				if (!history->len)
+					continue;
+				if (hist_idx < history->len - 1) {
+					hist_idx++;
+					inputbox_set_text(dialog, box_y, box_x,
+							  box_width, instr,
+							  history->entries[hist_idx],
+							  &len, &pos, &show_x,
+							  &input_x);
+				} else if (hist_idx == history->len - 1) {
+					hist_idx = history->len;
+					inputbox_set_text(dialog, box_y, box_x,
+							  box_width, instr,
+							  saved_input,
+							  &len, &pos, &show_x,
+							  &input_x);
+				}
+				continue;
+			case TAB:
 				break;
 			case KEY_BACKSPACE:
 			case 8:   /* ^H */
diff --git a/scripts/kconfig/mconf.c b/scripts/kconfig/mconf.c
index b8b7bba84..b2b9721e8 100644
--- a/scripts/kconfig/mconf.c
+++ b/scripts/kconfig/mconf.c
@@ -310,6 +310,7 @@ struct subtitle_part {
 	const char *text;
 };
 static LIST_HEAD(trail);
+static struct input_history hist;
 
 static struct subtitle_list *subtitles;
 static void set_subtitle(void)
@@ -381,6 +382,23 @@ static void show_help(struct menu *menu)
 	str_free(&help);
 }
 
+static void search_history_add(struct input_history *h, const char *str)
+{
+	if (!str || !*str)
+		return;
+	if (h->len > 0 && strcmp(str, h->entries[(h->len)-1]) == 0)
+		return;
+
+	if (h->len == INPUT_HISTORY_MAX) {
+		free(h->entries[0]);
+		memmove(&h->entries[0], &h->entries[1],
+			(INPUT_HISTORY_MAX - 1) * sizeof(h->entries[0]));
+		h->len--;
+	}
+
+	h->entries[h->len++] = xstrdup(str);
+}
+
 static void search_conf(void)
 {
 	struct symbol **sym_arr;
@@ -398,9 +416,9 @@ static void search_conf(void)
 
 again:
 	dialog_clear();
-	dres = dialog_inputbox("Search Configuration Parameter",
-			      str_get(&title),
-			      10, 75, "");
+	dres = dialog_inputbox_hist("Search Configuration Parameter",
+				    str_get(&title),
+				    10, 75, "", &hist);
 	switch (dres) {
 	case 0:
 		break;
@@ -412,6 +430,8 @@ static void search_conf(void)
 		return;
 	}
 
+	search_history_add(&hist, dialog_input_result);
+
 	/* strip the prefix if necessary */
 	dialog_input = dialog_input_result;
 	if (strncasecmp(dialog_input_result, CONFIG_, strlen(CONFIG_)) == 0)
-- 
2.56.1

