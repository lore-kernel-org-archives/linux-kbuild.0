Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796425690;
	b=ilwz5KPgz8WnMRXnZQyj1qXuAQgxcE/ipGt02rs29LIRRc1rqEthy7YZPjHcgkDqZP+C
	 BBpYGCmfmbiUOtVow902Zzfv35ku6a7DhI7MLZ9lVJLFFAF3KYJHL4c94Rk/vVAo5sG0J
	 pLyTlgtL63gcwLd2z0duTiiDKusluJDATkRkBc4PZeJigjWjIRaKUo4KJrUWS5wQuN6dQ
	 NDDuB/5J9Us/8W3KF71mLLy//AKq7TVPX2TzJnxNoc+/8pztXpG+vUkbzzbihvtKqHErn
	 7BW7Bp8F44f9dTLlvyqrbO5Gm0EV+vaw9OwH1thbnNyxRnCWp2szKf914oxWYaUX1ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cpg360IEOeg2yrF8AfCkYRIlFN1Zc0cXBKW7Emgo18E=;
	b=4SipFwVQ1sCwijZWBjHIE8fHOhd1H4uQzMabTa4Q1i2rogM8uXaV4QdpXDescIbQdFNQ
	 5FliPmQqaiSOoy/hbEnrvNGtBVwo2K0KuNInERH5spEPJ70Sps1hmUuuVxUy897mL9ujq
	 7GhrdGBlFcUnn350e9gp6Z63IPp+1xKVBfOUx1bsJ/Ci4k2XE8yh1mznl/VGcOulDJ8Nb
	 hUOYRPvRdSLZlvSp8XOyFdEgc5Me8LyfAfQtuv0THAy8kuM9+QWiPFFbIudqKi+FT6Nl6
	 LclgNziebSVXGtq85NFnJlKfAHoC35MWznSVMagAt2Zl1OISFLUEMSt7OYVa0MZLeVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="dwpKbzM/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4DD606A322
	for <linux-kbuild@vger.kernel.org>; Fri,  4 Dec 2026 23:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B4DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dwpKbzM/
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921365696d9so11053876d6.1
        for <linux-kbuild@vger.kernel.org>; Fri, 04 Dec 2026 15:08:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796425689; cv=none;
        d=google.com; s=arc-20260327;
        b=NWN9P4PSg3FjiCD9BDIUfzcxWIXr+8skIJ9FHDTC0IuSukks75IwejbVqEGiRFuBRH
         HxUutoN2oBi0wjLcSxVQM5PfHzuxVMsMZ4t5TYBGEpWNpBLzga5GFUjD8TWVwWC9mtLq
         As9Pg7duaUTLhatwKXU7Yy7hZf6jGTKtBwW610N2aj4OLrgz6YMW+6AXIhy/Vks6ATog
         xBWNZ0KCMOSLpe4/qTU6xG06CTXS/RMizXI19dxiEIuySFQBq7Ki2POg64Ck6VFOtZiC
         utSzdWRO5TgyNEoHFA8TGG1y4S4A38ZcZ5zaBdpLWnenQ4AvigUyfG7hCb2irYOsxiUj
         N6oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cpg360IEOeg2yrF8AfCkYRIlFN1Zc0cXBKW7Emgo18E=;
        fh=z4BHHYfQPHdVr+plMs8SP4lDAKdmFq/Og1xkLwW19h0=;
        b=imwOniBTVAPCHyEvHBopJqFUp/Ur+2NrXpARw2G4RGZ/JW1maKQgI2rHM3vjF4hmkK
         Yimy+hfPyDpzpcOh4h0xBLNG57kvYxbGBARqjWrkAQ0LXwOoO6nl20A+9WfvfzqGwtLh
         Ylh6Db9ewxjFED5YkDcDaq2vQCBfSTBIWG0i3j9rarhzZa4Z1cvN4OzzKFXsh5ukRv3c
         w6BZVD9ZrlzkSOwtlG6GLyOmzSjTJFTuK7iH3yzcAzt45UV9sjZqS5Q4JDnLKWDQnEDf
         r8w6af7Tt3cIje1KvwvxPKv3gLqEZzaIh2ONf0MJEuzg/p3njTGYqLoqHJAqs9Z4F3I0
         o1iA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796425689; x=1797030489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cpg360IEOeg2yrF8AfCkYRIlFN1Zc0cXBKW7Emgo18E=;
        b=dwpKbzM/YVqRdARyuc5DhTKciO2UCyNyvfXDIwa8Rhq+EfgRaxtCZ5MTu5t9xCgB12
         47oww7b47XLJWU8YGQ2BBxmD2b980en1VHl7qvqUg5tdpi7C2Sfmja45+rTcqZc4Tr6z
         68NoR0StnbWcxH5hzIUm3dmxWUq0iSoQj7iSIXRdLITE/Oc8bh/q5kOm7MhtcZuOO9V8
         0YMhjpB/g0LUQUkHUaI7JbZa6DSeGVhbTgSfkHiidRv33Zu2kGTGQn5nzmNTTIVmUOJ5
         YZFbRvWMVA3e35jTqKEsksPeNaB4mGKaF7M+XyS40I5cyTK3DL6UqJPMzPsOgSdmv8K4
         sWoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425689; x=1797030489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cpg360IEOeg2yrF8AfCkYRIlFN1Zc0cXBKW7Emgo18E=;
        b=CWaN2RFIfAcOKQlKvCyNIBfOdqlBNf5yXu9GuVE8yzIGlPJ30ud3v1Zk2ERlWymI4P
         500676fAzIQ/Cyjwcf1pk9LnDjUimoEsuhqEiB81mC3Ih4wvVOnowZDd7+52NYeVmI8S
         8KLxzrPYEXWFOsHRKDfAvSQSX+t0pEJZ6M5cpbld/lLibJRsq6F6LIGh7HiwmETpkI+0
         Tqn6eBTH2NkKdQWUz8uew2DekJrdwrZPITI9MpPKRkEoaQsTAJ3TBX6oGDil/8pWcF4K
         Yy9V1SYUOinxzas6wKjEOGMos4NDbcm9EriKZfwIVJUyoH83XoOo86MDVsWtHEDSDgtW
         EQkw==
