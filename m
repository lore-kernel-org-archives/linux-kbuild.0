Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852989;
	b=gXbyHSw7VcLCr6Ylb7IgGOf1fs6Wg/zTpvG/MU4dUDkY6dJIO9iU/5lRwwUqOJyvG+Jr
	 T0N0WMSfMJim9d+z79+FS22RV4UzJqVJm5U05FMR5yIvX4yUBY6KAWarHlwVYp9y7x9du
	 lrhZztLJiXfVUHEdE21MoqsbRzZSdJPbGUlM+Ea9Ry4rJvl/zjMuRi11nK6bTkw5wNL81
	 C6xRjGwD71g5Td1A6viWXef2gSmeph7kwVG5rsXa605bj3cBVGJ7Y8RO6eS+FjOPFZwSy
	 oUkqoT9mfAY7mWTAgjU6xMY7bZ046cRtNuIoxTbX+OYeotv1LzuOlla2sV5MgBgwfDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ptJTshiu29sqnbRCOub4S3kN0H/5XuqBsPYbMPM33Ic=;
	b=NR2/1xHgW6rVuu6S5aIMNPUgoo5yEY9qiXX8eDdc7tsbZJe6KHEgYM8oK6SMYtb9YC8O
	 nYmL2i+UgYFmJ8fU7xIVHtjL58IuA3o2Ecj2Fid3/4yoCG7KV/la4/zYf6ua/1ScpKg5H
	 CPhbIFQzFrYP7UzfmER+5ukgXm2Sn31EqeZTHcrGyQvfwEC/JBGrjVhfGl0GGzpzks+/z
	 Ot19NZcMEzc67JsGg6kBviPkjGXr/i96ZFiNXYo0Lo8glW3jpl+N3p7I/JIOx5z/qOnn8
	 Kr6mTGGiw6Z2jJzMTHdMLlZ0kDFLmHzDD+mEWjZQ6NAqcn3EBXs2HGlAxtdludmYikA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEDKz3bA;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DE2606A333
	for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 11:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DE2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEDKz3bA
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1203852f8f.3
        for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 03:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852987; x=1798457787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ptJTshiu29sqnbRCOub4S3kN0H/5XuqBsPYbMPM33Ic=;
        b=IEDKz3bAayr8KtNmpMcbmk4jq8eju3uPOffT/u3zXSLk475Qn1gzmYXYxrk9lXR454
         NymJT7J0T64gjqajmrJ14zIZmQ3wnxJVuZ+HmLuVyC9dolm0ba3YJMF9ixVbgegNuWYN
         y/Sv3im+NDzvKvep956Q8YLQVq9lIuHyCKbcxWof/Wyv7cBqa8E1jlcV74DDauTSJOrG
         2MSsrZAze3MPSPyAhr1luOPfS3HNwPg/FtuukcI6iXppQD28yebQKotOJKbeMOkczuTN
         UC9qFstfA2BoHrzDoqVOW2CrUx0YnkU0znZaPjNW6LJSTCxsvjuZeAcS3I/21KBBtv3j
         oEIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852987; x=1798457787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptJTshiu29sqnbRCOub4S3kN0H/5XuqBsPYbMPM33Ic=;
        b=dHUl94Gj1IjE1oC8/OmCFUxu3fFYFAzBC10YMsoLPv+6YncgGHQPPN02SYyTrAj+0f
         zU+IrmGFyFF0AAlmVOxaiU7+jp6yZIHLPk52SgQJ2NWHghd6kUiVJNzkaFiH2K2fOgRK
         NlqEsVfDQmoDYEdr97SQH/Cqz+Q0wHoW6Vz/o84MNPd0wwZjEtguPPZvEYpVSPKQ8nSL
         4WWyybgHHDNDe63oiEEGXXI1uG4WE+QFQJ0llRuJdaEqOHLMgfbj/B45k/RKid1sA0Tr
         tQ/a1Gl6JZc5odwk+vi88l1udP2Dw9PeFdK0ckn11jAa1c48Y5kdu8DMdHLjgDXKxW+E
         Kryg==
X-Gm-Message-State: AB4q+uHrZe2lg+oATKzsBgb/5GBpAdApjNM0CGJZzTMtgn9z2/nXH6aQ
	bjdtKTXM8QzM3lb4p5K+ByjOKsWDUDz6lBtArxNs5vyvL82UwNgbWakV
