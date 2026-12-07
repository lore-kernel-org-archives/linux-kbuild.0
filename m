Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671275;
	b=ZJxM0WgxhqdYAwPXn74EB4UHY1z85j5atSWKlLNnxx/n/gaYroubMz5AGVwh1P1tiFe0
	 c9hJ1WqedGrihs8BEELcDc9jMY9F54XEcRq2xPyck8wjW7RdjLXfE/dBVKvaZwmyT5Io8
	 pnte0Sdlu7WVEp+7By3zn1MxPgGZB1apWPZKSzE7J8TG3B/IxWrfgiW0HR7jAmMMygoB0
	 V4jFxSCvX0MPITa4MhTY9bjFSgw532xo2zDQLgAuWMTLlbTqj0xjNFQzn8yPHM0TORIZU
	 zB9JT2c5jdT3dy1yeEQHwSjbX398O0x2PDq3wPrzAs1dxiLBqyJJdz1fnvgtJuSQFlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
	b=eS0hBZbyXdMMbtGM2qoWCrzrUOVhvtD+WYC7DfYcrQw/i+JcjLZa+8YZiMbzf+9WXmwX
	 3INDTR83Or2K0qXhnC7mzQB6SA+arZSYs+54QJa9rSgc1qrkOlfH3ZjiIk6yMEfAqdqfC
	 CxZHYFjuWYJhVHECH6KPjMIOPt3Na4D6m2s66ONnmPhglOENM9iR7cFbWn66O/IrSrvLT
	 4wtFNK/s+LdbiN9na0kii0LlXJOqt3hBo9v+Xikg7WyRgDPCdLl57Tw1Vc4wpjLHVT3jW
	 epLpU6zI+pmTYhna8Bc4z4fevundYuhdpkjzhOcOYdMzuaD8fk51tD6TiSwSGI6czAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915E0606A339
	for <linux-kbuild@vger.kernel.org>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 915E0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55be673e029so38001cf.1
        for <linux-kbuild@vger.kernel.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671274; cv=none;
        d=google.com; s=arc-20260327;
        b=NZt7P98OOk2iB5lMx6PT7FKN2IVId2QgDoOg6Z3St4137KiVuhHAbZwK6y/FGToc8b
         /SnngBd/LZb/fQ8XVoyFct9/YRekNEHGS3J+5uoXuwIRa+SIHK2gMW1eeOrV3tU7w/LF
         kEm4RyZa/jhpOKm/5NIULojHxK4XCEGqkHCRtzoFRIM/Vfzt/eGaTck+lr6oTDyoL7Zi
         DSNn23fZ7poOpD047JUY8BrPeK4Jhl14zhbaM2lapeRFOA+AeT6vjJGqRSzqB32GQ/o7
         pbhM9BZq3Svd1N/Yys8OR1gZiwHywe/MHApQbldVPvMMAXdH72sn7eEyhfeqWYtDIE4L
         0ifg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=hBdYUN63ISwMoLHZCcywrNAEXDyQ1+RXUHQkHIxYG1k=;
        b=k/y3RALDnL9HFWNvRCabhd5x4YNIXseqh4HiKrV1GrYkAYM5P9nx/grLzZ/ZxLnTlM
         t2wR0igSHoXla9izy5BLf1HLGCQ3KeOSetIoSspE2LP/K6l6AIQqi77VeNZX4rz0aRRH
         Zh/3giQFCeRBU1gTA88WyPJoG/RP8ftCxYtdos/N4+KtwxoidJv2Z6fgaOgX7zhB9j2o
         v8BLSF18JfclkwEqAQ3bCkiXaj0RIANK20wzme/1KUmZc7e6ubq65zG71RqN4l2O96KY
         xm+fQU2PGnvWCieDV7iA2Rzhg/nfJAAbX1fL7pRRF47RaljJd/MM8XO5zwpxAsxIM+rw
         VCpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671274; x=1797276074; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=g7AO7KIdgg9r7wnhEDcZZ1UBct4LNP7hKH8l5ek0XM9/TbE5htbcrRLy/I5P+2yAlL
         pXQi6+zfux2m7y9WZz1SVejMUVZqvaF+anP4taqrjXI3d0oWjCh8p7zolH3/1Ji1axyx
         LrKE419tAKs+T8aQccg435cUwQoSTXwwJ4+Y+7nD2a8ScBMJyUTi9wM7x4TH7gwfJDEm
         0wQVPRpi4oZPfVLrZQo1N3G8wnjyixzsQjNuRr3uEc87AsihBu8LTfi1rDO2NDJ3vQX8
         HGk7cYb7CiMYIpDPjrwl+r+Y+tmjLjZ/I3/d/ThnfT0F1hLTN3thtJO2nCWbRgjcO2li
         Hfgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=X75iRYDXlZSpQk4p9S628I+hy4NtBqBWFEYDsDdElLR5UJrgg/yD65uLYi3iLflug/
         tDGwkD7sUa4yaHA3DIP3nxiUnQjUeL+3pJsKhmne7Yy+u9AXha4rtgp5xwszdf5avTFL
         AIvwy1Wc0KTnoA+lcgyn/ZJv13iodGVc1cT0mhrhueNLvpA8IeVyYdMq35SOsDnXyRDD
         7p6aMfRMje1k2vX5jahaYbbL5BXMYFMqVttce4Io1rbFzgO+IoM2qwjNXsdwePzRYYw7
         kmCJf27004b0c5fKVcO5z/A8xQM4ja58DprWylKFpHUXIXfvZa6jERa0H0XKk42OMl4S
         ikUg==
X-Forwarded-Encrypted: i=1; AL+hErFVWJyRZLpAhXxfPETXwx52RIKf5NPSFMmYS3iJxyixMvZYgRIbikuGxAiM1In+kf0rZuMt9bXfN5KUUW8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9K06AeBmn18DG+xZb7ogA0DuzXSeyD70NPk3PgkSVmpLcvOFMk
	BmpGniQEaeuo0vYR0agCRYlFioQZXEt417ZmAI46WPzzCISgT7LY+kAF6M1uxm14/T76F8J9vny
	1Kr3auiC8lnMVlNNe0MjzPZs78GrmOp+cs6PGJSCv
X-Gm-Gg: AZFdTZfrYcMzZvQV1iHgkMY7Jusj3i1G3JI5imLnL+o3+KEaV2DkQW1ZCXO6dMgBBEX
	MrNWvaWLACFsVAOrseJc6OYeNj2koulR1MbN6n79G99aDTSDAZ789Trvu4DDIZ3NXaqMGcbdl9d
	/lAgj9EdSP3Y5VMn/GEwu0BGlhCntweq8QCSFH7MylkmChNT0Mp65DkKwEeBqZgPGe9W7lZjbk1
	YtxBjb4YcmK0tplp3kPYs13kpdBiQewkkDO6vNhTX0uyJwxkyIgD06kRmKzR44KohNSUk4YLu+7
	v9o4tTB+qHTtvnAKVUtgEJ4mYXjm+8XFJ0C9prXFgWAq30cVlnkABIQ+vCmKzcIFWXpxcuqO97E
	oY9UXheqt9xA2fNrxb/MF3VOI5MgeahRay/tKx83BlZGW8vS76+QR9xB9QYa0j0a4stQ=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian
