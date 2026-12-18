Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606776;
	b=NJdcw1MGL7T2ZPRQ/+u2CIgz5BWo4QD2/T56b36gKqmIK0DGB1GpoZZ7nA7MYu0y2ojt
	 VRev/YXVEKW153dH+MCnn7JqIHFF6Vv7ppwcEO1pQB4nHS0bAeobIw631xIqjyNU65nk0
	 MONkIbfqKW+MP746ualuTlivRgxDIgNh3fctgarrDVnJUqmoi09pHe63k1ktKEhQUD3Lk
	 xf98WODQJb/n80SkLMAhF19eDTtR5GnifkXg6Rblr14u1V4iiZP+svlcrdBKvq97+jJ1i
	 5/2ayZpduXxolrdj8tXdTyDktdLyvWYV5yymnxDIaHEpYqs0U/za0Qfnzq5OS1sTYSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606776;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:MIME-Version:Content-Type:Content-Disposition;
	bh=hmzxvrrxxBtXCEe3lQ+xdfG0kPliZq2/j8+NEjUrp9w=;
	b=cpWs/PIRMhjksGX45o/DJdTYFFYf0A+s8MasMYVOs1B5BxrTI7HFXW72N+v3ErFVI7Hc
	 P8KbLBW9xyOqvswgVnk5kPTLhUJc7ivSj4PqTZc1uCMcEMksI7LaCcsagz5e5CUg6RD5X
	 RbYiZf4D3+N0GTyogDeqyT43JJ3CSEjgPWTijEl4ZJKyF4zGA5Ymn6nSxSx3fcC8UElyz
	 h9V9BmrUPcvI77N+1336D/9pEtSF4YJQMSw0z8WNLupeuX/i8EKFq8tpYMiBa0xXAMaqN
	 Or00e8wJ/XOdtvYhHplxBMKpujtQ11Zarplk4sKP0O8dThctNbLywiy9yHyANw2idrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8331Jde;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0AA5960A2611;
	Fri, 18 Dec 2026 15:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8331Jde
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F157F1F000DB;
	Fri, 18 Dec 2026 15:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606775;
	bh=hmzxvrrxxBtXCEe3lQ+xdfG0kPliZq2/j8+NEjUrp9w=;
	h=Date:From:To:Cc:Subject;
	b=h8331JdedMLgDA6dyUKOiOS7hc0s1iow3TcB297CPfeA06JG2YPwnh7LQhUC2U8xj
	 z2R3CIubLivrCFheLXCSHlBCbTii/vwNNKOAj0QzoegKS2FNPZHzZONEhWbM+B3UiD
	 dajKimitWLmWQ8+zvLvjVNb5v3T6AJTD36ORvBqGXQul0d196BfhAOB6xvKIDFpr9j
	 eQm+G+hrDbOJbwj5c3Kpfql4GZlDLNv116Owa2Q9zYFbVs9cdFCsWJQW4ZYBKGu5Oh
	 7fYv4SJKBnseJTTZKjnxWf5wRRlCUMSqSIMiRuSmnhDyXOdjP/KGvgG/8k0aNfGODz
	 znbP3p/346H7g==
Date: Fri, 18 Dec 2026 16:12:49 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org,
	linux-kbuild@vger.kernel.org, Armin Wolf <W_Armin@gmx.de>,
	Arnd Bergmann <arnd@arndb.de>, Daniel Syauqi <syauqicode@gmail.com>,
	Dmitry Kandybka <d.kandybka@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Dmitry Voytik <voytikd@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Guido =?iso-8859-1?Q?G=FCnther?= <agx@sigxcpu.org>,
	HONG Yifan <elsk@google.com>,
	Hamdy Abou El Anein <hamdy.aea@protonmail.com>,
	Hamdy Abou El Anein <info@daylightlinux.ch>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Kees Cook <kees@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Leizhen Zhang <lzsx618@gmail.com>, Liu Shuai <770722922@qq.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mathias Krause <minipli@grsecurity.net>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nicolas Schier <n.schier@fritz.com>,
	Pavee Zheng <pavee.zheng@gmail.com>,
	Petr Pavlu <petr.pavlu@suse.com>, Sasha Levin <sashal@kernel.org>,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Vincent Mailhol <mailhol@kernel.org>,
	Zuo An <zuoan.penguin@gmail.com>
