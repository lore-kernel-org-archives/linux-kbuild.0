Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078823;
	b=bxR5T1TbM31Qgoby0N8NxFbIb67/NUWkMbM4kP4gRdaQRLqlc4d/0xH3C7rsuridikHj
	 8cHj8rc6Z6uMkGdxKuwkiSADPRfXubzMj6G6iq2XsLvy++9LFqryfk9rK8E/RIl3oS3or
	 dZK256qEs741oF67xvqbW9VlTCUtBLn5KsvlJsDltrePu983TIDH2P+BAvWhPojAvAAD5
	 mpIaeDwDWLOrOFUNK5SZz1lfcTXnJi3VnP74M4tXqto7Eoi8CCHRqKHdd5Sj69LZEm8Mj
	 x2+JVkgfsL+GeD8rt8j5Xq3Dwd2KZKeDq0TLF2poY19v4bULVno6qX9pVbTTMi8ZJbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078823;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eVQj18H+VSKqr/bj5E/9uC+SJIje9ppSrealRwe6/zA=;
	b=sm3YpZu/kA31Me7VR9HrmYqmlhRcogXDU9FJt8Ov+5jgVbUzH3g3hXnjJP3dHtXC7Ls7
	 9n534U+DcUX1+8TmqL7oEbUIEK9jrVA8HJXTKOP9CZuY4QWK3IlD2EysS7gEn4C1tVh7H
	 9HdcPiT+5O9Z4A+2f0HcXCQkcyPP4qfe41X5HnzUtsyva5Om8Da1mBT0Qq+kDvY/cF+U8
	 Mmym/DgfLo7qbHk5dhI4QpVCNp6fOEmGS1QPA0aq9L36fMrK+CWFPJr3baAao7G2+DfxQ
	 CZYVaSM+l8gQKQGKh5axd6TEVbl7RnV+ptpN0JsRiw4XOlgMwZw7ceBFCYsAw2nf4yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lrfD1xe7;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEE0606A31D;
	Sat, 12 Dec 2026 12:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lrfD1xe7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797078820; bh=eVQj18H+VSKqr/bj5E/9uC+SJIje9ppSrealRwe6/zA=;
	h=From:To:Cc:Subject:Date;
	b=lrfD1xe7yNaaVCXtFfAkj5arFpPp6j2CAPkAtxuD3gXioW46hv0Zf/liDDiNRPNpv
	 E0OEU+kgyHN0UHcGs/+ZhNPu34fXFMFIjvP5eFrlR1TricaIZwXrE9eLGF13TuvrPv
	 wQAs9hXwuF+TRcVGZ63Y9XjPgL4oSmw9vlNjO43o=
Received: from localhost.localdomain ([123.116.51.103])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 863AC0D1; Sat, 12 Dec 2026 20:33:35 +0800
X-QQ-mid: xmsmtpt1797078815toa6c9x0l
Message-ID: <tencent_E5D7A7FA7AF7B05D6FC183463F771E52BB07@qq.com>
X-QQ-XMAILINFO: NX3IH4pixvQAkjcfVf+wIUQ8vcZhKAM6JdjGp9d25nr40D4DNtLnsTLSECDX+U
	 cY0lNBvJKFXT6GREmJQXl1XXu/gRmPWDnSh/Dpkp5u/8SIqnae51Bni2KB0zb4ZKPammXeT0C+Ye
	 rlA6eAKz143E+8kqXKWDe7btxbmrZDNIN0eM/+BManp2SyUCIANlqnWm2dLTozPwi6oTnilk/HLE
	 LPIGsc7VfBIhoeU6pL5C9XBe6u1AaTNrWC+5mSjJeix7fUbweCAXlL1sNY/JsY1UvMl3AWN08ynX
	 RlsRhvtJHSsXN13RDWrCGwcN/zhwD+6I7/gKdVNlXVPQ+eA7znU34RXsNhuxSJfkYPpt9VGx23kI
	 nziIVck8immzRnbVQukFKmHP98ysbAHXZP/DQtNRTq5IjztOOyZNa696JYXv6d+JkJmVLgLXmuk5
	 9Dla5V+stkXDYnm2ylbkMKnq9x6zTjhSq1C/XSevRAwsGCcB3aA3xSXSKDJxHbtwOOAUTkLNb6hI
	 /VBoJWTgV2yoieXA0r/QY1AO6Kzoi/LImfxtDBgyv2H43f59bUsJre3XJtRnaW/8U4Lb4hGHuVQc
	 +ASPVkZxXjvj1p+JER6AogwHzhlZAI3ydas6S9rhN5HTenyHEwa/lZYFriBTVfxBoMqjgGAbWHwk
	 JBsS8ZMX0jRmYFUHSQNlzoLmRGIkWHQSS5qXwC9JQojgkXQAO65nwte4Yw4fjbRG8jqG0+hqje8/
	 ORkmcw7mN7ZOHs8+cU1gIbAkm6FTEKz4dOg9m4OmdbQXeEXWKzDGIWl8VUKNZOD1y21LN1sDJwaR
	 8kH4F4cg8mx0Fi/leOqMYfLga2+9A/VSheNAytMaEFcL9u1bkWCX9yVWHiTvTqpBKm0fmStcbgYW
	 gF3kvzszWTAtbq6N+p4j5vygqSUTCn7LKqEX+Tef0ZkHzSSK69oFDU5eGRDIQ8zOr762N0PmTz2U
	 mHcoclokJitWRN7Wk1EU4++26fTjlycGSVeKNNNfjLxSQGuoDl39h//0wFkwl733kij1VGZmOHDB
	 7HOVuUadaS5lgMAneZH8opDiVjoX0awAcGxxDzXQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: liushuai <770722922@qq.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scripts: bloat-o-meter: read each input once in category mode
