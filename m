Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078815;
	b=wrvkwxn0jiU9H0l4AEqVe8i7wak5HjAOICqxvdbnLZIYkcoHCzNMLN2leduLKl0mOS/b
	 5VdYw4wIjwnwl15jM4+3Rf9HrmVZCR02rG1Se0hNXXXBx5bbENOJmLDBVK2kw80PivwzT
	 uh8LiTnYRwxWB3b13SrLRaXN8yyniCk/oTMKFh/EYjSkPwX5B5H/z7PbZjkOR6iBM3HVc
	 ACG8N2R61yPYFgTWujGVdpL3XkNv2LSHjVl4Lcxh0/h4VkRUEK2l0u1x/GFo2QUateH7O
	 MGx4DzhtiyvhwuI0zrd7fpXNQ6V200OBAw6r7BYeI/t0a0gU6CsSZsCqwXDN0zHhyMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078815;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=me3g7MzKpvJTj51Ht+Rc5ojUpYZcFiYHgUEUYFbjbMg=;
	b=rd9GrNP9/XMjDmKujH3uOJSacuB9A+wYzbKxqMGA16ODXmBR/sMV9e/PGOMvFDY11cSf
	 1BRHgayEknme/P6jC8lVDiql4mapNtk43x87iu0iyekMsRM2CsgpQYUKldM9JyzAa6ZrF
	 wZCoBEWv0MlNc8VDoBNAZEzyWDnBgPZ0nJdHwwvSXD4Ul7CH058VtNpnYy/7Ewb8FV0fp
	 eKfF+poZnkYPhfbj4qBT9FOuaFvv+grS0/PIU4+AmCLXEcqeeyMOLNDImidSfkrYKEiLd
	 BS/n+HYxl0Zr3MiAuVurQS41G7SONozb0NJ+9IedjO6MfIobYv4BdVKjNrdMz3/64Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="B37c/aQy";
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3926F606A31A;
	Sat, 12 Dec 2026 12:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3926F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=B37c/aQy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797078810; bh=me3g7MzKpvJTj51Ht+Rc5ojUpYZcFiYHgUEUYFbjbMg=;
	h=From:To:Cc:Subject:Date;
	b=B37c/aQyfvn11Mj2OI16fSw976pJAS+iw0SLbhBFlInXcjRYfkMfOajFRsLc2ScyA
	 ZQL1tCMsM1Gg+z2tUg5bH85peLE+0Garoys2OfRKLqoaL6+uu19a2d8cbr3E7wvMBZ
	 tRRZirH52cS9/EVXOOboFCC4zLozE+l6+zOFsZV8=
Received: from localhost.localdomain ([123.116.51.103])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 84A2767C; Sat, 12 Dec 2026 20:33:10 +0800
X-QQ-mid: xmsmtpt1797078790tggqe0psl
Message-ID: <tencent_1A5D4541DE4669F71DD2E857C57A15779A07@qq.com>
X-QQ-XMAILINFO: MlsYLnHA0UVjBbg9FhD0kcyVwVK5liOEDIu79RbKOmaHVvTYvES1TdzFOC8hJn
	 s4Vkkz8YIsMWepXDCCD4XmziEVpDm0flx/+4kIqaUIV/cxRmb7OON9JtR72QqHRkcJljkJl90VCE
	 mq2dPniVn4PeJcgqoYdf6Y6uodtdBjJKXymK5bo1kzVY2HWMG5j8VG4e/lkbYqWivRMk8pt70xWf
	 Pxz7rX2D4AUgGm2YQoSMveA37ia+dE4txLuT9IR1l6ILIte091T+HltoRAzqtyOSHXVbBSpffC1N
	 bnDWC8eyrpqkz5POb48VtmH4hbCzN2as/c0EdVrmDQs0xLhF8L7hn8oi7DQzoHYygwyOy5DQDZoT
	 a4bk30x7Q1/8iiQMOaypFHh6Ta01Uj+9tD3Q354x4AFfECt2D2HpKqsB0CyCnQjqo/2nAPEEp7fW
	 UovC56mCybnRe3Vy7qo/BAhX8RksjvFQQ9/TKWzT+6sPL8KRhGMeGNeh5Uom8HEYE4pGtIJzqGwT
	 bzg+Qdrjm4fudPVDmh94fxGJlPNawyWHMY/KrsHQHdnvN5AWHXr7AoZW7AwrXoIwX0Z2CLInmk1z
	 pUyd5qKNqPyYJ8o8jpSK6By9zAAIF8PtwbTtYulPF7F7N2nPteHmQa+3Z+bdC+kN/w20QAFO6WXt
	 fq6V9mCAhy4+hFvqphHDA7y6RVNXzW1gbFdOTN74lmZUdCcRcgQKKos5+fsBmcs32LP++xYymP4e
	 XE2IJjusju93veJHKU+znLCBhIkfUr2fANoXd5XLpwPYMeixed4ss/ha2ihGYm69Ocl27x41pI8d
	 fVJHUbeqLtf3y/IjP4NO6CVLYa/ukdcJvKpz6YkKXCyl31btshbsMXM/rJMzrwxQ9UuZgn937qPP
	 afNEM+tm+Lodycy98pwvS/wPGeX3i+dx+IDFYFUarsuvz4eQll03EqoLcZay0/KQ5wc5uLWqBO9T
	 OCly0rW9Li7ycwbjixEvJto+bgnocvHbjV0sjAfeDzcew57qkzIkL6NpBkZoftVuaEzRRwoJyHqm
	 IOKI4k3ETbGTwXN5W5os2cy9OMeLDvKt6TZ/jRBeg/R472SxIkDG5mVTBowFWKxco/Nif63g==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: liushuai <770722922@qq.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scripts/config: move an existing option when using --*-after
Date: Sat, 12 Dec 2026 20:33:08 +0800
X-OQ-MSGID: <20261212123308.37053-1-770722922@qq.com>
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

With CONFIG_A=y followed by "# CONFIG_B is not set", running
scripts/config -E A B inserts CONFIG_B=y but leaves the old setting
in place. A subsequent --state B still reports n.

Find the first anchor's input line and remove prior settings of the
target in the same sed invocation that appends its new value. This
also handles a target before the anchor and repeated invocations.
For a missing anchor or a self-reference, use the normal setter.

Tested with GNU and BSD sed, including disabled anchors, multiple
target entries, repeated operations and a custom prefix.

OpenAI Codex assisted with identifying the issue, preparing the patch
and testing it.

Fixes: 8e54701ea85b ("kconfig: add script to manipulate .config files on the command line")
Signed-off-by: liushuai <770722922@qq.com>
---
 scripts/config | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/scripts/config b/scripts/config
index 32428ea90..317782067 100755
--- a/scripts/config
+++ b/scripts/config
@@ -68,9 +68,10 @@ checkarg() {
 }
 
 txt_append() {
-	local anchor="$1"
+	local lineno="$1"
 	local insert="$2"
-	local infile="$3"
+	local remove="$3"
+	local infile="$4"
 
 	# sed append cmd: 'a\' + newline + text + newline
 	cmd="$(printf "a\\%b$insert" "\n")"
@@ -80,7 +81,8 @@ txt_append() {
 	# arguments in incompatible manners.
 	# Create a backup file anyway to ensure portability. The file will be
 	# deleted on exit.
-	sed -E -i.swp -e "/$anchor/$cmd" "$infile"
+	# sed counts input lines even when an earlier match is deleted.
+	sed -E -i.swp -e "/$remove/d" -e "$lineno$cmd" "$infile"
 	SED_EDITED=1
 }
 
@@ -103,11 +105,15 @@ txt_delete() {
 
 set_var() {
 	local name=$1 new=$2 before=$3
+	local anchor
 
-	name_re="^($name=.*|# $name is not set)"
-	before_re="^($before=|# $before is not set)"
-	if test -n "$before" && grep -Eq "$before_re" "$FN"; then
-		txt_append "$before_re" "$new" "$FN"
+	name_re="^($name=.*|# $name is not set$)"
+	before_re="^($before=|# $before is not set$)"
+	if [ -n "$before" ] && [ "$before" != "$name" ]; then
+		anchor=$(sed -En "/$before_re/{=;q;}" "$FN")
+	fi
+	if [ -n "$anchor" ]; then
+		txt_append "$anchor" "$new" "$name_re" "$FN"
 	elif grep -Eq "$name_re" "$FN"; then
 		txt_subst "$name_re" "$new" "$FN"
 	else

