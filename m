Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072526;
	b=BKyUIcdhYVW8P0ucS26DVIRwcQSRiaRF2dQJxeI9s+u7S05pt5cB8K1eO87PoZ2XHFsX
	 /3z3acZQBrvY9wEGCQjXHIm25K2/1619tzkglMkBULv5icVffs7gcg1W82a2pGoEXZiLC
	 8zHYmoBZARtHo03tQAyoDdCdimFcVG6qQeT6XYix0Tvh4tkYk8J9M2LtRE02U554d4/Ou
	 2Pa5K9rKV4GSVXGQQIieWsDD+aRQn892G5CiEr0r2mXOSaoi9wZLOvjzsqhaKP47PDjrT
	 tF0VPXIHmSE3uefbAf1260/96vCGy28ldiXk0CVzU2c67GuMVp4SrsZyE0Q90Lhrl+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072526;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cWRZ9+Wb1lLBMJlg2hCw9QGcMuwKJLd3vCobqwrDzWo=;
	b=nVwj8kImnGkkc6GamJouUrjF2M4VqmYVnBR6qrcjbozOmIZDwtnUTwFk3Hc0v2C1MfCh
	 iO7aVWmDl/YefTYotyv3D1LuFcc6WxaypgqoTp9ReCoAnOUeLGhEMqWp4cskTecjAxKQL
	 dwHst1wbbcrXStzNSEHaCHvELKWnBw74kLNiY0ela/6aT2W0q5DjQ5C2x8wi1d3XLOmCw
	 JyiKrDKbzYQBQzNvRAgoIEBxqw61mSU4xMonmS24mZoIg3gTjVVBARUEjFrl3nMYwW7dc
	 y3bb34lmX6gt9XRLpiGpEQRiJdqzgvlzqu99dptbG2Jp5w8j2od26tzUyZPJ9qQWa+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RCoti1FY;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285A1606A31A;
	Sat, 12 Dec 2026 10:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RCoti1FY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797072521; bh=cWRZ9+Wb1lLBMJlg2hCw9QGcMuwKJLd3vCobqwrDzWo=;
	h=From:To:Cc:Subject:Date;
	b=RCoti1FYCexFE0YfVsehaFQKlrlBB8oUP9NvUJAseKAjrlZMd3THSb2bO5eIj68Ny
	 O6XY1UMCyzC+MUorlikH5SChnvDsR6SFT5MfYbMMVOhem7glQPvWTmt/su7et6/oED
	 wdpxrNE/2ZFCbvNO5Z1zQOtlzthJAGr4akRASRRY=