X-Forwarded-Encrypted: i=1; AL+hErHCgRB+7rb2tzMNAOrCDPhoO+AURe/vq3zSDSlq/v3SMq5yR3Ue+W3HRleWK/xyS8o6xo9D0VPXW9GXbdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ1Bsy3PQpuW5UxITCO2nengefkWLJzUevj8A0DnNpN92Dj0Ah
	vzdoeXuPsI002m9ENDx70sQf1YO7ul8apAji5CTOCkOKLNxPXoPhetYsyEeAZhN8Il9/tjtpS58
	TntPENMMybekQ3yc97THwzTQl0gCtO7ZMPqF2Qihz
X-Gm-Gg: AZFdTZe0psUFVJxBHRS2pFzGuRDA2jNfXxRh/Op4B4VM7jRuY5djxnD0XtqxMJtRdNP
	G1jQwp1uZhzOz6LNojeMvX8zbzwMLB1lGJdjTtUreNscXmTJZpkhNNvLBJQvYYz/WhlGlhr9ebJ
	Cp4f9zhv0eY3xPIrOrMbg5aHEVvBNJQqI6A4g7LCwVGZa8xWfwe1uHIY+6zSECkkCPgwsTqRueF
	8QLdixI4V8PUb3GElAG/6QBMVgpqYDGuBd8X21IRLUk8jFKX3+PGvG6n1V6n+gWyo7Um3G3x/y3
	0zL11mNTbsg4wHTyr2FXoXznGZS9ZdkSvPKQwsBe8UjqxXy0Q0LZ2nF3fY9b5eosqLtsDWY70O9
	xMG9/TE/3pNEGAAmP7OVvyQ8Ykp000sNB0ptSRqygUI0pBu71vRsCecxgnt0T7gwT/sH6nw==
X-Received: by 2002:a05:6214:4a93:b0:921:d702:f4ce with SMTP id
 6a1803df08f44-921e2463eacmr54563146d6.22.1796425688605; Fri, 04 Dec 2026
 15:08:08 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203191820.2576904-1-elsk@google.com> <sashiko-outbox-250519@kernel.org>
