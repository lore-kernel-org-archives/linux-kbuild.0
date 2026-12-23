Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054220;
	b=sb5lUVLYLTxIhQ4WGsEbCmh7wzAAOWJFDm43psUcLS5twGv7e2tjHsKSHqUJ4Ak64Y4V
	 OnBSJ9ZRqjF6A9lDdJEUjD8ToXJvawbGWdQFPFxGku//dn43B3IcdlNOzmv6G4sLLyhUC
	 PAEkCFYOjXDncj++Ri0qG65r3uoRwBiR4wDtcRNOAQ4pbHRxKfZziw8PFQNzBjirXAG7D
	 yrIg9ZsFhcHDHTHS44xAPPNtVnCYOfHlkLedkPXqe0KJycCbuXJGnWViXWrJPj36Chlmd
	 Q+XCYKK0wnFWqJ9fnYjUnP41oxCmXZexeRsIdYein48viW6Oj+8K7rlb5vypTPwnfWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g19QTrHPRXSlP9qy+JkrH/1rHQMAUtK77JY3qITeSs0=;
	b=reAGTLJ5NKWuMmjMU3mWMxucTYJv17c3FKzFc0DtZ9VTPvPH1+T05KlrnxoXBIzV4GbL
	 G6LSyLm9IC9BPaXybSIprMc38hIyLawOK6anaFJzTRgWOkQJ6QCfcmDzr6zU9KkH6oQk2
	 FXI5p5DbIB6jsigu0PKuMSXyX5IGmjtYSUv0KkxX8Q5wzqXK8P56HeeMueVvCBUdLhmza
	 jfQyfrXgETG0XqWot9n6+CizwFNCfoQza7p0k+biFNFE1H0EdnvgCa5FT4ZIqnEvDxJlH
	 DNoDKZvUCqpcFz944wVp+/aC1tvvFXhfwfQoPlW8kX8Oa8ekqH0DRKTFMyTg9m1Z08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxGmw1cR;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A96D606A31F
	for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 19:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A96D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxGmw1cR
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-5866c498471so197544b6e.1
        for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 11:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798054219; x=1798659019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g19QTrHPRXSlP9qy+JkrH/1rHQMAUtK77JY3qITeSs0=;
        b=kxGmw1cRTpUkyhbTwn4vywpNuDuuvxQVtDfYokNqWxO8JoMOHfg0zAdcjbUj4KC6L8
         3vw2uQzwpXOkB8PHfpXdP43udgpZXiFlCCqTd2rhSFqf/alKD5pcQlVTuqN4WBDwYFRF
         z2jq3lmHqpZ5EKcEjPVriaLNjVNYYo2jsIsZc16r3VjdYcNkRDnep9bfTkWBxhJx09IU
         IttAKXWiL8+tBFB6odUcWOpo+pfCihERVlRhPgqdsPstlquX7tIOSYPnzl/fGszS6NrB
         DAphPCS/SJ2tcHR4FOOG4fCCFb2Ib3darFFMrGq3qJhiOBgZdpApnvAD7yUJZ/vj1+GH
         WsDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798054219; x=1798659019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g19QTrHPRXSlP9qy+JkrH/1rHQMAUtK77JY3qITeSs0=;
        b=OWARMrFiWWpbunTOkU4PokKucJ/nuX0Irxxregb4mskedmy8mQFmppKqJWxfJChoUB
         QDX/26kWD94aMUt0vV8ZjGwVh6j23esV8GE2CCo5MSRsKKfMm0AA5XDp/t33WEpQwLev
         3yCTffw3lZWbrKX0IwD3QLU/yOauExjlXSph6d/8HjGhS1XbDphZ4Xw0wMn+Fovolanb
         zuVCfaFKupPWWGTYy8RSze36LRFlIFa9WYI8cEC9EmagSZxuMRukoPdHiiimSL65yV5C
         BtR8ydrEwaPqt635xDjFJs74CE9lKKbZIkMKdgiAt0jQDTcPqm6wVRM2u8xfccyiSeDa
         xWYQ==
