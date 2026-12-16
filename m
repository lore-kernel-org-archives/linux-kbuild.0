Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445538;
	b=WdqD8AQQQ/pYTafyqsnH+9J6DT9I7kg/FQqYuon3726En+tCeM0OuCoh3ftsvDnaLhlU
	 STGE4C7VMtyhyQvOhLA+YPAOOPsCtbroZuyYyCdMY2ylK2jHRFbZOu3006uGeAHPKrSNB
	 hfamZc5dr2Upm/ARjaH2EP9hiweZl1j9OBEEbS8mzxvqUwpkZxA7AAHbImlz4pZzTTzcc
	 QMDua2Q5lf9Dxa3bPk24YdLgG+Y4TKgllS5XKP7vZW8GIzdSA3TE5TjYBBSyzqXimOMa5
	 m35mLNIu+EP74sKLuvwTcxke/ehp2B9agfp6/AnGvJSQQdDNiW+TZzXUQ1yYtv72eRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445538;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yQnFKOzdFt1kZUsJ1mVqFB4ISB0v1DOqRwn193OAFAY=;
	b=N1NHsTZ25EGJWhhcEaSKlLbCM+XNJbarnctaZKAMq/zqVlhqkM0ex2TqTxPFFRjMBmVP
	 3lE0rCwJni15lJrQtP9F0ljvWG+Hna+Vn4a6H5zNea8S08ZYZGt2yVXpUuBx2PLpjvI9s
	 A1aKUqyB1f5wWCcMIkbZtj7Y9qegqYOcbNkpdkBpCdOY40JbS3EId4NBAiJjQPgW+8j2Y
	 0bFUeik3GevDWjUqLiLMN3Nyh14NxjTE7RD8dECkbV410p48aEhHcqpSgYP8m7v48aIIG
	 rvyPRcAO2UnT5RcJmRai9BLw4FsKOtmkzk+/jqEDbgy5/7BKhKr8/8KPZ3wHSKTlE2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1vp6O72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7642606A31D;
	Wed, 16 Dec 2026 18:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1vp6O72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C41D1F00936;
	Wed, 16 Dec 2026 18:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445538;
	bh=yQnFKOzdFt1kZUsJ1mVqFB4ISB0v1DOqRwn193OAFAY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Z1vp6O72SwR1ARqlMuOIPWE7UINi4NcDJtP22+IospRh7G2qsV19PIRNfS2x0tdyQ
	 rvrVu1V5CUAotlBok+acMnPgHpHQcz2H/L/GFTR3Xn3gxKt96lBgazx44DZki0S/Hp
	 ob5g517vBIbFHuxVkv9Qk5qlzpRS5x//E2/e/476DGoRFRIjvCLv0AkBFWYfCeWBxU
	 18i+n0QC0HmnpesBZHTuhx7T0s0kWPRLydGc/RIHzPvd0Hem4hSj4Tl2BfuBNAz5EH
	 JBZTLR2DtUSeH4S8ehE/8+ywb1y71Y7cI2D8B4EbfYCgiSwAij3UnH+jBYrzvOxPv/
	 QL2SYr4aGEOTw==
Message-ID: <c3aa06df-22e2-4f41-81d4-c8322e479d50@kernel.org>
Date: Wed, 16 Dec 2026 19:25:32 +0100
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] sched: Replace nr_pinned offset hack with a dedicated
 per-CPU counter
To: Qiurong Fang <fangqiurong@kylinos.cn>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 linux-kbuild@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 linux-doc@vger.kernel.org, Luis Augenstein <luis.augenstein@tngtech.com>,
 Maximilian Huber <maximilian.huber@tngtech.com>, linux-kernel@vger.kernel.org
References: <20261216100618.853347-1-fangqiurong@kylinos.cn>
From: Vincent Mailhol <mailhol@kernel.org>
Content-Language: en-US
Autocrypt: addr=mailhol@kernel.org; keydata=
 xjMEZluomRYJKwYBBAHaRw8BAQdAf+/PnQvy9LCWNSJLbhc+AOUsR2cNVonvxhDk/KcW7FvN
 JFZpbmNlbnQgTWFpbGhvbCA8bWFpbGhvbEBrZXJuZWwub3JnPsKZBBMWCgBBAhsDBQsJCAcC
 AiICBhUKCQgLAgQWAgMBAh4HAheAFiEE7Y9wBXTmfyDldOjiq1/riG27mcIFAmrTM8wFCR1O
 HxcACgkQq1/riG27mcJ2KAEAhG19xBSkjiA9dtatvq2WJnGaes4SUmY+LSn7dh1Lf7YBAIwB
 lsMMmigMTk3Qgwymg1nT+Z8z1Owc/TGtRlo4ZcwMzjgEZx4y8xIKKwYBBAGXVQEFAQEHQJrb
 YZzu0JG5w8gxE6EtQe6LmxKMqP6EyR33sA+BR9pLAwEIB8J+BBgWCgAmAhsMFiEE7Y9wBXTm
 fyDldOjiq1/riG27mcIFAmrTNKcFCRUFdT0ACgkQq1/riG27mcLEVwD/VmnQtTf6yhowaIFj
 AjUtwiyQz9ja4NRu9GOvz/pb2L8A/3QcADR0dcxADGsmOiBpN2M9KI7nqdNIq3VPM/3/5fcB
In-Reply-To: <20261216100618.853347-1-fangqiurong@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2026 at 11:06, Qiurong Fang wrote:
> From: fangqiurong <fangqiurong@kylinos.cn>
> 
> migrate_disable()/migrate_enable() are inline in include/linux/sched.h
> but update rq->nr_pinned through a generated offset constant because
> struct rq is incomplete there. Replace it with a per-CPU variable
> rq_nr_pinned. The runqueue address is no longer computed;
> CONFIG_DEBUG_PREEMPT adds a __this_cpu_preempt_check() call, and runtime
> behaviour is unchanged.
> 
> This removes rq-offsets.c, its Kbuild rule, the generated include and the
> remaining references in the kbuild docs and SBOM script; the missing-syscalls
> rule now depends on $(offsets-file) instead of $(rq-offsets-file).
> 
> Signed-off-by: fangqiurong <fangqiurong@kylinos.cn>

Thanks for this v2!

Reviewed-by: Vincent Mailhol <mailhol@kernel.org>


Yours sincerely,
Vincent Mailhol

