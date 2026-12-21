Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797891765;
	b=3IeVPqgm4U2NK4kNk9yZS927tYM/bWA7rxrfBILY4fO4XG3WWmigtpx4Z0AfvZINEzxC
	 kAHupzw4Jfo3+i7/0MZln+Ls61nWQJOTWvB0WOkisT7eKGmX1JYfCZ0Kbowvide+ymYW4
	 fYU9yfgufwZbMLHqx6mMw6k1/AzZkr0UMQ5mYCmbk7XQiZJs0KmcdsdgHgQ4TBTsuQTSw
	 hH+5zdvDOC+sH+sVJdWlAr+MSFJKyGeHkaB+f20ty/QcBJdwwZrAkiSheflQ3y50p27dm
	 D1is0IOVjvOqAXbSYyz4fr96k5pe/gPFW9jSS/ko5+ETL1PFO6jwXyoKkCFw7Bjsnog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8K8K1LejofUF7p38johmA361w8ALg7Y/b+wHWIENieI=;
	b=TibuS9ci1tlVFx6NBJw3W9MSaS+qDnKGxsTFlYYSVACpfTr6GgtcXhDGYU4++E3iW0dV
	 2PW9NrOd181Il/BWntD5Dw/0d4tBCkE2bm470NK7WjsngpqKTX/0uO9U9FP+Klo8327/X
	 P2hrSIkWUxgE4S+GfKQS0RB5BFGssbDoeOM8gbxYYWrH98rRnpVPvgK1X+Hp+GN589vk7
	 g9Nvx8sUpG7OvhFbdpdXdlfiEhC3h3bd2c46t8rbtRg4vPOEF/z3lNnwSigjhdU0XdA5A
	 l1xkg60lOGQ1RQ/mMz1thPz9+rmnxW60cdxTNEKB0pHF3Wp/gJOq5c+zYAAyTv9pYuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ReD8cK82;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBE3606A330
	for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 22:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CBE3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ReD8cK82
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d155ead749so3805a12.1
        for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 14:22:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797891764; cv=none;
        d=google.com; s=arc-20260327;
        b=oFqm2ltMyAZA/ssAzD4tG/dylHy9Bez31dG82Jc2zyCL/VxKimqS4AgJboT+Mg5Vj7
         5ph01MEk8pSejZsj5NPNgofm7J8QipwgwkiYhUtA9nU7ZJqJY116fiS6mcUh+8q78etc
         RebHxzSeo8RX8KEwI+u96x9xQ6orJQodxnQVrIBd6V2Cx1oBYbXouqYtrdNd+Ruq4UNU
         hGvmdPz7sO+okCVUbbNfhU5QzYBcqcvT4+rg5Xbr7PJkerIhV7TfikOFdvGOqh0bLdJk
         uLgS1+m7lRBUItiCW82noMKSfqiQyP9aRE4ZqOj2Nw+D/LAS2qNukXEswqSQ/jcyB7Hc
         1NuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8K8K1LejofUF7p38johmA361w8ALg7Y/b+wHWIENieI=;
        fh=JyzjuxtpxzkHir4fSBiq1HNF/mMRuZzoDSCwufQu1MA=;
        b=ajE/PvdrzTgml42ysxwSHA1Qpl3XhlFTryQNoWp6HQYYVzdy2/gNo6iahbM4wr9xve
         uzybvW4k6ZnVNsNhpq2oRNNEQN2rTy4w2FRmWfBrq5i0gC12ICWUklC54dpTqBPn6paF
         ILu5Trx72ylIteoA8MnpK2tuo+vFm2xYn0xeckTPnZfMwv/NBmd3UvzbVxJNwZ/c6wRP
         tvtvETzdIQwote2YKhyqEwSX1A0S2bm2o2Dcu/zim1bTnJoXbe76HaRrKYw2qUtl3OLP
         8E6r7w2lyekkPrxhXxtL800tZHZ/W5D2lHQdgRn0rK240ADv7CmfK/EO4Pui2JHiiS1H
         Ed8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797891764; x=1798496564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8K8K1LejofUF7p38johmA361w8ALg7Y/b+wHWIENieI=;
        b=ReD8cK82ug3pqKevvokoOO/fztp3qYHWgKqK6rFJH0evl5tMjNVAWC9aG93xpdpw7g
         iwMI3WxnrH1+4yVfMsHAO6IZjA5uDsJtfem6F3y9KQVKxVWwTcCOOkBEIiGbkk+WjHep
         Nkyq+8e9K0YKRvJHXK3TWGnVpBVLjVvzrEu1+0FHVElvALD9yRoIo++ddd8gLY9x91r5
         OtfvHW2MIRnLvxUJJjSAFLyWYYuQwwC2I5vg7KGl0UqagezI0vlbbzu7xMplx6OuZoJS
         gk3F5LObOJpbHjM3LwiGjcv1DGG9j0fPSYsPIWehCTYhIH73gymTDnU2ZaZIsIGO+6j8
         930A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891764; x=1798496564;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8K8K1LejofUF7p38johmA361w8ALg7Y/b+wHWIENieI=;
        b=SWW3IdjrpvKaKqGhOZQTwOKS9U3U+vzJLaoL5EOeV3VXG4TLXOkDzikTNF+ovYwHre
         7ES3PtOrzuotC5nLmAiw06lQ7xcMWxjiiES4K4mcb3LPU2J322c/YgrQGQIr466XWaL+
         Eugne/BgQCOQXNYExJq5T4DXLzdNPOGQC7ZD5ARAhe0MJHAAmmgNnMttJ1ahA6xQTBx6
         XYqO4PKwMXvX8fLGEqRJZU2TZjzdtHDvPcwBpiOpwfzWVRqsZMJEnpdT3FPddE0CSuuZ
         IptD/i4dyk+go/HQjAsqXrouB2gHllFbFjfsfOrnEyFzMFwAuqr/Cur3x8IgSd12ERgM
         enxw==
