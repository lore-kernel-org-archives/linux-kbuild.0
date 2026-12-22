Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965533;
	b=YZJ9ezvpI89okS9k3uMdvOrfY2ViBtVU0CBwqBKXnmM5wc8bBhzbN2I9BPoSOQ6i4RVk
	 teef7n/FBlp9DwTZ2hsX0A2tkhbSfQqqBt5qqH1MJRa4sTlAegJMivCMFtVsJ2ivb89wx
	 Yx7W9MMlId2XS/LhIV79icepUE1IUR9NXWhoWCM/WatEJnYo90dyuZkk0aap4pk2SFqeg
	 gLdy4n7jf9Tdoj88FE48q0yYx/fOVFiHtCjrBStnqeTNXYDnJCIhXjJJnftBgq0iZJEdh
	 JLqxIINcGbNXwRH9F+5XDsrlRQn3rcX+PK1mM7SQe5dAYSeLh9/8r0E89Xl+hjrxMAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=fbuUTaBy7DQ3QCl2TqdcSI0y4uEpGEd3IAhCZd+HWGA=;
	b=zu74dn2d0wqz7+OEEYZ76og0C0Ic9qALQ79Wd01m3TSrLo0qldikp8btg3d7jIneDvvO
	 jnKSLaoWlZZa2TdHgQ7BVWDgicxCUqeXxVdop9NaYJa6LACPtUsLk8gUpN/d9t885v3XM
	 gyECpbjkbMEfGg9ECL/64aNLCOwL7hRcHSNLPifFvrosVG5cMwDQZ/amWtbmwtInIHORn
	 CNjkbbrI4HzY9mVBvGmYACYtBBKjxrZK0otLUn3u7jgm4StOA3Nv5MEcVlU+8R4ccSJ+D
	 XY4g+6Z5yPTZ1cB+Gus0/x+KXWqcKFwBBEHR1mL/2VXrtLC53X+VsKt0qnE4qSi0NmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPwCeCbN;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAC7606A31A
	for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 18:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAAC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPwCeCbN
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-86653f6990fso387652a34.0
        for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 10:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965532; x=1798570332; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fbuUTaBy7DQ3QCl2TqdcSI0y4uEpGEd3IAhCZd+HWGA=;
        b=VPwCeCbNyqrDXLipAnrK4lbd/87KQyHvnIOWRpkM8/Ki5xiWVbXvVtC3PeWdImHCBt
         wfAnMlgejox7Q3H0ze2jN/Z+INu1eSRbXo8aeXzzz3CO35XgAMwqqy3gzeK042V/vGKL
         XPzliUu65dYOCpzqUtuSrluqYxLHNQRSAIhid0Cc/dqZw3m0eqZVfqs6zYPOwLnzjYGN
         cEgIOdsWeNUjkpRWSoeiWC2Py1TpTdiajVn0M2tUljSmLnhKUWPiC/X7vuVpU8L/DQ+R
         E3Edemm0iZDHQwKwjyvm8vc3PVa9w9HsfUEFy/dwCuxjREV31AoyaBNdXn1AYQu1guv7
         lulg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965532; x=1798570332;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fbuUTaBy7DQ3QCl2TqdcSI0y4uEpGEd3IAhCZd+HWGA=;
        b=rsPTwwLB+ggTVpoRHhpae0NWriGSS0hf2E5ksRCX8gS8meJzXFns7BlvVJRKlXGZAv
         lM+O7c3zJ35Ni0Lgkj8QrzUNCgkqbjkONkBi9thGAssvX7iGLkvwZVKDwyPCic+37M1e
         24IueECKNnbnaXytj9/TsZ2+oRwIFmKVmg84PQkM4kxc6jOFBGq5anVOu/ED+nSnLeAi
         VM7TvTfsedtXl0jtNZhUi5qtDGR275mwFye7SVx3/ahdQsyoc4nHcPaz35LScPz5rxBE
         l9yqO4WYajo86DHIvb7iLLdsVh2H73PAR26ZzpcUoTQsy3UdP3w2VYnqaEvSkm0hPYIh
         vW9A==
X-Gm-Message-State: AB4q+uFu4KE8HVNghwIaD+lm3ug17wbDY5mfDiCYZD/Dr6vGgC8xROvD
	MT7C6rhZb8TW8ElbfChkiuKfFSSbB70C3PitKRItiHOQKookdy/rdyrRQdC6WtZEpamUDg==
