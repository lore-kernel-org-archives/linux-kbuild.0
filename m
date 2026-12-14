Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286284;
	b=WP2mV/W901tztgvMF+21zRyHVXxiKiSTcgLNjJ7W1hYfgsRUozZ/+3nY0B+0/3R+lVwf
	 wI44Ljxve0VQ7dLYoNSOSRJsIGgalIZjU4RjZwnhGawTBuVB2uwY/wFTz3FZBde4y+gtF
	 hlJ5vBHeHBm5iD8QdX/Bskx0LgG4nB7bYa+rXEhUAhECa3thD3hqEMok85NnZPLJKchCj
	 C6QTzVIz0tTnBYsvDYlnY+PWqohWXTWpZOOmdQOSonrTJ2/3bHnXjTAAgcxwVEv7+APgG
	 HtsKny5Cecsw4flGmyxUeMhDJUaKDnUYbRJzTSLAQGi56p5UDd1IzRKrpByWcM2txig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286284;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qTj9q6XcGyP1rMWgebvmvgvOrtv84ZQ7/ExSHXSFTa0=;
	b=ptcDim0o2zFiqKzIQS9bDOFzXsCD7BU2VqylcY336QIP4bb/cF20HkvbgHSO3SI5dAgj
	 22bZj2qODVfOvIpKjwX0Wg97SI5sR/c0WLPieHg4ogJNgd1QLoB9aKN6mdQJWLzXeAgqE
	 IFKygMIp58800KWKEQfm7nLjLzfav4TqUpw8/IvUKJA0QNMBE+sE4mBFnLMJeoq8lc6AM
	 cuROM12vZOXlFZ7etXlX/QmMJk/mJEJFIGnQq7VdYsbHgjo/82/d/sDKudqrQDpKRyYmC
	 2Xz4IofY9kiP22h587AxGZKXWCPtS/MKou1EzT3haZbIDk9OYWEaKqcVUs36QJ+U+pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=2TnghB6w;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wc2ojGhh;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6834B606A31D
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 22:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6834B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=2TnghB6w;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wc2ojGhh
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A55591400259
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 17:11:22 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Mon, 14 Dec 2026 17:11:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1797286282; x=1797372682; bh=qTj9q6XcGyP1rMWgebvmv
	gvOrtv84ZQ7/ExSHXSFTa0=; b=2TnghB6w8iuV14x6Q444c7CaigBApMzO+bzLk
	3ejUFt6vPMdG1JpvBaaeTODW2bjlv0kEPw8ZrqU+2zYaYVpN7iu8FqxXJaE9upC5
	GAmbbx6hZJZTkByJnpRgTtlAXl5l+jAyHS8E6PieP9tvpcVUBpY9LLHx3Px2YPtI
	uGzwKdDOjq0ogvV7aXov6WKzIy35ywyUa24WirjklpuD09hwX1qtnASYSHL2h7aj
	8hapuPpr068Q2ZpSgd7bRa+b0ntaP12p5z78/X0PP+DQfaaj3keBnlrWXXYe3vJw
	Hi33Eek+z16Z4BXMjiM/FLosMTMO8f4vCmYTBSobTkH4AFAoA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797286282; x=1797372682; bh=qTj9q6XcGyP1rMWgebvmvgvOrtv84ZQ7/Ex
	SHXSFTa0=; b=wc2ojGhhbBE8xDiO96UZLF/GPYRjM/uFLX5ohxsw+WfxJqo/zQy
	IE6z9L6cNUevKS0jCUl8QxCyCqR2fjfo5srouNXSUNNi+uMH4G9rGStTyVNHHsi2
	6YChbdUOMXRoTe+xPrqQD0D6ymqKp5fTa0LIgfv1x4PEmsUuT8DAwjFJSxlYKI6f
	tAISXbx0AQ8dho/IsUWWwkXYbNexLRCPPuEd0X+hkKI2Ood2mmdx1gKu6eEyIr9H
	Et5RhdHE2PDmpJbB7bGNFyBiptWmXfYAGfhy26vq/Q3yd4NarURhdY6uwuT3YEKI
	J9Rw4vGT32+PtZCl/QD2fL5NxT598SGuP2w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797286282; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LWtidWlsZEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:tOY6FHmAIv7d6foTWYHgroRFK7HzrfnI7fstlCqrkj1+FT+
	RUxUkWZBP77qy1twCUJM6BxEhX339OtzCTD8iQ+/tfsceeJ3Vbh0oJb5HS17xeCI
	f7C/pemS/Huapsez+BCDM2Jw5WdayQ7InZRw1elM4Hdfwtgb/ibum/YAoPfrvDzb
	9nshWkvOWrvMdBzj23pxYvWeHGBHCpskhtWSLL3LEQ2a8r5jMGK9KZCAtwPkQNM8
	abQ/Uso/RHPfa82vLj6Jee5gICcMEbQ0uSMFwypH44wTWa0HZd1dy+JVIAKY8Geo
	+Kt7fCWe24HCYBEBV+X8nhlOU15B6Pg79OTra+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:94c8qkDQ1TIRH+JV+4QfPkb0vRxt5hkIySk0sYIOT18=:VR/WhydkJ7UIBfE5ba2lbhtCPlO5vPx2BSkOL37zfm0=;
X-ME-Sender: <xms:iWkga7GR2kdTfGbVBQ1LAgxgndYBaE_DZvpmrJW6I_wZp6tRTjFAaQ>
    <xme:iWkga0c9wxzaiphUI3g3RZXkaq6lMt2-3AsJlgumrfTzJH_PZrv1tNvykZU-4szgf
    xLTdSXU42BatY3AE-FJGroFCnaiwTsVXzS5xMtcgikyB8x_uxunfMl2>
