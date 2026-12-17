Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548044;
	b=44xZW/y+lSUeBsyj/QpXX4+fEqqoIJEKdJxW6nGPQJxZIA+JJHPP6Ya2T37P2fQhzp3z
	 2CE78qzO1vcsHkkI7ue+faEBruz/fYF1TRBN73fzw+G0tiZBro8brEf1f2XPslzSCnm9A
	 5L69MzyjugBCAyZevKzq8nXrTmKAVp+SRCnoEcyE8PT+stFUzw9Vp40TTgyC+oS+m7DC4
	 KKqdnvSPhHE87iS8d1mhO3efscjK3mExQgrURhhGKQJmkSjvWzUdStAp6hbbACDiuhwUk
	 p+hOGbKe1MNRISw7SsijTOpp5bbH/T3KwELDPdlvqjWt8ggLxSWDwoDIwP4Wlf0kr4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
	b=3kVleSfhdngcKZld3BsedBwVd3iRoI+ilFpdBW8IgGt8uq0NxYuyLHkfGEr3asXc9Eq4
	 wEyvUYCPxwSv6MZ1ZzkV3f6xR36YAxJdMKM4xN7JtC5Vj2+dVb0Vn4SrTAhBRUo0UVxps
	 kLftmh/7KFuFFLH5us+cvzeEhGO1bXwaB1CUbuAoMmf8XdikdLIU/tzbDZVNwy46XQdkH
	 6ziwA8gXLCAmwRG3VSehJEe0qm7Z98PPnueZDF8kZ3I/f0xt6fqL+t0vXVspr+fV2iRKA
	 ycTY8J4gYOXYOvVw5Dps9lznEjOy0b69Dz9R6nXBmUCBgeAgMyqHIV1DYOPLe5KRaww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE301606A32C
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 22:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE301606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1457770a12.0
        for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 14:54:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548042; cv=none;
        d=google.com; s=arc-20260327;
        b=ch6M5C9um2PZSUkiAn+/KrtdJysALG5xo/ojv3ssEkXpMf2fVLTIkChRr0U6F7n7A8
         NxWI5KQ5JhbW5apH01d/3C0Aw+YtfhXbveMACvVpFeh5mTXT7TDhjW21BQfnG6nQ6Szc
         zM28Y7PoCaFa7XPyZmuhsOeXf/hP3sv9Ie8Q0xm7mwi4ff/HvYxOdFdYOQYyBhR2p1zV
         ZyFbSKUsgUP3cO7g9t1D3KHCcTAZ14RUJpvl3SZN0oMJiwKpgewUR79jmXq0d7PpEp3l
         /NSB2QSqlTsxXHbzdkk0xcs/6fEnWaz7Q1NuTdXnD+fGPG8OugMGVX0aouYl56ZuXPA3
         A0IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        fh=AHsjFVK6yUBWyE6JVclDEwI/5yx/12S4Uzae28KpfHs=;
        b=DbTXxFQ2bpuxh5Ul+7K9//zkzzJNRYBJW7bFvsNsgO/TCjcs5a7izwygQQ0ZWg+dKt
         mh4+lAQwLriMSJlAn17CnfUJ/Y266XTOyrx0RCGDDpMb+e/oMGsrxSyUJds2JW+kg2J+
         JNehWn9fJlbjfJAMS+/0OXsEd/PsCsBVajxC9fUk9nMnDw0FeS/YVN5XsM5VOS5CD0VL
         r9b7EEa5mtWRGiKyVw3CwAyGwfCD4F08kAzPasbZ3RBYB8tnigaVzTubdgvaspJxrMp5
         IupixhHjKdYTlt4pjwjM2yed6qxyQpBLmMDDqfghAfLwg8qQX2wzdo6qXZIgbdmvzh1X
         pXBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548042; x=1798152842; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=MogvpL07pnwXrKZFsH/KPgrHADCFei7Z6oskC8/TQbdcHBb1XZ1Vn72MHycqr/BgT7
         1GworE+8d/bujoZgzGjAHI0/uwn1WX6CO39yihFZP4JQy1k3S14TKK3VHiLYNZSb6+z5
         PW0HfM1uKF1KY4uq+qjBc5i5wPVGUQPHzGDzE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548042; x=1798152842;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=04zBVZxtkPVAmSBWsdUdK1dGM7Twf/Ihfwi0Yb0M0RhBbzSgV3VQFfCjMorOz5iEv+
         Stfvh+zlUtIKEgX+1ijne5FBPmcPUT5p7wXcYJdmyumCmc9Auz+O+RPqT03tQlzwPxYW
         0scPlG8zM/ZVnfrumChFFFB6fgw5iQpxbR/vb1OiET/UUXYYjukGxxbH91KUf7YZxyLj
         GY8VNeKxESNhg2CNdY5mLKS6JEX7GfG8K0kUSNLStGO39/clFfekI/YgVsQpR1KaVZW6
         PDCHseiAE4EgRU1jVkCQW+KzQYSOH8ubVaopM+aS84EQOO3mHpTpQ3nnXz27t7TpjBGm
         oUdg==
X-Forwarded-Encrypted: i=1; AL+hErHWrwGUxmr/JjU9XmSmEJySiDcSroWl8fg8DPGXqdw9kM3XYy9uTnVlbUQf5A35YuFaiWnZber74NgBCT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSebKYdKNBXg9/tvoP66RI7Q6lvVKdPlNC0g3LtY4ejZ7CJ4J/
	VYsj25mLepsEoD5Eoa6gC+JZPZ4DpXFnPHZrCvP9h9DjaSRxxILficQmRdWJ+uRvlW83sEtKnZu
	PA7c1znY5yRYSqJeP+LRFC++FKyO12fBWYrCty59i
X-Gm-Gg: AZFdTZcTwTdLkuJ9XtniOBbnuDqQZaqHzxa59Qa+kT6malps3kG+HXRuwHpoqUkDoia
	9VQXdbowjlAFgOzxoUCSeFLuLuAo1RnwaJJWhh9885Cy5DXgj7OFcGuIXgizdaqYz8bFU9dGMZ6
	Wew+iplpxBdo4ttBuki4JbYu5YopPm4x+k4Bb4JAwlsD4Mu7xQ/apNDvljD+zMs0BuVpn3h+Yvn
	gvVtWKezhaWXLK1Tsf1VzhQfSH3RAZeaitU+/gusvlcBKdaTGhjDFx3iX3WULOkXnfYamf8A3T1
	QIoT7EZcl6o6iWsSLwNCr/3MgeBf89ntZZ0gzx2hV7A52FrhEetWAKMLbKtHCbol1wziJYA4roa
	hZjazOhiaUHD3DjToQ6ib+XB4X9gIPMUGb+8YoxqTS4QX1suQdVpRrKAO78K9iZoGrmZymcyzot
	5M+R0rk2aqM3dPvyNC
X-Received: by 2002:a05:6402:5d3:b0:6c8:6d97:e61a with SMTP id
 4fb4d7f45d1cf-6cb35865dc3mr1940942a12.8.1797548042178; Thu, 17 Dec 2026
 14:54:02 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:00 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:23 -0600
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:00 -0500
X-Gm-Features: Aa3M54rsxst6spubQHi0zkA_Ha-CfT9SmtXXzZI__pBEVzQEfAswRG5sNYCPRpc
Message-ID: <CAFLszTjL_RkAgyWjn0MuCkpERKsz4r_UCwh82aQ4x2WOpMbLmQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 3/5] kbuild: fit: Add opt-in FIT_FACTOR_DTBS
 support using fdtfactor
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Alice Ryhl <aliceryhl@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Marco Elver <elver@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Add opt-in FIT_FACTOR_DTBS support using fdtfactor
>
> When packaging many board DTBs from the same SoC family into a FIT
> image, full per-board `.dtb` blobs duplicate the vast majority of the
> SoC and board-family device tree across every FDT node in `/images`.
> Because each FDT blob in a FIT image is compressed independently,
> standard per-node compression cannot deduplicate those repeated common
> nodes across boards. Factoring the common nodes into a shared base DTB
> and small per-board `.dtbo` overlays yields substantial space savings
> (for example, reducing the 47 LZ4-compressed `sc7180-trogdor` DTBs from
> 1.71 MB to 213 KB, an 87.5% reduction). In addition, some bootloaders
> (such as the Pixel 10 bootloader) specifically require a shared base DTB
> plus per-board `.dtbo` overlays rather than monolithic per-board DTBs.
>
> Add opt-in support for factoring the DTBs inside a compiled FIT image
> into shared base DTBs and per-board overlays using `fdtfactor` (from the
> upstream `dtc` project [1]) when `FIT_FACTOR_DTBS=1` is passed to make:
>
> - When `FIT_FACTOR_DTBS` is set, pass `-@ -L` to `dtc` for the DTBs
>   included in the FIT image so they retain `/__symbols__` and
>   `/__local_fixups__` metadata needed for factoring.
> - Run `$(FDTFACTOR) $(FDTFACTOR_ARGS) -F $@` (with `FDTFACTOR_ARGS`
>   defaulting to `--strip-local-fixups`) at the end of `cmd_fit` when
>   `FIT_FACTOR_DTBS` is set. `fdtfactor` transparently handles both
>   uncompressed and compressed (e.g. `gzip`, `lz4`, `xz`) FDT image nodes
>   inside the FIT.
>
> Because `fdtfactor` is a Python tool that depends on `pylibfdt` (similar
> to `scripts/make_fit.py` itself) and Kbuild does not build `pylibfdt`
> from `scripts/dtc/`, `fdtfactor` (along with a matching `pylibfdt`) is
> an optional external host dependency documented in
> `Documentation/process/changes.rst` and
> `Documentation/kbuild/kbuild.rst`.
>
> [1] https://lore.kernel.org/r/20261101220224.1436242-1-dianders@chromium.org
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst   | 14 ++++++++++++++
>  Documentation/process/changes.rst | 10 ++++++++++
>  arch/arm64/Makefile               |  2 +-
>  scripts/Makefile.dtbs             |  8 ++++++++
>  scripts/Makefile.lib              |  7 ++++++-
>  5 files changed, 39 insertions(+), 2 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
