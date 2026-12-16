Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382140;
	b=sxJY93Fw6HdwKGnjIkTHnwy9T+l43pcYMxh7GqioepaVc8FLTWQjxs3vd6VGpo+qrNlO
	 5+9us4wCkj44gK98BfUA5BAoGnv4sunbkOtfFwhXeTxTR4fi8607vGQdBgjI5ZqTkITeo
	 usTS1mFskfOO7r4zCaBB5ztnJVDtXHZ1uww2X08+61GXTsTzaxckq+sIHhx8TO9hMPQwt
	 7ul/WsxrkgzvWEA0tedEGUCnmtGNopNI23njOByARV6I54hqIzDg2kO0QZBEZAaqJvR43
	 ct4hYYI9yRY18SRp3BswDVefOGTxqO7NjTKg1ZLCyKSyZFO124u5DeJaTUOrtYXGYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nI9E3qxvbPSqrVDYqQeecPsPVzS3EmchYYEHAXEPHh0=;
	b=EelP9fC5Kiw3F6E52/16a5Ewj6prIIkjw9HBSYchX2L+hCMYOk1rOBSmjFexql3cgBQo
	 DveqzHSaHdmlg+dRBd0QVkXEPP6zG6D/PrF1HWS0/wycWynSBJShQvsOkJqor2boawG+V
	 2UeE7AHQ2hFkp46BYcYWEFR4+ayQH3ZlXszbdAsnIAlViIJc73RLfuMOPfTzaa8lqWgmR
	 O5jdY+K37KYjXOmnLC2O0ymteQJGX8mAeH7jlefPMIqjplx21cj+XpGXsdxLmUlelfz2m
	 OOaHAJV0A8jrZWOCKcX5yjPP16AzoP6fKf6JvEfPXJepzmRGs3IaAhLIBYgYs0XKi7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK8VyacB;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CE6606A31D
	for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 00:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK8VyacB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so10319745e9.3
        for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 16:48:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382138; x=1797986938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nI9E3qxvbPSqrVDYqQeecPsPVzS3EmchYYEHAXEPHh0=;
        b=vK8VyacBwnCXaMNHRKcP4P5ZSv+ymRjJ+uizaAZyUHdm/lcocMET0geWFsMB7oNK4l
         bGmWqOTyzoyEjE84F8sA1lFU4aStsQLmtwXNw6UvsCoPphdZ4QZjDP95gkcmh0/rDvC/
         5DqsRnmNqZ6mX35yX84yVC7kcmn6yv1qH7Ktw+XWvo59m0pFA6R9myKlSbZ8CC172CJs
         62nn69eWtgsURqaiyqvJpOZ72t8lcdnRSI1dYrm9HzJS1pPUK2HLIpbhOBm36mH5q6O0
         tqfiQhaCsBNw/zidCCF2UPC9pAn56yv6bY80PthW5zeidHaUVteXJ++QB7v4gqiR4gQ4
         t4ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382138; x=1797986938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nI9E3qxvbPSqrVDYqQeecPsPVzS3EmchYYEHAXEPHh0=;
        b=NtSVAEldxiJ9aN7PHISPGAxIFzwHHk+TnF+/ThrNZOjrtkA+C8Xiwmpk9O3Cbz1qgT
         XU/5ZrNh/p3Bnv7O9JP7V+ikkOje8EwZaAREeA+w8bZ0YdAxjhKHNLORh7htjR1YXYxL
         +gYcs9asb7Sbm9IFd7wShKc/A5OZ3Tc6hsf/5EezJb/gbf7iI8gXpWGxKgoOlD42UDYS
         FLx9OstabZN6Znuo02h/IVvc/FT5hUz2rGEdaTEtU50VqKEQxnHAxbYO4yPLZEy+H1Ym
         OeXVIjoB3BAs0XnK+IJb+6k6QcrysIoG9yCg6XJPJpzJhLlK878OywFuPYVjjQeMt/eI
         5Fuw==
X-Forwarded-Encrypted: i=1; AL+hErFesAWX/wLIqGlJuoIhKkCoV8YBH0QTznhUvZhBHQG5DHv6r/O4GUXoSl9KxU2j8ivLECaeiPLuaSK7rsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+YzGe9frpVqif4vlmlBLfw0mcJttsyi9VL/lP8/Hr3+8bXrq2
	igoDkeeYfH/SjgTANgxfDHEG0uU+x12dn279VG/nXIJfqAe3FhYbLn9g
X-Gm-Gg: AZFdTZdW47tXhILTIHwUpC9LWryVssrlkS/cWCu88lRP3ctDRu7DC0h/W2gaoviAKv6
	R/lqPHLevtJVFrnfS94euAhJZNg9uLrbFWCY+pemqCAPy2MwsiPNLCzUy2QdPMZVMarfwcEWnb3
	5/2byIST0YvAAqFXzlcAMN9dJi9Pri85gbXn8XcMVe5b3G69JEZSK3YlAW2pkpOcLwch3KFRXU8
	biKryVZwMyz7mggMO1kwPNsX6ogKYfZWe7salFYhuz+IEPI1VEhnfra79KblpfgRyBVziRn+7Gn
	uJV9U2r3g+7Um7evLAtTZcU+AM8/8Gg36v29EM8oIq0Oz0kD69EhQabmuej+O5jMNHYzr6Hdq8W
	+l6jyEtEaweFI/GMVb00gWPt4RK1lqgvrS4nv44P9EwmPVqxjf3yiMQ8RxBshUeskNQ95VTcBJy
	rnnOyVVfji6xdU+5NYJA+IZJv6WJbbMLAElIH+LITXccHqf0HD/Q4orrEEYRPgAJeXNz2sNcc2H
	RiOlGDJq9zW5sVMEec189mGMyjNK0eRbB9pNeWX0sZTLnrOCi8Aideadbd+ukzXjPEbr+mQPrs1
	dtM6uJP04CLR+V7cEzqHrn4YB66ZhuaV
X-Received: by 2002:a05:600c:4685:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bd92d0cdecmr16726705e9.11.1797382138430;
        Tue, 15 Dec 2026 16:48:58 -0800 (PST)
Received: from talel-fedora ([197.14.137.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm22415875e9.2.2026.12.15.16.48.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:48:58 -0800 (PST)
From: Talel Zighni <talelzigni24@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: julianbraha@gmail.com,
	linux-kbuild@vger.kernel.org,
	Talel Zighni <talelzigni24@gmail.com>
Subject: [PATCH] kconfig: menuconfig: add search history
Date: Wed, 16 Dec 2026 01:48:37 +0100
Message-ID: <20261216004837.148342-1-talelzigni24@gmail.com>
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

Signed-off-by: Talel Zighni <talelzigni24@gmail.com>
---
 scripts/kconfig/lxdialog/dialog.h   |  9 ++++
 scripts/kconfig/lxdialog/inputbox.c | 78 +++++++++++++++++++++++++++--
 scripts/kconfig/mconf.c             | 24 +++++++--
 3 files changed, 105 insertions(+), 6 deletions(-)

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
index 5e4a13172..b8cb84828 100644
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
 
@@ -110,9 +149,42 @@ int dialog_inputbox(const char *title, const char *prompt, int height, int width
 
 		if (button == -1) {	/* Input box selected */
 			switch (key) {
-			case TAB:
 			case KEY_UP:
+				if (!history || !history->len)
+					break;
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
+				if (!history || !history->len)
+					break;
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
index b8b7bba84..3759d202a 100644
--- a/scripts/kconfig/mconf.c
+++ b/scripts/kconfig/mconf.c
@@ -310,6 +310,7 @@ struct subtitle_part {
 	const char *text;
 };
 static LIST_HEAD(trail);
+static struct input_history hist;
 
 static struct subtitle_list *subtitles;
 static void set_subtitle(void)
@@ -381,6 +382,21 @@ static void show_help(struct menu *menu)
 	str_free(&help);
 }
 
+static void search_history_add(struct input_history *h, const char *str)
+{
+	if (!str || !*str)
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
@@ -398,9 +414,9 @@ static void search_conf(void)
 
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
@@ -412,6 +428,8 @@ static void search_conf(void)
 		return;
 	}
 
+	search_history_add(&hist, dialog_input_result);
+
 	/* strip the prefix if necessary */
 	dialog_input = dialog_input_result;
 	if (strncasecmp(dialog_input_result, CONFIG_, strlen(CONFIG_)) == 0)
-- 
2.56.1

