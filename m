Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032984;
	b=1JCVPN+tql8HTeAL6Wno22iQsIl14pKEgAVStdu596SRqI1EAO4lSYc55qcEUd45x221
	 1B6a+g7YV6atlWFOBDK+JUPIQqAPScxAUNeVVELMW1YU/8YscDpy/m/xcwhX/TnHIw7DN
	 LW7bLLUvnN7MTOhpNV22Gr0WS8N9mphZhdn8bHA5tCkHLe7ZGXIgYgLWrcAm4QAYUA59V
	 Ggd1zgQf54PJiHoSN9pGv+EF9s+WFqvUofvcwYy6/d3vwon2y04A4rEYtKoSKe3iPnqeR
	 VTmpjFfV8wcTYgk9VVGOlU0LAMCDcgjF8dteFyq/Qb4LOdvTglXtNJUk3Ovb5XxdDZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s6w46DgEDSDwIRH8ksmc4c0b4p3C8IcOH8cbrqy79pA=;
	b=GZz03HrkF6ext2TrB0kaANamqMbtUJBC4f2kraYCjPVIV//YXKcYaDebdQ9UcAi/GOeI
	 O+v/HhlolYNafnUjcKmIoGB2aUtcX9RUBAe6nVeJ4kcN3EYJ3+O21lwOg0aTiuLrbz3x9
	 NY0s+w33NSsvQai5qj0tarCW9eNnoSrhCPoO7RIO9ouNgQXTlF5c9p3ETZJXcEujU3LGz
	 3Xh97QTuJT7jD3wxvP9jvs/t7KsblagIWnAujt+J2vz40zmujakutD7eVyBqeFkdSRRRQ
	 6i6LDKN55XdX1Qip34Fw4uE+7v9i6+ri6NdfIF7462zwLp2I0D+Xakt2JBBtitaREhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f4USuLbS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8gKohLT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5EA606A31A
	for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 13:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f4USuLbS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8gKohLT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCb7a1084676
	for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 13:36:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=s6w46DgEDSDwIRH8ksmc4c0b4p3C8IcOH8c
	brqy79pA=; b=f4USuLbSclSqL27dDU+tR14KNWXF53ga3vRNJxOcJsCGSmuvV3r
	AbYmdo/4xM6uzIML2lG5qXmgskXxx17O9JkROFevPUEdYiwdqKIEGb7cThQcJc/C
	crnMU4Op/lOqB4uk0MQJo90DY1rpZLc3+6paUYJW+V+c10aLVrzln17vSO/J3nfM
	exIlYA9EjZsW0G8F1HXHDWWCZaXSKpd5ED1n7yx1ojjFBbELzmnkkMJTPkq2iBmd
	oL6cwIlZqLr4VD4MzMbkRgjPGd2F4GXlhEss/mvErM4Wq9DNaLSzYMOK7ZcRwqJp
	VJaxF3JnoinYXcSo/j9VmSsw1jGuPVH5lXQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp2h86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 13:36:22 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f75b246980so18550605ad.1
        for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 05:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798032981; x=1798637781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s6w46DgEDSDwIRH8ksmc4c0b4p3C8IcOH8cbrqy79pA=;
        b=X8gKohLTqZCdE8PQ23hZeHGBi02HpcqhHfVECggiORupBmkQOQu0zmheOXB2G3y0qc
         OeV3CmOoZusLXhfdzB1QS7S7Cr7gtdTfFCdnWZhzyAIt0pWqBbNjo1Q4IzTSKfnG+7rC
         dUvoFc26JnVk8cNO+aSZ8yDi4FgGc26ndeCZ7tcjvQxol0bA35ICoJ1lQUdr4g9tyIbj
         VV+whHZx7nr2YcjhErgYzRGrUg6gXEGWbjSyFvysBkiWyzsw61iY4ykpa6l2xHfet6R+
         QvmBG39VKXxhINp7rak8F6MMoW4vYdTL/3sjMxcPXaLwVNc15tPaRfPEV0F9XwNAoGIN
         wqGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032981; x=1798637781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s6w46DgEDSDwIRH8ksmc4c0b4p3C8IcOH8cbrqy79pA=;
        b=RRHD9mP716NV20CkOpXWHGLTLUSm4OufQOxul+6CypDpkJo49855pr6j2GdjgBW7gO
         wwdIPkMmO1KpTtmwjXN4Dy8+Lsp6Bj3cxkKH0uI89R7Tmqtt2z0k2n5LuThloyUSfNJp
         OriDi7k+/mi6euAXFeHLtwJI2oQ3H/GTbiaEv3fa2016M2K+jcem0KnXKVS2D1Qqn3iX
         7BuSOL0M3MnYbV2T84hV80re4Fg58phfLHUUzeUtPOdvBOKNFRPpqXWYiMskNlE9xQEh
         qjRhxMJ9NxCEw9XuXBvFIN/r4K+DDo52ZfCgmS5P3+CrphczFwnjgDPtGjA/wqqUlJnW
         Laxg==
