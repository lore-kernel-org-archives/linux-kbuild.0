Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797936616;
	b=LUTZfRHYXbgxYHoPnj6pez6K6zrN43AL0siN5qlLqJQyrRWXHbtVwZ+cbMV2Q4Syxl8a
	 6P4coKhfFkdKZ1FE0FSp0JSLXo+Jkef2mZ+RNUVy4I6/aamqV2EZSGWFkyh/QKBsJ/i6A
	 pwl6Zuv5c4eTiyG1Gtiv7fI41oC6bsk8itrs44C0/gYARIT0YOvW05btCe349tC8AEB+w
	 ztWq+jVT+dbIpfqIPUcErkiC0sWs4i+DDo55KYy4BHWtLjS2zWSrhUF48z/1zRXVSjZf4
	 ZFTBERa1ToRIs7BpIOu9p5sqecdYDcsdbOcFHxQLI8C7xWVpbvwoXoHki8qixUBeydQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936616;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9raL1pNcIzO+RQjqy1UGX8CMJnQM7hqUBmXfyrHBV2E=;
	b=dms5/l7oK+l32drNKsM1PUjhe4vGIaK/oHPEjMNv38uNj40B6lFVTHc8YdElW1uM+knB
	 2d1eUFiUxRvsFox08ZjoAEx/J99ex1Ux3dTgbmBiLObr/aw6ggQHmP9pPVpyXw7dOgYsE
	 voRGhNfdDMi4hM94nws8RmjhDKagSnFLtkTGJb572YEVXIn8X3cCu0mc+AqOjkoCyiwcW
	 LAdK/KQHdDtGsWnIwSVEVm6ZPVei0UWNA/4Z/4Pj42WUzlJ9BD5G1tMnFRMty1HJb2KGu
	 N6UChYEpOVXMB0Uk5vZCQRm/Tft/ielJoZmtF25XFuSPjG2ozn12VgHmVL+poOI8IUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUuAeDtP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7699B606A334;
	Tue, 22 Dec 2026 10:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUuAeDtP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797936616;
	b=BrHrQ7VJUA/8jA0Td7VNOCxvadau/yhWEk/9g3SmO6TTRNbY2qKdOlaCs00j/3vlYgH5
	 Q/+LIyOO7URi/9q1c4KDjMdny/da07oVrNo2GKW+Xg/M5tMnt4MwKRqLX+si/nZjERwnz
	 Vk+XTcT2cclFZhginOHxKJFfNqW1ORPvGlOlQXNKWVNyJA/SzxcjmsTERa8K4Gmz+LGtc
	 m9VCwFEsvhRDxt/nCQZ3OvILKL7sfgKwLM7drBBvSFBBV15pVGMU3R9L8Qbd34laiAjiA
	 57tUlvLxtmUbTxqrSyZuAd+nVV0UpzapawY1oLR443GrN/BOHVhnJvGvczrRr1x8y+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797936616;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9raL1pNcIzO+RQjqy1UGX8CMJnQM7hqUBmXfyrHBV2E=;
	b=trBJ3sXJU8s2fpQMO5VjOcOTXcFo7DSV+cSRBtkmk7vMk51OaqQg1l0ksqqDwDI7p7H0
	 Jh2/yWMBwW53WZW9jmpgV/9f5EiqhhzES0JuATN0R6a+G+/yM+pwu0VQ+9FkiRmiCYLmQ
	 gi4Y+9HznLGOKh1sc2yXxyZXmclgu94yxq3sHdqXPwyQIbXI+xGMR303I4qZKS1OyT+Vi
	 9N8j0G4fsJ+JPvaSZdlMObRyuYpe+4jMO0dYc7txZLKhTH9gTTLj4SGJm0x7QrcHuEk/r
	 vvGihioX+arasQWw2v/lvpSvn3/fbVp2ISj0ESiUWPWhKYR/zxIkRS8v1an3HK8oeOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D49AC1F000D9;
	Tue, 22 Dec 2026 10:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936616;
	bh=9raL1pNcIzO+RQjqy1UGX8CMJnQM7hqUBmXfyrHBV2E=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DUuAeDtPxDt0CIVguaoG3XYULd9/PakgvSyM4E48GXWo9hzBLreBUoHh8Ic8KkFI+
	 wKWHyjiQaXGRUjcFqjUGCphcRHucl+SvlXxUeNkFwDins/kVBjCqsutSOZ1mrK3J5R
	 l75FpkAgUVifC5IytuoPu590erJXrgZ5TxHt8fmDHeJ63HsGnl3oY2x0al5rkaEjGm
	 TNMrcrvrURcJHeg+N/kQXD990ThJXHQ0xVJDTYo1GCt5RmCmY5K/VOjIPN3XzjLB8n
	 TLjbB0gu7xqX1bZ39NkAoC2avn1Ig1Xdn6BYOjNNq8stLt/kGCfPTf/fN+T9F69Kxx
	 uR7GVj77uuOfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 64D795673F;
	Tue, 22 Dec 2026 10:50:15 +0000 (UTC)
