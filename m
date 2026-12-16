Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424458;
	b=qSKuoZ46gLNNTTkJLv10uGb0XIgx4nKz3TvI8tBVGs2WrWIQMChFIXENb5WhufZuIQlK
	 duTuyNSGymBHpCvs0EHkZ6DeXNSi1KXAf2eBAp9WdQUZkzZrfK93ELbDaSeDvgrETRJyb
	 +ZJovxKsCJSyG/fBchKNxyHk4sVPwhYZ2Rwytv3a9/4zqY2pbIv6uZlIfI7rm+zvcSsLj
	 u0csFM4isrgMEH7pELLM1zBmk1c4c+3af0CboeJ4L0KZTpzEs8MQjlc2LRdONHgRcOPx0
	 yk5dROzQ2iM+WvlQTbU05J268/1jl+X0z0pUwit3ix4CMWvcRhxekY+gQLEQd8Mp3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tej6eyqtvE4nOHRKRXl1zGZx3fRjUYKwWxcOBmjjcDs=;
	b=ykW62sBDEAc3mZSEUMEOELHkBHy6N2583qs8EP/PebBRMx7ZpNsM8relatp+30vB11RH
	 vVs+CONzs7NAyCG+GKKR4X+lDR5+iXIhgoXywRcd7Fws4k6uA6R0lAu294TGaCGxs88AT
	 QyCcsSskJT1Ntl8hkefM7hW3ReMVYMqz0V7zCgyhlJsp8UwgG5ZwUo7bU5MJvXZvE6qQ+
	 rMKRF43ok7YFVXZ+JyksE9HmeCf+Nn5rqGYxJpES4i8Go7CG0Yn+2CXz/R5izEF0ztVmK
	 CTux1cGPHIEHQD3flyS2F3QFTmgmyRZ+CfQVH6JoAL0EQ3C0PST+j2t6I0oMlVvcSeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eA/Bw62Z";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D0B606A320
	for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 12:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D0B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eA/Bw62Z
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd84544573so14423225e9.0
        for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 04:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424457; x=1798029257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tej6eyqtvE4nOHRKRXl1zGZx3fRjUYKwWxcOBmjjcDs=;
        b=eA/Bw62ZfsdrT+aW59GLEhmn+bJRqNGoj2AE+DZsZseeMKrGlnOcXI9gLjJfY5r9Se
         lV2tB9NBk0jhhV/OHMGDMEhk7OZd5fhXEkxCt9lHZztPE5crN0cGfukJdteP5HMeNpVQ
         fvOfR86vsfCn9D/24W4pjwThGeO4bnTwO3AHHv0EDfNAo2zdKrJzd1lZMNNB8O1U+SCD
         qRl1Vyx74H24WS5A3DSZWBpKqYwrwyTX8Khsm21fVX1mYlxBr8rBfiE6d5kxKLOz7blQ
         /lcd2gMz0Y3M4m39Pxp3oDC3QQvKiXQ50j97tibvOUaOyCAvCnHwZxKnsaqMZ+SQkJEM
         FBjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424457; x=1798029257;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tej6eyqtvE4nOHRKRXl1zGZx3fRjUYKwWxcOBmjjcDs=;
        b=Wa4EyvIVmVWxXVyxFYnH4xu9jg81hgQfXFe66dmRTMIQH//zrC+hJvOgXiUHHQbbNv
         rrWJ7ADQLGN9u3SLMrkjGQCrwj7DLp71oN1CqgVK86QRrg0C3Mc54gX1cqkQUWH8H6BN
         ipe8FGe3WqCeMU77VM+5DJUvO8V4iXvzxfWRtiFzhyqdTE3itENme6bfFf2/32ggLAz3
         hdnIZ0jqTcU6vb/Vpb6KxoUcyFBX5tXksy9HBsVuRYz2Ygo82m6MRoTVW3JpwL6809Tk
         RxAXbTUDTI0ck6OBJRegZrN2hgE6g5aORMRH2zefZ5fGBLBEhNA/bN6t4m2l/DFK90GF
         Yzfw==