Subject: [GIT PULL] Kbuild/Kconfig updates for 7.5
Message-ID: <ayVNcc4lA-F1ZmQ0@levanger>
Mail-Followup-To: Linus Torvalds <torvalds@linux-foundation.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org,
	linux-kbuild@vger.kernel.org, Armin Wolf <W_Armin@gmx.de>,
	Arnd Bergmann <arnd@arndb.de>, Daniel Syauqi <syauqicode@gmail.com>,
	Dmitry Kandybka <d.kandybka@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Dmitry Voytik <voytikd@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Guido =?iso-8859-1?Q?G=FCnther?= <agx@sigxcpu.org>,
	HONG Yifan <elsk@google.com>,
	Hamdy Abou El Anein <hamdy.aea@protonmail.com>,
	Hamdy Abou El Anein <info@daylightlinux.ch>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Kees Cook <kees@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Leizhen Zhang <lzsx618@gmail.com>, Liu Shuai <770722922@qq.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mathias Krause <minipli@grsecurity.net>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Pavee Zheng <pavee.zheng@gmail.com>,
	Petr Pavlu <petr.pavlu@suse.com>, Sasha Levin <sashal@kernel.org>,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Vincent Mailhol <mailhol@kernel.org>,
	Zuo An <zuoan.penguin@gmail.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="+AXKjHe1AqOsGoG4"
Content-Disposition: inline


--+AXKjHe1AqOsGoG4
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Linus,

please pull the following Kbuild and Kconfig updates for 7.5.

All reported conflicts in -next have been handled before finalising
kbuild-7.5-1, thus I do not expect them to reappear.

There are two cross-subsystem changes:
  - Input: apm-power - remove driver
  - ARM: kprobes: Rename test-kprobes.ko to test-kprobes-arm.ko

that do cleanup before hardening the module name conflict detection.


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git t=
ags/kbuild-7.5-1

for you to fetch changes up to d21580729e8ba701bf03ba9471c9b1ee42023df3:

  kbuild: add Bash completion for more Rust targets and `CLIPPY` (2026-12-1=
8 15:44:30 +0100)



----------------------------------------------------------------
Kbuild updates:

 - Follow-up changes and cleanups for toolchain checks that were moved
   to scripts/Kconfig.toolchain

 - Continue deprecation of mod_devicetable.h:
   - Move struct cpu_feature to a <linux/device-id/cpu_feature.h>
   - devicetable-offsets and file2alias: Include the needed device-id
     headers instead of the catch-all

 - kbuild: detect module name collisions between '-' and '_'
   Related cross-subsystem changes:
    - Input: apm-power - remove driver
    - ARM: kprobes: Rename test-kprobes.ko to test-kprobes-arm.ko

 - Continuation of kbuild speedup:
    - kbuild: calculate list, composite object state per object
    - modpost: cache section relocation mismatch state
    - modpost: emit module descriptors as assembly
    - kbuild: batch module finalisation

 - kbuild target dependency fixes:
    - kbuild: make rq-offsets-file an explicit preparation dependency
    - kbuild: move preparation checks out of single-build
    - kbuild: move scripts/mod target out of single-build
    - kbuild: avoid recursive make headers when HEADER_ARCH is set
    - kbuild: serialize scripts after scripts_unifdef

 - Minor changes:
    - kbuild: prevent building single targets twice
    - kbuild: Makefile.lib: fix offsets generation with debug info
    - kbuild: drop the tools/ target
    - tools/build: Deduplication and reduction of 'DESCEND' messages
    - Eliminate CONFIG_CC_HAS_ASM_GOTO_TIED_OUTPUT
    - check-uapi: avoid truncating the failure count in the exit status
    - scripts/config: honor $KBUILD_OUTPUT by default
    - kbuild: builddeb: Use ${KERNELRELEASE} consistently
    - kbuild: deb-pkg: allow to set package name version
    - kbuild: dtbinst: Create destination directories before installing
    - scripts: checkkconfigsymbols: detect references in visible if stateme=
