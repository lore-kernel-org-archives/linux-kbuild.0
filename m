Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620752;
	b=tLnOSCYqAZEOssPI7iaxX1CP/08KntIKrMVhn+nKk8GGPJXK2GhSQboOzx8AGNMD78BU
	 VIdjKDPM03+VorDd9TScNZrpKAZ9F21V8jYa4Px4h7QWbwvdwqNH1QDbfArBxuH+inc8G
	 vzOMINb2dIGAB/9DN4lQKRLzzJBcESZV7Vfw37zqB2zaNKX/8BcRLcZGoIsfs9SudlTUf
	 HsKYW8GSBdly6G8vmzT80FYC7IMW0vqFhZnPEdRCUIfO704FYWEQLSHc/wlCEsBwo2WOY
	 ssjxzHF3b2lmA3Ry+x/1wsMQfxgzANFZu0y4r/YzhJQlfcuW3VyCJeclv4j+U2ODWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620752;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Q1gQnLA9utF2MrEdrWa+dNs0CEJft57ZlHyNBoRZGGU=;
	b=n9euALTF5kOrnmeKrif7Nktmrc/OoKyPWrsmVbfL/BN+vnfrjKsFqPt4IE/7j4x1mHP0
	 Z4rFKfkXJza2xTLkJezcPiU3E4v+0+fqxWxsNgm6iguRIfuRZVpVvx33k9ePK5LGgVyhF
	 nJvM0i+ToeZnpAoM5PdYmo2jRFPD3N36EktQh2rDcG+UhQYqWAoqQ9OotLRqH87FG8A/u
	 yatrIudZ8nvQfqTAp1Mtxia7vkOrj3DhwrUKL61DYlXULGlQJ1cGTtz5IJPiWiI82SCVG
	 lf8UWB0zt7ST58iZzaUu6mD8HACdJu1x3g1FCGDdc92jpuVuBTR+NV3SlxYCnEoay0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EY1oDw61;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8375E606A32E;
	Fri, 18 Dec 2026 19:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EY1oDw61
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7819E1F000DD;
	Fri, 18 Dec 2026 19:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620752;
	bh=Q1gQnLA9utF2MrEdrWa+dNs0CEJft57ZlHyNBoRZGGU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EY1oDw61V0Aydux0qNgTY3dA69GWXFv7vsTZgwrMKlU+SdQZ9iTXfXv8mIMiQtU5A
	 9BxUOw3smAIpLQ/B2R3yHad5CwgU/benTX2q0FYRMzxldiLwQH3FSrz+x1mQYLZvm2
	 s+KVYdLMSyWth9gj5aCrYopistvXbeIqoRO4GR40dSqHpQFDdbsJkmHg5JeVy0DtoM
	 jCITUVTc9gtQjSMNJN2uwiK9cdj5s6jHeS5fD8hcSJfU5BTxhaCnS8Q4fPb8cLdogY
	 SzAP/nMWC0rQUOcpUYvFjhXRjiP+DXXVXIj3quOWeXiAhGtN6it6QxM1j//5Chi/50
	 5Bg8ihkl2hXFQ==
Date: Fri, 18 Dec 2026 12:05:47 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	Nicolas Schier <nsc@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Manuel Ebner <manuelebnerli@mailbox.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	linux-kbuild@vger.kernel.org,
	Aditya Merchant <adityamerchant08@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>
Subject: Re: [PATCH] kbuild: inhibit all Python bytecode writing
Message-ID: <20261218190547.GC2122431@ax162>
References: <20261217-kbuild-python-bytecode-v1-1-0649c7388288@weissschuh.net>
 <sashiko-outbox-277382@kernel.org>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-277382@kernel.org>

