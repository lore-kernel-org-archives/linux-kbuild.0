Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143593;
	b=dvpD/1ZEvAAEeoF9MlIU3uqftbtNZLLv/GDacdaiumhYto6vIMeVl4XFIx7xtg+Y6KBI
	 TOrpn1R4mTcoqwaVqqdITq6Ln3+ByTayXzUKTt7/w2gfIQeXIJTuEfDsmOsEBzaeDHUtG
	 BFe/5MC9TmjvpsoyfE7FuT0jYxALExnbtWHb/eaQMTLfRw2CkqMAiJzJwbjAMhrz+mvyC
	 NLpncJhbFVjCFugPiKnjZ2AbvIG+CRnU542TI+tGvqfneipY9/refw/cf2guFwZ7pP5JK
	 sjKrAd40h3Y4KYNrYGjXDjRaNV5qWLkSHs4r2IR24Ol2Y9qDIDir+RpbiL4EoovkkgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
	b=t6PS4lGdWU6MyQw2Bj4zpy3PazEVRR54hcYb2TjxfIVuFQqK91DHw78bgVWwOUzo9hJ9
	 uc0Gp0NJLU6SbiumEv/IE298O9gUcYgTzfeRssY54B5PBDcpwQTadM79n4qsk+Y7lfqU8
	 hbPoUktqr/ykw4N+r8MaWfbEd13stMWJ7mm32twr6O+o5/f9yAizUVKP7KI0mTdQC7x+D
	 ITSR4IWO/iSfazOvkoWtJ2tRuspMCp+HhN/UWAMT0ViVZFcHMWueABYmyMUp0kNNOU6hz
	 5pQqGA9swlh1YjCwjpXSkXK9QY1i9q3o0UB96YzTMu9Dw/Rm2bdwSmGnhcHXpQ7c39w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJ0ZdLRI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F6B606A325
	for <linux-kbuild@vger.kernel.org>; Tue,  1 Dec 2026 16:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F6B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJ0ZdLRI
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ab1bb9666aso8981421fa.3
        for <linux-kbuild@vger.kernel.org>; Tue, 01 Dec 2026 08:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143591; cv=none;
        d=google.com; s=arc-20260327;
        b=YamRPjb8q4PVRJiOtsG5JXhVQH/25Fulc0HdYVpn1otFljbG/XuxET8SD8iqDK8aF0
         keYGPO5SNjSJN6J18bYBUoBVbQdJjUkSnzldlmNkcW0eE70llD5PJ1nwIFaw2Rc928O9
         Lwfd7R8tSxKwKGlXRoxavjkC3CFoVorT49VZJ7QPNVDJFF8+tBUfxQZQQBEa9gvres1l
         5mxybUw5O590JmFsjCmq5XKUvxxUYuGiXavFU1ku7E1QrYH8IsrLuV1TZSzrVUDjfBWy
         RQrCeL/pRbqn5vDBXlKQbO5gvAE8ZUJyKrpB/eCayWSceqeT/E9oEf7GuQ34AIPFPhfj
         zhrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        fh=0Q0NwrTmsHBtUDaDjm2nLhyBnEJvVki7p186aEi4af0=;
        b=nRyaZLXcJKJeWd+XS5Ps6a148sHM+yM8AfZBKluSy71VAAk0iKrUUvJIiJTAQNe3Lq
         delLJdQmnj3h0F7kV6PoWXCAeYOpXW2eu/TIMLJiXGLUj1qyv+ZOfsuOHV6o2nrT6qQI
         GWaAFNQVmTHeFhNTEvIIVevYaG0PFmZ9igcrhFK+CHGvV3y5/Snnu+yqAb/c/xsct+0X
         7gWAXCeoojSYUpdhueYKys2F1nr4f4VSm3JOI88e6HftXjTFiaWUciHlYqUq1e29jMJ1
         vH3vX17Qnd5oWHjkMQtZSM02fFidLb/9eAbzUzd9DswtdDUOaB7JMEfl2QpjQEXSK+NI
         cDvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143591; x=1796748391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        b=JJ0ZdLRI8vFo2vbTeadBFhIc0W96YHk7r0r4xvGZhKbpGEC01hMQIH0vb1PW289Vq0
         ZcIoxWmfWb9y9THboGkfguBiu2FN+irUwxcrK6OdKw8ket740zgxa0oBYs3Kw42lmhgm
         HsCh9FhsslNYLjd6DAmKRwlVqypHZa+0PV6WgPH5/yKiWg5nuuJk7WmeJzZkly08LpRO
         uFoSUvp0rwdFs2QvU3bjJ3iVGQeUAof1IbxCOawQIciEHSQaJhDPYiGEYURGLg4v0wtI
         qWnny+G/Pktg18k38KRSV94dO6+fccn04HL2qpg5f3EJ+D9Y2BwcLVus5faZt7GEJjR2
         O8zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143591; x=1796748391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        b=RskTcb9YB+U6NjXa3vOhVnAZA0Uki3tPOB2BA2ydzp0NP0noBeDzJseJn80OYUC5Cv
         TblU7ZsHCT8ALBFClxtiNZIEzc6QSeZfsjCb5NkS2YNIIDLZbgl+0wuZjzG5tcp42ZlX
         VFbogwBvs85NX4IhYl/Gbuu/o6ObYM3CJUW4RkYwnGknUXrx1s6SkI+ROEzn8ZlrSYVe
         ZLC62p+d+HFDfA3Pbhwb7v7RHAJezUmCaBaEcrCXSnFyvVLMi/ZVcYXxV3NO9xdy9q9M
         wXu6Vm1kajgf91XonoBut5xu7soP+4ul6ZxddEUw6Ms809jHMLL1/7SFJr3sbw2JR1az
         sEcA==
X-Forwarded-Encrypted: i=1; AL+hErF21qatfetZwMf8rkcYR/EEQ36pbz+RINX3RJM1HcQzJJLxbseqJn3hDQzLt1SHfTgVEg1Zu4+TAnlTNgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wlp4mXBFJB+agdvsyzuse+qCnoAjsHBGaLOMvH1juZQ62NL8F
	d9HZdNqNLooBzbnPeODVe7QrnKRvwrTh9tXUpFtmO3JDrD0ZXuKbwq7DQhE+xMRo4NhC66Uq5dL
	k7hJTgJbriE9NLSOA/kINi0gKddRkdzY=
X-Gm-Gg: AZFdTZcBWGh3AzBcWkrLqt2r3398jmkQyJCm1eX4yejJ7Us6fFm/zIAypbUxtvt/aTy
	8Lfr2nx0pSDrrIcmNQtxXKLvKMrFdFL98g6pMyivFJG2UBQkgQ18bTrZcrTzqbO5xdTLDc/pGNy
	5jJ9pVoOLkheJbCblreqSx2okRQQ2qHcookdvoe+bRKEGB/PvneJoCMeKmNRscuedNIwSiR1VII
	2+4btozedzrrucWs44mE4GkEoBFl/pZLH5Ij+rBKl786IaJ1w7bc2tDjyCPKRnbHrfxpgIXu8Ej
	yaDaU3qsq+a01vyP79bY2BHGM3MvlbuJoGIzHZyldr0KhAoMF/Qrm3C41kOFJY9nzi4CZ8iECQ7
	jvBZY3mGPwIqK7evTWOuNEz0pIbJ8U/Wp53kHdk9ln6OR5KRx5fbeYhBDxq56cfkZ2kU5G+3hwP
	kGxKPZ8+okxOfAwryfc+ikm2tM1DG9clHLug5RYxXME7shMAOuBHnNNy4Bpxs54qdXIdSm5KdGl
	0/iikH8/4fpJ6H3olT3yx+Dt2Svpf46dc5E/upy3w5XKscSKoSvsKzDbYZmDlY6TrJu+Y8wAvz7
	mJ+lSrO4fmmjTJMDAVM=
X-Received: by 2002:a05:6512:6313:b0:5c1:ac32:9904 with SMTP id
 2adb3069b0e04-5c1bc80e619mr12075464e87.3.1796143590373; Tue, 01 Dec 2026
 08:46:30 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-perf-rust-bindgen-drop-legacy-clang-v1-1-dafbf8d4d3df@gmail.com>
In-Reply-To: <20261125-perf-rust-bindgen-drop-legacy-clang-v1-1-dafbf8d4d3df@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:46:17 +0100
X-Gm-Features: Aa3M54oqdM93e_u9KveCQpIxVOInGJpHTFQX_c67NJjO7V-8Hl9B-CvS_eK6TqY
Message-ID: <CANiq72k+XG0F=Gs443eX-zv9N9U_zXKFxh+BDBZ3uE-UAUZ5uw@mail.gmail.com>
Subject: Re: [PATCH] kbuild: rust: drop the obsolete libclang stack-init probe
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	rust-for-linux@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 11:32=E2=80=AFAM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> For Rust-enabled GCC builds with CONFIG_INIT_STACK_ALL_ZERO, the Rust
> Makefile runs bindgen to check whether libclang needs the old enabler
> for -ftrivial-auto-var-init=3Dzero. LLVM 16 made the flag usable on its o=
wn,
> and the Rust toolchain check already requires libclang 17.0.1 or newer
> (18.0.0 on LoongArch).
>
> Drop the obsolete enabler and the bindgen invocation that selects it.
> On this rust-next base, median warm make prepare time fell from 0.72 s
> to 0.49 s over ten runs per version on x86-64 with GCC 16.2.1, libclang
> 23.1.5 and bindgen 0.73.2. For both GCC and Clang, the generated kernel,
> helper and UAPI bindings matched byte for byte before and after the
> change.
>
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
