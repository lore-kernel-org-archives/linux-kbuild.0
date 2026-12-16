Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425099;
	b=j7Vx+sHGputxQ09HR5xqViNvbBCgEbd6LIaST1CjRjjtRWffvbFECIVf0yL5jtLWkXJK
	 cgOBuclUB8/ccXaZrHofPKthr1QDBRuDigdwonEODuDB+Q24aUc4RLbsk3EbyZRKWKraH
	 j9gc0+I/VXxqWRdkrRBnU8WQFpOjXHMJj3qoK0LkTF6f+KoEAnmyXix9rxNPCzgcXPP+W
	 928ecwvypKrk8L6MIZUJscQFeoQyFlhO+OmYOwV0P9VrBgZPYcgPRXC7fSGmorQ8fmT5/
	 /FLLZYc1JRJdyoM8OuBvprks5EeR7froM+XH8Kdxli28x6USCE9FyeFcEA5ByPLVslw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Pp2Gz7EPdRXUhBEFtU8kSNeMpMat+56BlrcrAdQEo0I=;
	b=OtEEZQ7RKQ4cLh7C7fSsvGAItsXfYrJHEg5z9lwCZSYKIdk+T/1Gj+0mIGx2Qj7URSvd
	 CkpzVruI3GU/EhitcHE2gTGhITJ1As2brTPAkPUOgjyr3QrIVsS++LKrZC0CR6u3Y0c2g
	 WL+ghZLMzjHbpAvEdgWgXqKblopyY9RAaE2NAT0xCQ3eDrG3XTk7Aw2HT3+ELyERiGXlC
	 mg90o4d/kYPubck3QLnz2EqYPF87o66N0Hg/lR+YlH1HujFS7dyFq1CkQdlowi5zkLn9v
	 ojAn4JKLjssWOdS+eDprk/J928PsehscvLpRkhwc7vOeS1TRNfjO7Y15OvzS4g+gXjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L46FdGv7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A93606A31D
	for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 12:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L46FdGv7
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b89ba69c7dso1427241fa.1
        for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 04:44:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797425097; cv=none;
        d=google.com; s=arc-20260327;
        b=Z2tiVDsG7qXhgDrgYxt1XflIgdjkF1CDZJuiU/Ces3jM7sV+ma3ohy8UkHmOdXIuUD
         Ge6zzeMluQsi9u9Rwq0aLO9AHSUGmXYDylN3U01l2F/fNBp/GyR2aNGyh9L9VOUD3CDE
         h9KCrLOUAIaffrw2iDQ4XnU6qEfGf6d9F7HAU6bhoarnrrCQqLSjw6ooXRkbFA26v+jr
         OW86bBIFtnW7f+gwPvoCfHNi35hcb9SL8vXLNHiLm3kZmp0yxI7xFuiJkCApG77sAN+e
         ilD8g0J/m7MSnHSBmouN0vB0kChtlIw4trrPVUfsd0TGM8xEYFhhL+T8B34wN20QfVm0
         jilQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Pp2Gz7EPdRXUhBEFtU8kSNeMpMat+56BlrcrAdQEo0I=;
        fh=kz6mU3UTewE3kvxNN3sRedo/+23Xr3M80+hp2+xrtII=;
        b=b5PB6RuFyUXWTz4iCQ1375NCiJKUC5JktouwDyr2qfN9h6iIM1htO3fLwzv4kRRNBT
         9CggDHnG0fOkyGw5ZWXDL2UITnPiGxRHKqvqrcRJNcPVJhTso13n+uXdVDJzTXKr6o+a
         9yYKib4tpNIuhOiByVjkbnRpJhlYc7TKA9a5ekqH+QWcZSbniykFxaaDYLSTr0kdEjKR
         G2A4jyGYDyCIkvZnWS6zKiByvmMPsU+6rhkLTyAgoV69FFjH8vBArXhs1Va/qvbRld0I
         b9CCebGM5XbLBSs/mmvjkXpq27eENjZH/hvUtBw2rbtXgyvs/80vTkicCevq4cowHVjw
         EJEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797425097; x=1798029897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pp2Gz7EPdRXUhBEFtU8kSNeMpMat+56BlrcrAdQEo0I=;
        b=L46FdGv7rqy7vO9CNtqk9q5DtWMndO2TnUO8/iE5REV/QVTD5NWX9o1lWhKtvvep9O
         zKzxeTCGeyJ6592023uxAsfwFHKxPPTyWPY94s5oTxeQp+rFg0NZYT/KSVIs2ahwBfgf
         q418rZBhyrZ6UjajXnQIj1GF9M2FEEAcTEJ/ss8wU+zfuWDSrgdS4MI8KG9BmwRvkqg0
         dQXKQoHg+pyTqwXeecQph0ppRsq9yKGsykN+z1Iw818ayhH3G/qrOkHAk29QJk+XOU3Q
         fHpZcgGcofeTenSvcqjhbaJppwiLljYOTTDxxj3SoC0NhjynZhJ8679Do94K556RPx8H
         VTsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425097; x=1798029897;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pp2Gz7EPdRXUhBEFtU8kSNeMpMat+56BlrcrAdQEo0I=;
        b=gur8uzAjVjj75UN1cjTfrVJTj833IVEGMGvhbeS/19WzlFsCkCQsQQ25Jn0zlUuhuR
         WHHWJ/B1rI3ctHxBeqiVbesalnf0E/EueU7UtkPHOFbTExtk2jmNgsu0uGlGetCJiAbD
         nIy6cc4nfM8BSsy7yRkV33Hv/pEa5fFAUERUB3rvpoVEZTEFZyzO4WN2AvrwFyiH1z7/
         4mWmilqg5QYpAmV5RBk1/Qx2GLBuENAn3R1/Rej7KEIZXhczrbMJ5BJhPe1xekG8D1Lw
         VX785gHAwzgwDVPjApo08kQMq/39zkLQbiHaPMMdTZgCT3etK0gB3i+vRwVV5Fp1Q/by
         ou3A==