On Fri, Dec 18, 2026 at 10:57:36AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] kbuild: global PYTHONDONTWRITEBYTECODE disables docs and perf
>   pycache
> 
> [Severity: Low]
> As reported by Jonathan Corbet on v1 [1], does exporting
> PYTHONDONTWRITEBYTECODE=1 globally disable bytecode caching for
> documentation and perf builds?
> 
> In CPython, PYTHONDONTWRITEBYTECODE takes precedence over
> PYTHONPYCACHEPREFIX.  Documentation/Makefile and tools/perf/Makefile.perf
> deliberately set PYTHONPYCACHEPREFIX to cache bytecode in the build output
> directory without touching the source tree (commits 6c2f0b28d76e ("docs:
> Makefile: store __pycache__ at the output directory") and 5479e1a13b75
> ("perf tools: Put Python bytecode in output directory")).
> 
> Inheriting PYTHONDONTWRITEBYTECODE=1 silently defeats those settings,
> forcing repeated recompilation of imported modules during repeated docs
> builds and across every PMU metric script invocation in make tools/perf
> (while make -C tools/perf keeps caching).  Unexporting or clearing
> PYTHONDONTWRITEBYTECODE where PYTHONPYCACHEPREFIX is set, or using
> PYTHONPYCACHEPREFIX instead, would preserve out-of-tree bytecode caching.

I am going to ship the global PYTHONDONTWRITEBYTECODE=1 fix for 7.4 as
the safer option but I think we probably should just use
PYTHONPYCACHEPREFIX globally in the long run. The following diff appears
to work for me, which I can send for 7.5/7.6 next week.

diff --git a/Documentation/Makefile b/Documentation/Makefile
index ee852afe9bb9..b36f7e9a1b40 100644
--- a/Documentation/Makefile
+++ b/Documentation/Makefile
@@ -29,8 +29,6 @@ BUILDDIR      = $(obj)/output
 PDFLATEX      = xelatex
 LATEXOPTS     = -interaction=batchmode -no-shell-escape
 
-PYTHONPYCACHEPREFIX ?= $(abspath $(BUILDDIR)/__pycache__)
-
 # Wrapper for sphinx-build
 
 BUILD_WRAPPER = $(srctree)/tools/docs/sphinx-build-wrapper
@@ -54,10 +52,8 @@ else # HAVE_SPHINX
 
 # Common documentation targets
 htmldocs mandocs infodocs texinfodocs latexdocs epubdocs xmldocs pdfdocs linkcheckdocs:
-	$(Q)PYTHONPYCACHEPREFIX="$(PYTHONPYCACHEPREFIX)" \
-		$(srctree)/tools/docs/sphinx-pre-install --version-check
-	+$(Q)PYTHONPYCACHEPREFIX="$(PYTHONPYCACHEPREFIX)" \
-		$(PYTHON3) $(BUILD_WRAPPER) $@ \
+	$(Q)$(srctree)/tools/docs/sphinx-pre-install --version-check
+	+$(Q)$(PYTHON3) $(BUILD_WRAPPER) $@ \
 		--sphinxdirs="$(SPHINXDIRS)" $(RUSTDOC) \
 		--builddir="$(BUILDDIR)" --deny-vf=$(FONTS_CONF_DENY_VF) \
 		--theme=$(DOCS_THEME) --css=$(DOCS_CSS) --paper=$(PAPER)
@@ -75,8 +71,7 @@ refcheckdocs:
 	$(Q)cd $(srctree); tools/docs/documentation-file-ref-check
 
 testdocs:
-	$(Q)PYTHONPYCACHEPREFIX="$(PYTHONPYCACHEPREFIX)" \
-		$(PYTHON3) $(srctree)/tools/unittests/run.py
+	$(Q)$(PYTHON3) $(srctree)/tools/unittests/run.py
 
 cleandocs:
 	$(Q)rm -rf $(BUILDDIR)
diff --git a/Makefile b/Makefile
index f12dc7a087f5..42c3688ed98e 100644
--- a/Makefile
+++ b/Makefile
@@ -650,6 +650,9 @@ export RUSTC_BOOTSTRAP := 1
 # Allows finding `.clippy.toml` in out-of-srctree builds.
 export CLIPPY_CONF_DIR := $(srctree)
 
+# Place .pyc files in the output folder
+export PYTHONPYCACHEPREFIX ?= $(objtree)/__pycache__
+
 export ARCH SRCARCH CONFIG_SHELL BASH HOSTCC KBUILD_HOSTCFLAGS CROSS_COMPILE LD CC HOSTPKG_CONFIG
 export RUSTC RUSTDOC RUSTFMT RUSTC_OR_CLIPPY_QUIET RUSTC_OR_CLIPPY BINDGEN LLVM_LINK
 export HOSTRUSTC KBUILD_HOSTRUSTFLAGS
-- 
Cheers,
Nathan
