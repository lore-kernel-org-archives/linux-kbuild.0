Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409884;
	b=rGP3l8pR8dv+SMauOGIURuPZi8lZZc42dsbWWuLF9jbZvIjLNyc34CcCsD4wWEDcRwfX
	 WPP5jlk6blSbSc3HwAZR2XqPDOXm+6x/zZuIX8FtBVudugwRfwfKG1VcnYYAz/fK+SDP3
	 eMiwsr/zXQQ0L3F+YOk7hhieBQbQxXGmALeaeo19nMOJ6Q/e8SoMtWwZ1JstB7I2cwUzs
	 aKXJoIl/rteUFmqOKJkGcmRfLOde8eXDZSNc56MxQ15uR2yOGqxHP9W38OsSwj+CmY/m9
	 o0joFjdEqsCDeqGDtuZCDd3xKc6le7H4tlgN1az9JdtIl/gip7XxdF2JqwGbtS3m3sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409884;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YPLZ2/WOtaqD1Qk26WdLf2xCC+MFRLj1/GHvNHdN2IA=;
	b=QqQmuiNYnB1JigkzOYk9hlbnkIPGGqf1AXszv8iJIYlwL2BsiUMlPgV6KBSUni0l5bCw
	 FnS7ssZOAYSWSASJhqYpkq8/fUVbzOUoCwoq9/+dJMJpwEpTcT9DboHmLuOWy3BAz/Nb4
	 wOnVLluBpkIJO0imUsE+2qLT4EOu37HPpLpr/jg3tEiDCtwN1qY47T5CiJajbbAtPDCAr
	 8XgiPOkCtdhrNRftNn8LM6J7qTnCOad41EmshhMl6vhtd2qV9vFMSSHMNrDh6Q5OKnTsr
	 hZ3DmVwPUM4NDW/g6Y/ymA422hU5es7mNSTlXFcidfdvudiYLMy/R6N0EpHvg+uLsaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qf/Tr93e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BC9AC606A689;
	Fri,  4 Dec 2026 18:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qf/Tr93e
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B22011F00A22;
	Fri,  4 Dec 2026 18:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409884;
	bh=YPLZ2/WOtaqD1Qk26WdLf2xCC+MFRLj1/GHvNHdN2IA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Qf/Tr93eTcncJRmCxdm5/cx+OEHBRhAp08K7wXRzSqlqjWNserp7RqgLDccdUMVuT
	 EgdQmeXA4ejz8r7Xx6HcYlI//mFeYsTwZaryyBieFbvs/uEgyxLMhlj8PAzazuABRn
	 HnpSg89fvXEdf7OfyJP/Wsz6ZIhEcocFN0AZ/2A+0yVTmdVr8Y9s9ZJp1Qs+duSt90
	 +4uN/8r7KCP/Qn6qUK5QWMb3EguI/Sw/+DMfrX1SgOfiu0tQJy5zEzssJhcOxLenzK
	 DjWGeYnMyl9jivyQAd4HBsmBMw8dn8wpSTsJ8aRyzfBi6v+Umj5AykkLdu2km/ki08
	 dCVOKKzahfdkw==
From: Nicolas Schier <nsc@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>, 
 Julian Braha <julianbraha@gmail.com>, Pavee Zheng <pavee.zheng@gmail.com>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>
References: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>
Subject: Re: [PATCH v2] kconfig: tests: avoid mutating extra_env dicts in
 Conf
Message-Id: <179640560400.630805.383022022069459603.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:33:24 +0100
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
X-Mailer: b4 0.17-dev-96b3f
X-Developer-Signature: v=1; a=openpgp-sha256; l=725; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=/qjEoBfXLjYgPB6FdyR1LFW6WlPvbxXYx0Z+DW4o4O0=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrEvlmaciw6X8qL2V+FqnQiuI5rCWMnSQE/PTuk
 WcbvJinE+WJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCaxL5ZgAKCRAHUgpwFiYS
 aZzFD/sHzcGMggA37DVj2mNMIxFZQiTx2t0+f5E4exXhTnbEU+Iltm5Ji29xsjv/k6H6Xi0BJVa
 CZTVLeJ6m4htEUV7R2xaNO7o9b+mBUmOMR8zq6DiJ9K+umgULRNnvTB84OCK6dhe5bj5YfQzV1X
 Eog8EPHv0NtToNRxkKcX70bAEU8tCneChriw3DE5i04uK3XFBJhziAASNr2gO1ldVEOMuUCeaVG
 hZxqkh2OawFRCP3KX5CaKCDQT3QHrX46I5rmeVYbERvRN/ARVeaan+av0ld/S1tSkh63cWZTujx
 r0AnIUM2JO2dvDAyxRRO92FCPI69zUFkwtDvloe7Q9/rgZFDWXLmXpBzMmf3TWCaa5aC+D8YwVC
 xKOiBbXp8FDcr4lQBIEs5XVZLNT7EoMyVfkHCCz8LPUUU1lMm2Ozwo+Epu1rhQpaPlvTgP1CRPL
 ZC3cngxMcyIBNAbzetul8wKF9FEwrGLOuayzyZn+xen2jmgoyz4zlR31z2a5lxZpeoAdpekbtJs
 6llsSYj3s5wahv3rPbbwKnpowLVM/O9Ppiwv270lCOgrVlfg2agPFT8YJacXxbDz26zIcKx2l5p
 Ob+h2U+hPJjoU8tDeW2l3fW1gfXVhu3g7z6nRePeolvX9+d1znBLgLUQ7MamLRERO0gJWXgdrfl
 S4Z30WwTyL4Yqgw==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Fri, 04 Dec 2026 18:26:18 +0800, Pavee Zheng wrote:
> kconfig: tests: avoid mutating extra_env dicts in Conf

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] kconfig: tests: avoid mutating extra_env dicts in Conf
      https://git.kernel.org/kbuild/c/5b6d5e2d

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped,
reverted or modified (e.g. trailers).

Patches applied to the kbuild-next-unstable branch are accepted pending
wider testing in linux-next and any post-commit review; they will
generally be moved to the kbuild-next branch in about a week if no
issues are found.

Best regards,
-- 
Nicolas