X-Gm-Gg: AZFdTZfj+4s0+BFgr3wE8M4Bv65d3dcb8nm6OKOQat5HfSe9rtevbb3Dhf3majk3yAi
	KWQCeWcdMGwltvHsuygs6db6caHs6pUydypobUXuVCfvMvGv8gmSe3t7jPO3/RC31d1iQGSsEQX
	f7ogQuxLhvJyLti7bRzMLzs6x+bfzmYz9ujWyg8sSK3jFEY65eBKrU7FVjXlx6BI6TkUdPn+k8P
	e2Mn57JZ63oUypXM7FfVuReFgEKB53nvz1FogAY2fggRhWIGmi9469J+PzA0aUwe2t6EfVDD2CP
	ChIlxpEKuWEAwtdvfNMWhjLpSXUHEBaWVJXNic2hUv2EKDshGnM7V5wL+BxivBfvvovKSH4dhP9
	0MHQcBMIRpaF/xGCIrA79xb6IcYk1CpV97POjHKoS3Hp6tBMF09PEoXgbz5DO5o+OSHgHwTY5ub
	FWmQ81oRKwFTaAIB7opqZCcuBIOkjwFw+g00aygeRCqBJUvhRjubN/G0SSbWuwrLw5wfD8AgpsR
	/bdO99FMX/GxjvX3nk6LaHtYTIlNU7U7qnczsLasz2aHc2pHiejJ0pDDDqlmb7TmPI38wT3DDiQ
	AjQUWkt42+6S2rf0OIgnmw88/0M/lU+LJd0k2/LRAbOEnT3gOXZY2eqccuD94P+IY3/aewY+ogi
	sp8oQQ4232ZVtsmVIZ+2NungIyF9diPbRj2SfIAPlWMciIzDGEFRLBWsWPWeUnW/h
X-Received: by 2002:a05:6808:1a0a:b0:4d5:295c:a82f with SMTP id 5614622812f47-589a3976294mr2883471b6e.60.1797965531801;
        Tue, 22 Dec 2026 10:52:11 -0800 (PST)
Received: from [127.0.1.1] ([199.244.54.128])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669e8674sm7433658b6e.13.2026.12.22.10.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:52:10 -0800 (PST)
From: Seth Langer <langerseth15@gmail.com>
Date: Tue, 22 Dec 2026 12:51:59 -0600
Subject: [PATCH] kbuild: add usage message to as-version.sh
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-as_version-sh-usage-instruction-v1-1-891df97cb242@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQqDMBBFryKzbiCOotirlFLSZKrjIi0ziRTEu
 zexy/d5vL+DkjApXJsdhDZWfscC7aUBv7g4k+FQGNDi0CKicfrYSKpmdDFZXVWiJsk+1dF3XR8
 oDKO1E5TKR+jF3/Phdv+z5udKPtUsHMcPH2W1KoMAAAA=
X-Change-ID: 20261222-as_version-sh-usage-instruction-c334ded67009
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Seth Langer <langerseth15@gmail.com>
X-Mailer: b4 0.15.2

When manually invoking as-version.sh while investigating
assembler detection, developers may not know which
arguments the script expects.

Print a usage message when no arguments are supplied,
without changing normal Kbuild invocations.

Signed-off-by: Seth Langer <langerseth15@gmail.com>
---
 scripts/as-version.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/scripts/as-version.sh b/scripts/as-version.sh
index af717476152d..d3deb901ab64 100755
--- a/scripts/as-version.sh
+++ b/scripts/as-version.sh
@@ -8,6 +8,12 @@
 
 set -e
 
+# Runs if no arguments are given.
+if [ "$#" -eq 0 ]; then
+	echo "Usage: $0 <compiler> [flags...]" >&2
+	exit 1
+fi
+
 # Convert the version string x.y.z to a canonical 5 or 6-digit form.
 get_canonical_version()
 {

---
base-commit: 72b3a0e6557f818be7b3c23b27c6e65cb9b501c4
change-id: 20261222-as_version-sh-usage-instruction-c334ded67009

Best regards,
--  
Seth Langer <langerseth15@gmail.com>