Date: Sat, 12 Dec 2026 20:33:34 +0800
X-OQ-MSGID: <20261212123334.37095-1-770722922@qq.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With -c, each call to print_result() runs nm on both inputs. This
repeats the same sort and parse for each of the three categories.

Map each requested symbol type to its destination dictionary before
reading nm output. Keep the dictionaries separate so normalized names
can occur in more than one category. Release them as each report is
printed. Combined reports still accumulate all selected types together.

Compared all four modes against the original on two arm64 vmlinux
builds and synthetic symbol tables. Output matched byte for byte.
The -c invocation count dropped from six to two. Across eight runs
on the small kernel builds the median fell from 103 ms to 64 ms.

OpenAI Codex assisted with identifying the issue, preparing the patch
and testing it.

Signed-off-by: liushuai <770722922@qq.com>
---
 scripts/bloat-o-meter | 37 ++++++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/scripts/bloat-o-meter b/scripts/bloat-o-meter
index 5868a8b11..bffd44780 100755
--- a/scripts/bloat-o-meter
+++ b/scripts/bloat-o-meter
@@ -25,8 +25,9 @@ args = parser.parse_args()
 
 re_NUMBER = re.compile(r'\.[0-9]+')
 
-def getsizes(file, format):
-    sym = {}
+def getsizes(file, groups):
+    sizes = {label: {} for label, types in groups}
+    by_type = {t: sizes[label] for label, types in groups for t in types}
     nm = "nm"
     if args.prefix:
         nm = "{}nm".format(args.prefix)
@@ -36,7 +37,8 @@ def getsizes(file, format):
             if line.startswith("\n") or ":" in line:
                 continue
             size, type, name = line.split()
-            if type in format:
+            sym = by_type.get(type)
+            if sym is not None:
                 # strip generated symbols
                 if name.startswith("__mod_"): continue
                 if name.startswith("__se_sys"): continue
@@ -49,11 +51,9 @@ def getsizes(file, format):
                 # statics and some other optimizations adds random .NUMBER
                 name = re_NUMBER.sub('', name)
                 sym[name] = sym.get(name, 0) + int(size, 16)
-    return sym
+    return sizes
 
-def calc(oldfile, newfile, format):
-    old = getsizes(oldfile, format)
-    new = getsizes(newfile, format)
+def calc(old, new):
     grow, shrink, add, remove, up, down = 0, 0, 0, 0, 0, 0
     delta, common = [], {}
     otot, ntot = 0, 0
@@ -83,11 +83,11 @@ def calc(oldfile, newfile, format):
         delta.append((d, name))
 
     delta.sort(reverse=True)
-    return grow, shrink, add, remove, up, down, delta, old, new, otot, ntot
+    return grow, shrink, add, remove, up, down, delta, otot, ntot
 
-def print_result(symboltype, symbolformat):
-    grow, shrink, add, remove, up, down, delta, old, new, otot, ntot = \
-    calc(args.file_old, args.file_new, symbolformat)
+def print_result(symboltype, old, new):
+    grow, shrink, add, remove, up, down, delta, otot, ntot = \
+        calc(old, new)
 
     print("add/remove: %s/%s grow/shrink: %s/%s up/down: %s/%s (%s)" % \
           (add, remove, grow, shrink, up, -down, up-down))
@@ -102,12 +102,15 @@ def print_result(symboltype, symbolformat):
     print("Total: Before=%d, After=%d, chg %+.2f%%" % (otot, ntot, percent))
 
 if args.c:
-    print_result("Function", "tTwW")
-    print_result("Data", "dDbBvV")
-    print_result("RO Data", "rR")
+    groups = [("Function", "tTwW"), ("Data", "dDbBvV"), ("RO Data", "rR")]
 elif args.d:
-    print_result("Data", "dDbBrRvV")
+    groups = [("Data", "dDbBrRvV")]
 elif args.t:
-    print_result("Function", "tTwW")
+    groups = [("Function", "tTwW")]
 else:
-    print_result("Function", "tTdDbBrRvVwW")
+    groups = [("Function", "tTdDbBrRvVwW")]
+
+old = getsizes(args.file_old, groups)
+new = getsizes(args.file_new, groups)
+for label, types in groups:
+    print_result(label, old.pop(label), new.pop(label))

