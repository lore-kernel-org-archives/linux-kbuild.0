Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345927;
	b=TosmEDzBUWB76lYH0MMAPI/WaLHUDmdQ4jnTV+jlzh7ynPCfeduj50ccHxlijIMCLVbH
	 HoGh2fhTTTx9EpFlhR7MUVg6FiNVHkqSRnq0j+X2LUzO1pho4jJd/HZL309YRxIOUO+QM
	 Jb/PTrCChWIIfyv6oFs7WSVDLzEspbfGZiEDek3It5TyUiCfmNVz9UUQk2AvLzjKttlsX
	 HSJyB+H8EL1s2BMlJ2dDxDwP6Sy69dLSDeQ/w+bxpakaGc8q8Y32UKLRPmPDRirtLlvjL
	 yScVcQMwF+jWjzkMsMklif33s297Sktsuu6r+8mlCWA6Eo1JFxOvUPxvxj4seoKLv0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345927;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=me4VCSHE2Nj8CTsxVhc8i+yUOtD4mXRMNigMNbIKSrY=;
	b=aPgrNotlBgUPxN4uRzYeiJH1dnLJVxXLt1lEuQOJ1t6/qI70YK+QsFSKhKfO6IKnfcwF
	 kJ3lP6UagXWEeaMCiqLBCI1WGvW8eILgdO3DRV9eOGDG3ieKpjY6nzEwzSV2R1Kv3z7Ub
	 9l+PQFnXYolgr5AHUlOeCqZv4iXVa2FXhyxweapEHyub7ExGKmbWt9i1Y40+rq5+08eRG
	 /KoYPC3GMBo17KqsiXYpkkma0csMU7TP3VJc/ltNnpcrD4DWCbKBAdlZXm3FqlcY7qSw6
	 S76CMqbT1I7uUGcQdFySSzDV7sk4hYmuA2Xpv+6EaMVi5uawBo0D650VR4xkO+SSUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sa+eeDRX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E3B606A32C
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 14:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sa+eeDRX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595541F0156B;
	Tue, 15 Dec 2026 14:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345927;
	bh=me4VCSHE2Nj8CTsxVhc8i+yUOtD4mXRMNigMNbIKSrY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sa+eeDRXVAe5W3HewtSGoK9IDU9JiXdwayEhY/+D+kodZGWwIfYGpj1NfuAku7dMw
	 hVF5momBcTkNqLegrjjn3glNDm3Yjc3d/rTrorh2gtjL4mGeIoyjYvHX1UA22/Nhy3
	 bkG+eN/LXAy7kndOfp2cXYGsRRprggkYlo3P+mhEs9dvLMLPyIpqq9YufppEq4gdZh
	 WO0JXLJUPYBOguvl5zN1kp9DtlsJho4zMkFlpXOU9iPZ3qCVm8aH3llXNw7JyWqc35
	 bJckE6nNyLYlKs0yiZ543acjHA16o9ZYzhn6CDCHfYb91OFRrf5JLBWdBba6F2W6XJ
	 tg01EptAL7Zig==
Message-ID: <sashiko-outbox-270869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kbuild: build scripts/mod from prepare again
Reply-To: sashiko-reviews@lists.linux.dev
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>, linux-kbuild@vger.kernel.org, "Vincent
 Mailhol" <mailhol@kernel.org>
Cc: "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>
In-Reply-To: <20261214144455.4035934-1-alexander.sverdlin@siemens.com>
References: <20261214144455.4035934-1-alexander.sverdlin@siemens.com>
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
Date: Tue, 15 Dec 2026 14:45:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kbuild: unordered modpost_prepare and stack_protector_prepare
  siblings
--

commit f15eaee3b6794775a3609d7e8fb50d3bdce23241
Author: Alexander Sverdlin <alexander.sverdlin@siemens.com>

kbuild: build scripts/mod from prepare again

This commit makes prepare depend on modpost_prepare again for non-single
builds, changes modpost_prepare to depend on prepare0, and adds prepare as
an explicit prerequisite of modules_prepare.

> diff --git a/Makefile b/Makefile
> index 0f7431afd6f72..357b0e2c57dd6 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -1410,11 +1410,11 @@ archprepare: outputmakefile archheaders archscrip=
ts scripts include/config/kerne
>  prepare0: archprepare
>  	$(Q)$(MAKE) $(build)=3D. prepare $(if $(single-build),,prepare_checks)
> =20
> -modpost_prepare: prepare
> +modpost_prepare: prepare0
>  	$(Q)$(MAKE) $(build)=3Dscripts/mod
> =20
>  # All the preparing..
> -prepare: prepare0
> +prepare: prepare0 $(if $(single-build),,modpost_prepare)

[Severity: Low]
Does this leave modpost_prepare unordered with respect to
stack_protector_prepare?

On arm, arm64, powerpc, and riscv with stack protector enabled,
stack_protector_prepare is also a prerequisite of prepare that depends on
prepare0, and its recipe appends -mstack-protector-guard=3D* flags to the
exported KBUILD_CFLAGS.

With both targets depending only on prepare0, make all runs
stack_protector_prepare before modpost_prepare, whereas make modpost runs
modpost_prepare first without those flags.

Because scripts/mod/empty.o is compiled with KBUILD_CFLAGS and elfconfig.h
uses if_changed rather than filechk, toggling those flags rebuilds
scripts/mod/modpost and invalidates Module.symvers and vmlinux.symvers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214144455.4035=
934-1-alexander.sverdlin@siemens.com?part=3D1
