Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671871;
	b=qzuMxqIiFdnmzJyddhonO04kpNF9nZLvfQNNQcbDPjMuT6ioiYWtNLOOHlKgoZgWpHKb
	 iCIvlC0DAWZVhlUvrCwnSpSa+1AZgf6oOoXExUeM0BR2SjNPySPWXNnuj4WMrKZfa0uKp
	 7S2nhOrABQFJrq34An7kDE4ElMGMitt54iPRcHyZK35EaWGMHNSxDBvvHj6KbSmmC0o07
	 cox1SqBSFDht3RlgLb3mf2vsO6wDtd3ERXT6LotfOvyOZPJnf446j7we/V4HKJdmR8TCX
	 nw8ZrKeNn1WwTT6uSzBW8DiwzhpzwoBkqaXN1ZLEsL8NC4kIUucPVsTGAJHnH9i1srA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
	b=Rv+xI0PsINh1tFzsfnc9S3gbCCPob47yflRFNuVaxHmIZiAlecceHoQN+Bi7D55oJkoE
	 kUra1eUPhYBrMaYXsUvMtVP6wZsde/GTRc0X8JzKNNAMTtVvJ63jvSK+w8hCZsa0erIC8
	 Lr5eyrr4+jxH+VHyUNK/bB1qK5bTYLmuE7VBu7AqdINeV69PWIDSxVp+Rug3T5WgdkOsA
	 7xEx3nbvMDz+X8PTqxUy7MCyjw78z4k+AmFAmQNmIyfqAFwsvEOb7jPeVfp7DnNvGDYEB
	 KXRm6ml0bjFBMwFYSHFJq8Evb5XwNLKKFPacKNgmkjjbxGryFe75gTc49NC3TJX+Tlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA69606A32F
	for <linux-kbuild@vger.kernel.org>; Mon,  7 Dec 2026 19:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA69606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55be673e029so42041cf.1
        for <linux-kbuild@vger.kernel.org>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=HBkhyshJp3f1GM5xIMM8cjMbZHPtuaeqSlmAkLz4h2PaashAi9FrsE8UQnsNKVE+M2
         wVmr/edX7X1HuG6e7qk1vQXrOpT+iaV/e3lv3JgVtYU0pp9dWJ4S++Sm0f3c7Rvl8+1N
         DRP22r4Dqbli2WVjIGFLK7h0BcmPBwZZBxA/Ga059gD6oy/BSUfaxBcFvLio4jhAL+1d
         y38cB4c32+aIxkkdRodK4l4UWgjW0OpPr6r8811O9ysrKvYdSud7oJkFjoiWGMNpkd+Y
         nCl4fIZ/2urYWQGvMX7graUQzXc9xTe298ycZWb3J9hZVM7dP9MlYzcj4FDj1peNoniG
         UCvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=vyT+p4+8ENdXQf8hbnCmUDxZ2Yng6xiiqOje2EjVLPE=;
        b=dpTHPymhxlTQ8/kEhKdkqHOTsUAu+pv1XS/9Rx8DoHaCA7VeeNR7ttDjGSfBAJZnSa
         r7e1/VcovgFvf81cHSTUhvt3Prj+ItD5aBxE9GA37cpJ+sTrqG0t1NLEvfijzHZcAxIh
         JVkpsVWLPrJRoPUe7SXJbNOkIS7CmIhR4c6BXg5aGVZuka9XpvubJRMEqE3gzz9JVJ3a
         dUcGOIDSS0+ACVdXLC34qIjpaRuNioK1ku+SD5y1SBAbEnhOsCQPz2tIIlZLQDsEsitH
         6zD4udFfPvCPwnTMei94ngDyBhxkGXSFLvWJMPZY4pHBK4xhMlDKnRJQdBqU2gm8USoc
         WCFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=ONomxHEWgBbbP96n5WIbrwDVEY2pRmkoiupVrqvyALuQKL+AHTsuu/7HVJZK6Zvf1D
         ZBCCl2Mns/2ES9MYm0rCyXet+SeaIYLdq+Zdn/jlTK0bL2NYig2G5Lvobyj/9hG7uQcC
         XXL3/GrLYOF/45EJXzLYHOnugxKzNb7bPSENtBkTEHQt86xamBptRSB6ACRQ3Y2lDrDj
         HKRgVdAH9zYE8xWzjMf/FesJoJW4eiaLAzqm5gwHhKbxM56y3j5ZK5W9kAwxouBh8se2
         x4Z+DbmeKe4uTqkYLaJMO6BxiidtSw3MeVlrKWuW+JnoWG8nFfXU4TQom+ZHa+x9pzd6
         09yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=t9gGYDDd+AvFlz9T9D8Ln4XzFY8IUIydKPgQdBda3cC5yXXjXAuQam7CWFYhyhI8sX
         3TTNEBBTPnlBvRdy8qxV7bVeD93vxmquAhR53WKpbx7HpnjKbjpbAP1TzGfZbxDihZEI
         f4X8W7CrwBkZuscd5e47oR/b09m0iSBaK9DGhxzj6nhzySikXEWI3S2OoTgNKZ0cYkcr
         tJd4JLIF9ISDCk+gNXKfT9qLC6ycLhjB9Z3QeV0vB3oew8hIenrgtq9ySDi1Ot3TmA6g
         ttOlNh8O921/CWGHK/ZlN6KucBEGmKel5mI1cZzkK217adxEL+oQKKR+5BqweTFvkSan
         /jEw==
X-Forwarded-Encrypted: i=1; AL+hErFNtN6oHYGWRoqTTwqDjBYirhLIBC+0gMVWaaY08byWXwSVKDxV0dP+k4UHgCnguD9hRXjNt35CgpRMzSw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9D5ABC1fewztOkpuI2vHaUEQwOq43EfMJZufmqci/tDRobLXR5
	ThT6Xvzmgv3Zg1PtUSm+qwmloGjilBw+q1Sk9ZGidIUq/vyxtSXGx5MVmyJ8nWEBehzgHNtpzI8
	dTLKSkegA9JyqbDnEB2Cc4zR88gLcXedx0nSoiIP5
X-Gm-Gg: AZFdTZfpTw/RCIT2/prwLapbRG0UZkIMvfgNYFOoNEvs1D97hrQvsyTSecCZUUYWFP7
	ZVqZNCiLC7Pp/MlKAnNYgQmUQVi6sWd9QfszTVtk8GVTPcEEmFwzefgv2Ed/pkmtf5V4ieM7loR
	8Kja3z8j2YbGzVCW5kp2QukKpGjt23KSZ0ZdwN4aheUuYRszUQx4fzhIfpMWr3Elf0SvI/YptFt
	G2MFIz5ecpa/IYYZplt0BIMZ13Vvtq02GX0POcdJqci8L5S5D8+1vcPpOslrvZikMHdIpXP/bSq
	d615m2kXIGLeOpVo1tmMgdiorDJQbgTqw/QzjL77bDe9ZCJw7+oGpqcakKxLljFo42xwgKuaFis
	Y++99FbjQO2g+z2G+RIUAzEGeyj27ugcgxJSVmkJkDyvgJvTG+AfDnq49qSewFIVHpEs=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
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

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian
