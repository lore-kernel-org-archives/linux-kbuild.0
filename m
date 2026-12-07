Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671706;
	b=ku1afUN35/X6TiFVyWUPGfZdrmccwgoDz0xNdNlOgWBevVjx7XfYsCecTVjurtq9UA+H
	 hXm+TXMYT+dsbxGqKRdhF2NPs3+PCtIco7vdtfMS1kD7XtcF2zY1lL2GhdU8DSOJErT5c
	 dkGFKPwmAxMieNLPgv9XgdGzQCexhIRjJKIqgHGmkdwBm5wYWeI3uu4i4QOK0sWZIakdq
	 rtI7dejkjKlDpEpbXPmEV4RAhdbqgp65kzJOt8sE6yWAKGyI/rsqltqmivtHzvth+mMrq
	 qx9A0oer1H92CvRWCodY3eMATNJ2KBYpctYBMnBpxqkQFlKXfuzxSodUXd535C2VOsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
	b=tx14NjRf8PwrYXoSRXyejWBbzAhwiM+TdYSYEwgzaOHUUaGdc6B8mgO8Q9XYfTpzb1M3
	 dnaWP5kERxBtMRqSaM+7RK+eior1zWqFF3gr9//ALEkyWXgnW0ycY+Ayivzw6qlnOCWfE
	 TzWKmujvZvxUYgWU6rdfl8JWFAg8/h8pK06qZ4BxhHmrzmoBA2ZTLsyXOBOL25ckonQQG
	 Imu7HI1AQaHbofLJU+yI/m+cwmkTUnvyJBdPY42JTbJ3dQz6aRiVffImJDqttJy43VlAu
	 WDf+4JmWlJaCc4uxG5UVUSNamGBPiSA7ybU42siFZ4HLyfWlgddDq0fUgu1DTJJ53lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="m5vdB/BS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F708606A336
	for <linux-kbuild@vger.kernel.org>; Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F708606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m5vdB/BS
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-54492d8a988so40541cf.0
        for <linux-kbuild@vger.kernel.org>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671705; cv=none;
        d=google.com; s=arc-20260327;
        b=diKbdAI/aue5uZNK4N7K0EkWucRzBUFh/iC5k79BLTacEzZWNjCz9SvFJ5t1+1vBGV
         ZMmBZSQqMA6cnapORGFHfwLUdMmCWYMCYpjRTRTcgQEPF2BXKvxQn9Di4Np+TxeNsaMg
         HxOOBxRayzXo1K7lOglmwV7IeD85ud3rmatQIKglfQA3TuPQg00NmGMi6YN15nyRFt4z
         BptvGT/o2Tl/63BUc5HKljn6iuHy4fzguf9qrkukpqC/JjVqmlIBSRPIWH1xYdMcpwZ8
         6n/xzYN5achvo0kmjij2ShbFec8Owm5ut7Is8+D7Sg83jljT9K0zc2HknLaTbb/3RyaU
         zs7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=ukT3jRzUDW+GxEfNcKvn9gwks4thYJZA1/NuPEGHGkA=;
        b=VvWfq7SaMFN86mcnizuDbS1eiEJfXANBoStufOckHz0fWivgDRfcvlX+/824wJGUqE
         HSll+fBzD4OTZ6ml7U+/pACJkxLwj5xCGfWszgmXJdb+jCP+FEEzb8ByszJ/QvaJw4aK
         Wvp18fg0rBT19ouCRt2xIC9kxEJTDxtKB3/ilJ97yM5F3RnV0rjOmLmGIBQm9dMhLoXo
         E69q0kW8ndpUg+BAVzDE61DNYiNoaJXvc1QI/hijFjDfC1WFYsxq0+dUxfndSttov0Wu
         vqtsSpXGVtN14ikDf0tiRdzn/zMhsrRBsWeM9gImMqQxz26+CsgCbtgyS1f+4fZ8WI88
         1jhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671705; x=1797276505; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=m5vdB/BS2S/K0FWEK+PxIOfllhFDHrgJ+uPQ/kzOUB499QZXzFfm2dlHfRTOto9JP0
         f4KWTZn5eo+4saogjBkBDrBB+39pQ/KX4wfUUp0d537yXQVgCQDtyiJ02BLUR9dhYGTI
         Yn8CNZ7Ye7oTTRxS6Ppz6cfSRWJgqZ9PIq8oTGtL/qtfqFLAapIeVeH0qJ+6Pw/j6PC6
         jYbxHOrKgMfXY6NJsqS9zLi/jzVzMvFnypvlt2W+4fxIYVSIAYWghS39ZjJpUrP0Pzii
         sSAfHw9NsYOIFvuBjJ6KQm6ACjeXdLed2QYqbOEEy1JNYi+Lqusb/hp/BVkdgK8tPtZD
         pJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671705; x=1797276505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=P8QXYXZIV7UJl9zRNp+KETh+FjiVfajtaCZkzIy5xQsn1hmTJWvUQpGg64CuzY/Ij9
         M3WFAxKXPRWhKrkvrurKwLzVx4KAbQ/60klEFmcKsONRZPqWjW9ASAvv09zsKilJ5Ij5
         27ojHeJcao16ACXuwqW4m13MxZoAq8vLc89A6b7Jg4tRFzJdfcwc6+RYuHHjdI/eTY/d
         6p2P128mqsInLB3sYLFC18TOYYqD3EkElyJsN4+3R+je97oDEfS97iLKAFsBDDXHfKFs
         g5Q5f8Y9KM31/t0UzQTxy/1RP3WE9WvoYB8yWfRZ+9oj2gK71lZNU34b5GoQrsIsEfvl
         92MA==
X-Forwarded-Encrypted: i=1; AL+hErFGmKPoQ2THRg7WKhRx3ZKm4xFVyBC5i935Pw95urWb+pHWDGz4qEH/BIpAy847Q9+avaDXTOPceTIyeNM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jWAEkE1l4c38sfQUKsMJDjNIBPZNHmh7Xps0FkdWVsm+g6zOR
	jCkdES8+XbL5o8rWlxt23YdQOE3pBZNdhHyWiUI4q9Ym5Yo6RVJny4Dp5U2Xzm6xnqGxy9ObBYj
	p5YXpaAqzuSSvsSwcKIfaeqQ9F6cnY0dFSLG1ljco
X-Gm-Gg: AZFdTZcZCpVA9j223dLtW1McW772dbSeVcNxQJW0YueicvM3N6ecIVL/l/SHg9Ve3XD
	S5UpW7Dz98aBZj9irI1JvN9gPHGy7kYQ70cLX/l5Vl0ptFBcrUYiIIYazB1pddGA2ieLfDiwZ8Z
	qUJ3bxKlk50OZcQ07qhk9bDDMv2rahcQEaRK4osHDYJ0t8KcAp6v+ulPKuMnLBqlEBBvCabyWrK
	By776d1RyVEqT1XXLe3k+J4fT5nzUmpkuyFMP9SmG2/G0GbZaPZg3aOqu8KdrwH5kvl0rsxdDGR
	TYJS63EzEQ7qOcNL0HapGHXnnGLtWm6QgBVTggIhbqSBqalmv3EZuHaIKqyQMHA1O+xeZDyQCCr
	Buk1tGHO6otZoj2MFb4wsCxOz3wa45clMA1wOX/d5fMdjZxDwevd+KYaKfIDN4mU5iUU=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian
