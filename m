Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214372;
	b=pc7HQUwBIviqT8ByV5oVpnvSrk3q0gJeGtKPTQgPA3BdP1WTTpgsTF5HPWV1qKjkXXXh
	 oet39Iy8CI2M3eBjh+gN9lPcFgEpXlSVcJ45uJI2IKO5dVzbxy3OXNJoS3yHwvLzt5Wn7
	 qBolqfW70BsaS3NqXNA49l7a7ADzKVKKn6IU7EjX9WdnQnTqlseR0v/tRE0+yN3Miv4pJ
	 p3GeAUlWJ58bwf6FZbEx/YvNL3fbTiQpD7y25kmjG80DaKKDsdsJigxX0kmxKeOsT47mo
	 mmTfUimRLaI2+wzppwjGN4nDQyEJqJ47muF9+Z/HlPAjbKha2Lo7YPAew6jr6r9/c2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214372;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xjWdwLi8pQEaXNTbLYCaNzJywOqSCElGKEqtwlO+KcY=;
	b=WyaghbLoeQplt+4glXIX9rdGDk52uTFcgoHHd9B7b8XHQPt807tUeT2jh2Rh/PblLp6v
	 rW2XMMInpyGIuIbutpo03EmjfDEFMMy24hKigcYzBNnfcdfA8JQ+73rGqHcpwVUiFP1GT
	 5XgVWLrWqjgV2JKO4BP7LJmQ6hZeZGA7kKHHzBBrNbURpaa48sKzrLRmb0fmGeRGDCLqg
	 ToCz0YbA98EWKHOYj2hhqbOiG4vpIOaLjfys2+GnY/mZslPx2D69fYCNd6fH7kbzv6KVH
	 oe5LIRqgiSSQkVzgk6a5p+FpO8H46fPb6DPYDvYfwU3yxIYgC9LoYp6FySfk/AlKewQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=qnssRjA8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=s4LW9GPv;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE6A606A32F
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 02:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=qnssRjA8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=s4LW9GPv
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id D44C41D00114
	for <linux-kbuild@vger.kernel.org>; Sun, 13 Dec 2026 21:12:50 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 13 Dec 2026 21:12:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1797214367; x=1797300767; bh=xjWdwLi8pQEaXNTbLYCaN
	zJywOqSCElGKEqtwlO+KcY=; b=qnssRjA8e/AEcx4qMn5tL9tpKvpY5PkKvQCLJ
	TUY1/mJtLZsQwOFDnzmloGKpp9pidci51zkUtLrsMNjeEZyh5aYglhH9xQXLFKov
	lCN9l6pCIK6TuESQjxdEFKYSrhfXhUr7+u/rkEWqPEGRjgM4/y8R5qE7MqmklIh9
	czpUkmhlyFekciBCkapX8JxENOVppXJgzFHK/lb8PARyDmoAe6+QaYFh+QiD8/A7
	05JkH+kt7IgnIa5fJqWMAfldEScCkS3FkoQvAlEz4VyZ2WtpHkxfKeDAhnF2kEHg
	qgkNQ0Dkll0iyVrUDwwbwpYYM3bK++e4UClQ0liDxMFQZBVgQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797214367; x=1797300767; bh=xjWdwLi8pQEaXNTbLYCaNzJywOqSCElGKEq
	twlO+KcY=; b=s4LW9GPv9gbOkztSxL1s99bqAeFyTHzSXw1uFzhY8ykr1ZlU6XZ
	m3HEASDgoGd15oMci+jcD9TCZCTd84oe3rrsOYYzaubXEgk4NoPYEG3Z/i52WHCW
	3PbAmEU9IcYZ2gcnDqzNsnRSKpyYrugI5G/9tuB/CVqBBqXQlSAcrHuCn83CcouZ
	wGKKZD3UJKnUYXnQaVOLPYdajDZvDsJFIm1wMn/c87H1Ncu9CZGsyxG42r75pMT3
	UOZD1neyL8s5VSGkSDcvk4HrFEqCPVrhqY379Ic1nAONgnphVcZzHrf0pX3oBNZq
	PQdSTVDdXsu1ijfMvz/PJFJNQiYx/nT1Zvg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797214367; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LWtidWlsZEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:MKX9pZJSy1XshrFD5MNDIZEsPSgerf5N55+SflIJ3s3uPkQ
	GqbTc/1nY4tuG6hXQ9dk8CCrs3NzrssINBNydpdLLpGVUEe4xwT32lnvBBglouOv
	v8QgjyX2uDy6t6R1/gyhaOVwHW6mb4S2K4ZwqDtg9scQwfzgXMVaaJolkUzei8jL
	nWclk3OTFZnW+ejZR2lsK/UfGBJnEnO8tFmrS16viXOb9OgiA74rR9FcuL7eVYE+
	GLFzc2idvkvr/247sge4snmg+dNLNTaG7qfhF69XycT9zYnL9NOpzT8gR3rXD+jb
	YCO2V9NzJVONhS8T0PMimOurWrEC3XFhVB5ajPg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:roQhpL3ts9MtqrqwmNVuOpYPlUks2w0h+Mc0yjG1Gnc=:cvM9GOTcNBFBbBBOUxaPTmJnt0yEw+VE7DU2u2Ug1c4=;