X-Gm-Message-State: AB4q+uEpi5juG0pi564G2y2UPnKNboGkMHIACvlORkSWNx/LzCmHIVXG
	2Gw/VNYduhnxe7YHwWgzHsF85s9gGFGtVes2B6ho9NE8nKHbT9bMApiH
X-Gm-Gg: AZFdTZfy8tK8uxp8G74520p81Vha+AUbVhtuHSQdBV+5M6TI1Quobn0llXlVxRSRjfV
	EstCvMz34q67dvl7nrizFRmjg2QCyVqAEtaDUCB6zbs1e/Dfm6E2JvKjwjuo0quoBU1p3+rX7et
	i1QPUMcKOKpGFt2HnfEN4rfuKW7H3BtSePUCGM0IscIBoacIqvaocUVT6GtWtOKsmGcPQGIRmf9
	Vf+EQaucRXNu3T8ICDfm6Ey0sDB+5CZcBb/SicMz/JRMOq2x8SeAGJZCLZYSDpdOsYRqB4Yicnq
	LvuElMXzOvUTpmeCSSd9NRzsl5JfRtCfVHqhGeoFHjWzOvT9SZg2fJBSiQxaagQMe3dRS0jZKme
	lk2wmOudRVwdUxZh+qfCZjhkyIklpiWZhNOemM/58ctHGd6i4gbU/p3Xjvz+yv+2pJFjO8GJmOe
	INW+uA5622HfxAtjtu8JZTPCX8k0Zs7rMJJEfATIQ9gXfhjo8SHFL9nYs6kzlvDyOTFm5maPsZd
	Dq4JKcpdN1v3AGX4PiR84KmuH43JGJvV2Cw7O3+XmksJjFGANQr7sEgw47Hx4dG60p+OluWHVHh
	IUOTnLcaqDZPyAN0H72hqvvcn3TJ3fi4BhyG34bZ4kGGkrP5v5wHqV4I+CbBhlwzb+x6qkNphug
	jnVmJSoW7KL0hbdMAWyuH66WpjDH4ZGD6KapenzNqtKxjEKBjsvH6HrWU8LKJtRKEM/MaSZssFg
	TC9PA=
X-Received: by 2002:a05:6808:1246:b0:573:30a5:f24d with SMTP id 5614622812f47-5899d4b85a2mr5045392b6e.17.1798054219273;
        Wed, 23 Dec 2026 11:30:19 -0800 (PST)
Received: from seth-starch.home.local ([199.244.54.128])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-589c14881c7sm4405655b6e.7.2026.12.23.11.30.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:30:17 -0800 (PST)
From: Seth Langer <langerseth15@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org,
	masahiroy@kernel.org
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	langerseth15@gmail.com
Subject: [PATCH v2] kbuild: quote variable expansions in scripts/build-version
Date: Wed, 23 Dec 2026 13:29:47 -0600
Message-ID: <20261223192947.11304-1-langerseth15@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222023407.41401-1-langerseth15@gmail.com>
References: <20261222023407.41401-1-langerseth15@gmail.com>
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

ShellCheck warns about unquoted variable expansions (SC2086),
which can cause unintended word splitting and pathname expansion
in the general case.

While this is not a problem in practice for this script because
.version is controlled by the script and only contains a number,
quote the variable expansions to silence these warnings.

The warnings were identified using shellcheck-batch (scbatch).
Codex assisted with regression testing, and ChatGPT assisted
with the commit message.

Signed-off-by: Seth Langer <langerseth15@gmail.com>
---
Changes in v2:
- Revise commit message per Nathan's feedback. No code changes.
 
scripts/build-version | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/scripts/build-version b/scripts/build-version
index 537d45815083..69bb7104fa80 100755
--- a/scripts/build-version
+++ b/scripts/build-version
@@ -2,9 +2,9 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 prev_ver=$(cat .version 2>/dev/null) &&
-ver=$(expr ${prev_ver} + 1 2>/dev/null) ||
+ver=$(expr "${prev_ver}" + 1 2>/dev/null) ||
 ver=1
 
-echo ${ver} > .version
+echo "${ver}" > .version
 
-echo ${ver}
+echo "${ver}"
-- 
2.98.0

