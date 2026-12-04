Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404940;
	b=S5qlDT1Tsrasda+oNaVbltUX/QOC8cRnhfMe6vtgWPZhfBUaAMbz3LyU56n0o+e2Z/Fa
	 M6Qwg8igl0hzbcvNQ009Ugok8FSeGCJ/Jgvykd+7K6cPvHpJ0+dAFvbL2oSIQEaMQ5zv4
	 vatiN6LlaNHsmzjkInTF6Co9l7ZVvUtugyUrItPHWhDrsV34b3q0jOVeJkbTY4TcBJZYo
	 uqUuqDNoygXNOPsTC2DLB8R05So14T9yq61yJPRBfLH9FW5E51uAs7DOVibEb1AM2uEAV
	 qqaSxIw5pU6Hf3JtB2/Wdvhmx1gMUgbLuzhSUYoIxsnFIg+6XoYGcli4RDko2Qi2cOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404940;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization:x-ms-reactions:
	 X-purgate-ID:X-purgate-type:X-purgate-size:X-Notice:X-purgate:
	 X-purgate:X-pfmilter;
	bh=ajK2igTDaFE53jbpeG2bKW9+bjX1llKeKstZfWPnNGc=;
	b=ROsY7AQQBmbgKXRnsJPa9400I1W7gUNPp9HFrhkK9XZSHL2fxqX+6FXcBG0D8BE1qwV8
	 hOEbeFeW6LyiEU8gjruhxai70yDXXtw5DbZgRxd2E/ATMeFtJQAaoBFXjsgjG7Ui1YAyw
	 fMDfH5GQvBpbGmlqzZ1RBvAf8leQU8cHb32vTJPgPYBc6lxf5LShbASyFkOnISmu37Jx2
	 1DM33lMezCNarJaaKr6bEJNFfWAdzbcBG9uAVFQDB2Cx6P4cWzj9Nq1ji1zZUUue+m5J5
	 gq3WCY08TB5jagCuNQXESLRpRpAfjWsPG42ObcFsDdatTfjsCd2dX4nhxxiNTcvWeyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fritz.com;
	spf=pass smtp.mailfrom=fritz.com;
	dkim=pass header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=C3iniViw;
	arc=none smtp.remote-ip=212.42.244.94
Received: from mail.avm.de (mail.avm.de [212.42.244.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017D6606A32C;
	Fri,  4 Dec 2026 17:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017D6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fritz.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fritz.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=C3iniViw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fritz.com; s=mail;
	t=1796404935; bh=JADGCobPqeTq9hFw/hr38Xl4iLNq4hXTGZ2b6wMQ6fA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=C3iniViwcMz80SoKCX5s0VvEWit7VPDqEeDy6KTl106q6rdQqt7Y3bqwpc4G9M3I2
	 GYqzqTd15FaI91sXKdxg6uqXkc4JQoUMYSf7x3eVqGj4HZ4yUAieu0kY8VYvZIL+Kw
	 uIR3iS//l9YnmVRin1LRvgM9p+SKjXo3pRT0hkeTo+5suUQ8E5zzCU7bkYCVJQJS3E
	 DegcEp3bwSmFiq7xGHE2igbbxjAYflIbsaaRzy5tKc4czNOZ37zhnjVeSARyA3eCN2
	 EKxNFvxQDjjJZiQillzg+zp1EhKX8a19OrJEt2y8pZOpvndYGYQcZzzMDiNe9w65oe
	 sVO06Pme2KQ8g==
Received: from [212.42.244.78] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <n.schier@fritz.com>)
	id 6b12f6c7-072e-7f0000032729-7f000001b6f6-1
	for <multiple-recipients>; Fri, 04 Dec 2026 18:22:15 +0100
Received: from mail-auth.fritz.com (unknown [212.42.244.78])
	by mail.avm.de (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 18:22:15 +0100 (CET)
Date: Fri, 4 Dec 2026 18:22:14 +0100
From: Nicolas Schier <n.schier@fritz.com>
To: pavee.zheng@gmail.com
Cc: Nathan Chancellor <nathan@kernel.org>,
	Julian Braha <julianbraha@gmail.com>, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] kconfig: tests: avoid mutating extra_env dicts in Conf
Message-ID: <20261204-warping-denim-axolotl-eec93b@l-nschier-aarch64>
References: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204-patch-kconfig-tests-extra-env-v2-1-fe3787d1b040@gmail.com>
Organization: FRITZ! Technology GmbH
x-ms-reactions: disallow
X-purgate-ID: 149429::1796404935-5ADABA2B-51025937/0/0
X-purgate-type: clean
X-purgate-size: 3031
X-Notice: Whitelisted
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-03  mail-id: 61B0DA03A2  external: no

On Fri, Dec 04, 2026 at 06:26:18PM +0800, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
> 
> Ruff's B006 (mutable-argument-default) lint flags using mutable data
> structures such as {} as default argument values because Python
> evaluates default arguments once at function definition time and shares
> the same object across all calls, so in-place mutations persist across
> subsequent calls.
> 
> Conf._run_conf() and Conf._allconfig() both declare extra_env={} and
> mutate extra_env in place:
> 
> - Conf._allconfig() assigns extra_env['KCONFIG_ALLCONFIG'] when
>   all_config is set. No existing test currently passes a non-None
>   all_config to allyesconfig(), allmodconfig(), allnoconfig(), or
>   alldefconfig(), so this does not trigger a failure today, but a
>   future caller doing so would leave a stale KCONFIG_ALLCONFIG entry
>   in the shared default dictionary for subsequent calls in the same
>   pytest session.
> - Conf._run_conf() assigns extra_env['srctree'], mutating both its
>   default dictionary and caller-owned dictionaries passed via
>   extra_env (such as warn_changed_input in
>   scripts/kconfig/tests/warn_changed_input/__init__.py).
> 
> As a defensive cleanup and readability improvement, default extra_env
> to None in both methods. In _run_conf(), merge extra_env into the local
> env dictionary and set env['srctree'] there instead of mutating
> extra_env. In _allconfig(), build a fresh local dictionary copy before
> inserting KCONFIG_ALLCONFIG.
> 
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
> ---
> Found with ruff (B006) and prepared with AI coding assistant help
> (Antigravity). Verified on top of kbuild/linux.git (kbuild-for-next,
> 1b9279a567d0) with ruff 0.17.6 ("ruff check --select B006,F,E,W
> scripts/kconfig/tests/conftest.py", 2 B006 diagnostics before and 0
> after), scripts/checkpatch.pl --strict, and in a Linux container
> (Python 3.11.2, pytest 7.2.1) with "make O=/tmp/build testconfig"
> (35 passed) plus an end-to-end regression check against the compiled
> scripts/kconfig/conf binary confirming no KCONFIG_ALLCONFIG leak across
> allnoconfig() calls and no in-place mutation of caller-owned extra_env
> dictionaries in _run_conf() or _allconfig().
> 
> Changes in v2:
> - Drop both Fixes: tags since no existing test triggers the all_config
>   leak, as pointed out by Julian Braha.
> - Reframe the commit message around Ruff lint B006 and readability /
>   defensive cleanup.
> - Move AI assistance and verification details below the '---' cut line.
> - Rebase onto kbuild/linux.git (kbuild-for-next, 1b9279a567d0) and trim
>   stale Fixes-derived recipients.
> - Link to v1: https://patch.msgid.link/20261203-patch-kconfig-tests-extra-env-v1-1-e48cf80d6d59@gmail.com
> ---
>  scripts/kconfig/tests/conftest.py | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
> 

Thanks!

Reviewed-by: Nicolas Schier <n.schier@fritz.com>

-- 
Nicolas