In-Reply-To: <sashiko-outbox-250519@kernel.org>
From: "Hong, Yifan" <elsk@google.com>
Date: Fri, 4 Dec 2026 15:07:32 -0800
X-Gm-Features: Aa3M54qwwrabrLh93w3pqHsMQOq-xceZTQ4xhof9xZ5dQEXs9uY4DUmBz6aK8OA
Message-ID: <CAABy=s2iGODbNUdjYFd3MHLsTWsoN3_L5=v4aTX_wW4C3n1_Rg@mail.gmail.com>
Subject: Re: [PATCH] kbuild: serialize scripts after scripts_unifdef
To: sashiko-reviews@lists.linux.dev
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Masahiro Yamada <masahiroy@kernel.org>, linux-kbuild@vger.kernel.org, 
	kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:18=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] kbuild: scripts and recursive scripts_unifdef still race on
>   ARCH=3Dum
> --
>
> commit 4bf37da0ae8b1fb30389763a88c140890a30608d
> Author: HONG Yifan <elsk@google.com>
>
> kbuild: serialize scripts after scripts_unifdef
>
> This commit adds scripts_unifdef as a prerequisite of scripts under
> CONFIG_HEADERS_INSTALL to serialize the two targets during parallel build=
s.
>
> > diff --git a/Makefile b/Makefile
> > index 5aac6f1b011e1..787e041b5d7e3 100644
> > --- a/Makefile
> > +++ b/Makefile
> > @@ -1518,6 +1518,7 @@ endif
> >
> >  ifdef CONFIG_HEADERS_INSTALL
> >  prepare: headers
> > +scripts: scripts_unifdef
> >  endif
> >
> >  PHONY +=3D scripts_gen_init_cpio
>
> [Severity: Medium]
> Can scripts still race with scripts_unifdef on ARCH=3Dum?

Short answer: yes.

>
> Adding scripts: scripts_unifdef orders scripts after the outer
> scripts_unifdef, but not after headers.  On ARCH=3Dum with
> CONFIG_HEADERS_INSTALL=3Dy, arch/um/Makefile defines HEADER_ARCH, so head=
ers
> spawns a recursive make headers that runs scripts_unifdef again:
>
> scripts                       headers
> $(MAKE) $(build)=3Dscripts      $(MAKE) ... SRCARCH=3D$(HEADER_ARCH) head=
ers
>                                 scripts_unifdef
>                                   $(MAKE) $(build)=3Dscripts scripts/unif=
def
>   cmd_and_fixdep writes         -include scripts/.*.cmd
>     scripts/.*.cmd                <-- missing separator
>
> Both $(build)=3Dscripts invocations include .cmd files for all existing
> hostprogs in scripts/ via scripts/Makefile.build, while cmd_and_fixdep
> writes them non-atomically via shell redirection.  The recursive
> scripts_unifdef can read a partial .cmd file and fail with missing separa=
tor.
>
> With CONFIG_WERROR=3Dy (such as ARCH=3Dum allmodconfig), the recursive he=
aders
> sub-make skips auto.conf and drops -Werror and -Wl,--fatal-warnings, so
> recursive scripts_unifdef also recompiles scripts/unifdef and rewrites
> scripts/.unifdef.cmd concurrently with scripts.
>
> Ordering scripts after headers under CONFIG_HEADERS_INSTALL would seriali=
ze
> both invocations.

Problems with ordering `scripts: headers`:

- It serializes `scripts` behind installing ~1,000 UAPI headers on all
  architectures when CONFIG_HEADERS_INSTALL=3Dy.
- Running `make scripts` standalone with CONFIG_HEADERS_INSTALL=3Dy would
  install UAPI headers.
- It leaves the redundant recursive `make headers` on ARCH=3Dum (and the
  CONFIG_WERROR `scripts/unifdef` recompile) unfixed.

IMHO a cleaner fix for ARCH=3Dum is to stop `headers` from recursing into
top-level `headers` when HEADER_ARCH is set, and invoke `$(hdr-inst)`
directly with `SRCARCH=3D$(or $(HEADER_ARCH),$(SRCARCH))` (since
arch/um/Makefile's `archheaders` already generates the HEADER_ARCH UAPI
headers).

I will send that as an independent patch targeting commit 268d191abc57
("kbuild: implement CONFIG_HEADERS_INSTALL for Usermode Linux"), and
keep this patch standalone for e949f4c2d6a3 for non-UM architectures.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203191820.25=
76904-1-elsk@google.com?part=3D1