X-Forwarded-Encrypted: i=1; AL+hErGCWzGSRjs2ofVRVs8hDo3KMJYWTyvwHbW+zJpMnLZPldNsqmMOed3N4w37lYNdN2rOx9jTKO7RS+A2srU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdzPKYaKfdQ/fumOpVSp1A6gYpsE13d9/lDjrBIImqMH6dCSCk
	aTZypeHNRl0a2TFnWy/zuyMy+Kg+6ZZPPZKHz793g0ZWHk/Hn1zo7G1yyRL9S8HrfihmZMsF0/p
	BHUdMYd2nEXLIwtDupcjftbBMH/Fuk4o=
X-Gm-Gg: AZFdTZdnyVJSsAAecu0noApTTMgGsNkXfPKY4zn0UhYJhxzREjIC8ZvpujiwVK3JIkk
	18rR2hQP2+wVE7qw25FP/S3/iOisgcGfG2cr+P0OMD0rb/9ZxfOjPxUKwcQTyQjI9Qihouufw+0
	9t512kded4F1c6ht4TRWNt0fWq5kaWlVM4kvI66XUDesKYENv50lSftPGJ0BCENDzcnXPHciXn+
	J5H5EV9mCGJW94aKwSVWHO13m5IUqwx6XYhuMvc+Uog4paxg7lr2AWJunQEsVQFRBTzy6sDJa0z
	IqiUzRcHNQrUpILqOdcIDEKs48OuvIqp8pJeZH1WGs0l7n4mmlFU+MxwbjsKSw3k4LRmae+7z7r
	8sOre1KzbS+UiboKQhcV/ic8a6EXiLMbDqJcEcg4SMRullqrEEYecKwkqR03rG//QnU4so+PGh1
	/C0vy4grldSQDV4cQY1twB/dvXT6aO1jJSuTYghCHEzT4iEs7iBwTR95P2OdeAjB75KpOLEGola
	khLO8WFWkLGICOhcWjNYZ2m4fj+IuKlFLMaRw8VdlKdndAxNlqkSLo6cv8V9zzKbxELPUwOvrM/
	UwrDHuoarnBR+xjz8g==
X-Received: by 2002:a05:6512:ba2:b0:5bf:ce24:38c8 with SMTP id
 2adb3069b0e04-5c54c025bd4mr955408e87.4.1797425096708; Wed, 16 Dec 2026
 04:44:56 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-kbuild-python-bytecode-v1-1-60130d696e6b@weissschuh.net>
In-Reply-To: <20261216-kbuild-python-bytecode-v1-1-60130d696e6b@weissschuh.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 13:44:45 +0100
X-Gm-Features: Aa3M54oOaRQ47foG3kM09ImT03pxUqrN6mGHvtk_TiI_hZHfzPmJuAxMN77HbZo
Message-ID: <CANiq72k3jce1dim638cJG88AhziLgjtk=Y9x+jfrGaSh-_cb2w@mail.gmail.com>
Subject: Re: [PATCH] kbuild: inhibit all Python bytecode writing
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Sami Tolvanen <samitolvanen@google.com>, linux-kbuild@vger.kernel.org, 
	Aditya Merchant <adityamerchant08@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Thomas Wei=C3=9Fschuh <linux@weisss=
chuh.net> wrote:
>
> Use '-B' instead of exporting PYTHONDONTWRITEBYTECODE=3D1 from Makefile
> as it is shorter and also obvious where to place the change in Makefile.

We have `RUSTC_BOOTSTRAP=3D1` nearby. There wasn't a flag for that one,
though. But it could go nearby if the env var were preferred.

> Also this patch should go in as a fix.
>
> The Fixes list could probably be extended arbitrarily...

Hmm... What do you mean?

Thanks!

Cheers,
Miguel
