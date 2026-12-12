Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072541;
	b=rNjTfO2ZDePBLb65MUpdBRvTh9iYSXZbuhUHgvSCFAjXiQx4UiOb4n3GJB928PdoDiZ0
	 UGryKtv/0ZvI7+8kD4P7PadU0zQkcHrqKh6xqqPz5x6tr6VFBPyVTp5Nt9Px7zPgRZRxP
	 D1moVW2dYOQqfH4eUUhkF9eESaS3066CKDl18/2BM3H65TJHWfHUnp06XVPO/BRpMGpuO
	 kszpZu2yN1RwXSuyYzDneV5ld9GtOUbo3gD9W9oku+Bf6YTK43Q0khY6f0+lE20iOPnOM
	 DBVBUWgrBtdaHh5sm7vQWjaTmWgkBsNi4XzDL5ZuZ9A2jAggY1nJ5haAD0Sr+TzcB2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072541;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YDO7wykxJl9Jl/zm3gAH0fhmQhVBHEEVD4bd7by3i4g=;
	b=eu3m9v/pK/2nsSu1L25bXtJYYtYDTg8MeM+4hRTOPlWnqAJzLcjDuIRDyzfpCxfyJKPf
	 4eZSSEWjPmT0CQA4EvLBXAdiNXCC2AHYXFLPJGY5EBHs+HN+Q8VQX9FTkfgaoHrEqd3B/
	 u4wmctrOL8tVMztXOPx9Pr/+GoHBM4snTxdSeYwiaY9aNHJFJtUi2VvfuPyFm2wMRD/BS
	 jB8Qklcs80k01WqnhP7qDt2jr75J/mWK8c2SfNJgni2/C2a7EeU9g1MV6Jyk/XLJLAfKm
	 TCs0HRnYRNTOWge8I4c+R8QUioqcNyU7Lzf7i8m6Qnm6CM5s6qz7I+8Xml6myFuPYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=C3SQWTjI;
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD4E606A31A;
	Sat, 12 Dec 2026 10:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=C3SQWTjI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797072537; bh=YDO7wykxJl9Jl/zm3gAH0fhmQhVBHEEVD4bd7by3i4g=;
	h=From:To:Cc:Subject:Date;
	b=C3SQWTjILKcF9vtwPLmemH+E58KZ5cYZNK7/6DeAWtkpYEI68Uh+/JQ6Una0r31PB
	 6LX5BwYTiijnmBC+vPc2auZDGfCmoKr0mq3wBzSgfoXG1XVaWlZreT3H+jEfkzHjse
	 Qbgqzpk3H+DuRy0KxabeLIVcjuq+MBVpjHpF5Puc=
Received: from localhost.localdomain ([123.116.51.103])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id C302304A; Sat, 12 Dec 2026 18:48:48 +0800
X-QQ-mid: xmsmtpt1797072528t3uhcvflm
Message-ID: <tencent_29BA57ECE608623632B86391CABCCAD71F0A@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XjIvm2fA25/WFEuikLF/ViUtsrohqvzz7GbQDjsdIAoUmwnbHz8
	 T8gkEm1Wan8TOjOsiFbJaQ7LNZuLPyOEy29efaJSMav9+0oSlCbMs4wbBN3xZ7dC9Xk0seJx1GsV
	 VCKc/jZkZj6bGlGdKy69RQ5+kSdGXWdxtJlxkz4dpfmL3lZSMqeRvGfAxY6oraTeRxkafCdxHkEd
	 gcVkD85DkfX5faPHtaigcKT3MjV9WBhO7LTf/ENEfOeHtS+judBmbCmBFYqRpYSemUvA7yoE8gmp
	 4RjShfUvMiz4C5npxysVPzXQ8wyOQ7K24qfMHLr07J0hFQop7OynyzRr+dKmiq/l3LsGR4drosK+
	 0+1pEFHl+W7qbJCiYk/wND0QB9kt0bp+oWczDGOBUy2bKPcX+hl5LjtAC80JN4bYnEurhjnrGZRb
	 0PVrNTzU8oxF5Dnx1VB441Zn6jXaZh6LKX0zzkoiUsfbAwuyTPxe8RuGPTajbsv0snh1UdCd7Zlb
	 uv8adDQ4PwS9JUllF06FqaaspxD0qHbZIP5tbVMug1FjUVy3dtagQN2vtzGJCrl1EDflIXvrbt8s
	 B74ky2xNap/aoOVE4zu1a3T8HbMe/pbhovo2CI62Aq1Xmv1TZF1YWgocKada6c2Lvk+4Gnjw4i/t
	 f5Xj1qtP9tMOWf9AV+j4aM0Otizqc87osvQGyHpUfRL901d4830x/5/6UNxQQySrFtT1lJLR3x6O
	 yP3TqOw6dDUR3I+b+QXQ0UaoYQLU+PiaqZtfMhYRD3YqYcy9vtKCNxDQaDRPr8QekIO1fff28jAs
	 TLiLw2LUYydeKINBmAJ0UKrnh+pBGfngNoC810R1WRCi3DnQ++238H4Xek+DYWoZLF6A2C9C4o7E
	 Ejg0RiDQNtPXbLw28ldrN+jMZXosUf/2K71GlUYvfDotSM5tUGWMNsFNeLztIqxvQniH1nxXg/We
	 Uoomc6Q3e5thqGmq/kaXQUPwor6CDP3w9Ur21BogN05DXwAjctiVdi2F9jLQgghs3LGOsw3KdQlM
	 KnKpbx0lpf18jrf+b3ZP3xP2KvDcYGwyZ179yPk/qpl8MuuWEV7akNUgMM9xQ+A08jHZeL3BfZir
	 M/ub1s
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: liushuai <770722922@qq.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scripts: stackusage: propagate the exit status of make
Date: Sat, 12 Dec 2026 18:48:46 +0800
X-OQ-MSGID: <20261212104846.30894-1-770722922@qq.com>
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

When make fails, stackusage continues collecting stack usage data
and exits with the status of the final echo. This can make a failed
build look successful to a caller checking the script's exit status.

Save the status of make and return it after writing the report.
This keeps the stack usage data from files compiled before the
failure available for inspection.

OpenAI Codex identified the issue, drafted the change and commit
message, and ran the local tests.

Fixes: 56d4a3814690 ("scripts: add stackusage script")
Signed-off-by: liushuai <770722922@qq.com>
---
Tested on macOS with a small Makefile that compiles a C file and
optionally fails in a subsequent recipe. Both runs produced the same
stack usage entry. The script returned 0 and 2 respectively. A local
find wrapper listed .su files without GNU find's timestamp filter.

 scripts/stackusage | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/scripts/stackusage b/scripts/stackusage
index 56ef1ab67..406539553 100755
--- a/scripts/stackusage
+++ b/scripts/stackusage
@@ -23,6 +23,7 @@ then
 fi
 
 KCFLAGS="${KCFLAGS} -fstack-usage" make "$@"
+make_status=$?
 
 # Prepend directory name to file names, remove column information,
 # make file:line/function/size/type properly tab-separated.
@@ -32,3 +33,4 @@ find . -name '*.su' -newermt "@${now}" -print |                     \
     sort -k3,3nr > "${outfile}"
 
 echo "$0: output written to ${outfile}"
+exit "$make_status"