X-ME-Sender: <xms:nlAfa5j_CiAeQg_BR6IntfwyRqg2Hm46wNI1oZ0HWuplao0C7uTFNQ>
    <xme:nlAfa6KSE09wsmTVgtv_VFSoTqZ3Vq5fmxUZblaAxo1Z-WeErkAhTEALmkm0vGFOH
    er_Rs1kzXqipatPJv3VKwtxHp5WiYsasyNYzbW3KKeai20cV2X43v4>
X-ME-Received: <xmr:nlAfa05HtRLkYa1oyHew75bwJBGixZdUj6sX6XYToxfk8qK8fcurHgrm3u1uc_FxVTLIxPBiDnIh-FW9Ml4>
X-ME-Proxy-Cause: dmFkZTE+U0ogyO4jpWer9N8cwYh2dgf4Tft7mfLTjULb2mgCLUDRtL5M+dTQXCCAGxLYOb
    1nsU32IRJ/0WgbB5FnOitDHw3HR+19DiFJAW92R/qAfbL0Xq6fq12hhAy6iYNHs/84WYeI
    zqMarXYmexTNBMLT/mDJRfCGoRiYeMC6rqZhMMGoo5Azw6Jtb9cQJKaiIHLQdIOrP4fKcr
    7qX0LEs1Y+tWAjD058ilN+SFXyJXHyNwPD/w+KUQ2S1Ne4SDaFSFC0nxAIlZ6zi8v7aUW2
    cQhdQGxN6Xm3YID2/ShYwsAztKrGPkKJqc1BsZnnGjV4e48+LtoSc6D4N+l7SStO/GvLMe
    K6ucYvE+/G8YFlklRImNL0OqUSxa4CgaX6gSC1Fh7LorRKdRea3mphq3uoqfI1+yFKz7KY
    adiZ+UB/0aAfy5Wmw251n2yZbTSo3vL+m2lbLtc3Cm4tkq1ly6Vsmq4fLjQsprFT3/k/bx
    +lkh7pFk4mlZnqfaeWWyuZgv67rEKc4R9mUVZUjOWVn+ql2d/aPFw0NZs3KWG23fw9Dbf9
    QaKzeafXdKXecB49Pzg5bjzwh11psjsE1fgX+BlnM/d0vczaamqL36ky6jDVJhD8rby5s7
    3MJWJAZ7vrLkm9ZzlUh6KedDAkiZEmKH1lDBATmdL7DoFjaxt6L4jDu7Uoaw
X-ME-Proxy: <xmx:nlAfa3kLhMgxjjPzh01gNr-w2eTTNgm7sCqyI0S7Xz7tLI0KGs7lgQ>
    <xmx:nlAfa25JEoGYmhG04HWyY0FIP9qQUrZdImFKqmhC30bI4mqPbv02YQ>
    <xmx:nlAfa48NmdFdfv1MOZmDm6VJkjw1hiJrtnQVuTJMYw3DK7m7OBpv2A>
    <xmx:nlAfa-icmUZJ_oTvI81JIFDQEP_QhxebINvGrOEDARczibhakMnjMQ>
    <xmx:n1Afa0uLF8X1qPkM5Poz8QNRaI8E9JumtaRKcOv9HHRfpzXyEPKA5ifM>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 21:12:41 -0500 (EST)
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
Subject: [PATCH v4] rust: core_builtins: Implement __aeabi_uldivmod() for arm
Date: Mon, 14 Dec 2026 11:12:23 +0900
Message-ID: <20261214021223.716905-1-tomo@flapping.org>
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