X-Forwarded-Encrypted: i=1; AL+hErH9luTt2i5phbv7tj58g7Qh5TY/I8zKWvB20SUWesWf6Tdi+EX5uxXDv+foTBDoSZlIg4TmrXkfVOk022Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFr9S0p0cILQyk+uXpS6jLO0JMKP0Z7nlbD2E1eVW9NLy84FDp
	srqihJzJRgCjj/GqVIlrkjcU8hmhsIswaazrhqN5FMinAU7QQiDe/Idj
X-Gm-Gg: AZFdTZe+rOFQcrF1q6rRnkAPn2/lazABBRLUKsBl+vFK++tPtDjn35aZmYh3HFXhLKP
	FAbCdi2rfBly3UO29WeOpxcA41p7c4QJsW98Felz8ZM1dChqzxc+2yvasB6cUFcYr8sJ9aqd5KR
	p0E3V8EI6V7Y9FMrXUwUydHdHjfzLtQykmTl3UX9DCkb4CD6PItGpIE15k9q3rWKHnw+lO6980u
	9co/PalkbdFNHueZeP1SGlLWdAUkK93/HtjmQIkQlqVsvGV86VdooJkP90K1TYkp7RcxWlyGlRz
	g/vataqdNXwDnEXFt9911/DrqZaIkanSFiwhoZSL6T1KFNtpeoYSQtYSalM3XNpSctv19vNKx6g
	JHvmxEizGhWplj7fIP/q0QyyxIgbXGa67cDZ0bog8WEAN1QiH7RYv+CERbx6t0lmX2S73xTlTaf
	S9aV8p9y+3pAZ3MsVgJo5MCNHeDY0NZJWniuKc+6B7onfAhEWAPR16kX0r9oXbo1X8tqGCspK0J
	mCL+cgLFDlRuUVKu7+EhSSqh7g8wkv9AIEsr1ggkBk9TRHtgxdjBKU2ZArxrpHSUxJT1VPPiYkw
	8PQdkVOA9Xac6uRpWsYrkYeB7d72huR/TvnPAPIQ4+OUMhGmljggL+WPBtsi3TDP1Oq6At2O7an
	rSS24Qpjv5PRWKeYcnDXebTc+I6whgrRnlKbqFh/JdoPM+SA2C+qbpu+RNwV/KT0u
X-Received: by 2002:a05:600c:5020:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bd92d1ed9amr47089215e9.12.1797424456365;
        Wed, 16 Dec 2026 04:34:16 -0800 (PST)
Received: from localhost ([45.77.58.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm136134545e9.0.2026.12.16.04.34.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 04:34:16 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Manuel Ebner <manuelebnerli@mailbox.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] kbuild: inhibit all Python bytecode writing
Date: Wed, 16 Dec 2026 18:04:10 +0530
Message-ID: <20261216123410.51775-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216-kbuild-python-bytecode-v1-1-60130d696e6b@weissschuh.net>
References: <20261216-kbuild-python-bytecode-v1-1-60130d696e6b@weissschuh.net>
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

Hi Thomas,

On Wed, Dec 16, 2026 at 01:04:13PM +0100, Thomas Weißschuh wrote:
> -PYTHON3		= python3
> +PYTHON3		= python3 -B

This breaks "make htmldocs". tools/docs/sphinx-build-wrapper takes
PYTHON3 from the environment and, if it is not exactly "python3",
passes it to subprocess.call() as one program name. On v7.4-rc7 with
this patch, "make O=... SPHINXDIRS=kbuild htmldocs" fails with:

  Build failed: FileNotFoundError(2, 'No such file or directory')

Exporting PYTHONDONTWRITEBYTECODE=1 from the top Makefile instead
worked for me in both cases: htmldocs builds, and an O= build that
compresses the kernel with pigz leaves the source tree clean.

Either way, I'm happy for a fix here to replace my jobserver-exec
patch [1].

[1] https://lore.kernel.org/all/20261216110216.30177-1-adityamerchant08@gmail.com/

Thanks,
Aditya
