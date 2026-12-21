Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888963;
	b=VFi7Qvast0gOjxM3f0TIAY6TMZJLrAvv/R9rrCGl+QK16f6EFLTp4A3KnHqwPcCVCoS2
	 /xWU83dT1uTZAyTst7FeHUOT+zhOAZKzOHo4Foml8ww+420kYc8ZZb81rLtBj44592i3f
	 YIOT/HYq4dYTyEfDLGHtVSyZp7sQrIPCbQyjK4hSlkDAeDRemTNXteAZ3W51dVH8Hv1Ni
	 Qg/fA6qDTSjt3ID2nBYO/2jHz28alAJMi/2XKH3noYCBfIU6PQJoKOPUc53X7zLgzBW/M
	 UPMfdybSw7tljHw2NpOK9hGEzGGLnqfTBBHCCHRTa6S378WQUCEf3+yGZeM7g5/uOHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XM1PbIAWKw0HKYqlh4HtLTGzA2Cut9Woxy39c0MD+z4=;
	b=lw6dewoqzkCt1CfSPzQhGcE+jXBjajlHzdjgIEA1xtu4NSQLY9Khi2xrXmsWlgg8w0rc
	 82CWwgqZMzI7tm2/bx/26A7sGLp10m1cMSHbemaV0QC8jVJ/vDtIa3+UZcRUUX63oj0Rd
	 rlnq/rIP0Oo2mEEI/h7dpgv2tYRfUvu1e/5L8fkXtz0Bt//pEiD4tST95+amwnhXV37w1
	 nsBZgDZ0+RIPjAV/RIzWkBzdrTb6W7janH6zb2TqKp/bB09jCYe8WGQ91V3Hish5iQdSO
	 8jZ9Q5yjMqx7FQEIFnTbV3qfAR6eNh5Vy8xzrVu3tsiEd47WKU7o0a50nH14bjFCUIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYrGrflI;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE0D606A336
	for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 21:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE0D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYrGrflI
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so1811245e9.1
        for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 13:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797888961; x=1798493761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XM1PbIAWKw0HKYqlh4HtLTGzA2Cut9Woxy39c0MD+z4=;
        b=MYrGrflIzv1Xyvc4+Xcb2oFc2nroRfgD6eFcjj7MuF6d6RlcIS7h06CWKR8+FrE4Cz
         xj5t8S2A0ofX5afzBjVL9Tih8izNcsNqMa+swbqdxmvmdGA++8dIqC4lbol4skznxSDg
         zHDgQXUVx/k20IkpSvuLXYPJWdV0cGrw9ao1sO7Ri3hLz9SXtqCALBr3rLs7MuXdyxAH
         AUalbobpxAQF9uXgBHblZi6Yh5tuJC9MTcF14qBirRxMlAebJBje7tcXoNUb+EcaYSYg
         3oCoKIyuu03ULr9Z9r97Y8rIoPc2+bN4nnPRCZ0e/9/yIy1AQgzzn8BX6LJkOJkV7IZX
         DboQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888961; x=1798493761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XM1PbIAWKw0HKYqlh4HtLTGzA2Cut9Woxy39c0MD+z4=;
        b=b6Vyy25Diw1FUr4VQvKbVjze3BJt6A07p6Wghj4zkn1fdmjWq48A+QNBB5lT4q9eQ/
         Ry+bSOo5svbyKgt/ShEzPeZuTno0MxG+jmIBilx90MXaz/COrAlnajqt2hxj6Nb0jYJ/
         RbddXR1BSwKsio2yoHx7XHcGYqtBjvqc+MkXlG3Eza/nvOOAHwMOeP7gS6xM1HFcHyP6
         iyzOWX63OV8Pkm8LkC/6p0p2FT0mUV34bFiQjPnPuxbzHUlJ1kDnqBRd0CRtIxx4ewtv
         X8xK9kKoKLGnNzpkm97ZPxoIOtRly5/H9VMcfSiZSkkOLr7lVs7seBNDXIe2dH56PIdZ
         3+2g==