On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
example to format integers. The kernel does not provide it, so the
calls from core are redirected to __rust__aeabi_uldivmod(), a stub
that panics. As a result, printing a u64 value of 1000 or more, such
as pr_info!("{}", 1000u64), crashes the kernel:

  rust_kernel: panicked at rust/core_builtins.rs:92:1:
  __aeabi_uldivmod called: `u64` division/modulo should not be used
  ------------[ cut here ]------------
  kernel BUG at rust/helpers/bug.c:7!
  Internal error: Oops - BUG: 0 [#1] SMP ARM

Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
from core are redirected, so u64 division in kernel code still fails
to link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
and the remainder in {r2, r3}. A normal Rust function cannot return
values this way, so the function is a naked function written in
assembly.

Naked functions were stabilized in Rust 1.88, and the attribute changed
from #[naked] to #[unsafe(naked)] at that time. The minimum Rust
version is 1.85, so add CONFIG_RUSTC_HAS_UNSAFE_NAKED to select the
attribute.

Add two KUnit tests on ARM. One formats a u64 value. The other calls
__rust__aeabi_uldivmod() directly and checks the quotient, the
remainder and that r4 is restored. The assembly has no branches, so two
cases are enough. In the two cases, the high and the low halves of each
register pair are all non-zero at least once.

Any 32-bit architecture has the same problem. Besides ARM, the only
32-bit architecture that supports Rust is PPC32, where core calls
__udivdi3(). It is not fixed here.

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Acked-by: Arnd Bergmann <arnd@arndb.de>
Reviewed-by: Gary Guo <gary@garyguo.net>
Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
v4:
- Make __aeabi_uldivmod() unsafe (Gary)
- Pass the generated cfg to core_builtins in the rust-analyzer
  configuration (sashiko)
v3: https://lore.kernel.org/rust-for-linux/20261213020849.311013-1-tomo@flapping.org/
- Do not build test_aeabi_uldivmod() for rusttest. With an ARM config,
  it failed to compile on a non-ARM host (sashiko)
v2: https://lore.kernel.org/rust-for-linux/20261211120006.199386-1-tomo@flapping.org/
- Use a naked function instead of global_asm!, and use sym for
  div64_u64_rem() (Gary)
- Add a test that calls __rust__aeabi_uldivmod() directly (Miguel)
- Say in the commit message that any 32-bit architecture has the
  problem (Arnd)
v1: https://lore.kernel.org/rust-for-linux/20261210115726.68522-1-tomo@flapping.org/

 rust/core_builtins.rs             | 68 +++++++++++++++++++++++++--
 rust/kernel/fmt.rs                | 77 +++++++++++++++++++++++++++++++
 scripts/Kconfig.toolchain         |  3 ++
 scripts/generate_rust_analyzer.py |  1 +
 4 files changed, 146 insertions(+), 3 deletions(-)

diff --git a/rust/core_builtins.rs b/rust/core_builtins.rs
index 5eaabff87601..10118201f123 100644
--- a/rust/core_builtins.rs
+++ b/rust/core_builtins.rs
@@ -9,6 +9,10 @@
 //! runtime for simplicity to catch mistakes, instead of performing surgery
 //! on `core.o`.
 //!
+//! Some builtins need to be implemented instead of panicking. For instance,
+//! on ARM, `core` uses `u64` division to format integers, so
+//! `__aeabi_uldivmod` is implemented here.
+//!
 //! The stubs are here and not in `compiler_builtins`, because the compiler
 //! would otherwise decide to convert calls to [`panic!`] into
 //! `core::intrinsics::abort`, i.e. a trap that would print no message -- please
@@ -21,6 +25,9 @@
 //! not do this check for weak functions.
 
 #![no_std]
+//
+// Stable since Rust 1.88.0.
+#![feature(naked_functions)]
 
 macro_rules! define_panicking_intrinsics(
     ($reason: tt, { $($ident: ident, )* }) => {
@@ -88,10 +95,65 @@ extern "C" fn $ident() {
     __aeabi_dcmpun,
 });
 
+// `core` uses `u64` division, for example to format integers, and the kernel
+// does not provide `__aeabi_uldivmod`. Only calls from `core` are redirected
+// here (see `redirect-intrinsics` in `rust/Makefile`), so other code that uses
+// `u64` division still fails to link.
+//
+// `__aeabi_uldivmod` returns the quotient in r0:r1 and the remainder in r2:r3.
+// A normal `extern "C"` function cannot return a value this way, so it is a
+// naked function written in assembly. It calls `div64_u64_rem()`.
+//
+// The `extern "C"` signature does not describe the real arguments and return
+// values. It is there because a naked function cannot use the Rust ABI.
+//
+// TODO: Use `extern "custom"` once the minimum Rust version supports it.
+
+/// # Safety
+///
+/// Callers must use the calling convention of `__aeabi_uldivmod`: the dividend
+/// in r0:r1 and the divisor in r2:r3.
 #[cfg(target_arch = "arm")]
-define_panicking_intrinsics!("`u64` division/modulo should not be used", {
-    __aeabi_uldivmod,
-});
+#[cfg_attr(CONFIG_RUSTC_HAS_UNSAFE_NAKED, unsafe(naked))]
+#[cfg_attr(not(CONFIG_RUSTC_HAS_UNSAFE_NAKED), naked)]
+#[export_name = "__rust__aeabi_uldivmod"]
+// `naked_asm!` needs an `unsafe` block before Rust 1.88.
+#[allow(unused_unsafe)]
+unsafe extern "C" fn __aeabi_uldivmod() {
+    extern "C" {
+        fn div64_u64_rem(dividend: u64, divisor: u64, remainder: *mut u64) -> u64;
+    }
+
+    // SAFETY:
+    // - The assembly follows the calling convention of `__aeabi_uldivmod`:
+    //   the arguments are in r0-r3, and the quotient and the remainder are
+    //   returned in r0:r1 and r2:r3.
+    // - It only clobbers caller-saved registers. It saves and restores r4 and
+    //   lr, and keeps sp 8-byte aligned.
+    // - `div64_u64_rem()` gets a pointer to a valid stack slot for the
+    //   remainder.
+    unsafe {
+        core::arch::naked_asm!(
+            ".fnstart",
+            ".save {{r4, lr}}",
+            "push {{r4, lr}}",
+            ".pad #16",
+            // div64_u64_rem() takes the pointer to the remainder as the third
+            // argument. r0-r3 hold the two u64 arguments, so it is passed on the
+            // stack at [sp]. The remainder is stored at [sp, #8].
+            "sub sp, sp, #16",
+            "add r4, sp, #8",
+            "str r4, [sp]",
+            "bl {div64_u64_rem}",
+            "ldr r2, [sp, #8]",
+            "ldr r3, [sp, #12]",
+            "add sp, sp, #16",
+            "pop {{r4, pc}}",
+            ".fnend",
+            div64_u64_rem = sym div64_u64_rem,
+        )
+    }
+}
 
 #[cfg(target_arch = "powerpc")]
 define_panicking_intrinsics!("`u64` division/modulo should not be used", {
diff --git a/rust/kernel/fmt.rs b/rust/kernel/fmt.rs
index 29582b053ab1..2208228f281a 100644
--- a/rust/kernel/fmt.rs
+++ b/rust/kernel/fmt.rs
@@ -295,4 +295,81 @@ fn test_ptr_formatting() -> core::result::Result<(), crate::error::Error> {
 
         Ok(())
     }
+
+    // On 32-bit ARM, `core` formats `u64` with `__aeabi_uldivmod()`, which is
+    // implemented in `rust/core_builtins.rs`.
+    //
+    // TODO: Use `not(CONFIG_64BIT)` once PPC32 is fixed.
+    #[cfg(CONFIG_ARM)]
+    #[test]
+    fn test_u64_formatting() -> core::result::Result<(), crate::error::Error> {
+        let cstr = CString::try_from_fmt(fmt!("{}", u64::MAX))?;
+        assert_eq!(cstr.to_str()?, "18446744073709551615");
+
+        Ok(())
+    }
+
+    // Calls `__rust__aeabi_uldivmod()` directly to check that the assembly uses
+    // the right registers. The assembly has no branches. In the two cases, the
+    // high and the low halves of the dividend, the divisor, the quotient and
+    // the remainder are all non-zero at least once. The test also checks that
+    // r4, which the assembly uses, is restored.
+    //
+    // `rusttest` builds this crate for the host, so the test is skipped there.
+    #[cfg(all(CONFIG_ARM, not(testlib)))]
+    #[test]
+    fn test_aeabi_uldivmod() {
+        extern "C" {
+            // Not the real signature. It is only called from the assembly
+            // below.
+            fn __rust__aeabi_uldivmod();
+        }
+
+        const R4: u32 = 0x1357_9bdf;
+
+        // (dividend, divisor, quotient, remainder)
+        const CASES: [(u64, u64, u64, u64); 2] = [
+            // The divisor is less than 2^32, so the high half of the quotient
+            // is non-zero.
+            (
+                0xfedc_ba98_7654_3210,
+                0x0000_0000_1234_5678,
+                0x0000_000e_0000_0077,
+                0x0000_0000_0000_0048,
+            ),
+            // The divisor is 2^32 or more, so the high half of the remainder
+            // is non-zero.
+            (
+                0xfedc_ba98_7654_3210,
+                0x0000_00ab_cdef_0123,
+                0x0000_0000_017b_c2f9,
+                0x0000_0097_5b2e_9105,
+            ),
+        ];
+
+        for (dividend, divisor, quotient, remainder) in CASES {
+            let (q_lo, q_hi, r_lo, r_hi, r4): (u32, u32, u32, u32, u32);
+
+            // SAFETY: `__rust__aeabi_uldivmod()` takes the dividend in r0:r1
+            // and the divisor in r2:r3, and returns the quotient in r0:r1 and
+            // the remainder in r2:r3. `clobber_abi("C")` covers the other
+            // registers that the call can change.
+            unsafe {
+                core::arch::asm!(
+                    "bl {f}",
+                    f = sym __rust__aeabi_uldivmod,
+                    inout("r0") dividend as u32 => q_lo,
+                    inout("r1") (dividend >> 32) as u32 => q_hi,
+                    inout("r2") divisor as u32 => r_lo,
+                    inout("r3") (divisor >> 32) as u32 => r_hi,
+                    inout("r4") R4 => r4,
+                    clobber_abi("C"),
+                );
+            }
+
+            assert_eq!((u64::from(q_hi) << 32) | u64::from(q_lo), quotient);
+            assert_eq!((u64::from(r_hi) << 32) | u64::from(r_lo), remainder);
+            assert_eq!(r4, R4);
+        }
+    }
 }
diff --git a/scripts/Kconfig.toolchain b/scripts/Kconfig.toolchain
index c25767b34e06..311344609413 100644
--- a/scripts/Kconfig.toolchain
+++ b/scripts/Kconfig.toolchain
@@ -281,6 +281,9 @@ config RUSTC_HAS_SPAN_FILE
 config RUSTC_HAS_UNNECESSARY_TRANSMUTES
 	def_bool RUSTC_VERSION >= 108800
 
+config RUSTC_HAS_UNSAFE_NAKED
+	def_bool RUSTC_VERSION >= 108800
+
 config RUSTC_HAS_FILE_WITH_NUL
 	def_bool RUSTC_VERSION >= 108900
 
diff --git a/scripts/generate_rust_analyzer.py b/scripts/generate_rust_analyzer.py
index e37dc89c1ec0..251947c5db11 100755
--- a/scripts/generate_rust_analyzer.py
+++ b/scripts/generate_rust_analyzer.py
@@ -231,6 +231,7 @@ def generate_crates(
         "core_builtins",
         srctree / "rust" / "core_builtins.rs",
         [core, compiler_builtins],
+        cfg=generated_cfg,
     )
 
     proc_macro2 = append_crate(

base-commit: 21227ca9c49b3755414b4cfc8e492538d1dee0a4
-- 
2.43.0

