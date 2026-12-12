Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.73.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117630;
	b=luU0JnV95F1e44ENWGXhdB5VqTte5jvcIMcLSxJqxJjHtPsm2gV7Kow23kYnWzhp19Ob
	 /gmpEJZnVkCexltL2DsCa88wOa65IwsR4sxZkf2usArs8WBFiTP6pJ3cza/6IChhT8ZmC
	 y0BJLVDvEWfqRLvQZgqsMKlm4W9UsOmDpP1iLgt44YWHHrJtI3Qtk9AFGmveViEyr14t1
	 K+e4c+RCTzQKilDyKi3KeFMZNcgAHHxiRuREgwivEIup3IpLWQUH/fMq0dYOSgqE7rwdk
	 EanJYLD+sGdw5PfCTrVzNo6pCiv5fl3s/oG5lxRXK4eRLM0VNQD1wxii+mAPRA51k1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117630;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=WdiEd27BGSQdYl4sCxSnYD2ofVzugOhBVOt4sflJ6xw=;
	b=pJjZ93Ca1UzSsXLhYUXdBVa5tP2wLHDbRdBS7UGBWBboXVdmyPhOGs3ILqoBRVLPdEYV
	 CkQ0449VLlcBBD9bdA5VyWiIX2etCg5EnoG8yzrRuT+ZqAeaqBm8l3rE302fXwmAw038z
	 W3I+vNTpvw6uUej2Hx4w2eF+Sb/5r4oT31DIe4xcg0r+rJjXRMXqwszNw5As8uEpZL0lN
	 8NLVxwiR+2xtJjKla3HVGO4YrJFvs/KsGRByEx3vRqIS/HfJi/5TmkL8Hoq/7OZ9kcx+s
	 k+oYzpBsYoiqwONrMBZjuOMcMYcqpkScHT2BFCiebXdm7OQd1kgSRQb2F9IjVDW8K2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=FDa2SXgC;
	arc=none smtp.remote-ip=57.103.73.192
Received: from outbound.ms.icloud.com (ms-2001g-snip4-1.eps.apple.com [57.103.73.192])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E93606A31A
	for <linux-kbuild@vger.kernel.org>; Sat, 12 Dec 2026 23:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=FDa2SXgC
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-9 (Postfix) with ESMTPS id 863E818000BB;
	Sat, 12 Dec 2026 23:20:27 +0000 (UTC)
X-ICL-RepId: 01a26c8e-cc5c-74aa-b4e5-52715d8d686a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797117629; x=1828653629; bh=WdiEd27BGSQdYl4sCxSnYD2ofVzugOhBVOt4sflJ6xw=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=FDa2SXgCJbgsMnZMzTG4x75jZ/Adn7awcxqdyCml9l9V2FTYf33ioXUe8PHID/siUQ+O8TxY23UyhJfkojlfTr5fafVLOV4pXrrC1aNVNELRASEsBGgllbQQGX+830WMsyKDYVnXstJRTolx7wlymbwYCDfLI/o3hS7q2qPbvdCA8vhwL3vEdAAskJoTVTDs2/TAw6Lz1zu8t1rMwViMSzgIBzX2MMLUu8KDhEa3720GRcPB1CNBBcxy55GhHpE4LMq/StcvbYrlUgiBGIq+kyHQfav/tiR4Dd22mYc8MmJkXo+lUXT9mMvPXzjKGylGwwIx4MFhnZHYJggcnthlhQ==
Received: from ai-dev.bdlab.lan (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-9 (Postfix) with ESMTPSA id CC7E018000B2;
	Sat, 12 Dec 2026 23:20:23 +0000 (UTC)
From: Antonio Cotos <Antoniocfa@icloud.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-kbuild@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Antonio Cotos <acf981@protonmail.com>
Subject: [PATCH] kbuild: install-extmod-build: Package Rust artifacts for external modules
Date: Sun, 13 Dec 2026 00:19:41 +0100
Message-ID: <20261212231949.2158807-1-Antoniocfa@icloud.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Heu5K2z0DoTnfWhWa30cEFhw_KidDIrg
X-Proofpoint-GUID: Heu5K2z0DoTnfWhWa30cEFhw_KidDIrg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MyBTYWx0ZWRfXy3gylFCoN6Zk
 SNHHY5iCPDVp1TbsWcjbQjf+zxJRv7uFt3w6S3HIx2XGjEka0qYbr13Vc45UlJbwURMj5aDPoVz
 suX3tVGA8OqIH4hYc6ODNNoB5/+N1teio6it1uwLW3iyvjgR4CtzT1VvyQ3FbLvbnUd7ySwkzvg
 yd+q6Qtkz9vum/4lKYI2x8AWkoL4p2i3okwtF7LcnYnDHbY9So+0AudZsjrPYo6hFe5f1XH54Sg
 l+pfBVt3abYrM5rJUh2hvgjWI757QT49TzaEmZl0GaxtHaPl8sNxKUzABVIvo9XcjhdIdKAavG6
 vc9aSpWn0sIu040xmkEqrqSyB/XbBt7eyp7lbV57n+igqMuTrexKLOccAOJpg4=
X-Authority-Info-Out: v=2.4 cv=U/UHnuru c=1 sm=1 tr=0 ts=6b1dd6bc
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=7XKNFe_TyQsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=umCF9qffkTw3Y9rqVfUS:22 a=sfOm8-O8AAAA:8
 a=qz0HHPHZrJQrTVOwCMUA:9 a=QEXdDO2ut3YA:10 a=TvTJqdcANYtsRzA46cdi:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MyBTYWx0ZWRfX8uSppoL2RW6Q
 q3zft5Fbwb2YqUbGRciD7s9gRuOZMkNNDFSdJKf+WyeiornsXguckWcMYY1WprPzyhj2CBYrcEu
 R/+vTtlz02QNlxbUZmS5LHBPpRnaIZ4=
X-JNJ: AAAAAAABO4D8eSwS3N75Om3LViASy0dMOWQJ81o7KZLy2yZ1sTelr6DPUI7ptC6OqlNoAj
 cmCx2Horw92Sj3i5/zyRHpDLVF76TORdeNVZIQ1IsI02U+7ON7XoQsmGYzNedjHD3GzMb6
 MDeKIpRoVRv7FpAw0WtjdL6rOYoKu+tvaEH9NoWfRqDEROQ/bcVAgYuVUDW4dDHq/o0Ssb
 lXgSf+VS49F2mI9VRIIns8wvXphrgWRdtLTwhC1bH9YY0adbBpB5kxIoXB0fUclyxGWF/R
 0QCvGoCsEq3QJapBEQTmv0RVihO9WxCP21zvsQOkbmW5rwORsEYvWTMiN95vWWHPXFlz5M
 Y6vydQz3x0c/hXTZI6m/4BtoNBTcQ/1a4n3vrefj3+J20yfo15v3yC9Oe6O9rwNrqUiNxw
 AEbuX0QXU0Ra9G+hSLhCjlSoMBwvsDYBlP3vKVLx6qoYx/rsm6p9Ka5CszFcU/5Vt18ZVT
 IR/d7gfpsatuv2d/T373fIkMyxZNxjt8Sy91QPaXiitXdS1X61uaOnnDQTtTSb7TvXOhIx
 iv9IgQBZAQGV436RmEJprFGqIQJWkPMtMWof2U4sPyESCONdpun2PAnX/aBfYupy+Ybn1/
 Z2TN2UE3RjT2HmWTTQ7D2tMsgrH2asGV3d88GsOuy2OxEopHsK3jlun4Tnb3Azw4dfgrvo
 coWoFbW+nZE2s7GgMKwMGlYsL2GOoBQUtJsYSUTMYpLZH0Qpv9nERwZowrkc8TxAp2G2A8
 7rQ5c+SGnyi0dTYj2u/7MRfZtatieL0ho5FCtMxWhsiM5Zyyo18mQkicayYJefdPPWo593
 SMUeGUG04/gIF/MwamuJ4mXarLWfdOg2IHm8vUaMNSkkgv6sLq0qSjLdRB9U06yO1rUUo+
 IRS7q1U8VYBB4tQ4UzyTHm3LxKHXGflNJTFmxQPL/86Nid5IHJzflIfbP4F7yFFHt4oojn
 5OEss5Ya2Ww3ZHUuUzqmTh2u3LStxsm0FRwGwZRtmX718wqHfoIBkPGw8Muuwh5q2+FqXl
 Zw0YAfgYN8+sxLw0KsShjiO0rOdDCu/lDr2b5B0jhZ3BtHOzGTx9mapul+8baUaREr4jkk
 KgettQdLNeTWf1LzhzEIh3kUvFJnAYVC/LwpW/C7YvOMBJ9aGfPR6HFuvyYjgE8ZRBiLZY
 k8egSoafVBllt5p28JiMW57R7zq6txyIdV7iPVynVHuthenHsdtKbq/GX8YzbbZ0k+enUw
 oEzYxkTD0//nTe/n/g2QHUUnD2rfrie2oJ1FxLRyBeD9jsqe4MI939HbeY4z3dRvbiI3lH
 JEr6MVhYycH0Mg7R+PKRIEHkTNzamDoYCBIOzuogT0cRjXGX7PSTden9G0C/mgTAjbNsu5
 7SZsUSRXVCOWGceZC/ulhOtKAeAJVbTNslCF

From: Antonio Cotos <acf981@protonmail.com>

With CONFIG_RUST=y, building samples/rust/rust_minimal.rs as an external
module against the linux-headers package from bindeb-pkg fails with

  error[E0463]: can't find crate for `core`

while it builds against the kernel build tree. The package has no rust/
directory: install-extmod-build copies none of the Rust build artifacts.

External Rust modules need the crate metadata (rust/*.rmeta), the
proc-macro libraries (rust/*.so), the rust/kernel/generated_arch_*_asm.rs
files included by warn_on!() and static_branch_unlikely!() and, with
CONFIG_RUST_INLINE_HELPERS=y, rust/helpers/helpers_module.bc. Install
them when CONFIG_RUST=y. The proc-macro libraries are host binaries, so
skip the Rust files when cross compiling, which leaves the package as
before.

binrpm-pkg and pacman-pkg use the same script. The modules were built
against headers generated by bindeb-pkg and loaded into the matching
kernel in QEMU. For pacman-pkg, only the package contents and the
propagation of cross_compiling to the script were tested. A real cross
build and binrpm-pkg were not tested.

With x86_64_defconfig, kvm_guest.config and CONFIG_RUST=y, the
linux-headers .deb grows from 9.5 MiB to 45.0 MiB.

I used AI to help prepare, test and review the patch.
I reviewed the final diff myself.

Signed-off-by: Antonio Cotos <acf981@protonmail.com>
---
Tested on x86_64 with v7.4-rc6, LLVM=1 and rustc 1.99.1.

QEMU: rust_minimal, a module using warn_on!() and
static_branch_unlikely!(), and a C module load and unload without
warnings, also with CONFIG_RUST_INLINE_HELPERS=y (Clang 22, to match
rustc's LLVM).

With separate source and output trees (O=), all three external modules
also built against the installed headers in a clean environment with
neither tree accessible. They loaded and unloaded in QEMU.

helpers_module.bc: with CONFIG_RUST_INLINE_HELPERS=y, removing it from
the installed headers package makes llvm-link fail for the Rust module,
while the C module still builds.

Cross compiling: with cross_compiling=1 in the environment, the script
output is byte-identical to the unpatched one. For pacman-pkg,
overriding SUBARCH makes Kbuild set the variable, makepkg passes it
through to the script and the headers package has no rust/.

 scripts/package/install-extmod-build | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/scripts/package/install-extmod-build b/scripts/package/install-extmod-build
index f12e1ffe4..e634355b5 100755
--- a/scripts/package/install-extmod-build
+++ b/scripts/package/install-extmod-build
@@ -46,6 +46,17 @@ mkdir -p "${destdir}"
 	if is_enabled CONFIG_GCC_PLUGINS; then
 		find scripts/gcc-plugins -name '*.so'
 	fi
+
+	# Rust proc macros are binaries for the build host, so skip Rust when cross compiling.
+	if is_enabled CONFIG_RUST && [ -z "${cross_compiling:-}" ]; then
+		find rust -maxdepth 1 \( -name '*.rmeta' -o -name '*.so' \)
+		if [ -d rust/kernel ]; then
+			find rust/kernel -maxdepth 1 -name 'generated_arch_*_asm.rs'
+		fi
+		if is_enabled CONFIG_RUST_INLINE_HELPERS; then
+			echo rust/helpers/helpers_module.bc
+		fi
+	fi
 } | tar -c -f - -T - | tar -xf - -C "${destdir}"
 
 # When ${CC} and ${HOSTCC} differ, rebuild host programs using ${CC}.

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.47.3
