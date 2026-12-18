Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558290;
	b=0y/LuFUn9jYz3mUqXIp04v5ZBQLRHvIwwyWW7E4oeJh7/ORkH789MTnaj9zRHaOnyXDW
	 qXDuQiESFemBAz7L5Drk+JvUc/Q9MbH8K+1TivT5HDA0msbihxKsoO3lHrDTZkEnncy5W
	 wwX+nkEEy7oQBr3aWkmuCHmEcVzEgq1RXm2LtgUkPrYLqjlkcRMBTVaEi9M35mpTrPsj7
	 Z/ohJdpPujui5ioJ4HQVCjn256xZrw2w3N+pCzdTrAtbDLxtuuM22zBdErry6bj4STC8J
	 2W7YQ9u7HiWY+GamKSF0rQqkS6lcw7TmmqtkKvvVHhiu62OfLsI++VINOxmsg+5/uYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558290;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pmcN5/KT2+8Se5E66l/cnHQh3ZEtj53DajlMjYQkdEg=;
	b=gnE7XRlg4ICMiIEkT3lnOXEtPpu0p0DuOT4xFRwbOdPHCKI4OTAXW2YEV7g/0W69PcLx
	 LSk2Imw3qiMscQvCHdMu9GDwqtMNIsDmHpTiccKiukBMajLlUJ6iInaNs10YyTEFRvUt4
	 kekUwL13LWbaFODI51Qdb0OD+ptDsJSkqDmvU31LDIjZ2lcu5jwG3gjAPLrsUUFmdv4z4
	 fLzuw0Z/8WnwJBm/1NxQ2yS1bahPcr0a6VVjm0di4plFUzrGLtoaM+7ME5uy4KfySD6d5
	 hMf6TVmd+D2xk9wIeL/8eVXHDcmQrWjQuy70vXPpGbQzJ7smc3UZe9hLD2OpRKRzDYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaRw0wXS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F240606A32C;
	Fri, 18 Dec 2026 01:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaRw0wXS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CA101F000DD;
	Fri, 18 Dec 2026 01:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558289;
	bh=pmcN5/KT2+8Se5E66l/cnHQh3ZEtj53DajlMjYQkdEg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gaRw0wXS2KtuHh5IsXZb/JMSvgp5PnRIRIfAahGbUS7kszV2VAaWGiiGkpmbCazix
	 ej8EYAvADVFP1cFYiQ5BIeExvcY2RCEqyis8AICfR90wuQAM7AyOJ8BBn5mpHcMyAq
	 5va6Bb8Y6U8mg1sb4MvsWoIrF96KZ4ULvZviEfPIH1aRHSxVUrAIL6FwnYYtgHy8VV
	 h55PMQKiWmhnzGa+NTuWrfJxBiWWCKG/ofK9jT9hO0OszZE56ogIAk8LCPpak2q7ln
	 gNR62tWd25u5fz7uE5IodppAOZedEyxLWgzVzWh9btAOoFKuOrRlOhBzXCugyYJzpg
	 uwiI+DJSD757g==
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
Subject: Re: [PATCH] kbuild: modinst: Strip .llvm_bb_addr_map on
 INSTALL_MOD_STRIP=1
From: Nathan Chancellor <nathan@kernel.org>
To: Yabin Cui <yabinc@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Rong Xu <xur@google.com>, Han Shen <shenhan@google.com>, 
 Nick Desaulniers <ndesaulniers@google.com>, linux-kbuild@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201230228.579036-1-yabinc@google.com>
References: <20261201230228.579036-1-yabinc@google.com>
Date: Thu, 17 Dec 2026 18:44:43 -0700
Message-Id: <179755828322.4067779.8617843133254409620.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6327; i=nathan@kernel.org;
 h=from:subject:message-id; bh=jkBD1OLRZGl8Jj54X/CeL3oKYdI0yGvb44zYfI0vcjo=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNkqE7jnFh3V22lfvkBC1yPlcSJT31nfgMt3NV95T53zh
 HVx4JKKjlIWBjEuBlkxRZbqx6rHDQ3nnGW8cWoSzBxWJpAhDFycAjCRs0KMDMufr/vnu1/h6I7j
 /9r1I/af2SR9mm3iZ65zlyeEiLu0+DczMkyI2l113zQsZ+0O+zdHX3j/0q1U4lzI0fr2BrdCdN6
 pCWwA
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

Hi Yabin,

At a high level, this changelog reads very verbose to me. I think there
are many details in here that could be condensed or eliminated
altogether.

On 2026-12-01 23:02 +0000, Yabin Cui wrote:
> When CONFIG_PROPELLER_CLANG is enabled without
> CLANG_PROPELLER_PROFILE_PREFIX, Clang and LLD emit non-SHF_ALLOC
> .llvm_bb_addr_map metadata sections (along with .rela.llvm_bb_addr_map
> relocation sections and, on arm64, associated $d mapping symbols in
> .symtab) into loadable .ko modules.
> 
> These sections must remain in the unstripped build-tree .ko files so
> offline tools such as llvm-propeller can generate profiles from them,
> but they are unused at runtime and inflate installed modules when
> INSTALL_MOD_STRIP=1 is passed to modules_install because --strip-debug
> only removes standard debug sections. For example, across 405 stripped
> arm64 modules in a 6.18 kernel build, leaving .llvm_bb_addr_map, its
> relocations, and associated $d mapping symbols behind adds ~4.2 MB
> (~5.7%) uncompressed.
> 
> Append --remove-section=.llvm_bb_addr_map to the default strip options
> in scripts/Makefile.modinst when INSTALL_MOD_STRIP=1 and
> CONFIG_PROPELLER_CLANG is enabled. Stripping inside cmd_strip runs
> before cmd_sign and module compression, preserving appended module
> signatures and compressed outputs while leaving custom
> INSTALL_MOD_STRIP values unchanged.

For example, I think these three paragraphs could be slimmed down to
something like

  A special metadata section, .llvm_bb_addr_map, is emitted by the
  toolchain when building a Propeller instrumented kernel (along with a
  corresponding relocation section and on arm64, mapping symbols in
  .symtab). This section is needed by tools like llvm-propeller to
  generate profiles from .ko files but it is not used at runtime. On
  one sample arm64 build, this costs ~4.2 MB (~5.7%) of uncompressed
  space.

  Strip .llvm_bb_addr_map from modules by default to reclaim this space.

without losing much information?

> Both llvm-strip and GNU strip support --remove-section=<name>, remove
> all .llvm_bb_addr_map sections along with their .rela.llvm_bb_addr_map
> relocations and associated symbol table entries, and exit cleanly
> without warnings when .llvm_bb_addr_map is absent (for example, when
> building with CLANG_PROPELLER_PROFILE_PREFIX).

I don't think this paragraph is worth including in the changelog. That
said, if '--remove-section' can be provided with a section that does not
exist, why not just do this unconditionally, rather than checking that
CONFIG_PROPELLER_CLANG is enabled?

> Update the INSTALL_MOD_STRIP descriptions in scripts/Makefile.modinst,
> Documentation/kbuild/kbuild.rst, and Documentation/kbuild/makefiles.rst
> accordingly.

Same thing here.

> Verified with out-of-tree LLVM=1 builds and modules_install on x86_64
> (both llvm-strip and GNU strip 2.47) and arm64 (non-LTO and ThinLTO)
> with CONFIG_DEBUG_INFO=y and CONFIG_MODULE_SIG_ALL=y:
> - Unstripped build-tree .ko files retain .debug_*, .llvm_bb_addr_map,
>   and .rela.llvm_bb_addr_map.
> - Installed .ko files with INSTALL_MOD_STRIP=1 and
>   CONFIG_PROPELLER_CLANG=y strip all of those sections (and associated
>   arm64 $d symbols) while keeping valid PKCS#7 appended signatures
>   (unsigned prime_numbers.ko shrinks from 8384 to 7608 bytes on x86_64
>   and from 9168 to 8376 bytes on arm64, matching CONFIG_PROPELLER_CLANG=n
>   installed sizes).
> - CONFIG_PROPELLER_CLANG=n passes only --strip-debug, and custom
>   INSTALL_MOD_STRIP=--strip-unneeded overrides the defaults.

I don't think this needs to be in the changelog but it would be fine
below the '---' as additional information.

> The patch, documentation updates, changelog, and build/strip
> verification were prepared with assistance from Gemini based on the
> problem description and proposed fix.
> 
> Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel build")
> Signed-off-by: Yabin Cui <yabinc@google.com>
> ---
>  Documentation/kbuild/kbuild.rst    | 6 ++++--
>  Documentation/kbuild/makefiles.rst | 7 ++++---
>  scripts/Makefile.modinst           | 8 ++++++--
>  3 files changed, 14 insertions(+), 7 deletions(-)
> 
> diff --git a/Documentation/kbuild/kbuild.rst b/Documentation/kbuild/kbuild.rst
> index e71a692a559a..6fd22b0af069 100644
> --- a/Documentation/kbuild/kbuild.rst
> +++ b/Documentation/kbuild/kbuild.rst
> @@ -270,8 +270,10 @@ INSTALL_MOD_STRIP
>  -----------------
>  INSTALL_MOD_STRIP, if defined, will cause modules to be
>  stripped after they are installed.  If INSTALL_MOD_STRIP is '1', then
> -the default option --strip-debug will be used.  Otherwise,
> -INSTALL_MOD_STRIP value will be used as the options to the strip command.
> +the default option --strip-debug will be used (along with
> +--remove-section=.llvm_bb_addr_map when CONFIG_PROPELLER_CLANG is
> +enabled).  Otherwise, INSTALL_MOD_STRIP value will be used as the
> +options to the strip command.
>  
>  INSTALL_HDR_PATH
>  ----------------
> diff --git a/Documentation/kbuild/makefiles.rst b/Documentation/kbuild/makefiles.rst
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
> +  --remove-section=.llvm_bb_addr_map when CONFIG_PROPELLER_CLANG is
> +  enabled).  Otherwise, the INSTALL_MOD_STRIP value will be used as
> +  the option(s) to the strip command.

Sigh, why do we have the same documentation in two different locations?
:( Obviously not your problem but this still feels unnecessarily
specific. Just saying

  If INSTALL_MOD_STRIP is "1", debug sections and the Propeller metadata
  section (.llvm_bb_addr_map) are stripped.

should be enough, it does not matter how they are removed.

-- 
Cheers,
Nathan

