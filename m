Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832292;
	b=mL/eCZdt6Oa4DiAwCQA/5VqZHMBE8JTTnzqwDXn4L0w8oZeC2GckmOU6tc0rOj9VEStD
	 P/NC1VpnD6DMaH0+iWsBeb86xeWH6k2Ssqy7pRvRVxB25XejqULvChfBKgsIXxKhhQ6py
	 Y0+wa7u5lCW5R/uO9cLi7kHgqy2sa77SuhV0pTeixNyYbKt6plKYqzPFMhMAJPMOOKuHd
	 bCJSNJpX8Q/FWVS/0oAeoWuVRYN3txZcDQNmR+BrRVljXOck+cHsHUGZJ+4kn+AvzNeOV
	 nJQCJu4/Yawr2dciEMmXMqzPAONHMlfTHHkktObyetHNF6SdzlyUa3rvohb2Rt2fLJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
	b=XQl37V0bUyYnu12KxWm9sVi7HPZJUhui8PyhU6tNHmscRNVumw/DgEMADUKATIv/f8qr
	 +gmicTItyfZcNJLNL9SuGJxiP++DVnBXNuSmLf4snsLuvHwGDRIEucfOFMl14zynENuCy
	 xcx0zyJRhxSc9kIuG7gUyePjieaxna84PZHoTAy5wfJDPzIb+OpqjorTbHOgnlvsjjZKy
	 Li+p4wDwUyztfxejtdKu3nFEuh+mLWZB4DMT9dGKBpibB07zEN1uASyhGd+2x+oqnJYCh
	 O3laje4G0NUACEQRfPbrq0F/zza3GdbQxB98UunB+4ePIHXGH/Qp+sPkUxdNi5rhDjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlpCBk2L;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BE5606A684
	for <linux-kbuild@vger.kernel.org>; Fri,  1 Jan 2027 19:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BE5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlpCBk2L
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c598f0c533fso1237256066b.0
        for <linux-kbuild@vger.kernel.org>; Fri, 01 Jan 2027 11:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832290; x=1799437090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
        b=GlpCBk2LYS/dhMd335wu/uyEgKF8/zeb55ddRhC7OWeq+JoypBVb36fO/4lTpfRZns
         y7FqPGtKxDiP7gHCBO74NK9okG+nW8x3sIvbhqEJFNr5xktjZG/bKVqJM2BwFV7/DZ/r
         HqBkLHyXE1Jc3/VG3kkWO1RnwAbJBi4v3V4CZMftRIWU+NeQYzCb+CS9cXC74fAxeJTf
         w/EU8D0Z2aexROP0/xQFYtfe5ZRfrHSGfjKlNqYm1jIXWN5jFyg4nBEasSnm0r7s9vVH
         hpAWPopfeaqU9lDzE0blH0rVwZ7p+U8ndqwGISgddblnDeoJiIoFGAV/WQYlEFDO/u0q
         9EHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832290; x=1799437090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
        b=KtHVGrZit4pOHW5M5Km+jwQpPKo+KPiQcC7Zy8nllP/yFoWtSvSb1djLBcHM6a3I4i
         2MoNh21LEjRxvkJSufYBqfO5nmb9cdO+T7lZ6B9dx5fVntMI7rB6eBzliDW+q4zWjtLv
         Kwcbnn2kvor8Ul/4FXIOOIIEevkVXBWH2E9SW4lGhalShcHZ1z0zUtp90jIXkaBFN+ZN
         e2iUyyZvESk2ed11HbDJZ1NHfCTxl8VWotzIUTnUAX4oJ2aEFN9C2LWWESYfR48r/VMs
         xN+RxcVcIkTPpYV0W4LDXFJ31qLlu8eFrkpNZWPriKwqZHT56mDg9Lb2ElTTMsLmMEQa
         +6ag==
X-Gm-Message-State: AB4q+uFwChDULIGBKl8FVBM1MXUHDc79Dlr5toJoG3cNwtnAPCTzLzFI
	UrQyF4yrMtjianLlUmBMve6e6sjNBYrtl6+r/obHeXKo62snFL8eCjPh
