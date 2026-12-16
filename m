Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415593;
	b=V83/PHRa3ak/kN/bnXJaT+sOPFmyST1QSU1lxgHlSnZJbkk3OfKcPoQPnZEnKwx4uvDe
	 waYpWnGkMKQcnPUIet/BXp2Nzdf9QICjIsFSD1dBJgt2FtGivvfW741P8KdbpDlWUJsO/
	 fGCKEZjoFlc7T1AFRQcGhK+dpbmxmxIWRO+dArqYRi1HMOKKj9vVwd/GwPE3ET//pIcgi
	 Y4GzEEI/iVI0SFlH+oioFL3mgct0Hhk00AHRz4rJ7i0v5uk2AXGtJ79rKK1L3qmYWVrPk
	 nSC5xMBT49X51Sjpe8wrZdnLisvEnjl5HsMB8DbnEA24bIVJfYqDjRnmt56zoRna5CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415593;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=alFN/fBs1pROL9cZdXR/jZttNwFLL8xmuIXc6Xnw448=;
	b=nfGwZ+N203c4YyN9dhtZUJOIi6A8esyUTiQe7jrR0xu0ssPrTaoMs6FUvs/YqB+B1v6i
	 Uvwrb16HMuwyevVJxCqLRtn40kOvX6BhH/lEio+WAHroS3RVu+u4mPpRuvhwLogftoiUf
	 j07l+B4UbLRSmDCwQcm4Un4zHtVnWwJW5eIlKaTiC2TsrKZYRdQU2KsnCdBAYWrLdCUzf
	 mnKSf/+FyjfGis/WVOupZz7N1sVqxaAA7z8qnNMeD4gBmEXcv0WXycu7UrUWCGeiXzUZV
	 BkamQr9o8lStTJzVS4GkEd+PO0Uu/lKfQ4QUjJcsEAMl8VCHwWceWd4MxVBjNvYuH8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08BE606A332;
	Wed, 16 Dec 2026 10:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08BE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 58a55e7ef93811f19a56ed5b684f684d-20261216
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:93e12074-bd2f-4b49-ac8c-6ba499ba5229,IP:0,U
	RL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:40641c82e7be835e09ce9dc82a2f269d,BulkI
	D:nil,BulkQuantity:0,SF:102|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP:nil
	,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:
	1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 58a55e7ef93811f19a56ed5b684f684d-20261216
X-User: fangqiurong@kylinos.cn
Received: from fqr-pc [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <fangqiurong@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1398901134; Wed, 16 Dec 2026 18:06:22 +0800
From: Qiurong Fang <fangqiurong@kylinos.cn>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Vincent Mailhol <mailhol@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org,
	Luis Augenstein <luis.augenstein@tngtech.com>,
	Maximilian Huber <maximilian.huber@tngtech.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] sched: Replace nr_pinned offset hack with a dedicated per-CPU counter
Date: Wed, 16 Dec 2026 18:06:18 +0800
Message-ID: <20261216100618.853347-1-fangqiurong@kylinos.cn>
X-Mailer: git-send-email 2.56.1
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

From: fangqiurong <fangqiurong@kylinos.cn>

migrate_disable()/migrate_enable() are inline in include/linux/sched.h
but update rq->nr_pinned through a generated offset constant because
struct rq is incomplete there. Replace it with a per-CPU variable
rq_nr_pinned. The runqueue address is no longer computed;
CONFIG_DEBUG_PREEMPT adds a __this_cpu_preempt_check() call, and runtime
behaviour is unchanged.

This removes rq-offsets.c, its Kbuild rule, the generated include and the
remaining references in the kbuild docs and SBOM script; the missing-syscalls
rule now depends on $(offsets-file) instead of $(rq-offsets-file).

Signed-off-by: fangqiurong <fangqiurong@kylinos.cn>
---
Changes in v2:
- Correct the commit message's codegen claim: the runqueue address is no
  longer computed, and __this_cpu_* adds a __this_cpu_preempt_check()
  call under CONFIG_DEBUG_PREEMPT. (Vincent Mailhol)
- Update the exported-wrapper comment to refer to rq_nr_pinned.
  (Vincent Mailhol)
- Drop the remaining rq-offsets references from
  Documentation/kbuild/makefiles.rst and
  scripts/sbom/sbom/cmd_graph/hardcoded_dependencies.py. (Vincent Mailhol)
- Simplify the read in rq_has_pinned_tasks() to READ_ONCE(per_cpu(...)).
---
 Documentation/kbuild/makefiles.rst            |  3 +-
 Kbuild                                        | 13 +-------
 include/linux/sched.h                         | 32 +++----------------
 kernel/sched/core.c                           |  3 +-
 kernel/sched/rq-offsets.c                     | 12 -------
 kernel/sched/sched.h                          |  1 -
 .../sbom/cmd_graph/hardcoded_dependencies.py  |  2 --
 7 files changed, 8 insertions(+), 58 deletions(-)
 delete mode 100644 kernel/sched/rq-offsets.c

diff --git a/Documentation/kbuild/makefiles.rst b/Documentation/kbuild/makefiles.rst
index 535d30eef59a3..d1a8692932518 100644
--- a/Documentation/kbuild/makefiles.rst
+++ b/Documentation/kbuild/makefiles.rst
@@ -1316,8 +1316,7 @@ The rules are defined in the top-level ``Kbuild`` and
 subdirectories.
 
 The same mechanism generates ``include/generated/bounds.h`` from
-``kernel/bounds.c`` and ``include/generated/rq-offsets.h`` from
-``kernel/sched/rq-offsets.c``.
+``kernel/bounds.c``.
 
 List directories to visit when descending
 -----------------------------------------
diff --git a/Kbuild b/Kbuild
index a6a0192dea08a..984765c9425ff 100644
--- a/Kbuild
+++ b/Kbuild
@@ -34,17 +34,6 @@ arch/$(SRCARCH)/kernel/asm-offsets.s: $(timeconst-file) $(bounds-file)
 $(offsets-file): arch/$(SRCARCH)/kernel/asm-offsets.s FORCE
 	$(call filechk,offsets,__ASM_OFFSETS_H__)
 
-# Generate rq-offsets.h
-
-rq-offsets-file := include/generated/rq-offsets.h
-
-targets += kernel/sched/rq-offsets.s
-
-kernel/sched/rq-offsets.s: $(offsets-file)
-
-$(rq-offsets-file): kernel/sched/rq-offsets.s FORCE
-	$(call filechk,offsets,__RQ_OFFSETS_H__)
-
 # Check for missing system calls
 
 missing-syscalls-file := .tmp_missing-syscalls$(missing_syscalls_instance)
@@ -54,7 +43,7 @@ targets += $(missing-syscalls-file)
 quiet_cmd_syscalls = CALL    $< $(addprefix for ,$(missing_syscalls_instance))
       cmd_syscalls = DEPFILE=$(depfile) $(CONFIG_SHELL) $< $(CC) $(c_flags) $(missing_syscalls_flags); touch $@
 
-$(missing-syscalls-file): scripts/checksyscalls.sh $(rq-offsets-file) FORCE
+$(missing-syscalls-file): scripts/checksyscalls.sh $(offsets-file) FORCE
 	$(call if_changed_dep,syscalls)
 
 PHONY += missing-syscalls
diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d78555..ba4b986eb13c2 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -51,9 +51,6 @@
 #include <linux/unwind_deferred_types.h>
 #include <asm/kmap_size.h>
 #include <linux/time64.h>
-#ifndef COMPILE_OFFSETS
-#include <generated/rq-offsets.h>
-#endif
 
 /* task_struct member predeclarations (sorted alphabetically): */
 struct audit_context;
@@ -2419,27 +2416,10 @@ static inline void sched_cache_exit_mm(struct task_struct *p) { }
 #endif
 
 #ifndef MODULE
-#ifndef COMPILE_OFFSETS
 
 extern void ___migrate_enable(void);
 
-struct rq;
-DECLARE_PER_CPU_SHARED_ALIGNED(struct rq, runqueues);
-
-/*
- * The "struct rq" is not available here, so we can't access the
- * "runqueues" with this_cpu_ptr(), as the compilation will fail in
- * this_cpu_ptr() -> raw_cpu_ptr() -> __verify_pcpu_ptr():
- *   typeof((ptr) + 0)
- *
- * So use arch_raw_cpu_ptr()/PERCPU_PTR() directly here.
- */
-#ifdef CONFIG_SMP
-#define this_rq_raw() arch_raw_cpu_ptr(&runqueues)
-#else
-#define this_rq_raw() PERCPU_PTR(&runqueues)
-#endif
-#define this_rq_pinned() (*(unsigned int *)((void *)this_rq_raw() + RQ_nr_pinned))
+DECLARE_PER_CPU(unsigned int, rq_nr_pinned);
 
 static inline void __migrate_enable(void)
 {
@@ -2473,7 +2453,7 @@ static inline void __migrate_enable(void)
 	 */
 	barrier();
 	p->migration_disabled = 0;
-	this_rq_pinned()--;
+	__this_cpu_dec(rq_nr_pinned);
 }
 
 static inline void __migrate_disable(void)
@@ -2492,16 +2472,12 @@ static inline void __migrate_disable(void)
 	}
 
 	guard(preempt)();
-	this_rq_pinned()++;
+	__this_cpu_inc(rq_nr_pinned);
 	p->migration_disabled = 1;
 }
-#else /* !COMPILE_OFFSETS */
-static inline void __migrate_disable(void) { }
-static inline void __migrate_enable(void) { }
-#endif /* !COMPILE_OFFSETS */
 
 /*
- * So that it is possible to not export the runqueues variable, define and
+ * So that it is possible to not export the rq_nr_pinned variable, define and
  * export migrate_enable/migrate_disable in kernel/sched/core.c too, and use
  * them for the modules. The macro "INSTANTIATE_EXPORTED_MIGRATE_DISABLE" will
  * be defined in kernel/sched/core.c.
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ec75450c49a86..a64496c9ca23d 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -129,6 +129,7 @@ EXPORT_TRACEPOINT_SYMBOL_GPL(sched_dl_server_stop_tp);
 
 DEFINE_PER_CPU_SHARED_ALIGNED(struct rq, runqueues);
 DEFINE_PER_CPU(struct rnd_state, sched_rnd_state);
+DEFINE_PER_CPU(unsigned int, rq_nr_pinned);
 
 #ifdef CONFIG_SCHED_PROXY_EXEC
 DEFINE_STATIC_KEY_TRUE(__sched_proxy_exec);
@@ -2511,7 +2512,7 @@ EXPORT_SYMBOL_GPL(migrate_enable);
 
 static inline bool rq_has_pinned_tasks(struct rq *rq)
 {
-	return rq->nr_pinned;
+	return READ_ONCE(per_cpu(rq_nr_pinned, cpu_of(rq)));
 }
 
 static inline bool task_can_migrate_to_preferred(struct task_struct *p, int cpu)
diff --git a/kernel/sched/rq-offsets.c b/kernel/sched/rq-offsets.c
deleted file mode 100644
index a23747bbe25b4..0000000000000
--- a/kernel/sched/rq-offsets.c
+++ /dev/null
@@ -1,12 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#define COMPILE_OFFSETS
-#include <linux/kbuild.h>
-#include <linux/types.h>
-#include "sched.h"
-
-int main(void)
-{
-	DEFINE(RQ_nr_pinned, offsetof(struct rq, nr_pinned));
-
-	return 0;
-}
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index a4e6696e3a516..0b8332614f656 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -1391,7 +1391,6 @@ struct rq {
 	struct cpuidle_state	*idle_state;
 #endif
 
-	unsigned int		nr_pinned;
 	unsigned int		push_busy;
 	struct cpu_stop_work	push_work;
 
diff --git a/scripts/sbom/sbom/cmd_graph/hardcoded_dependencies.py b/scripts/sbom/sbom/cmd_graph/hardcoded_dependencies.py
index 2eb04d30f4e67..4d9f6a9ba3e32 100644
--- a/scripts/sbom/sbom/cmd_graph/hardcoded_dependencies.py
+++ b/scripts/sbom/sbom/cmd_graph/hardcoded_dependencies.py
@@ -9,8 +9,6 @@ from sbom.environment import Environment
 
 HARDCODED_DEPENDENCIES: dict[str, list[str]] = {
     # defined in linux/Kbuild
-    "include/generated/rq-offsets.h": ["kernel/sched/rq-offsets.s"],
-    "kernel/sched/rq-offsets.s": ["include/generated/asm-offsets.h"],
     "include/generated/bounds.h": ["kernel/bounds.s"],
     "include/generated/asm-offsets.h": ["arch/{arch}/kernel/asm-offsets.s"],
 }
-- 
2.43.0

