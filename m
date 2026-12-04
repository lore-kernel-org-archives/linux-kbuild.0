Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424622;
	b=f4KNQWE/GqhwPbSmXGberL7XxnszpclsR2+Ikt5F/gPQqQH+TQK2HqyFQOUuixm446sk
	 O2YHyi8lES9rlHoAEx09Ut9f3G/PplqWd4kSobyUHjgXFNm6YNIbdZkI/RRxUD5Pz6jjj
	 b+ljkvaZoFuXLQK9h0dg4sw9R7YpX26idFshNS4sqCEq81/BWsfZVKtSWx35L/v+zoV4f
	 ++AIVHl8Zjnk4lMsulDdufGWUwBEWWrQCRA+6vGD/jAiQmSKSAlOTrfv4cxARaxukOkL8
	 ZmfWKFgWoYzI9Adb7Lo0XVKy+M3SwmJeyl9gifMsh1muhkuqpLBG/LSbPTNzYZJTCPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424622;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xtWSZEUHFiYn/SDwCdgdaYFaiuB775Me1hW0YzGToR0=;
	b=yMTx1vhipc+1XB1F3JbCd0sgbQtNzWYsV/XWskMFBfafHfQmX2w/WugOW9o9Sr/t/6Vq
	 FgF9RoCZMkS70hS4RV+1SrSpDyW5Cqg1G1V/jhlBmdC/FMgEIoS+9sYICaEmzXnuN7wym
	 FuACFABj2JxO4fes6tk2J3agCtboOHZF3hWeYh9/1sYhL6V77EHQUTafuyIy1QhYaOLKZ
	 P6JrnyaIXWJm9W8oTZKTrKwqM+hyX7U0W+GVlie4giiVZ4KaMRfJ8k+qbSks6X9OGPnoy
	 4Ur2/xIqsGIAyLPqzphEJqbMnL3wbWEHbAna6pS9kxLmQM9fat9FCkuPLKhwmXRKjeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xn/MYMMM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22115606A690;
	Fri,  4 Dec 2026 22:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xn/MYMMM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3A741F00A10;
	Fri,  4 Dec 2026 22:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796424621;
	bh=xtWSZEUHFiYn/SDwCdgdaYFaiuB775Me1hW0YzGToR0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xn/MYMMMeZX8EbHJhQfFYn3uDAWlHvtIhJz4/oQe16Sx7PEWgCkYmTGHiTtFznPZ/
	 Qy8JXxcy5vPC1+hSfD/tUyaiNXI/yP6Ckviu4qdFrcvhpD+y4WCFpkmSzoa9V9/R+R
	 kxHvXmfwEYIya5odEnNoEgj6H7pVLil/yap2gPiUspBD7fb2HjyQLbdycZwzLVhdu5
	 BzvmSZk/f+/XNcvx2iu9aUB5Ol11iRLfBskyXKhLuAndlGSHx0IR+d4dsK6kfiQOqF
	 9NBbfCsK1LUoC948P6nihTr7CjWn/GjU1MEhoZny8vANkbD/bi/sGOXy6fybbyxw1/
	 ic4OzBH0l+gYQ==
Message-ID: <sashiko-outbox-250782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/11] Documentation: Describe auditconfig build
 target
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ahmed S. Darwish" <darwi@linutronix.de>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Julian Braha" <julianbraha@gmail.com>, "Emanuele
 Rocca" <ema@debian.org>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Ingo Molnar" <mingo@redhat.com>
Cc: "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Frederic
 Weisbecker" <frederic@kernel.org>, "John Ogness" <john.ogness@linutronix.de>, "Derek
 Barbosa" <debarbos@redhat.com>, =?utf-8?b?WmJpZ25pZXcgSsSZZHJ6ZWpld3Nr?=
 =?utf-8?b?aS1Tem1law==?= <zbyszek@amutable.com>, "Daan De Meyer" <daan.j.demeyer@gmail.com>, "Luca
 Boccassi" <luca.boccassi@gmail.com>, linux-rt-devel@lists.linux.dev, debian-kernel@lists.debian.org, linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203224916.118064-12-darwi@linutronix.de>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-12-darwi@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:50:20 +0000
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Documentation: README.rst wrongly says auditconfig prints
  suggested changes
--

commit 26f60e3b3bb3f18437be7251e968b6c973b03400
Author: Ahmed S. Darwish <darwi@linutronix.de>

Documentation: Describe auditconfig build target

This commit documents the make auditconfig build target, its policy and
overlay arguments, and its diagnostic output in
Documentation/admin-guide/README.rst, and adds a cross-reference in
Documentation/tools/kconfig-audit.rst.

> diff --git a/Documentation/admin-guide/README.rst b/Documentation/admin-g=
uide/README.rst
> index 77fec1de6dc86..6f78988d4005c 100644
> --- a/Documentation/admin-guide/README.rst
> +++ b/Documentation/admin-guide/README.rst
> @@ -256,6 +256,35 @@ Configuring the kernel

[ ... ]

> +``auditconfig`` reports kconfig options whose values do not match the
> +selected rules profile. Each diagnostic includes a severity, such as
> +``FATAL`` or ``INFO``, plus the suggested configuration change.
> +
> +Apply the reported changes as needed and run ``make auditconfig`` again,
> +against the same rules, until no relevant diagnostics remain.

[Severity: Low]
Does auditconfig actually print a suggested configuration change?

In tools/kconfig-audit/audit.py, Report.print() and
Checker._find_symbol_rule_issues() only report the severity, the observed
mismatch (such as "is disabled" or "has the wrong type, expected boolean"),
and an optional rationale or documentation link.

For wrong-type symbols, the output does not even state whether the rule
expects the symbol to be enabled or disabled, so users do not get a
suggested change to apply.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203224916.1180=
64-1-darwi@linutronix.de?part=3D11