X-Gm-Gg: AZFdTZdam+58qoZXTZaiDDddfhDtnX5eT7pKm/iUcDnGVYlnwj7jkGTKlB9RZd0n0en
	S9RJKIdYYud2Xy+DTzYlVIkV+RZu1F0R74iUighZ8ehlLM1e/Jnkw/Cev4We6tw1BIb6ztPkqke
	/U1uopU+bDjdn9SP9zkowQiaej2IK2n+ZfGlSrQRylG2lGI+fsXtHl0YTimNjDVcwTsxecI+fll
	3d0dKdA16OOZBxlHFzdTNlHgChOu4sAshmbsnfwiQzELxOSJF9Z6W2byOqNz2h1Xxf8B5Lt5h5U
	b4Ahc/ex7Bw1JmfZMC2qUsWT5628cBSSL0yYMeK+FpqNANIgLu7tIZTXaWME6n2t6nS9p29MYOe
	6OusaIXC3xwsEg6eCpKjxhhlTbgWItl/Hw5FnHoeZubln7OIhi4FqiqhHKWbmkqgqzKBwMSOAQ1
	wZSUHbPKElVn3BJDNHvxXdFrdN5qsIKIcWD4FYm0v5L2wqFrFPmu4t0znTOTKuOQuQmqr5abP2+
	I032nmCm6mqfOiPKxWIsGnMH2K8qW1T13NmyxwK7dQf6zAzVptUrnTfElkQYcUuTedB+Ul0MpN8
	ZQbrvSfmMnw8Oq+AE6QP5m7dQzRR5uEUev7N7ryIWhOeA8+v4BE/H02CcOFvEpMscxlqyNvsr+D
	uFaXdKc6bCd9dmnm35odmkfg5l3w=
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr1761596966b.21.1798832289722;
        Fri, 01 Jan 2027 11:38:09 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm1179481266b.47.2027.01.01.11.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:38:08 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 0/2] kbuild: deb-pkg: metadata overrides and usrmerge modules layout
Date: Fri,  1 Jan 2027 20:37:27 +0100
Message-ID: <20270101193729.798622-1-luciferalinux@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This small 2-patch series improves Debian kernel packaging in kbuild
(scripts/package/mkdebian and scripts/package/builddeb) for modern
Debian 13 (Trixie) and derivative distributions:

  1. Allow overriding the generated debian/control Homepage field and
     initial debian/changelog entry via KDEB_HOMEPAGE and
     KDEB_CHANGELOG_MSG, falling back to the existing defaults when
     unset.
  2. Install non-UML kernel modules and the linux-headers build symlink
     under /usr/lib/modules/${KERNELRELEASE}/ to align with Debian 13+
     usrmerge (DEP17) packaging layout.

Testing:
  - Verified with scripts/checkpatch.pl --strict (0 errors, 0 warnings).
  - Full x86_64 kernel build and packaging tested with 'make deb-pkg'
    on Debian 13 (Trixie) / Lucifera Linux 1.0.0 (https://lucifera-linux.nl)
    with GCC 14.2.0 and dpkg 1.22.22.

Changelog (v1):
  - scripts/package/mkdebian: add optional KDEB_HOMEPAGE and
    KDEB_CHANGELOG_MSG environment variable overrides with backwards-
    compatible defaults.
  - scripts/package/builddeb: install non-UML modules and headers build
    symlink under /usr/lib/modules/${KERNELRELEASE}/ for Debian 13+
    usrmerge (DEP17) compatibility.

Koenraad Koster (2):
  kbuild: deb-pkg: allow overriding Homepage and changelog message
  kbuild: deb-pkg: install modules under /usr/lib/modules for usrmerge

 scripts/package/builddeb | 13 +++++++------
 scripts/package/mkdebian |  7 +++++--
 2 files changed, 12 insertions(+), 8 deletions(-)
-- 
2.47.3
