Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160663;
	b=qyeOj/tUw1LJxZL6DkCZPMSMA6sV4uiq5AP5i6hZYEsZlH9Vdb4MJLhqjULDjxtSkE2r
	 XtzWa7idbMl9RrQ7s7lARufjPVROJUQqWnTfOaMfgUgs3hjwM5RGnAw4ODp5G/cdUqaC4
	 e738oVeaNE+ntbpYrWiSgnBHFeqkoxOOcGrlxH8urUuyM/rAsnKNvSMJJFwPwNArCvKG7
	 W20QNN7tcKHOMVMbbX5LBQU4Jj8gDoRLrx+DgqhvbvO5QCrGOy2KA3OeFFX+UEr8eoFgo
	 DkymDONgfFb0la+15R1FSCIdgNV51SMvwxBgZqBH3PkImV4j+RsKBfyHdxp5yOO5/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uI9DWwgrSdbNTZZroMZXsdm9FcktUYGL1bdLXO/IpLU=;
	b=WdSmK8M3+V+i1bo6Jh7CSXvP+qvvIE46cZiE1GjlQL7VfM/K7f1zO1ZVm82qJG8lSE1w
	 411qKno+hPW+euaJzFL8D8pGEuI+ptaEIjMsZBnu62uS59/2o6QHTcgSuDBORfG/Gj/8t
	 3VIUmkh4/1b3FboPLOGtcBUAtfD5BL5/h74b76AkSS/+lbiF+dCRW10SM0d3IC02XGs2T
	 eakSQaZI42OpRmTxRCIcF07ofYcyMnLPYxeoCdAiT8WybWGF+hpa7SPzmJiknhrLNFmBL
	 NZ7Jidmj7X4f/YRUZOeYHznlp00Rxf2e5FhptEIJ/or9mxjLFIoYPShGuDlfgpXfigQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hWs6/BkQ";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAC1606A327
	for <linux-kbuild@vger.kernel.org>; Sun, 13 Dec 2026 11:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CAC1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWs6/BkQ
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso10974145ad.0
        for <linux-kbuild@vger.kernel.org>; Sun, 13 Dec 2026 03:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797160662; x=1797765462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uI9DWwgrSdbNTZZroMZXsdm9FcktUYGL1bdLXO/IpLU=;
        b=hWs6/BkQdgqegiXarkfucaOozX9N58OOs52oJTtf4HP39uas5UdzoO0Mo0LjeenviN
         0Vim4yDlG6+AA5CYt9YAR1cRkKFNnfQ8Xiu1ckDYBVvrMvZq5YO9fV8iZ36niLxTti2Y
         XZdGXA8sVCulMyu/FnXuV302adI83b71ov4/AhJcg+3I1FHCS3D7K9ZF5v5UaqNO6COE
         0XaeSwv2v3nAqBi4RMxQquHfAbNuS6e84mkAx613hOglS2M/KysPHXCPTsib88qzQj6i
         3e7Wd9AivURFOh8gZc1/6CWElacQTWyXPtXkzfkMceD1IYiiVK1Z5RqKiz82snt8fVez
         xJzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797160662; x=1797765462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uI9DWwgrSdbNTZZroMZXsdm9FcktUYGL1bdLXO/IpLU=;
        b=wsU3IWs+h8kSphhsqYdZGdcnwQ4uXOVGXeq8EV9pvoILKGlY7SkEhhPBSeN7TCU5vg
         DpoafpbcJUF3SL9+G6r/HyX7V6h5LNybkLKpRZK+imTZeIiupqEBwbf90MrPg1SnOa/h
         6r+JeqWOtap+CCPMJZFI04AGYu6hc51g0PV65f8pMukhG9brhxp7CCrCnLi7qpf+qMD/
         /e2wwUXIO2BLuVomj3MmGaJ87LK0JiT6ShTXJvn1i31Xz5bme64XgGezVG9qtr8Xlib6
         pvNnBUNbakX2WgZMZKCv+pbdlqLFkPu999QzKVmvSm0QRJivTuIPK8OAwAg1P5DyWDXg
         k1UA==
X-Forwarded-Encrypted: i=1; AL+hErHb7pXNkTUjatRZnQ4LMQNrikhkIG/xFzt+21TIedwbiNrVd7t88pt79BUYO0MbfXfEAYK6SEa4AZFb1sQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7eFqZkb3aflv3XKHu//gV0UeXMyq1Bogiyj+EuZkUv4N5rA6U
	uMhsXPTc6ySsfRLkp6tkEKlvrysziEOROrR213QOH92NnMVStKL4NL8z
X-Gm-Gg: AZFdTZcFgt6QjADTJ06Ht4pjnUKq/pkiPAIaZ33dKSo3GYJXdM5kuB8FaT8wUT/wGvV
	6JhMXKEOK9zde8/su4NiqPnecVMJRSnfiSBsAMkqtsb3qH2xloO7FXwYvp2ce7G3dsdL6NMxE1M
	5BP1GbJIGccDOkXw4HO0vvxbu3F4xwJVgJJJChqo8R6ZDfNO4ImEa+WzlFHQlCozPm3Jz8T5lY/
	RBAMpdo22O6wqTk4ah0WcAdR8kvxP3B+FsrIgp+OwMT/lUVO/9fULbc5dV+67ldvnqUN3gGZOd+
	uyXkVjru4lQWBg5ptuVEWeWd9sV3stPFuS81tSosdeiTbMSiPXfE742PGl8UTeTYH4n8cQIT0Zd
	EJr9v/0ocq74/I5PgYtb4GwUQxwYx+EM4TDgkjsLbRBe8z2LL47TYh+CP40Ayil7bqOUeE1eRn2
	stlHYgfnAodW36uL4xklEeBoboXnOqgHhIz52TodcsfLBpY/7vswNSJT6T6DZiQnPQ+RCXzrhh+
	Dj3viUoAzGdSEflsgDIHBTiD1AmB0bRRrY9ICHzjanh68RSEpi3Tc1PBg15riJ+BPjJe0dtof0M
	hE57IC9Tqmv+ePHeRimTJav6JkCuA0tjotWVhXPO+bM=
X-Received: by 2002:a17:903:2c05:b0:2ed:948:b68 with SMTP id d9443c01a7336-2f49f579ac8mr27679155ad.9.1797160662259;
        Sun, 13 Dec 2026 03:17:42 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c058sm16429025ad.63.2026.12.13.03.17.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 03:17:40 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: julianbraha@gmail.com,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scripts/config: match unset options as complete lines
Date: Sun, 13 Dec 2026 19:17:22 +0800
Message-ID: <20261213111722.41732-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

scripts/config --state searches for an unset marker anywhere in .config.
With the following entries, querying EXPERT prints n because the marker
inside CMDLINE matches:

    CONFIG_EXPERT=y
    CONFIG_CMDLINE="tag=# CONFIG_EXPERT is not set"

This also masks the m or undef state if the queried option is modular or
absent.

Use a fixed-string whole-line match for the unset marker.

Tested 15 cases on macOS and arm64 Alpine Linux, including a config
rewritten by Kconfig's olddefconfig. Seven cases fail before the fix
and all 15 pass after it.

AI assistance: OpenAI Codex identified the bug, prepared the fix and
changelog, and wrote and ran the regression checks.

Fixes: 8e54701ea85b ("kconfig: add script to manipulate .config files on the command line")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 scripts/config | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/config b/scripts/config
index 13b87b7f3..281a0a5e8 100755
--- a/scripts/config
+++ b/scripts/config
@@ -216,7 +216,7 @@ while [ "$1" != "" ] ; do
 		;;
 
 	--state|-s)
-		if grep -q "# ${CONFIG_}$ARG is not set" "$FN" ; then
+		if grep -Fqx "# ${CONFIG_}$ARG is not set" "$FN" ; then
 			echo n
 		else
 			V="$(grep "^${CONFIG_}$ARG=" "$FN")"

base-commit: 1fe824029e30e5192eeeee71c4259ad2d8d64b00
-- 
2.50.1 (Apple Git-155)