X-Gm-Message-State: AB4q+uFyjaT1u5qxpt1w9n5gzXUbMmW8ADEjLhCPRdpeeW/MorIyKBxH
	LY4z+ve+9nZmGI0WCpTv7ipV0Zp8CEErsvxIk5WiY7SgaynDSJ6pLs5PGgQ0ckU+srcPuQ==
X-Gm-Gg: AZFdTZfwrKhQukrfeYCQDiq1Y4SuX9mALhYC3jI44bgh31Rk3dt5viUSiOX7Vh1z/GV
	W7m8cdquHYYemThj2LUZRySpdHAg+aIWzOp5i57R42YRqQXtxiD+tA9Comoc2SrPmKoDX8Jxh2u
	eDZiQMjQbBuEe8T67p3iYbUtrlkg5ShttFJHoyl7tE0u3kmN/blEyrBru/C+WT/ulxt1Bdv5Q3X
	u7/bYhld3wjDkTJNWfEe4Ha1xBc7LJ4f3cPvLrfiRv+6GdxVJ4U00V97n+9iFBE/vjeySV1XpMB
	soWTr7W9bR17z6s/4+13qNwQJAESqq3BRKsVKb38eRS3EV1adsQfociMiaq+Vv41sv9yscna2GJ
	KWt2/Qh6a5BIlDYVyTNLxSJ8/N2H8fudMW3/KzqVlY0Kk2fptVBb10L+H3YlB10DJ1SVGAYmcPF
	sc3WosgnuK8Es+nkdN38dEcbJhOlJcC8M5E0ZR+5m83FxMJcIAU3fvcxpcOHCO0AC31mdjJeDKt
	+Px4JSHnW4Qkk93AfyBvmUbjesMt91K4Bg2aPf0Du7vVR4+gCvSIz6ZWb2VB20Gb5YjMiSmDhUG
	aLVffHInnjRpO3oOByf51Y55WK5TgsaFZr2Z3HdSWwe2KFoTJuHEogU+tySvWlnelqggsY1ukuF
	RPd1XNFvigrsN5kvL
X-Received: by 2002:a05:600d:1c:b0:4bd:c31d:ba4a with SMTP id 5b1f17b1804b1-4bdcf85c60dmr1427075e9.2.1797888960954;
        Mon, 21 Dec 2026 13:36:00 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm28228565e9.0.2026.12.21.13.36.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:36:00 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org
Subject: [PATCH 0/2] kbuild: Reduce per-entry work in gen_initramfs.sh
Date: Mon, 21 Dec 2026 22:35:42 +0100
Message-ID: <20261221213544.783842-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When building an initramfs from a directory, gen_initramfs.sh starts
several processes for each entry. Avoid sed on common paths and do
the file type tests in the shell that processes the entry.

I timed sh scripts/gen_initramfs.sh on x86-64 Linux under WSL2 with
-l, -o and -d @1700000000. The script and gen_init_cpio match the
versions in next-20261218. The table shows median milliseconds for
six runs following a warm-up, using all six orders of the variants.
The timer includes generating the uncompressed CPIO archive and its
dependencies. Each regular file in the test trees held 1 KiB.

                                     base   patch 1      both
160 files, 20 dirs, 40 symlinks   908.979   185.698    77.737
1000 files in one directory      4181.067   519.327    84.607

The results measure the packaging step. The cost of starting a
process varies by system.

I compared archives and dependencies under dash and bash. Cases
included colons, repeated slashes, backslashes, symlinks, a FIFO,
a socket, UID/GID mapping and changes after directory enumeration.
I also compared the files written when the argument to -l contains
shell pattern characters. The backslash tests check for the same
output as the original script in each shell.

I built minimal x86-64 kernels from next-20261218 (1c7085b7b1c1)
before the series and after each patch. At each step I compared
archives and dependencies across a clean build, unchanged rebuilds,
an edit, an addition and a deletion. All three kernels booted in
QEMU TCG with the built-in initramfs and passed checks in /init.