X-Gm-Gg: AZFdTZefjT9DQKrUM875A/lVB+DWpK9KwNKr4ia9OkqnNetI1puaOr+2kKV/Xd7aKr5
	Idz9ai/fnYp0PoYff/mgvS/dXRqVTF6ngZ8qbkCxaBMHdw2RTNROHQ2l7t6p/sksFIMPQBeCHkk
	VGnD2MqRG1NEKVpjiJrrYBsn8z2tA7ogUcPCjvBJoetLZaOZXQyNfhHSMzxN6J2mHXxZCM1OYZI
	70H/cohzjEGppuvCBrNVoaa0+red1LILaRSNfgpQVQh0GypZb5PKw7//dTm/K5g9eqPIvadcqVq
	I9PJTYm6Q61efrZbrx4LE59dg+y+s/72CJeVQvvV9ev6nsS8zrq+Xe3GUkkl0WI4t9RLKh4u0AU
	jS0xrPl+XbfKhz2XWUmW5v7xQwMipssHxMxPOCRjZbJ39nU/yVfixi1zQAZc8GkYrPQ85uXkcNO
	Hjlx5ify3Cv6b+VSWPcHklDyBtGAZc/lG3WYbiAUXFiT46RWl2uKTKilEElY6XTWwBQm3DKg3PY
	jyDAVBvfE5wYrMybVldvYHjK8DGS/dQ9SmH4BTKfW9gnjjEXNxOWJyiFcvjovU+iq5switgsBie
	McVfmE8RVA6+dp+hb003OWll+GEC062xwhE0n6aUNbiNOAN8HIlg8AsXi+mUDtiiuwL8qoAP3lX
	LIUBK7QjkUh0D+/C/
X-Received: by 2002:a05:6000:220c:b0:4ef:d9c8:f7b5 with SMTP id ffacd0b85a97d-4efd9c8f8c5mr4447771f8f.44.1797852986549;
        Mon, 21 Dec 2026 03:36:26 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm10839888f8f.12.2026.12.21.03.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:36:26 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Wadim Mueller <wafgo01@gmail.com>,
	Masahiro Yamada <masahiroy@kernel.org>
Subject: [PATCH] checkstack: Parse RISC-V stack adjustments from llvm-objdump
Date: Mon, 21 Dec 2026 11:35:49 +0000
Message-ID: <20261221113605.3092575-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

With ARCH=riscv LLVM=1, make checkstack can silently miss every stack
frame. For the same instruction, GNU objdump prints "addi sp,sp,-992"
and llvm-objdump 23 prints "addi sp, sp, -0x3e0". The RISC-V pattern
only accepts decimal sizes with no spaces after the commas.

Allow whitespace after each comma and capture the full immediate,
including the 0x prefix, so the existing hex conversion handles it.

For init/main.o and kernel/{exit,panic,reboot,sys}.o built for
RV64, checkstack with llvm-objdump reported zero frames over 100
bytes before the change and 19 afterwards. The output matched GNU
objdump byte for byte and all 19 sizes matched GCC's -fstack-usage
output.

Codex identified the mismatch, drafted the fix and commit message,
and tested the change.

Fixes: 1fd49a0b5c43 ("checkstack: add riscv support for scripts/checkstack.pl")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
On the same RV64 vmlinux built with GCC 14.3 (tinyconfig with KALLSYMS
and compressed instructions enabled), make ARCH=riscv LLVM=1 checkstack
reported 0 entries before this change and 524 afterwards. With
MINSTACKSIZE=512 the count went from 0 to 16. At both thresholds the
patched output matched GNU objdump 2.43.1 byte for byte with both the
default llvm-objdump 23.1.7 output and --no-print-imm-hex.

 scripts/checkstack.pl | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/scripts/checkstack.pl b/scripts/checkstack.pl
index f8011e789..8373bfa14 100755
--- a/scripts/checkstack.pl
+++ b/scripts/checkstack.pl
@@ -102,7 +102,9 @@ my (@stack, $re, $dre, $sub, $x, $xs, $funcre, $min_stack);
 		$re = qr/.*save.*%sp, -([0-9]{1,8}), %sp/o;
 	} elsif ($arch =~ /^riscv(64)?$/) {
 		#ffffffff8036e868:	c2010113          	addi	sp,sp,-992
-		$re = qr/.*addi.*sp,sp,-([0-9]{1,8})/o;
+		# or
+		#       0: c2010113	addi	sp, sp, -0x3e0
+		$re = qr/\baddi\s+sp,\s*sp,\s*-(0x$x+|[0-9]+)/o;
 	} elsif ($arch =~ /^loongarch(32|64)?$/) {
 		#9000000000224708:	02ff4063		addi.d  $sp, $sp, -48(0xfd0)
 		$re = qr/.*addi\..*sp, .*sp, -([0-9]{1,8}).*/o;

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.53.0