From: Aliaksandr Samatyia via B4 Relay <devnull+grubian2.gmail.com@kernel.org>
Subject: [PATCH RFC 0/3] kconfig: check fragments before expanding defaults
Date: Tue, 22 Dec 2026 12:50:08 +0200
Message-Id: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7UATrIhbwQO4FRfJdJKO1bQka
 SmU3t1Ul+/x/1shcRROcKlWiDxLkiEUUIcKqDPBM0pbGHStT0prjT0NwYlHF43/cMgJoyOcGyT
 TMOtzTerYQLmPkZ0sv/QD7rcrPP8yTfbFlPfoPrMmMdpoAnW76u0k7xYDLxm27QsO1t0vnwAAA
 A==
X-Change-ID: 20261222-kconfig-fragments-rfc-v5-ca5ee280c145
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>, linux-kbuild@vger.kernel.org, 
 Aliaksandr Samatyia <grubian2@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, linux-doc@vger.kernel.org, 
 linux-mips@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2680; i=grubian2@gmail.com;
 h=from:subject:message-id;
 bh=39comY30vlb4hmPHtHwGbERAJz7N/rdls9pdszcrVeQ=;
 b=owJ4nJvAy8zAJXbqtMauyecKFzGeVktiyNYKfcpn6Hw46+CC2JbNdv7Sb80Ose+u/Jp4PNpay
 3fVkYQz0353lLIwiHExyIopsvjaSE424eU69229JDPMHFYmkCEMXJwCMBFTC4Y/XFtOXC48+rsh
 970G3+H+ztBvVzQajux6xZU3+YLz0vYbDxj+u7HY8jiprg63ZN2/9ZLwnqhi+QPfS+T4Pbsdqr2
 fvfvDCwDhZ0xB
X-Developer-Key: i=grubian2@gmail.com; a=openpgp;
 fpr=4D3C1993340D0ACEF6AF1903CACB28BA93CE71A2
X-Endpoint-Received: by B4 Relay for grubian2@gmail.com/default with
 auth_id=1963
X-Original-From: Aliaksandr Samatyia <grubian2@gmail.com>
Reply-To: grubian2@gmail.com

Hi,

Nixpkgs builds kernels from an architecture defconfig and a shared set
of distribution settings. Expanding the defconfig before applying those
settings can freeze a default. For example, if B defaults to A and both
are off in the expanded .config, enabling A later leaves B explicitly
disabled. A fragment applied to the original seed lets B follow A.

This RFC proposes reading a checked fragment in conf before calculating
defaults. For example, put the following in local.config

    CONFIG_NET=y
    ?CONFIG_DUMMY=m

and run

    make KCONFIG_FRAGMENT="$PWD/local.config" defconfig

A missing or unavailable DUMMY produces a warning. A request for NET
that cannot be honored fails the command. The same mechanism works
with olddefconfig, though it cannot recover defaults already expanded
in the input file.

The last patch adds an optional module policy for fragment users.
It prefers modules where possible while leaving boolean defaults alone.
KCONFIG_DEFAULT_MODULES=1 prefers modules. The keep-builtin setting
retains built-in seed values and built-in defaults.

Both modes honor KCONFIG_CONFIG. The MIPS generic defconfig rules
clear KCONFIG_FRAGMENT for the intermediate board probe and apply
the fragment when generating the final configuration.

Would checked fragments be useful in conf, or would you prefer to keep
this in merge_config.sh? Is the optional-request syntax appropriate
for shared fragments? Is the module policy useful upstream?

Thanks for considering the proposal.

Assisted-by: OpenAI Codex
---
Aliaksandr Samatyia (3):
      kconfig: share assignment parsing between configuration readers
      kconfig: check fragment requests against the resolved configuration
      kconfig: allow module defaults when applying a fragment

 Documentation/kbuild/kconfig.rst           |  34 ++++
 arch/mips/Makefile                         |   2 +-
 scripts/kconfig/conf.c                     |  19 +-
 scripts/kconfig/confdata.c                 | 287 +++++++++++++++++++++++------
 scripts/kconfig/expr.h                     |   5 +
 scripts/kconfig/lkc_proto.h                |   1 +
 scripts/kconfig/symbol.c                   |   7 +
 scripts/kconfig/tests/conftest.py          |   4 +-
 scripts/kconfig/tests/fragment/Kconfig     |  38 ++++
 scripts/kconfig/tests/fragment/__init__.py | 123 +++++++++++++
 scripts/kconfig/tests/fragment/config      |   2 +
 11 files changed, 465 insertions(+), 57 deletions(-)
---
base-commit: d21580729e8ba701bf03ba9471c9b1ee42023df3
change-id: 20261222-kconfig-fragments-rfc-v5-ca5ee280c145

Best regards,
--  
Aliaksandr Samatyia <grubian2@gmail.com>