nts
    - scripts: extract-vmlinux: return failure when extraction fails
    - kbuild: sort the config fragments in kselftest-merge
    - kconfig: diffconfig: preserve a final line without a newline
    - scripts/config: preserve ampersands in string values
    - scripts/config: print string values literally with --state
    - scripts: diffconfig: return failure on input and argument errors
    - scripts: checkversion: match complete version macro names
    - kbuild: add Bash completion for more Rust targets and `CLIPPY`

Kconfig updates:

 - Minor changes:
    - kconfig: show number of search results in search UI
    - kconfig: fix use-after-free when a variable refers to itself
    - kconfig: fix dangling check_top after an unexpected recursive depende=
ncy
    - kconfig: add prop_err function to simplify property error handling
    - kconfig: error on reverse range
    - MAINTAINERS: cleanup Kconfig entry
    - kconfig: tests: avoid mutating extra_env dicts in Conf

----------------------------------------------------------------
Daniel Syauqi (2):
      scripts/config: preserve ampersands in string values
      scripts/config: print string values literally with --state

Dmitry Kandybka (1):
      kbuild: Makefile.lib: fix offsets generation with debug info

Dmitry Torokhov (1):
      Input: apm-power - remove driver

Dmitry Voytik (1):
      scripts/config: honor $KBUILD_OUTPUT by default

Guido G=FCnther (2):
      kbuild: builddeb: Use ${KERNELRELEASE} consistently
      kbuild: deb-pkg: allow to set package name version

HONG Yifan (2):
      kbuild: avoid recursive make headers when HEADER_ARCH is set
      kbuild: serialize scripts after scripts_unifdef

Hamdy Abou El Anein (6):
      check-uapi: avoid truncating the failure count in the exit status
      kbuild: detect module name collisions between '-' and '_'
      scripts: checkkconfigsymbols: detect references in visible if stateme=
nts
      scripts: extract-vmlinux: return failure when extraction fails
      kconfig: diffconfig: preserve a final line without a newline
      scripts: checkversion: match complete version macro names

Julian Braha (3):
      kconfig: add prop_err function to simplify property error handling
      kconfig: error on reverse range
      MAINTAINERS: cleanup Kconfig entry

Konrad Dybcio (1):
      kbuild: dtbinst: Create destination directories before installing

Leizhen Zhang (2):
      kconfig: fix use-after-free when a variable refers to itself
      kconfig: fix dangling check_top after an unexpected recursive depende=
ncy

Liu Shuai (1):
      scripts: diffconfig: return failure on input and argument errors

Lorenzo Stoakes (ARM) (4):
      kbuild: calculate list, composite object state per object
      modpost: cache section relocation mismatch state
      modpost: emit module descriptors as assembly
      kbuild: batch module finalisation

Mathias Krause (1):
      kbuild: prevent building single targets twice

Miguel Ojeda (1):
      kbuild: add Bash completion for more Rust targets and `CLIPPY`

Nathan Chancellor (7):
      scripts/Kconfig.toolchain: Remove CONFIG_CC_HAS_NO_PROFILE_FN_ATTR
      scripts/Kconfig.toolchain: Do not dynamically probe '-fno-addrsig'
      scripts/Kconfig.toolchain: Clean up '-fno-allow-store-data-races' han=
dling
      riscv: checksum: Fix CC_HAS_ASM_GOTO_TIED_OUTPUT check
      Eliminate CONFIG_CC_HAS_ASM_GOTO_TIED_OUTPUT
      scripts/Kconfig.toolchain: Document minimum supported versions for dy=
namic checks
      ARM: kprobes: Rename test-kprobes.ko to test-kprobes-arm.ko

Nicolas Schier (2):
      Move struct cpu_feature to a <linux/device-id/cpu_feature.h>
      Merge tag 'kbuild-mod-devicetable-deprecation-cont-7.5' into kbuild-n=
ext

Pavee Zheng (1):
      kconfig: tests: avoid mutating extra_env dicts in Conf

Sasha Levin (2):
      s390/pkey: Include <linux/device-id/ap.h> for struct ap_device_id
      kbuild: sort the config fragments in kselftest-merge

Thomas Wei=DFschuh (3):
      kbuild: drop the tools/ target
      tools/build: Deduplicate the descend commands
      tools/build: Don't print DESCEND messages when executed through kbuild

Uwe Kleine-K=F6nig (The Capable Hub) (2):
      devicetable-offsets: Include the needed device-id headers instead of =
the catch-all
      file2alias: Include the needed device-id headers instead of the catch=
-all

Vincent Mailhol (3):
      kbuild: make rq-offsets-file an explicit preparation dependency
      kbuild: move preparation checks out of single-build
      kbuild: move scripts/mod target out of single-build

Zuo An (1):
      kconfig: show number of search results in search UI

 .gitignore                                         |   1 +
 Kbuild                                             |   7 +-
 MAINTAINERS                                        |   3 +-
 Makefile                                           |  32 +-
 arch/arm/configs/pxa_defconfig                     |   1 -
 arch/arm/probes/kprobes/Makefile                   |   8 +-
 arch/loongarch/kvm/main.c                          |   2 +-
 arch/m68k/include/asm/module.h                     |   6 -
 arch/riscv/lib/csum.c                              |   4 +-
 arch/x86/include/asm/uaccess.h                     |  82 ++-
 drivers/input/Kconfig                              |  12 -
 drivers/input/Makefile                             |   2 -
 drivers/input/apm-power.c                          | 122 ----
 drivers/s390/crypto/pkey_cca.c                     |   1 +
 drivers/s390/crypto/pkey_ep11.c                    |   1 +
 include/linux/cpufeature.h                         |   3 +-
 include/linux/device-id/cpu_feature.h              |  23 +
 include/linux/kbuild.h                             |   2 +-
 include/linux/mod_devicetable.h                    |  14 +-
 include/linux/module.h                             |   3 -
 include/linux/vermagic.h                           |   2 +-
 kernel/gcov/Kconfig                                |   1 -
 scripts/Kconfig.toolchain                          |  80 ++-
 scripts/Makefile.build                             |  16 +-
 scripts/Makefile.dtbinst                           |   4 +
 scripts/Makefile.lib                               |  13 +-
 scripts/Makefile.modfinal                          |  40 +-
 scripts/Makefile.modpost                           |   2 +-
 scripts/bash-completion/make                       |   3 +-
 scripts/check-uapi.sh                              |   2 +-
 scripts/checkkconfigsymbols.py                     |   3 +-
 scripts/checkversion.pl                            |   4 +-
 scripts/config                                     |  33 +-
 scripts/diffconfig                                 |  19 +-
 scripts/extract-vmlinux                            |   1 +
 scripts/kconfig/lkc_proto.h                        |   2 +-
 scripts/kconfig/mconf.c                            |  11 +-
 scripts/kconfig/menu.c                             |  49 +-
 scripts/kconfig/nconf.c                            |  11 +-
 scripts/kconfig/nconf.gui.c                        |   2 +-
 scripts/kconfig/preprocess.c                       |  21 +-
 scripts/kconfig/qconf.cc                           |   2 +-
 scripts/kconfig/symbol.c                           |   7 +-
 scripts/kconfig/tests/conftest.py                  |  16 +-
 .../kconfig/tests/err_num_reverse_range/Kconfig    | 111 ++++
 .../tests/err_num_reverse_range/__init__.py        |   8 +
 .../tests/err_num_reverse_range/expected_stderr    |  11 +
 .../kconfig/tests/err_transitional/expected_stderr |   2 +-
 scripts/kconfig/tests/preprocess/variable/Kconfig  |   5 +
 .../tests/preprocess/variable/expected_stderr      |   1 +
 scripts/mod/.gitignore                             |   1 +
 scripts/mod/Makefile                               |   8 +
 scripts/mod/devicetable-offsets.c                  |  60 +-
 scripts/mod/file2alias.c                           |  57 +-
 scripts/mod/modpost.c                              | 645 +++++++++++++++--=
----
 scripts/mod/modpost.h                              |   8 +
 scripts/mod/module-offsets.c                       |  32 +
 scripts/module-common.c                            |   3 +
 scripts/modules-check.sh                           |  13 +-
 scripts/package/builddeb                           |   4 +-
 scripts/package/mkdebian                           |  12 +-
 scripts/tags.sh                                    |   5 +-
 tools/scripts/Makefile.include                     |  12 +-
 63 files changed, 1162 insertions(+), 509 deletions(-)
 delete mode 100644 drivers/input/apm-power.c
 create mode 100644 include/linux/device-id/cpu_feature.h
 create mode 100644 scripts/kconfig/tests/err_num_reverse_range/Kconfig
 create mode 100644 scripts/kconfig/tests/err_num_reverse_range/__init__.py
 create mode 100644 scripts/kconfig/tests/err_num_reverse_range/expected_st=
derr
 create mode 100644 scripts/mod/module-offsets.c

--=20
Nicolas

--+AXKjHe1AqOsGoG4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEh0E3p4c3JKeBvsLGB1IKcBYmEmkFAmslTW0ACgkQB1IKcBYm
Eml5Ug/+OrAWxx9qWyAToo2efMfkr3R1cZrR0oY/gXsP3iyOqVLK3wlzVsN2Suop
cmHeq2TAfFr2Eizuth+XCPEivwt/q57WSqGHPeHfwO4VXgUkgG6e3qIUYWTww6G+
yBdgLk3LWUlpvM8Tbl70vNXblqBuP7QIBHLfeyY+zq/+xXOisc5gtmB8CJh+sTpZ
6/vUM7zU0TB0pp2qzFj92cshf24wvtrt2GsQRFqZaMnD+QYu1dE6ecw/Q7KPJEPs
FQStMTO2J0p9WKkDBP/9yf04n34eH6KVyh0mYXaMyKEWSNin0k4o3lK+TmzK2Qqs
3Bdd2e6F1sOIhEAIa3Z6a7FQzTD7bKhmNA9mWbNVwBTz+mm5YF3xKixfjlQAiCsQ
iU9AGVglv1vhn5ahlDpi6HGFm/xv2GsgXGz3/B0ZxmNZ9nlXp+mwxGCU4N5rgzA7
mzjPk7jZPr2/o9zQrBsLuERY4pX5fUCK8x8f+eaG8+EiwVQPGRdkfugQqq+fJWpK
90Ef9MO36XpC1K6yoPZxiSPh6I092IQQf7qnU6YVpcKmTDDtgsze7hOoYnBZLKPP
Hmu8RVM1D+qVhF/wyhwS6HY7SvhOhOv3Ee+t2gFNbAuyf6urBKF2cIQthOwvy2hn
yIYi6/vBYd3yQzdQyMbCi5gMRe7/mkRQbQSn/VI1kk/hGJ+tL60=
=jbuD
-----END PGP SIGNATURE-----

--+AXKjHe1AqOsGoG4--
