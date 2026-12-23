Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036875;
	b=0CXzerndMYauU2rpriDFRUxUlwroD2bpNBBLtq5RWmHaZ+5+52C3yOJ1M8FoaqxWssqz
	 /whcd2fsWIKj4iKZ20FCu6SxpJVWJLaNmYK08Kb05Plq5EulZc6fVcAz35heGhHTnTFug
	 RdavUG9XwSrlN68pZyK9AcS1BGYmDPPsEYq9rPZ5ZOIm+QlwMSZPY3bif+RccKshBk6QZ
	 z5IfaG9GykSrPJ5lfZw3aLlYQWPYdaoJFTRU0P72Kk/m+3aFL01+N7LH0u+3lHkjm2hRY
	 EvzgE13U9IWPVFUGsKNW+JLCyEz+/ON2Amxe0GtkHm9gJ+9wx3lOVQ31IV0yS1AUfnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036875;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Q3sHD0EwGMDh9nHQBMrQNFrcuDUk1+A5aoxOBE++I/k=;
	b=AihDNvC6bWwNptKnJRbxnAueuEkWVXAK6CaeEqEBAyjOtCxDz7W/Ad0IO0WYxwOCkjeC
	 e+UUNHBV2HCMLlIPZq8MZBpkU/HZz2rY1x9opm+14I12YAExy9iKdKi5dCUExtY+ERw6E
	 veLl0mHc1X2XCPE8mdJ5FLEEhJBCABz7aOwKwvIrkGU/uXoTfOWC9T0sg0v6jAWOH3VQM
	 a2ArXjSocHl9DYPBzl7ehhGhaaWq6NoUBp1mv/Dat8jKQwf/ZLbgaesiwg4s1Kc0xNh49
	 W91dIDYNDlxAWnmDIm7qF4ISfTvw7jvyw5qkkpBfKuNSlGoHwRDBALt1LfDVOoKCMqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQSx1wEr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F094606A31A;
	Wed, 23 Dec 2026 14:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQSx1wEr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9AA31F000D9;
	Wed, 23 Dec 2026 14:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036874;
	bh=Q3sHD0EwGMDh9nHQBMrQNFrcuDUk1+A5aoxOBE++I/k=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=eQSx1wEr2IE1/zJPiWBQDMuRNXJb35GM0jx15Krkec11VykB1GeFo6Bvmt6NUKiRz
	 A8dmM4ZueHM3ksTCKF2wIcexhN/JDEGHJIat8/WBR206HxFwibhHGlNVHu73znWg5u
	 vRUVA4f1kLEKpeoDFlu3SRRZzs2bcJNd7ohXxTQDdRMsxaHarn6M6zksZ2ugCOvyrs
	 fHcL6vuC5bJ5QE2dtBnu4mmSnu9OEc4j/mMibRigI/OH+EiR9Bz1G+aWUrBVCGTRbP
	 Rky3a898eCedoS4X6hxKR4hdgh8or+YdfxOHTaZ/H9NCWZc75gx1TVoFXzvz6qMDSb
	 GJAVUAP1w7z8g==
Message-ID: <3a296aa8-8dde-44d8-8914-9db51efeb270@kernel.org>
Date: Wed, 23 Dec 2026 15:41:08 +0100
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
From: Vincent Mailhol <mailhol@kernel.org>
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
 <c3aa06df-22e2-4f41-81d4-c8322e479d50@kernel.org>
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
In-Reply-To: <c3aa06df-22e2-4f41-81d4-c8322e479d50@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2026 at 19:25, Vincent Mailhol wrote:
> On 16/12/2026 at 11:06, Qiurong Fang wrote:
>> From: fangqiurong <fangqiurong@kylinos.cn>
>>
>> migrate_disable()/migrate_enable() are inline in include/linux/sched.h
>> but update rq->nr_pinned through a generated offset constant because
>> struct rq is incomplete there. Replace it with a per-CPU variable
>> rq_nr_pinned. The runqueue address is no longer computed;
>> CONFIG_DEBUG_PREEMPT adds a __this_cpu_preempt_check() call, and runtime
>> behaviour is unchanged.
>>
>> This removes rq-offsets.c, its Kbuild rule, the generated include and the
>> remaining references in the kbuild docs and SBOM script; the missing-syscalls
>> rule now depends on $(offsets-file) instead of $(rq-offsets-file).

Meanwhile, commit 7e9b69c59428 ("kbuild: make rq-offsets-file an
explicit preparation dependency") added a new dependencies to
rq-offsets-file in the Kbuild at the root of the project.

You now need a to add an additional:

  sed -i "s/rq-offsets-file/offsets-file/g" Kbuild

to your patch.

>> Signed-off-by: fangqiurong <fangqiurong@kylinos.cn>
> 
> Thanks for this v2!
> 
> Reviewed-by: Vincent Mailhol <mailhol@kernel.org>

(you can keep the Reviewed-by tag if you send a v3).


Yours sincerely,
Vincent Mailhol
