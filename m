Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036311;
	b=uV0W7PG1/w8DKbvlecCyFNk2t7kMmG4T56GUZfYIoW6u1ny18TUHjW/pM2JXw4vSFTjW
	 FWeRnBOvZhl01vGo2DsJKdxq2QH4CZAZ2L9s0jde170mqLZWfbQq/3c0CR1YSwJnwLOMs
	 UbS4Npq0mTHhT0x5ERbyc7nAEGXEfUkSpgmPvO+RtPf7O8VWUjAPdx4iI3/jW7bGPzk5x
	 dfPIbPQT6c8rB4ZjXHp3hD+ppoe84LkB2OdeRQpIc6H+J2wQAjDKSbXYg51msu67H1ahG
	 LWRXiV7Y7eMIkHrlXdIezvqRDu4VtZnSbgYr6ON2LbaGcib4lEtVjXO9jP9rXjJrHtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q/nBHRtnIxD/LmoSKiLQ+LB2nCq9u9fyJJdSWrQe/A8=;
	b=EuGGGZSu8jOsd6NzCGtHYOzHHRRAt/1y9mXY+boGz6Y4YnAyOUZPP4lXeeRIpAg70eZ/
	 Ngu1+1Ec/jxrSC+zeynwLAi6gdmhXxoPRMq8xlRwWaG2jM1kde6qqQAb3eaGRPBIOQ5T+
	 7RIlTbbgsSAmfqDINwDDFN/ryIXBQEfaWt+99fu07HaS3brztI48sfcMe0bnFXQmClqhB
	 RnuPlLhDBzfEkKrRef1yKSxtt6//0+7grNwKwtmH8xPqfKAoCgtWExLEMHKzJQkKTEhIi
	 TgIUhyZDiOEPHcnnWQN/1A1a6t+fAh1EcI3bTqvyM+VwiHHTFv7hnr68F4XlvtsHMUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=illinois.edu;
	spf=pass smtp.mailfrom=illinois.edu;
	dkim=pass header.d=illinois-edu.20260707.gappssmtp.com header.i=@illinois-edu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="OK/TJf+V";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF004606A333
	for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 14:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF004606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=illinois.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=illinois-edu.20260707.gappssmtp.com header.i=@illinois-edu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OK/TJf+V
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso211878c88.0
        for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 06:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=illinois-edu.20260707.gappssmtp.com; s=20260707; t=1798036310; x=1798641110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/nBHRtnIxD/LmoSKiLQ+LB2nCq9u9fyJJdSWrQe/A8=;
        b=OK/TJf+VEm1LPY24cTMhn5PDwF8EEKfWNRmWQ9FL2gtU2wi5X/PpxU6E1/rgQ7tfZE
         DJ+FvZVI4b86z0CmUqHQfS8M1H4AJ8MKF/1iAS5ZrJgGJykdeWojL0CrW/Jo8q+TwPhP
         QcBEnpkJUp4lzaB6XPrHST0J5Q/hxAIJJKNAyzCfCYJsZcNIeTQFpyUdro+aVUJ8drbo
         T29H3O1qHBvxNI+//rvEngi6GJ1SrpCVT/2sjqopufSY9ZI9Tzo7xElNtegZGBpEZlk1
         z6FPBzbgSBJ+c8bCHxtZpjQ9QMhBJISWlYdX0R6A+1eCljwDhPdLPOkn8RIiiZhk6qCp
         x3cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036310; x=1798641110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q/nBHRtnIxD/LmoSKiLQ+LB2nCq9u9fyJJdSWrQe/A8=;
        b=l6PyFcc4GdKNyzC2ahloAtavNBg+HtYjN6qQgl0pmpIM1GFIxn1wbQigNlnb2H8T5I
         3Yz1rZxllS2H6CGYngJNnzQO9cShkMtF39unX2jp6bLR4lV8uvsGyoqyghRrhzacy6DW
         SCMRIjnDOzuA0f1+LrJV9qiVn/Rsd1ePzLKXgrEv3bQsWEOjKc7B9uwcDpnKLuTREq3r
         Ci8vfG2I9dIkjDyZYTK4qTs2KkzGvu/lzTqFNtDyBc/BkO0fNLxloxK6p1mGs9PEcmW1
         lzpOgkMmsQsQhEJRsJoEf21QDorq+i3UnLmFD4nqk1aCQxNRLwMGcx+VD3+aVECYdyVJ
         AsIQ==
X-Forwarded-Encrypted: i=1; AL+hErFUjNa3IAr3SUPHe1e7s7arEki6IXlv/JDp0OEey10t5ju9nFwRyrVU7sV450YRdzRyCIuUupTGq61Kcrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDNnHks75cNqWT+lFtAOwCqWVBSL81U8JPsaCOrzDKXXh7cOMP
	ACsZ2zXYOFKo8BHtUdAQSXaabmupwwCnXy1SNoseKcAifWLxr5a3O9A840vnQ0qnUg==