X-Forwarded-Encrypted: i=1; AL+hErHrchx5MK1OX75NWtmWcYrjn8RL7v5U9U9eRi0KWxUt66zmeHc//jd7amXdp7wfJ900UhMSno2KT56SFPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2e45taqNl7UsEodeEcX7MQMy9us+1SHo8lnl8h8AgXMLB2h3e
	uphYdHPRZsiJvSUYeWL3GDeyVJKVIkXciXCe3YB1VIOTfAz/dR4KHOkolhoW6TP4/NkKzHRqYsU
	SVRpxaZSUknVnjhhs+8rvBIWC6lmwNvmGLSYrFhZ9
X-Gm-Gg: AZFdTZfrHtaSueC+wyRO94CgduLfXvckbJT4e3wvp2teXFj1PzljFmr9R4R89+uDJ82
	1z5Zey/KUSojtUz5wJBjZvKY2bnG20aASZ/Ic7J7JZ7kkYfozVEE/eKHskxNQptN+N9S5sPreQf
	wVNdkgviyjYuchyOB+5STCIvNX639WO+nWTAqEJrY2GTdwzCo6H8ZZ5H8C/M5Wwmd9s6N9GJDzE
	kiSwupBDDLhoG4++afHXR/o31Ijp/l2pcdtatIoWm/SjYrfZmgiyOBd6D5mJeK06OFjkAZfJi0T
	1PKEHRPitaqNOtdMgpL3A8Mg0ChHYdXPH6QXZ/nRS3WEVD7JzsnNVr98kk+mEdXFjRsVaxLYMcl
	aKh6OF4clcRcu4oNKJX0lPThbr+6lVCUyu31M/238AFiZoISaJWxzONejCj16ZgLRc6H0fQRG7K
	96c2ag9m7K7NRurJQdQSyqK69FhRNpEUV6chBL+kxJ0QqayKpd
X-Received: by 2002:aa7:dc0a:0:b0:6b7:91a7:a637 with SMTP id
 4fb4d7f45d1cf-6d290bd1d8cmr24435a12.6.1797891763475; Mon, 21 Dec 2026
 14:22:43 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218181038.2014416-1-yabinc@google.com> <179762564721.1098332.11013580792314042275.b4-review@b4>
In-Reply-To: <179762564721.1098332.11013580792314042275.b4-review@b4>
From: Rong Xu <xur@google.com>
Date: Mon, 21 Dec 2026 14:22:29 -0800
X-Gm-Features: Aa3M54r8hWkye_9NSvh9iYR7NjTeGdrieOsb5CgELNiPwAONhGmu_nH2m390ApI
Message-ID: <CAF1bQ=S9jdFEtmQyDvVPrNks7mzwn2BmLfzbr8kuE9pdvyZNfw@mail.gmail.com>
Subject: Re: [PATCH v2] kbuild: modinst: Strip .llvm_bb_addr_map on INSTALL_MOD_STRIP=1
To: Nathan Chancellor <nathan@kernel.org>
Cc: Yabin Cui <yabinc@google.com>, Nicolas Schier <nsc@kernel.org>, Han Shen <shenhan@google.com>, 
	Nick Desaulniers <ndesaulniers@google.com>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Looks good to me.

Reviewed-by: Rong Xu <xur@google.com>

-Rong

On Fri, Dec 18, 2026 at 12:27=E2=80=AFPM Nathan Chancellor <nathan@kernel.o=
rg> wrote:
>
> > A special metadata section, .llvm_bb_addr_map, is emitted by the
> > toolchain when building a Propeller instrumented kernel (along with
> > corresponding relocation sections and, on arm64, mapping symbols in
> > .symtab). This section is needed by offline tools like llvm-propeller
> > to generate profiles from unstripped .ko files, but it is unused at
> > runtime. On a sample arm64 build across 405 modules, leaving it in
> > installed modules costs ~4.2 MB (~5.7%) of uncompressed space.
> >
> > Strip .llvm_bb_addr_map unconditionally from modules by default when
> > INSTALL_MOD_STRIP=3D1 to reclaim this space.
> >
> > Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel bu=
ild")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yabin Cui <yabinc@google.com>
>
> Thanks, this looks a lot better to me.
>
> Reviewed-by: Nathan Chancellor <nathan@kernel.org>
>
> I plan to send my final 7.4 fixes pull request tomorrow but I don't want
> to take this without soaking in -next for at least one cycle, so this
> will have to wait until 7.5.
>
> --
> Cheers,
> Nathan
>
