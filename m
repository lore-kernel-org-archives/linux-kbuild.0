Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945528;
	b=N2GliVggMkS3x9R1dIunu0zOj1E8hsgHe0HCoKmj+l4KyiAAd5cHov9WLz4TvlTIZMFw
	 iJwQlMJ6eiFQrn+CEloY3D/x/nnnu1SXTZXyNAMzDpH2gbL5sP99S9r2vQgmWLg5CIiX7
	 n9HRh17Y6Hut4KNKF0qxGFPe1FDbNPFAUGh2EqRSsEiXrNTqEBmMTSiNt0Wa9PlSZRsI/
	 2kbhbH7deJ+456MtNGEK9GmNVirR6HOrUUEfYELS4X3ozxhwzWA+2eHHYdmRdkn92Mw9q
	 ekBPai7izqtmm4/BLhXrhfoXTV0pgqEjXkYbEQARE0fndqZgIN86e84SmhNwAsm+ygQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945528;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=OZYqFseHPXDfBkyMOLaWKTZb+OsehZ2iopq6s6q0png=;
	b=x/XUS2BrcFwmjt0Hqawkn5cb/wj67GjgGmNQqJlzP+xb5Zl7UQc6qZupEMp1hTP5CmYL
	 eUT8WwCC9EPfrNXuBGNCeIeHWgoBe3B4Trl458EEppmEmc27VJF8nUMdfCehUkXeGMy+W
	 eYxiR3er98KhZs+gJf7rG9juXFSJoF9p57Xv72gRwlpktq85JKFR+zshN86UGZYxfTeMi
	 chdTzG6ofI+ZSLxC7eCsUsxNOLdvLOzH3or9xpUdSfb/eve/SyCXQZRJP1Tshc2U8awjn
	 tZ4j2Rb64g/J/z7aVd+ZCPYSAs4ffisTr71ovF2TYGmN80iA/BvEh9gpWMzsPuKWWwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNkV4fmh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3BF606A31A;
	Thu, 10 Dec 2026 23:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNkV4fmh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D3D51F00936;
	Thu, 10 Dec 2026 23:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796945528;
	bh=OZYqFseHPXDfBkyMOLaWKTZb+OsehZ2iopq6s6q0png=;
	h=Date:From:To:Cc:Subject;
	b=gNkV4fmhgZgCpm9IpdHB/o/VgTRSU11k49RQ5SfDEsx1txQmPn8jqUuKs9btXjMMV
	 eGmHES/v82/3WnLeLIm5b6XuLZH90J6agQQwzDG58fmA5rVICMz/EkiMj1OVEB4T6+
	 y1K0mBntILiwjDbPxfimc1m84TRcBBingKxHIG1/Vhpf+MVUg9rNGoXuEnM/u9ifkm
	 YHjdhb2WHH7FYI9o40nNQji+SqHNg5QGqneIEXoOZfRpQDw0gwff2BYqIN3kLC5ksp
	 3evMjjvR8XVLxVzp9zmJt9kQ8wjH+t5Iwea0dFI0eCBme6jwdWPx3RVTFaGo0rKb8u
	 0diq3I14vIVcQ==
Date: Thu, 10 Dec 2026 16:32:04 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org
Subject: [GIT PULL] Kbuild fixes for 7.4 #3
Message-ID: <20261210233204.GA2596880@ax162>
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

Hi Linus,

Please pull this single fix to address a problem with the mksysmap C
conversion that landed this cycle. If there are any problems, please let
me know.

Cheers,
Nathan

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git tags/kbuild-fixes-7.4-3

for you to fetch changes up to a9690d17841dd050820909073ff2900ffa2b482a:

  kallsyms: Omit unnamed local symbols from System.map and kallsyms (2026-11-28 14:18:25 -0700)

----------------------------------------------------------------
Third round of Kbuild fixes for 7.4

- Do not add unnamed local symbols to System.map and kallsyms, which is
  a regression from the mksysmap C conversion. The presence of these
  symbols causes the kallsyms self test to fail and occasional
  inconsistent kallsyms errors with certain architecture toolchain
  combinations.

Signed-off-by: Nathan Chancellor <nathan@kernel.org>

----------------------------------------------------------------
Ard Biesheuvel (1):
      kallsyms: Omit unnamed local symbols from System.map and kallsyms

 scripts/kallsyms-sysmap.c | 4 ++++
 1 file changed, 4 insertions(+)