X-Gm-Gg: AZFdTZeq0AaRoMZbc+4ZzBsF64+LcJbxji4KD567jonqe4B0fLrYgWgw7XlM5305iPK
	+Hj/Gb09TfTPJj7BHV7Y9yZ8/M4cAQM7wsJwE6eUzBsoxfOq+MT3TVjAyS1aUO7UhXsvq80qO3J
	guUHSQr4EAL8EfPkpkctKqY2XT6/mvizkmITXcJZ+V/tFrecXqPX3Sy/y89yYLpRNKTHeQDiC5T
	Zz3g352Q6XsPPHvGAygaBbnztnWpa+0HAF5kov2iz4w80+k0nj6MQ9UXt4r3WmgT4SYjNm326J5
	w+BAN3yp0pMPd2qN5IIUIjgOs79OyS47a0XNmUSg4PUoyTRqW4/wCNYaxVmbqpOub1ZHGAdRAX1
	zCXmkSM8EK0F5rYT+w9e+iSWn7gigkjezcp4tA33LwS9urKS4uMM5Z7rdkyQSDHdMr16naDGjWC
	c6GEKJpAG77IKyxIx54mBdj2hCUB6ja+l+gRcX5HUNG0GCkAlKJcCokcjIY0Y/x59AjrZWzwrX4
	mIaybkrxkrJ7m1XWOJmpIrEdKV8NjKrGKjWrnuq2i7rJtcIawWEsVtkV08UINJhCIES5o9fcEnM
	mYFmPTN+/aS1aSwmZa4M5OgSo68W078PVCmPVbr9GYzGAaGuyEyY+reBinCeN+u5u0ZhhA==
X-Received: by 2002:a05:701a:cbdd:20b0:1c3:b66d:e161 with SMTP id a92af1059eb24-1c9b76f9b86mr5256823c88.11.1798036309677;
        Wed, 23 Dec 2026 06:31:49 -0800 (PST)
Received: from localhost.localdomain ([2602:294:1:a858:e2b4:98dc:5b16:ab9b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm40736185c88.9.2026.12.23.06.31.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 06:31:49 -0800 (PST)
From: Wentao Zhang <wentaoz5@illinois.edu>
To: Sasha Levin <sashal@kernel.org>
Cc: Andrey Konovalov <andreyknvl@gmail.com>,
	Chuck Wolber <chuck@wolber.net>,
	Dmitry Vyukov <dvyukov@google.com>,
	Marco Elver <elver@google.com>,
	Alexander Potapenko <glider@google.com>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Justin Stitt <justinstitt@google.com>,
	kasan-dev@googlegroups.com,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Bill Wendling <morbo@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nicolas Schier <nsc@kernel.org>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Wentao Zhang <wentaoz5@illinois.edu>
Subject: Re: [PATCH v3 15/19] coverage: add MC/DC measurement
Date: Wed, 23 Dec 2026 22:31:40 +0800
Message-ID: <20261223143140.43945-1-wentaoz5@illinois.edu>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261125020603.3934222-16-sashal@kernel.org>
References: <20261125020603.3934222-16-sashal@kernel.org>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 2026-11-25 10:05, Sasha Levin wrote:
> Add CONFIG_COVERAGE_MCDC to measure Modified Condition/Decision
> Coverage (MC/DC) [1], which is required by several automotive and
> aviation standards for certifying safety critical software [2]. Start
> with Clang's source-based code coverage, which supports it since Clang
> 18 [3].
>
[snip]

Hi Sasha,

I appreciate your and Chuck's effort in putting things together!

I tested the Clang source-based code coverage part of the v3 series with
LLVM 23.1.4 and had two assertion failures, both regarding MC/DC, one in
the compiler [1], the other in llvm-cov [2].

[1] https://github.com/llvm/llvm-project/issues/92216#issuecomment-7742882433
[2] https://github.com/llvm/llvm-project/issues/255403

In those bug reports, you can find how to reproduce them either with the
whole Linux + MC/DC workflow, or using just reduced C programs. I also
attach there the bug-triggering expressions I can identify from Linux
codebase.

Even when assertions are off, I believe the toolchain just silently (if not
segfault) drops coverage mapping regions or computes test vectors wrong.

On the other hand, unofficially I have some LLM-generated LLVM fixes that
let the Linux + MC/DC workflow run from end to end. I will work with LLVM
developers on them. Source coverage without MC/DC is unaffected and I could
generate llvm-cov reports using stock LLVM 23.1.4 for defconfig (plus
coverage, virtio/9p guest and debugfs options).

Thanks,
Wentao
