Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548911;
	b=eTYvWviwUK/SYxDlK2gkJDTozqNX8M/725QgS87iTUKBxWrvXZ/1OYt9q5Ur3bTHDpaT
	 y2UA9A9aoIk5RDWc7MTcJt2LtDzmQORAlQLJng2Qe+a4IRnhjgeeCAFFEYlUeyBm97Ht+
	 lfMvowX/n1dkbslrcjWlFHWdJ353nMksMIzjUpI/+dZgsAZfbL69qGsMKsA3r00vi+VzT
	 DoxHrsLiEXC186EYUEmFynBoL69RxWNxVc1l6SofMxBY5Qe6ef74Nn6/Hw2tv0XuqCYV/
	 bAjKvF9DsOqIzavzYc2DcH4k2mcpGNpDNnu3xND3w9kCJFOvFV/2iu/SCHrSsKxTKDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=86C5keyKZKuQfCnwvtBnONHK8alwyNuArlUlZW8ZThM=;
	b=KehpSod6LhkEwRR1JsyNrGSbM5q9uI0l2QZ7saKP0E58eWiRs8jQwAi2d/lRVZV8Q4y/
	 eC2WwgaTUJjlkxmM96PVUf/PVFS0eJUGa8XAXd5Xyeeb4x/WP6jgt3Xt2h87cN/52Ww+d
	 x/KQ9RvV2i7jvPgOFGNWee0hP7jqbBIzVOImt0da6Kq3CUmXSf/WAfgGxFj1xnNhRi5Sn
	 YfEPUhnRAOndNeHI6JmeLo/KW7aWuAZkJsb5DxWnpu1VIK5x05vjcXHTaKtJx/HR7BN3V
	 w7OW5iAZyvmQBPoslgZpVjBuOUxYHoYc88yecZYRUOK1/zpGavl17LwIMgvclqUAiSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GJdV+ccs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7EB606A323
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 23:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E7EB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GJdV+ccs
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c35e4760b6so6848a12.0
        for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 15:08:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548908; cv=none;
        d=google.com; s=arc-20260327;
        b=SLd5qqWa4PyPf5iv2UdxcMuXeqqrsNYIebgeUPFSqai0iw/L1x+pgpp1W5m6ePL6r+
         JGCxIK0g9jyXR8oO4whiO250MIEaWP2UNWlMzKlMnZ6+UBUrBB54V9M1B5in2LDVx86u
         LJJ88wX2qTnSypqR1uqbgRvvhVNhkJsigSQko8Q8a8OJRzhOGTcflcOPLYxtEiKlg32E
         kfKPFkh9F5c2EglhexGt/iTNjd0Jqcdhfs8AdcZ63Ms5LGMGKW1glcefbc2Tg2ypFHeW
         nEMDo39sy8q2tK/pSYNDj0scgF61xQaeWs4hMC91iZ2EDHNX9zhlYFEeODVsFKmNXR+W
         vImA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=86C5keyKZKuQfCnwvtBnONHK8alwyNuArlUlZW8ZThM=;
        fh=M2yHj1ddUg631H3XFCVyKGZlSeRUoxh/1+bhI5YgZXY=;
        b=WoZM16/SdDoV/ksWzjhCPGyNR2qfHCNTFw54K8TvU1A7/PB+TG/7IGdXNtLDzlr5tQ
         i4zCBNJD1liQq8ZXpG3RymM9qxln2YzsXqXbEzV7WwTps+gVzNdfPuyOQqPiADtZVtk4
         P0kwangNRAm4/mUCu8THTOrVh+N6TBRntmT7n3kvvXixQAA+mw0kt/BdOViXUyU5FywE
         7P7RLzd9qKF7N2gcAi+pip+XWGayPc5rsBexAeURRmbe5N0Y7RJiBa3xrOv9vp2Vtwo+
         efOEDU4kaet9cK/JoYv1uKb5z8MsGdkShYRwS+6KHSKtkO3MNIoneZj0xfiimTG5HJFw
         s/Pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548908; x=1798153708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=86C5keyKZKuQfCnwvtBnONHK8alwyNuArlUlZW8ZThM=;
        b=GJdV+ccsAY17OAsdtS3C67SoLyLFVXZLO5oh7GzjrY3E1eVkqAJKkPz7OfZMfj6OGn
         mNHdhHvDaeXp0LQEX1s8Rahv9SjD2kYyVqFcO1BI8Jwc+T25uCYnusi5u9Ojw+F3abQI
         K+EvOWTYZUydZXRGQKL5nMCm7F7vdAFC7cUXaUk3wvK1pprmGXXQ6E6jjLHscXsEGvz+
         XSSEl6PUIUhe4a/sY7I2RjHXSqDQwwzAjs6EShH4NU+DthWHQl4apMAQwKNcrW3kBij1
         BOTqfSfsUUG1gcRUQoo/3Ry3YRo2k5l4kPAl6BDr7wzR2g4URRE7cFKGF2wsAMU37MAH
         t5pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548908; x=1798153708;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=86C5keyKZKuQfCnwvtBnONHK8alwyNuArlUlZW8ZThM=;
        b=OrmofE48dEYvGTYzCf0PCEkDBPq857cFfzzR6f0usRNhawzH0ylmI/WRMUrZo2pZHW
         vx/gEDB36kecRXtz/ky8ZOKhu+5ifcD3o2hfy6pi3DHZZE3NF7jy4fmSUeYvkb+1VT8A
         H93+IBTng3xzxfvZPQII0k7wyXsy1LfS4KjFa0AL86WanQbgdb1ZLsHDutco6AqMuHJ+
         4yWOFn2bHmh62I8fQjeMgmOb5kjooIm6z74cEtoWhautJjhLr59jm/C+UYoP39iTp5y/
         5t+xCXYEc/5EQkFTwToJJxURdH+l9WS3r4tRvUcxFkNb3UZvcOTZZlRsmW0TeP3jySeb
         Xj0Q==