Received: from localhost.localdomain ([123.116.51.103])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id B14A18DC; Sat, 12 Dec 2026 18:44:20 +0800
X-QQ-mid: xmsmtpt1797072260tqm0r553o
Message-ID: <tencent_FDF5C602F70752FC57BD7A0CF7EEDD51C107@qq.com>
X-QQ-XMAILINFO: MfXGqYrvPcUteRn3RByuq387WTuZH/SmWVUzjERhCE/oa/w8dcCDEd8J7+9XpN
	 vWoxl14C/omTlnFc8AdPBtGLT9KGhK2DRf2Sn7QgzXczbIJtQLDjz8skHCLmxL8R7RTE4prod7N9
	 7OABn6qV3cu5kAx/D/77/EZ+dkuLnNv0sS1eAlkZqGsf7bMgDhi1qsnbd4kYVTAW5OjWsR1RGO7k
	 KsaTKbbPkBgITPpbo6F2lDNQhMPZuHzokDO9AO3LjkIyZjE+GbEYHVqKaQaHBMclEf2tNzS+hmDK
	 h3EuGjsL4DsD7utJ3NdzK0zkigYO3P1uwhJZEKT92CCO3lw7wKhp6G9r4AY/r8ISMZl0LiqdYMMQ
	 vQeXzxO4OV8VPgjWuyKNpN07IzMhU8w7W2zSVVYEDxClVNxYWckzB1MHsU9kOA+C6RK5fyvZVWZj
	 COg2pqxIWi5QmEfYxCXm9SGPJvGuyOZ41/dE1Kf3Cf7L+unZPzkrQCKSkbpc61tv4LDmqv9L/TCF
	 9zuNKFapvwSBlJtscof01khg80Gen6rd5QMpXp+ZkpkmlbzdDWZtCGBZ6FdKTvOZAjzSSTKweyjN
	 FmFBa+pm0DkEzihLhKtbL1ZFaZRDWG4z+Sf6oXinSV12rp/JOMrf8HOIoi+fZipxEbN9BhfOOGH2
	 g+Yv4tnYeKVa7ZB+qklk2ZBuGKwPFk7YvVG66+LmFBPs/o25NVYsYL17efAPQ+5osBhJ6Ol+eafU
	 jlnwlgTy+7+3rYyKnPHBEu/nSMUbLZ7UO7VMZLPJfctD4h1Tk73gsqQfqGGr+8zWXTLHhaUgMPzF
	 nViKJCMyPJSRtDhlN4MZrKrN5kQsRTzZaA6uFrgX4q7pIYlw1eKYEYYPp/WqywDHiMXqM9CwgmW5
	 6ZP32YVA/pWlX3tTgMze7jIgWFZK/274Os2BRGOiYQ6g2mPbKL4GfXjd7v++pRCf12xKvEKV3F4A
	 /83C1az0yXF3qEO2cvVb903aiuv6Yca85DdApJiaL+Kzi5QEqbzIdIwqV3PZdM4kXqoKXyBo/wVI
	 ZdOW8BanNk0ozLCGdmvEPEW7wd90HZXdY7u5tNMW4TiBRCnaWQ
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: liushuai <770722922@qq.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scripts: diffconfig: return failure on input and argument errors
Date: Sat, 12 Dec 2026 18:44:18 +0800
X-OQ-MSGID: <20261212104418.30655-1-770722922@qq.com>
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

When diffconfig cannot read a config file, it prints an error and
calls usage(), which exits with status 0. A caller checking the exit
status cannot tell whether the comparison ran. Passing the wrong
number of arguments has the same problem.

Report file errors on stderr and exit with status 1. Use status 2 for
an invalid argument count and send the usage text to stderr in that
case. Keep explicit help and successful comparisons at status 0.

OpenAI Codex identified the issue, drafted the change and commit
message, and ran the local tests.

Fixes: 6bf2e84b8ceb ("diffconfig: Gracefully exit if the default config files are not present")
Signed-off-by: liushuai <770722922@qq.com>
---
Tested on macOS with Python 3. Checked missing files, a directory
as input, an invalid argument count, help, default input files and
explicit file pairs. Normal and merge output matched the original.

 scripts/diffconfig | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/scripts/diffconfig b/scripts/diffconfig
index 43f0f3d27..b2531e4db 100755
--- a/scripts/diffconfig
+++ b/scripts/diffconfig
@@ -10,7 +10,7 @@
 
 import sys, os
 
-def usage():
+def usage(status=0):
     print("""Usage: diffconfig [-h] [-m] [<config1> <config2>]
 
 Diffconfig is a simple utility for comparing two .config files.
@@ -33,8 +33,8 @@ Example usage:
  EXT2_FS  y -> n
  LOG_BUF_SHIFT  14 -> 16
  PRINTK_TIME  n -> y
-""")
-    sys.exit(0)
+""", file=sys.stderr if status else sys.stdout)
+    sys.exit(status)
 
 # returns a dictionary of name/value pairs for config items in the file
 def readconfig(config_file):
@@ -79,8 +79,9 @@ def show_diff():
 
     argc = len(sys.argv)
     if not (argc==1 or argc == 3):
-        print("Error: incorrect number of arguments or unrecognized option")
-        usage()
+        print("Error: incorrect number of arguments or unrecognized option",
+              file=sys.stderr)
+        usage(2)
 
     if argc == 1:
         # if no filenames given, assume .config and .config.old
@@ -96,10 +97,8 @@ def show_diff():
     try:
         a = readconfig(open(configa_filename))
         b = readconfig(open(configb_filename))
-    except (IOError):
-        e = sys.exc_info()[1]
-        print("I/O error[%s]: %s\n" % (e.args[0],e.args[1]))
-        usage()
+    except OSError as e:
+        sys.exit(str(e))
 
     # print items in a but not b (accumulate, sort and print)
     old = []