X-Forwarded-Encrypted: i=1; AL+hErHHndTIL92DvHRvQx/Y7npAndkmzEA4bLpGwNFEHXWI7IV0jAAri4yNpwTcdUgzBGH+ZjN1QiKl5jwlTEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRfD+mEe777Mdl4G0s8CLB2uJEnJlOHfIgz/7rxwxqKnxJmS3i
	gqoz1RDcbZLh1w0kCw3C2xLu4gjDih3dADNSJ/gl5cdsLMovq30jAh2uyd0iP1JuYBS4IgcXShq
	YDVFSD1EpjZeTQBzCvvdwGd1ahDM3rDvnJ8pr25PWnC0z0tNc3VF++jnDvZhlgnKMTiA=
X-Gm-Gg: AZFdTZdRyQ/FNTRLEOiC2JQ514ugH29mzmjL0z8chaH81MT28SHufQsDMAiSGDe18px
	H7wRIuMydKc9dXUeFacG9qS8K/JeMuQu7SC4szCxiQ+k0MtmHa5CLT1kvqlyeiR7F3J7FHw0yih
	uoHjyTrK8psOc38Jo40Orpx1aRr1T0VxmsWdZ9sX8Hq6s3QbiI3KOkpqmowcKeaal9uTUJ0nuKc
	ph8DQ1xD1pvxPuu2Su3aS3dpPQ589B38lHeH3yXeFZBjBpTjjy6oiCpYApBPA+mATyL66ddQUAi
	+Uir1JTWvOqiZO1/K+lF91EDOQY0xtGX5ZX94iDzIxRpxPNloCTDgNIC4n/lVXqUnFGDH2Fy2V6
	ck7zBFJfVx2CWGebEfZ4TmiodfznHfKnAQI6nA862NNmDQOgACKy+Kxyi8x3nvVokmfbZoQ0b/G
	bNxFZpbncEPVIQXY4=
X-Received: by 2002:a17:902:ec81:b0:2f7:5b57:b34e with SMTP id d9443c01a7336-2f77225aca7mr34080125ad.33.1798032981010;
        Wed, 23 Dec 2026 05:36:21 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2f7:5b57:b34e with SMTP id d9443c01a7336-2f77225aca7mr34079935ad.33.1798032980405;
        Wed, 23 Dec 2026 05:36:20 -0800 (PST)
Received: from hu-kshaikkh-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm73409325ad.12.2026.12.23.05.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:36:20 -0800 (PST)
From: Khaja Hussain Shaik Khaji <khaja.khaji@oss.qualcomm.com>
To: nathan@kernel.org, nsc@kernel.org, linux-kbuild@vger.kernel.org
Cc: john@jmoon.dev, arnd@arndb.de, linux@weissschuh.net, corbet@lwn.net,
        linux-doc@vger.kernel.org, kernel@oss.qualcomm.com,
        khaja.khaji@oss.qualcomm.com