X-Forwarded-Encrypted: i=1; AL+hErEbiGWd90eonqs99c01baIMSOUdsjkGpaWBveC0Ec+Y5bS1lkghcvrq9k7ip/HXCdp0ifTyCg7I3/RegpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbzGtM8t6PKBG00hSoN1enu31bRWc/IwpHuu1MmZc6K09zL3sM
	8GFRq2gh6dVuZS+ygYQ83sJXgsgmRCMuNsa7U7cqvBNC/Q05wURR/PEIeVF3Wtbm3HPwnu/gGGT
	fsmT2oqBRI3RFDE8x9s3AyWGwQ0myg8k8UWhQkopD
X-Gm-Gg: AZFdTZc9WEhpPX7jRXFdEqCizeIafdVU41hajNI7dJtzotR4l/y42uuPo2+nAO46Gjx
	KWF8cypUv6G3TRTuhieUlEZyYI9JHxpvZQ4vT/GnLa8UhVxksx0YKvEhknkCnpl+B+6YLRf3CZp
	JBxlmqNA6Oe5kJRdmIA2GxpNFVoZ/popi4MDJNr2iIohWJ2OyupioTarBKhQ+YJDXkxKIBKJ39t
	XUGlxa3H8B00eGBeRwzaME3TVPUyNxDwM3LyhgOshNsUzBAv1fOljynxw94/i2v2djBh9pm+dIN
	pKrm5sp8EGssf9gyEj1kDFUvtCnNK0p5x+xq/3MZ0LDhhQe20zXhlirhvA68t9MURjWhSqLT9N1
	8IczvP/wbP24691OYNIU3a4npqFtCl4hFW4WsysVCzXMzN+odUCd4LyX8WVDmqxGMy7bb96OY39
	C3i3n+MPtkhZaGpnID0labyRDZG/pgwxokkYU0NmkTuJ04oHaF
X-Received: by 2002:aa7:d596:0:b0:6bd:37e2:d0fa with SMTP id
 4fb4d7f45d1cf-6cc6bef6330mr19342a12.31.1797548908118; Thu, 17 Dec 2026
 15:08:28 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201230228.579036-1-yabinc@google.com>
In-Reply-To: <20261201230228.579036-1-yabinc@google.com>
From: Rong Xu <xur@google.com>
Date: Thu, 17 Dec 2026 15:08:14 -0800
X-Gm-Features: Aa3M54q27hva0W8TKCC10krG1IABDwTg_DhgrrZrpjxcWrFmCCguQNqdoLZR0tQ
Message-ID: <CAF1bQ=S6BH9ZaK+v22Hw-Kq553PrCt8QTqS3X9mbty8TFcmn=g@mail.gmail.com>
Subject: Re: [PATCH] kbuild: modinst: Strip .llvm_bb_addr_map on INSTALL_MOD_STRIP=1
To: Yabin Cui <yabinc@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, Han Shen <shenhan@google.com>, 
	Nick Desaulniers <ndesaulniers@google.com>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 I have two minor inline comments. Otherwise the patch looks good to me.

Reviewed-by: Rong Xu <xur@google.com>

-Rong

On Tue, Dec 1, 2026 at 3:02=E2=80=AFPM Yabin Cui <yabinc@google.com> wrote:
>
> When CONFIG_PROPELLER_CLANG is enabled without
> CLANG_PROPELLER_PROFILE_PREFIX, Clang and LLD emit non-SHF_ALLOC
> .llvm_bb_addr_map metadata sections (along with .rela.llvm_bb_addr_map
> relocation sections and, on arm64, associated $d mapping symbols in
> .symtab) into loadable .ko modules.
>
> These sections must remain in the unstripped build-tree .ko files so
> offline tools such as llvm-propeller can generate profiles from them,
> but they are unused at runtime and inflate installed modules when
> INSTALL_MOD_STRIP=3D1 is passed to modules_install because --strip-debug
> only removes standard debug sections. For example, across 405 stripped
> arm64 modules in a 6.18 kernel build, leaving .llvm_bb_addr_map, its
> relocations, and associated $d mapping symbols behind adds ~4.2 MB
> (~5.7%) uncompressed.
>
> Append --remove-section=3D.llvm_bb_addr_map to the default strip options
> in scripts/Makefile.modinst when INSTALL_MOD_STRIP=3D1 and
> CONFIG_PROPELLER_CLANG is enabled. Stripping inside cmd_strip runs
> before cmd_sign and module compression, preserving appended module
> signatures and compressed outputs while leaving custom
> INSTALL_MOD_STRIP values unchanged.
>
> Both llvm-strip and GNU strip support --remove-section=3D<name>, remove
> all .llvm_bb_addr_map sections along with their .rela.llvm_bb_addr_map
> relocations and associated symbol table entries, and exit cleanly
> without warnings when .llvm_bb_addr_map is absent (for example, when
> building with CLANG_PROPELLER_PROFILE_PREFIX).
>
> Update the INSTALL_MOD_STRIP descriptions in scripts/Makefile.modinst,
> Documentation/kbuild/kbuild.rst, and Documentation/kbuild/makefiles.rst
> accordingly.
>
> Verified with out-of-tree LLVM=3D1 builds and modules_install on x86_64
> (both llvm-strip and GNU strip 2.47) and arm64 (non-LTO and ThinLTO)
> with CONFIG_DEBUG_INFO=3Dy and CONFIG_MODULE_SIG_ALL=3Dy:
> - Unstripped build-tree .ko files retain .debug_*, .llvm_bb_addr_map,
>   and .rela.llvm_bb_addr_map.
> - Installed .ko files with INSTALL_MOD_STRIP=3D1 and
>   CONFIG_PROPELLER_CLANG=3Dy strip all of those sections (and associated
>   arm64 $d symbols) while keeping valid PKCS#7 appended signatures
>   (unsigned prime_numbers.ko shrinks from 8384 to 7608 bytes on x86_64
>   and from 9168 to 8376 bytes on arm64, matching CONFIG_PROPELLER_CLANG=
=3Dn
>   installed sizes).
> - CONFIG_PROPELLER_CLANG=3Dn passes only --strip-debug, and custom
>   INSTALL_MOD_STRIP=3D--strip-unneeded overrides the defaults.
>
> The patch, documentation updates, changelog, and build/strip
> verification were prepared with assistance from Gemini based on the
> problem description and proposed fix.

Do we need an Assisted-by: tag? per
Documentation/process/coding-assistants.rst.

>
> Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel buil=
d")

Do we need this? This is a size optimization rather a bug fix.

> Signed-off-by: Yabin Cui <yabinc@google.com>
> ---
>  Documentation/kbuild/kbuild.rst    | 6 ++++--
>  Documentation/kbuild/makefiles.rst | 7 ++++---
>  scripts/Makefile.modinst           | 8 ++++++--
>  3 files changed, 14 insertions(+), 7 deletions(-)
>
> diff --git a/Documentation/kbuild/kbuild.rst b/Documentation/kbuild/kbuil=
d.rst
> index e71a692a559a..6fd22b0af069 100644
> --- a/Documentation/kbuild/kbuild.rst
> +++ b/Documentation/kbuild/kbuild.rst
> @@ -270,8 +270,10 @@ INSTALL_MOD_STRIP
>  -----------------
>  INSTALL_MOD_STRIP, if defined, will cause modules to be
>  stripped after they are installed.  If INSTALL_MOD_STRIP is '1', then
> -the default option --strip-debug will be used.  Otherwise,
> -INSTALL_MOD_STRIP value will be used as the options to the strip command=
.
> +the default option --strip-debug will be used (along with
> +--remove-section=3D.llvm_bb_addr_map when CONFIG_PROPELLER_CLANG is
> +enabled).  Otherwise, INSTALL_MOD_STRIP value will be used as the
> +options to the strip command.
>
>  INSTALL_HDR_PATH
>  ----------------
> diff --git a/Documentation/kbuild/makefiles.rst b/Documentation/kbuild/ma=
kefiles.rst
> index 535d30eef59a..69c8a8da6544 100644
> --- a/Documentation/kbuild/makefiles.rst
> +++ b/Documentation/kbuild/makefiles.rst
> @@ -1686,9 +1686,10 @@ INSTALL_MOD_PATH, MODLIB
>  INSTALL_MOD_STRIP
>    If this variable is specified, it will cause modules to be stripped
>    after they are installed.  If INSTALL_MOD_STRIP is "1", then the
> -  default option --strip-debug will be used.  Otherwise, the
> -  INSTALL_MOD_STRIP value will be used as the option(s) to the strip
> -  command.
> +  default option --strip-debug will be used (along with
> +  --remove-section=3D.llvm_bb_addr_map when CONFIG_PROPELLER_CLANG is
> +  enabled).  Otherwise, the INSTALL_MOD_STRIP value will be used as
> +  the option(s) to the strip command.
>
>  INSTALL_DTBS_PATH
>    This variable specifies a prefix for relocations required by build
> diff --git a/scripts/Makefile.modinst b/scripts/Makefile.modinst
> index 9ba45e5b32b1..1cef4b4485cd 100644
> --- a/scripts/Makefile.modinst
> +++ b/scripts/Makefile.modinst
> @@ -75,12 +75,16 @@ quiet_cmd_install =3D INSTALL $@
>  #
>  # INSTALL_MOD_STRIP, if defined, will cause modules to be stripped after=
 they
>  # are installed. If INSTALL_MOD_STRIP is '1', then the default option
> -# --strip-debug will be used. Otherwise, INSTALL_MOD_STRIP value will be=
 used
> -# as the options to the strip command.
> +# --strip-debug will be used (along with --remove-section=3D.llvm_bb_add=
r_map
> +# when CONFIG_PROPELLER_CLANG is enabled). Otherwise, INSTALL_MOD_STRIP =
value
> +# will be used as the options to the strip command.
>  ifdef INSTALL_MOD_STRIP
>
>  ifeq ($(INSTALL_MOD_STRIP),1)
>  strip-option :=3D --strip-debug
> +ifdef CONFIG_PROPELLER_CLANG
> +strip-option +=3D --remove-section=3D.llvm_bb_addr_map
> +endif
>  else
>  strip-option :=3D $(INSTALL_MOD_STRIP)
>  endif
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.56.1.911.g883d8bcb20-goog
>
