Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362582;
	b=2SW7nVMRzuPyZiAY87gYuAT3tjtpMC16upEvnRq7fWkTcjeW9vNm3TCL7Iu2bh8UwBHA
	 lGVsMxFbsNvXE7YiFav+/aCj7xXhLzfX5zWZvDUhxxIclMEonELvBRclss4idlCy7dLLa
	 J+FBWotIRQP5J6Ti5ET4+hSt0fgelWFjHguxO/8w8nzI77ydFnYQeBBn7UnsG4Fw7OQmQ
	 xz/7rkCDDIS/iBcNrrNJLTXASpPB5BuimTWuxUFQsGZMBbpXdwtiW4btAvLgq0bGqvNYu
	 HTG3zsZVtZImiuJTkP1s7c/L+ZYaTzgsiC9o+u28RW7uV+ADmZcf6ijrWY6dhhdHzUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WDuOPG/AOGZozZU66/phrUA45KZLlPHojs4dO/Ttbhg=;
	b=CiAXgUs6VethwXxqT9xVI7bfEyjhtnRlsCUDfL1hdfkunWaZJWFE/EXpvR4P9jOH9+0O
	 qh5ArA+IHtx3l6Ky67yxfh3/sJFr/KqV4/ZFkXSn8sEkN/Jau7EPSkM0+bwgIrB7+Wa7W
	 b0GVwvRCs1R+FDyOcoiqQHE/4vF+DMjMnV1Vzr3QheK0oy/O/TnAd3NXM7tf+d7fHdPzJ
	 dzQ0SvtUsQ4yciUHOANaimSyTQhhK2AEMDkvTHjjSOm8lZAafohIZiooRP1QlMxHf/L/d
	 2kuREtzJMn+ccMBZrwT6bhKqPSdOqHh+lEBGJnTq0k9El7X51vC80VSCPx5tp050wWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Di/2OemS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7329606A31D
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 19:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Di/2OemS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0025A1F00936;
	Tue, 15 Dec 2026 19:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362582;
	bh=WDuOPG/AOGZozZU66/phrUA45KZLlPHojs4dO/Ttbhg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Di/2OemSJ44QUvEB0/p209jE0Inn5yz6SAFjtrTwoJprDoCOXRCeysGphzfSjTK93
	 Zeq+hzC5MvDPTKfHHgm6tVaLXDxuV0lg6cEVMWNhffX0T3seTZ/Lx11d19rSvLW+I6
	 BptxRE4rKlpjPr8k1OuoBvg8bByLTelSSAvZo6st6TJyKE0jxCAJeBHgZFaLe3uC2P
	 Jmov+tGF6jLOwjRBqcQT2gYvZqzmjLZ91vNQzjcDB0jAPrjiMPCUGDAtDGTdM59hRh
	 bDdxHAeeyvLf6g9ZnDYHc6aVu+9XyacDp8tfnVsNo3NRul2Mgry83OrpF4/Qd5L4eX
	 0EuSiB04ynlwg==
Message-ID: <sashiko-outbox-271325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/i915: remove local Makefile header test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Cc: ryszard.knop@intel.com, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, linux-kbuild@vger.kernel.org
In-Reply-To: <0903e1b366f154d2c96bc1c4d1a7d44d3e0435cd.1797275828.git.jani.nikula@intel.com>
References: <cover.1797275828.git.jani.nikula@intel.com>
 <0903e1b366f154d2c96bc1c4d1a7d44d3e0435cd.1797275828.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:23:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915: headercheck drops kernel-doc -Werror under
  CONFIG_DRM_I915_WERROR
--

commit 692567a1590e8d0a82746e819194cb59aa7150b1
Author: Jani Nikula <jani.nikula@intel.com>

drm/i915: remove local Makefile header test

This commit removes the local Makefile header test rule and its .gitignore
entry from i915 in favor of the generic kbuild headercheck target.

> diff --git a/drivers/gpu/drm/i915/Makefile b/drivers/gpu/drm/i915/Makefile
> index ba7eecfffdca1..5e84c27c711b9 100644
> --- a/drivers/gpu/drm/i915/Makefile
> +++ b/drivers/gpu/drm/i915/Makefile
> @@ -444,20 +444,3 @@ obj-$(CONFIG_DRM_I915_GVT_KVMGT) +=3D gvt/
>  ifdef CONFIG_DRM_I915_WERROR
>      cmd_checkdoc =3D PYTHONDONTWRITEBYTECODE=3D1 $(PYTHON3) $(KERNELDOC)=
 -none -Werror $<
>  endif
> -
> -# header test
> -
> -# exclude some broken headers from the test coverage
> -no-header-test :=3D \
> -	display/intel_vbt_defs.h
> -
> -always-$(CONFIG_DRM_I915_WERROR) +=3D \
> -	$(patsubst %.h,%.hdrtest, $(filter-out $(no-header-test), \
> -		$(shell cd $(src) && find * -name '*.h')))
> -
> -quiet_cmd_hdrtest =3D HDRTEST $(patsubst %.hdrtest,%.h,$@)
> -      cmd_hdrtest =3D $(CC) $(filter-out $(CFLAGS_GCOV), $(c_flags)) -S =
-o /dev/null -x c /dev/null -include $<; \
> -		$(KERNELDOC) -none -Werror $<; touch $@
> -
> -$(obj)/%.hdrtest: $(src)/%.h FORCE
> -	$(call if_changed_dep,hdrtest)

[Severity: Low]
Does removing cmd_hdrtest drop kernel-doc -Werror enforcement on i915 heade=
rs
under CONFIG_DRM_I915_WERROR=3Dy?

In scripts/Makefile.build, cmd_header_check only passes -Werror to kernel-d=
oc
when W=3De, CONFIG_WERROR=3Dy, or KDOCFLAGS sets it, ignoring cmd_checkdoc.
Since DRM_I915_WERROR depends on !COMPILE_TEST while WERROR defaults to
COMPILE_TEST, CONFIG_WERROR=3Dn is the default with CONFIG_DRM_I915_WERROR=
=3Dy.

Without -Werror, kernel-doc exits 0 on markup warnings, so the command in t=
he
commit message succeeds, creates the .header-check stamp, and skips those
headers on later runs.  Adding -Werror to KDOCFLAGS under
CONFIG_DRM_I915_WERROR would preserve the old behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797275828.gi=
t.jani.nikula@intel.com?part=3D1