Subject: [PATCH] check-uapi: compile newly exported UAPI headers
Date: Wed, 23 Dec 2026 19:05:54 +0530
Message-ID: <20261223133554.2463276-1-khaja.khaji@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2bce56 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=WZwtTzK400fLpoR3wQUA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: DLwN4FtrCmapn5NGoh9UYCwwPCrOjnoo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfX/pTOU0ygP8R8
 eWxmUs/FzoW6EqkcZCSGj+XIwdAqXiTdS4J4gZ2Sx+dIYbJQ3VrukUZaGjnqD4/jBiCBnv5+Jbx
 HSBWY0XGFh8dfcc87ONsv4TARb1lc5c=
X-Proofpoint-ORIG-GUID: DLwN4FtrCmapn5NGoh9UYCwwPCrOjnoo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfX4ECUelV/JVdl
 jUgZiwKL849gPbMQ+R9jVuqjk87hzYkKQ0uKbEowEvQVJ62FCi6poZQRpoDN5ZWDfE9VtmLH6/o
 B0aN54Uc+fLCPgtJyZ+TgWfDPtNS3/RaZzuWp9vGDJIY4GzmUFQUnE1aXlzXsCUHY8p+DC3MOF3
 aDLiU5j9W5w7v/NCMag9r9r5+kkI+FB/o3oBM4E37G/dj6KS0K1dzbE0fZh9ajhvldsNWjiEyuk
 ftJ4x9+G25np44Ag80yOFMg7ODLbQTupePaVtMV/EG9sZAc9RjFeL60lCYkykKkXXM5HsR77/NQ
 bO/7n6K9jUbIVU4r4JotSIWVjr2Df19sAoMXyI6+xHPGAo+N9n41mrG04k4M/hFXwndH1psvPnp
 2tT1B1iGBbJ538ezhdi4gsSWKaD+nZ92HpVbkyyttcRSSbrRKvOIFDmDzAhWArwoDGnnOzCqmY5
 hpCwlRW1QN1yrUdlrdQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1011 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230052

The UAPI checker takes its list of headers from the older revision.
A newly exported header can pass without being compiled, then cause
unrelated UAPI checks to fail once it is in the baseline.

Check the union of the installed header lists. Compile new headers
standalone and report compiler errors through the existing failure
log. Keep ABI comparisons for headers present in both revisions and
continue reporting removals.

The reproducer adds an exported header that uses __u32 without
including linux/types.h. Testing with GCC 13.3 and abidiff 2.4.0 on
x86 and arm64 verified that the patched checker rejects the broken
header and accepts it with the missing include added.

Signed-off-by: Khaja Hussain Shaik Khaji <khaja.khaji@oss.qualcomm.com>
---
 Documentation/dev-tools/checkuapi.rst | 23 ++++++++++++-----------
 scripts/check-uapi.sh                 | 18 ++++++++++--------
 2 files changed, 22 insertions(+), 19 deletions(-)

diff --git a/Documentation/dev-tools/checkuapi.rst b/Documentation/dev-tools/checkuapi.rst
index 9072f21..d5e65c4 100644
--- a/Documentation/dev-tools/checkuapi.rst
+++ b/Documentation/dev-tools/checkuapi.rst
@@ -6,7 +6,8 @@ UAPI Checker
 
 The UAPI checker (``scripts/check-uapi.sh``) is a shell script which
 checks UAPI header files for userspace backwards-compatibility across
-the git tree.
+the git tree. It also checks that newly exported headers compile on
+their own.
 
 Options
 =======
@@ -41,7 +42,7 @@ Environmental args::
 Exit codes::
 
     0) Success
-    1) ABI difference detected
+    1) Header compatibility or compilation check failed
     2) Prerequisite not met
 
 Examples
@@ -76,7 +77,7 @@ Now, let's use the script to validate::
     Installing user-facing UAPI headers from dirty tree... OK
     Installing user-facing UAPI headers from HEAD... OK
     Checking changes to UAPI headers between HEAD and dirty tree...
-    All 912 UAPI headers compatible with x86 appear to be backwards compatible
+    All 912 UAPI headers passed checks for x86
 
 Let's add another change that *might* break userspace::
 
@@ -111,7 +112,7 @@ The script will catch this::
                 type size hasn't changed
     ==================================================================================
 
-    error - 1/912 UAPI headers compatible with x86 appear _not_ to be backwards compatible
+    error - 1/912 UAPI headers failed checks for x86
 
 In this case, the script is reporting the type change because it could
 break a userspace program that passes in a negative number. Now, let's
@@ -124,7 +125,7 @@ in which the userspace backwards compatibility is ambiguous::
     Installing user-facing UAPI headers from dirty tree... OK
     Installing user-facing UAPI headers from HEAD... OK
     Checking changes to UAPI headers between HEAD and dirty tree...
-    All 912 UAPI headers compatible with x86 appear to be backwards compatible
+    All 912 UAPI headers passed checks for x86
 
 Now, let's make a similar change that *will* break userspace::
 
@@ -158,7 +159,7 @@ and the script will report the breakage even if you pass ``-i``::
             '__u8 src_reg' offset changed from 12 to 8 (in bits) (by -4 bits)
     ==================================================================================
 
-    error - 1/912 UAPI headers compatible with x86 appear _not_ to be backwards compatible
+    error - 1/912 UAPI headers failed checks for x86
 
 Let's commit the breaking change, then commit the innocuous change::
 
@@ -175,7 +176,7 @@ Now, let's run the script again with no arguments::
     Installing user-facing UAPI headers from HEAD... OK
     Installing user-facing UAPI headers from HEAD^1... OK
     Checking changes to UAPI headers between HEAD^1 and HEAD...
-    All 912 UAPI headers compatible with x86 appear to be backwards compatible
+    All 912 UAPI headers passed checks for x86
 
 It doesn't catch any breaking change because, by default, it only
 compares ``HEAD`` to ``HEAD^1``. The breaking change was committed on
@@ -251,7 +252,7 @@ set ``ARCH`` accordingly::
             '__u16 __reserved[3]' offset changed from 80 to 112 (in bits) (by +32 bits)
     =======================================================================================
 
-    error - 1/884 UAPI headers compatible with arm64 appear _not_ to be backwards compatible
+    error - 1/884 UAPI headers failed checks for arm64
 
 We can see with ``ARCH`` and ``CC`` set properly for the file, the ABI
 change is reported properly. Also notice that the total number of UAPI
@@ -333,7 +334,7 @@ the script::
     Checking changes to UAPI headers between HEAD and dirty tree...
     ==== UAPI header include/asm/termios.h was removed between HEAD and dirty tree ====
 
-    error - 1/912 UAPI headers compatible with x86 appear _not_ to be backwards compatible
+    error - 1/912 UAPI headers failed checks for x86
 
 Removing a UAPI header is considered a breaking change, and the script
 will flag it as such.
@@ -351,7 +352,7 @@ v6.0 and v6.1, you'd run::
     Checking changes to UAPI headers between v6.0 and v6.1...
 
     --- snip ---
-    error - 37/907 UAPI headers compatible with x86 appear _not_ to be backwards compatible
+    error - 37/907 UAPI headers failed checks for x86
 
 Note: Before v5.3, a header file needed by the script is not present,
 so the script is unable to check changes before then.
@@ -378,7 +379,7 @@ Sometimes drivers for very old hardware are removed, such as in this example::
     Checking changes to UAPI headers between ba47652ba655^1 and ba47652ba655...
     ==== UAPI header include/linux/meye.h was removed between ba47652ba655^1 and ba47652ba655 ====
 
