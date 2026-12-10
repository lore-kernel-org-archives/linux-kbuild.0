Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869407;
	b=Jx7WZY7ecXMuuqW3AAopMpp2+UacHK+AkYHTmbArLPWrl+5RnrcpLkN1Dhz538domlMV
	 C/v8zktce1+hh4SkEUfznH5O3xB3HNzibLYnXLN+oj5dpJ6GOnn0ee7nUVlKSWKNCQOak
	 /7sSVy+zOjxNRS5NzjSCnZ+PZnarvVKb9qOls8uoe81jsqOxy2UVy2eN96gocVLeMei5z
	 YNPpcOcsjWJ6tkEfxBYr54/WHMBljekgu5AGTo9TIvqxT0GLkZ8zCwtOtc7VuH9G9iJnE
	 DqiUUHWeNVicDYeyUe8cQDxscuv8wCJJhjiIaEYwcNY7B0OocYG38I2JZ09cVvE5mxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
	b=rf6YdscvWdu3rYY00OVBxyt170zwJgLIl8QwJNsVjo06NCGmJQ1GxFnv/wdfW1XLULai
	 0intmGp3DeXFXgUEa3cFmmYYVco3Y4XC15rp5l2KiBCO/l5fWPni1S1Q4+A9c9CeerMCk
	 HnZHMHlXZmQA2J/O+D7rQiAejraHmDf0pPh+51ki47Ab96gOmN9nOf37sxy+dT2kovza1
	 e24gKqYI3dDrPfw9E0q35a1F6kP65e/23cyz26EOLzblBmNoemJCAuvfrAVwxn0r8Tbml
	 Ha1JiDTKHMcksT1/ShPLt+Z3a+mRR9ZrVd/HalVCERJU6tGe5dDnE3efMPCR0NTBvJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDF4606A327
	for <linux-kbuild@vger.kernel.org>; Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDF4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f06ff94acfso9507735ad.0
        for <linux-kbuild@vger.kernel.org>; Wed, 09 Dec 2026 18:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869407; x=1797474207; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=CfXYx3UPW7jaUMua71x774VQTIRXDa4u4KhiEMtPOXXVCy+lBPo0nxzTdN+i/s5jo4
         IBcq4szqANYQ4ryuDpNM31FQTLLLCIAB+AbIwEfF2SQAPU6h2IpfE0n2bANhrM5RDtRx
         lFUkl0JOiVz0P+kZMY6vnr291sYt7W5vFtsfntqLCDSpgHNTC7bSygrmu8EkYTqJTZ9n
         SgUKKCb4uPeluvJ8lnzyPYGD+BRz4+tesykzlO2iN00Je5FVP2l1yn5TuVE3oRNflTjV
         +1IH8sWFGTCrWmIbh+fzrBetLNOT0SdsG/j9pta8ylvcAAoplo2NCfO+qqiu+YI8pBiA
         Hqaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869407; x=1797474207;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=l8px/gm6tD+AbhLLNgK3fcc+SWpK5h0HgzaN7QfTHlgjfZsz1IHHnHOqIe08vPPijh
         J9NRv81Kzp2dyafheeFGjU27CO7XKsq4N754ZO5y3IfVpkAa7oAxXTjiFESx/4dz8guI
         FqO9nupuHFRctmbcWI9zR33gM+BZeUj8IMYgsvdYiqe1Myv3P9Xds3eu9aYwgelAgMLs
         wWjh43Np3BAkfvLf0G+FYEs1+Dnm6EAMnjYUqIHeY2kawEmJrpZ+T1LCswQ3D25qQ8J+
         3c1OqGIMWvV+KYpG8LhzMhco8E3CCKWrLXeRRYsmPWsTzYTKmbz8PZBeBItBVWtdxgWp
         h5lg==
X-Forwarded-Encrypted: i=1; AL+hErFioVyYhC7dyexAInDpYGGuEnl8YfMpDXPYvgORHzGpM4cBMp4LnemT/Q1IiLdy+j9Of8YMyMHcCgHWbyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwBFfKxPTwSDxZHGRasc0d0c/C2bxAPEoPAJPFs/heRk8huAmR
	ePrsLMf9V6vy9Jsf9l+bhQPnH9VyshCcBgVc4tWyMgbCD1ZVrqau6/D6
X-Gm-Gg: AZFdTZfbSgTs8UTrm8CxSQyfu0k27f7gDG0Ds7QZjVRnQfaZUbVhb2ZNeHEd+ZMPiap
	+V2YpQlvyisuFWGLRSEM/VeQI2m1oOKuqaS609EOH8nwKhl/e9u1b3M+ds2hSrjuDHpxHmsht7+
	RVLUhp3ze81W9fTgTI2thbcypD1A7MEeAn9IlV4dktztqyhpy/rB5yHQpaQD20UGMOelA9yZdRC
	RBoeCv8TT9Nqs7yN2U8mnnebcINcVvXoTRzZJAee4DRsjfhx7G7mwN0xyxToCnhKtn0bzcC3aRK
	ZAn5HYfWLFMyN7fGq6jnI7bh1qZTEK/bzTrIy0LmysJW99Wa+hjXuO0wJ1yALcSEIvPeGh1F+zh
	LYxow1DzZL/Zn0mJEho69VtciWcul2UtEHzdg+FcxQG+bOH/bdIQhupl4xnpreRAF6TeZW0vBWt
	OYt99gy9TFaCLBftRIJgtCOq5c+3KccDOJKe36mYolWe+fMQeoqxaWQkjr7nEMLaMs4Zh8e1cnV
	e/SNyaCiYNnK9USg5lR1VkTFzJMB+ZIb8IXcYT82WU01ggYJHq0lEyTpqM8ttH/nXDvkP79ahNf
	qV1KxufbomjOSKflBbhKl4+s6SkoJj562DpeNu6FgDpIjp5PEtKzK35AnpyQm568A3E6DRdXGS2
	ar0oQaN+QwF30fe/aedgaLAgXzszAIPEMpSU=
X-Received: by 2002:a17:902:cecd:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f42c43549bmr44803245ad.48.1796869406684;
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7610sm27787805ad.63.2026.12.09.18.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:23:25 +0000
Message-Id: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
Cc: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
In-Reply-To: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
>> Let's put the VARs into .BTF.inline instead.
>
> two different data sets for two different use cases, is it really a
> good idea to lump them together? I'm trying to understand what's the
> really disadvantage to separate vmlinux.global set of BTFs, and I
> don't see much. why not?

In my mind BTF for inline and for globals is for user space debuggers
or in case of inline for libbpf re: Jiri's series.

The kernel doesn't use them.
So I don't buy size concern of combining two together.
2Mbyte or 13Mbyte mmaped is the same thing for user space.

Also if we start forking such inline vs global now it won't scale.
resolve_btfid, sysfs, build system even packaing would need
to be aware of such things.
Then CI test matrix and kconfig multipliers
I'd rather rename vmlinux.inline to .extra of whatever name
and keep adding all future things to it.


>> Also drop DATASECs. kallsyms has the addresses.
>> Without the offsets there is nothing to dedup, nothing overlaps, and
>> kallsyms can stay where it is.
>
> for static globals name is not unique, so having offset/address would
> allow to disambiguate them, no?

idead of encoding file/CU in BTF makes sense to me.

I mainly didn't like datasec because of dedup special cases.
If you feel dedup concerns are overblown, then sure.

but vmlinux.global, vmlinux.macros (I'd love if we could store
#defines into BTF somehow), and all other future BTF extensions
for debugging and for userspace should go into one.