X-ME-Received: <xmr:iWkga48t7d9oavlpl8LD8jN6tpob458J7o_7Sqwc8UiVll_FiwRPEsCFepTIGXhdkxplpcV5Ef4NPAgQ-9Y>
X-ME-Proxy-Cause: dmFkZTFL+rgX9HLUWGeFw2XleiKg19vHwQhrEDCTezme/3d349YkeUrF/yNCedEvnxIYXH
    qKfC19T1CArYri7+TBybqcAyz6NY6RoMUClgtitXRsnCSBU9wmZAiCpmST04J2MfQ0M5OB
    TiG7LWcftzGI9vPRR+x4TFohYxKZ8bSjhqrKOaTOy9sIp0yLLs3uZWEW2D6CKqCVW6wUBe
    VEosuTT8lX0PP5xBqoWCjzep/noSFcfZzOr7NaD/Nu3Qdjk5kngZ5zMl0oZJe7EvTbvBc1
    4rt6q5Nm6c2Cn31uwN1X1OmA5mOrIgfpkyTio2HwOEmNf1NY4X+his8e8iIAFDLCmTIrZT
    H7wZk5s6uYOzig6nDi66gvYAJmafdQ+Mq28hEIVMkhKSqm9Tj385URkJqSZ1R0mYyGMSDH
    lj4Qhjp9U20uxH8WwpxqJBdLdT/UQveVAIjpN2WI+iRM9LSMBbLEdl9J/Mj6f34nkQMjXu
    uXrLJ2eWtedGezNegFPzjA3vBpCuDAqA7wMFz0kg/3c88zyGQlNSJp8ZCDASgb1DBJ3fLw
    LPJHkTow8taIOW6cT5JgexZFqojdVCFmEGh4biAQiwzXuUkc/KDsWYpV5LmvkuuHAWZZ43
    OwSJ5GZMuv39V75ERWSoLiU7Qzan1WWh3aHbvxM+vuLFkvbjAAIRbTGWnO3w
X-ME-Proxy: <xmx:iWkgayZ7GwRI7vS-0O1qCTMay8rTBYbErcR_Hf_Bj57DPQn-t23GCQ>
    <xmx:iWkgaxdEXuhXqivsjHt1rnNiId3jRxbjgzdeNxGSdbTLr0emO4TOyQ>
    <xmx:iWkga4Sd8rGc6Ts92XqB7or1eo6zIukkpJOUscMDZixx0nm798i67g>
    <xmx:iWkgazkG7m9ehyu6Pom39GkyheR87MlzyFbYLiY0zu3NCkowD6KI2Q>
    <xmx:imkga0j6fdUi2o8Ajx1pPKIbvrgBggON-OjTBWVNcW75QZhkvXCIppg7>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 17:11:16 -0500 (EST)
From: FUJITA Tomonori <tomo@flapping.org>
To: ojeda@kernel.org
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	aliceryhl@google.com,
	ardb@kernel.org,
	arnd@arndb.de,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	chrisi.schrefl@gmail.com,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	gary@garyguo.net,
	guptarud@gmail.com,
	julianbraha@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux@armlinux.org.uk,
	lossin@kernel.org,
	nathan@kernel.org,
	nsc@kernel.org,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	linux-kbuild@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: [PATCH v1] rust: fmt: Test u64 formatting with {:.3e} on ARM
Date: Tue, 15 Dec 2026 07:10:10 +0900
Message-ID: <20261214221010.1165306-1-tomo@flapping.org>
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
Content-Transfer-Encoding: 7bit

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

With recent Rust versions (e.g. 1.100), core does not call
__aeabi_uldivmod() to format a u64 value with {}, so
test_u64_formatting passes even with the old stub that panics. core
still calls it for {:.3e} when it rounds the value, for example for
u64::MAX.

Add a {:.3e} case so that the test calls __aeabi_uldivmod() with recent
Rust versions too.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://lore.kernel.org/rust-for-linux/CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com/
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/kernel/fmt.rs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/rust/kernel/fmt.rs b/rust/kernel/fmt.rs
index 2208228f281a..e77238975b9e 100644
--- a/rust/kernel/fmt.rs
+++ b/rust/kernel/fmt.rs
@@ -299,6 +299,9 @@ fn test_ptr_formatting() -> core::result::Result<(), crate::error::Error> {
     // On 32-bit ARM, `core` formats `u64` with `__aeabi_uldivmod()`, which is
     // implemented in `rust/core_builtins.rs`.
     //
+    // With recent Rust versions, `core` does not call it for `{}`, but still
+    // calls it for `{:.3e}` when it rounds the value.
+    //
     // TODO: Use `not(CONFIG_64BIT)` once PPC32 is fixed.
     #[cfg(CONFIG_ARM)]
     #[test]
@@ -306,6 +309,9 @@ fn test_u64_formatting() -> core::result::Result<(), crate::error::Error> {
         let cstr = CString::try_from_fmt(fmt!("{}", u64::MAX))?;
         assert_eq!(cstr.to_str()?, "18446744073709551615");
 
+        let cstr = CString::try_from_fmt(fmt!("{:.3e}", u64::MAX))?;
+        assert_eq!(cstr.to_str()?, "1.845e19");
+
         Ok(())
     }
 

base-commit: 2ec69d94f8c9dc1a56bd29053cbe3918378455c6
-- 
2.43.0