-    error - 1/910 UAPI headers compatible with x86 appear _not_ to be backwards compatible
+    error - 1/910 UAPI headers failed checks for x86
 
 The script will always flag removals (even if they're intentional).
 
diff --git a/scripts/check-uapi.sh b/scripts/check-uapi.sh
index 93095a5..f229b0a 100755
--- a/scripts/check-uapi.sh
+++ b/scripts/check-uapi.sh
@@ -13,6 +13,7 @@ $name - check for UAPI header stability across Git commits
 By default, the script will check to make sure the latest commit (or current
 dirty changes) did not introduce ABI changes when compared to HEAD^1. You can
 check against additional commit ranges with the -b and -p options.
+Newly exported headers are checked for standalone compilation.
 
 The script will not check UAPI headers for architectures other than the one
 defined in ARCH.
@@ -40,7 +41,7 @@ Environmental args:
 
 Exit codes:
     $SUCCESS) Success
-    $FAIL_ABI) ABI difference detected
+    $FAIL_ABI) Header compatibility or compilation check failed
     $FAIL_PREREQ) Prerequisite not met
 EOF
 }
@@ -247,8 +248,6 @@ check_uapi_files() {
 	set -o errexit
 
 	printf "Checking changes to UAPI headers between %s and %s...\n" "$past_ref" "${base_ref:-dirty tree}"
-	# Loop over all UAPI headers that were installed by $past_ref (if they only exist on $base_ref,
-	# there's no way they're broken and no way to compare anyway)
 	while read -r file; do
 		if [ "${#threads[@]}" -ge "$MAX_THREADS" ]; then
 			if wait "${threads[0]}"; then
@@ -261,7 +260,7 @@ check_uapi_files() {
 
 		check_individual_file "$base_ref" "$past_ref" "$file" &
 		threads+=("$!")
-	done < <(get_file_list "$past_ref")
+	done < <(LC_ALL=C sort -u <(get_file_list "$past_ref") <(get_file_list "$base_ref"))
 
 	for t in "${threads[@]}"; do
 		if wait "$t"; then
@@ -285,14 +284,13 @@ check_uapi_files() {
 
 	total="$((passed + failed))"
 	if [ "$failed" -gt 0 ]; then
-		eprintf "error - %d/%d UAPI headers compatible with %s appear _not_ to be backwards compatible\n" \
+		eprintf "error - %d/%d UAPI headers failed checks for %s\n" \
 			"$failed" "$total" "$ARCH"
 		if [ -n "$abi_error_log" ]; then
 			eprintf "Failure summary saved to %s\n" "$abi_error_log"
 		fi
 	else
-		printf "All %d UAPI headers compatible with %s appear to be backwards compatible\n" \
-			"$total" "$ARCH"
+		printf "All %d UAPI headers passed checks for %s\n" "$total" "$ARCH"
 	fi
 
 	return "$((failed != 0))"
@@ -333,7 +331,7 @@ compare_abi() {
 	if ! do_compile "$(get_header_tree "$base_ref")/include" "$base_header" "${base_header}.bin" 2> "$log"; then
 		{
 			warn_str=$(printf "==== Could not compile version of UAPI header %s at %s ====\n" \
-				"$file" "$base_ref")
+				"$file" "${base_ref:-dirty tree}")
 			printf "%s\n" "$warn_str"
 			cat "$log"
 			printf -- "=%.0s" $(seq 0 ${#warn_str})
@@ -341,6 +339,10 @@ compare_abi() {
 		return 1
 	fi
 
+	if [ ! -f "$past_header" ]; then
+		return 0
+	fi
+
 	if ! do_compile "$(get_header_tree "$past_ref")/include" "$past_header" "${past_header}.bin" 2> "$log"; then
 		{
 			warn_str=$(printf "==== Could not compile version of UAPI header %s at %s ====\n" \

base-commit: d21580729e8ba701bf03ba9471c9b1ee42023df3
