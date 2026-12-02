Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176883;
	b=mT6uY2cJn8NS/2P218zSGXzJITUZ60u8CFwnX3Fc6IwclFhkBi2KYX+l3NtOTtGQGW90
	 dDDACYvHHop8FT4gBT2nRIEdYlN4QvGTjMiHrvNQNQmHPvt7sSk8pnEo5FLjr6z+Bhl/e
	 DYyRVz/kFngkA5ct4BcVQW+040GKu22cOIsmGNNPwN/7ho5pC83zcKla2zQPTYXeza4E2
	 LsjpEzk3qjRRQNK/Hmfp1KQcWadMNFQs3o1G6ZsoX3na0MCx1pBWWUcfwndwvqEY+0i91
	 8eUUEwM8hidaMx9ctTajtn8b9U/STyotZ2HHIbfFgEefdh9b35C6frdW79IFZ4btqSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=trQv+rG5Lwg6BsxBiew6dQvNLR1nPtjxqkxH/gdaeLc=;
	b=sGFVaXZlQWXpkcUjnSlqcyle7GtccqUOP91pNpEl/s/vhwDmsSHfc2fEB/TlLZ1fwKYl
	 d97BzBEFdFZBeb0zeksDiAzdIKQRi+Mw3t3e50lkgPj47oZpp8+Y+I8IoxeA09Uy6s6ON
	 MLtc4KXfqYauqGIhAaiLmhVM6okMHMmfRTrhGUspAyCGM6SdVtClDwtoF4Gi+il8yF3Mg
	 mHZIX12flHBr605Z7e5jS2Xv0+xLAx172hAuKgIFycwamFaEoQAtHZyAhPTxiULH5QXjE
	 0bVaY9HFDOR68i0SmOOfPXfQvJF4Sfg1zG/I6+MlZ/SZIY9saHG8WiR8HMtvYAXXyhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VorvzccH;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CC8606A334
	for <linux-kbuild@vger.kernel.org>; Wed,  2 Dec 2026 02:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03CC8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VorvzccH
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so7478311b3a.1
        for <linux-kbuild@vger.kernel.org>; Tue, 01 Dec 2026 18:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796176882; x=1796781682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=trQv+rG5Lwg6BsxBiew6dQvNLR1nPtjxqkxH/gdaeLc=;
        b=VorvzccH2EOoxpCQn/FT04YO5vd9/JhIjMrtfDG8dtwUqoM/O9TB7N3927z9WQuCLE
         uk21VfREHm7BpurrWXiRm8Bipo4T/vlo2NU/HObOdgOieBpqR8HeJqC9ouIRUVX7/vqr
         I0bTKu7ofndHmoIZ4mbg1gfUPzuZhx+U+emGooFoXP73ef+3K5PcsboeIgtlWcFSclYJ
         pKzOzMxWSTG2fcUBWY2QPpQC1mch4ZBOHED8qAQvvpLN9tbnnV8gcrHpwX/9p0IB3VCl
         80ObvmOBdzxfBifzKsZVGCVhYdHccrqFGdhpaN67pd6/fb9UyxUfKI3BqsN2KE+ub/Te
         C6ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176882; x=1796781682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=trQv+rG5Lwg6BsxBiew6dQvNLR1nPtjxqkxH/gdaeLc=;
        b=FfJZL6QyCjpklox3IldNVBy4/sHPJ6h2kgFumGXduiZiqfeHxJJCEOXMSbVOszPdFw
         8BZtc7Rxl1iYBDN18Tq3+/DNmDRkrrH/vlMtmFb6M2j4K3v++HmiFRlrtVbdw3jFe0qK
         9HkbM9RMeVOo5Rt9VbzKzh5UqzF1t8XnNic6k4Rwei1h1fPLIlHP87wKLgsNC7+UrRQu
         NR2/I1tSZ1ABzvWKdoaLeRwGNVJ40y5MsU9KTFbM+hUIWAdyvaI1SPyovuGUWNEt62RO
         EXasarn8Vfh2X0orO+F/ZzHAd5/qOKCGL/2hRE2DscBNyzZegYlzad9DJJWKTJKqlsER
         335Q==
X-Forwarded-Encrypted: i=1; AL+hErGvrokXs531EPFL2hNkj2FAxs5ta6OZgGNcJqZ7Fdc+ird8m7hgPLeYaI7Eg2h0PVVL//XxcYQ95E9ksCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z826EU/aO+evKJd3E6pUp66Zjkgz/ct8PitV/b2hxLOjGmfm5RR
	i5orZHXn/SFxZoD7DBp/2oho07Vm6EGdM4Gh2w3depc0zMbmqQiypmhi
X-Gm-Gg: AZFdTZfVCY+MgjJX8MDPIW86aeD/Hj70cGWI3D8PCnD1TCkw8UmLpVC7SUpitrMdCng
	CzopitE3PCOOf90jCSLj/sCUsbfmCaLcur9gilfMVlJXtsK5Wwq55f1S2nlFYQlpp3syAzIMcQx
	V9Vvf7B+6Q7uwzCBLlNRpj38/hEcvT0kLVsrEAP19/FpZ9ZltGETylLlvutVVmPC3TnLAHJggku
	ZOzHWsXC+zR6o02+M6//BGRUMoX/8FLqRljbuhFF7yqtDedEKd8bq7KUOK60VP65lfbuwLs6arT
	WUd+3+ISjx0+QPlDxDxDWY/8EbuS4QLcbnisxZnTDs0FlKgr3M2UpFDa4oDVnHxbaUQBk4sClD1
	astfXwL3sig4dDQdJC2f5i1widfXIMcgbqLj5sKvsm6pesuxjTdHr5gGUz6WH6Ozl2McM4NrfcJ
	DHCliMNJD8Puu0SsgBQ2wYWebzwwznHUtUecg7TTs/n1XsEhd2nzi6EW+Npjl7i5GBwiQXfGS9a
	LOyFvCiq2SF7TJnIYTu0R1qjdJjmfEvnOsfsPYRnsUH+UeG1GLAOOaCBVMZuI2m2trYsNO08Vsa
	sxcrHohVXJfu/cJr11XDmKULyJgSmdavDSmBZnxvrTb3dy5i9t5++m4qHg==
X-Received: by 2002:a05:6a00:21d6:b0:89f:2b65:2a1 with SMTP id d2e1a72fcca58-8c87bcb7b35mr26831669b3a.8.1796176882119;
        Tue, 01 Dec 2026 18:01:22 -0800 (PST)
Received: from localhost.localdomain ([161.142.150.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b278f0sm20818055b3a.51.2026.12.01.18.01.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:01:21 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: julianbraha@gmail.com
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] scripts/config: print string values literally with --state
Date: Wed,  2 Dec 2026 10:01:12 +0800
Message-ID: <20261202020112.43567-2-syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
References: <cover.1796024119.git.syauqicode@gmail.com> <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com> <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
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

Hi Julian,

> I don't think improvements in input validation warrants a Fixes tag.

Thanks for testing this one too. I included Fixes because
CONFIG_LOCALVERSION="-n" is a valid string. With that value already in
.config, --state LOCALVERSION exits successfully and writes zero bytes.
That drops a whole line when several queries are chained. I traced the
zero-byte output to d6686da814c8 ("scripts/config: properly report and
set string options").

Thanks,
Daniel
