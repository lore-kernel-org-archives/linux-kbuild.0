Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723136;
	b=EjsE7hGK4urFFOzh9ie5DeS0zhS7UJp9SYgosTyThhdghUlywr/oWfKFhhiMu9leVKvw
	 YzzgrMv2nL93OFpKr/fXDiM05G3lfMqCl/Pik3awnezpdQEJZnJ5cl6x+8dBIB/GLfHcN
	 ER1vT5Y3VFjBf2eR0tC3LCkbUJ0T6+CmvDobyTFDJvWqgx43spmYz2EI3IAurMfAvLe1U
	 TpN80EV+HVJWC0knEr5aoYyUxR5r6t/GHRwtf/435ZLNDtILunEoeRvzV0qgx72j+8z9J
	 dVUhPONqRhaQgCPHoubennehxwV4CQAY+WnJcBU85SS02pORSZa8o06RUf6tSi+N6fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723136;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=nFc2zS+12axrTHiB4v7v/gjZeOJ4tZG3gq/zn068408=;
	b=FVJomd1KB3RpyVmDGUyBuwe6qIiSBsQlYEu+GdKKe1k4T2+9IX2YJRFDG3ATRk2oK99u
	 tQIhxLPLSTdyiXpjNEGzczlbABUi3eGBZfBxiPDtMCH3NnQfGiMlcOTE1Jma7CwQz7+9l
	 BiR11b7gbIX5lPwgmSwkjq4tywRVzidjCiQIxijKr4UgM7z1DvoBFxifVLJoOhDKoWEGm
	 fzkNYlckE1jyjduHyZoiK3XO8r1CICQBazZepTFUAlliWcUPKN3LOB58SUDfjeoUOvvDl
	 5hCCKpufn7ZePcXOi9wECpsExGiSCGmgFDoCYGxCJR0MhStVCRYG1QNNIgPwudBF2Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lqFZm/Il";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A4A606A32F;
	Sat, 19 Dec 2026 23:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqFZm/Il
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7520D1F000D9;
	Sat, 19 Dec 2026 23:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723135;
	bh=nFc2zS+12axrTHiB4v7v/gjZeOJ4tZG3gq/zn068408=;
	h=Date:From:To:Cc:Subject;
	b=lqFZm/Ilis8zhTcIpNCA6AIdOoryP1EZuXThPTB6W63h0fyvsC6fvVz9N3TOfyjTA
	 8DrrJgyfTRlsO2HcMymta+O9xzMaMcMeNNiia4sWTkvlQqsGIKnDouGQCZcgU9TsWh
	 mMLX3U3QvAAwU/BV2gpYwSBmAQQBI98zcSJqH+fCgc1iSk9ixubBjWxP3ffFxQu2LF
	 j+LGG5Wgl/HPYgp+s0WLbY0cvfReFJK4HMxfuyDwA6Y42Wohw40sp1N3ATUX+f/2fd
	 L7XSiYKGCpGjZAEj3TAmSIAx7ly6AyNJ/7LpDJBdm3v+TRUzxEstTr6qnpeWJLc742
	 ZaYk4rASEqppg==
Date: Sat, 19 Dec 2026 16:32:11 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org
Subject: [GIT PULL] Kbuild fixes for 7.4 #4
Message-ID: <20261219233211.GA607907@ax162>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Linus,

Please pull this final round of Kbuild fixes for 7.4. Full details in
the tag, if there are any problems, please let me know.

Cheers,
Nathan

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git tags/kbuild-fixes-7.4-4

for you to fetch changes up to 78630b946bdd7b6ff208d49aaab4aa1a5294620c:

  kbuild: Move clang's -Wunsequenced-volatile to W=2 (2026-12-18 13:30:42 -0700)

----------------------------------------------------------------
Fourth round of Kbuild fixes for 7.4

- Globally disable Python bytecode generation to avoid writing .pyc
  files to the source tree, as it is currently disabled ad hoc. This
  became more noticeable after commit 48ebe1cbbeb5 ("kbuild: compress
  the kernel with pigz if available"). Ideally, this will be reverted
  in the future while taking Documentation's approach of defining
  PYTHONPYCACHEPREFIX within Kbuild to write to the output folder.

- Add additional search folder for bash-completion to fix Kbuild's make
  completions on newer bash-completion releases.

- Fix recent awk conversion in merge_config.sh where '-r' hid the
  warnings when options did not take effect after running make, which
  makes '-s' error without any output.

- Move a new clang sub-warning, -Wunsequenced-volatile, to W=2 to
  unbreak builds with -Werror.

Signed-off-by: Nathan Chancellor <nathan@kernel.org>

----------------------------------------------------------------
Gabriele Monaco (1):
      kbuild: fix bash-completion for make on newer versions

Nathan Chancellor (1):
      kbuild: Move clang's -Wunsequenced-volatile to W=2

Seth Langer (1):
      kconfig: merge_config.sh: preserve mismatch warnings with -r

Thomas Weiﬂschuh (1):
      kbuild: inhibit all Python bytecode writing

 Makefile                        | 3 +++
 scripts/Kconfig.toolchain       | 3 +++
 scripts/Makefile.warn           | 1 +
 scripts/bash-completion/make    | 1 +
 scripts/kconfig/merge_config.sh | 5 +----
 5 files changed, 9 insertions(+), 4 deletions(-)
