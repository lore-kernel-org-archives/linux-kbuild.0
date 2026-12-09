Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829353;
	b=rDbB8KcSEqm0E6gdwvwpWT3eo6pAqN7kSd04tZx505o323xDdiNZDVvp10bOgmvQ/+jb
	 JeI1Zc89tp49E7g9wD9JE1bzRtDuMC9Mp5huAYX6dolMm7JzJgqLu/N71i2YW0ZQuZzCI
	 BlBy1MnKwEc3aLzUGQjSyrGQbCFOMAoMwsmnXHyN/mfU9QmUXD9zUCUyB3yMPzCXsMCIQ
	 BaLdxmN2wyVVKeveerZ1CeKmM7hjdxHBLU6xtu1K1kP4JIIADNKcwiJrbKLE8lRfPPBaG
	 cOM77lzMOZu9d4zc4gkL4LfPyboZ1OWIVVT3rX2Ga+Ht6F1D//thTkvSe3/TgsNYZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829353;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=ajyuUPn4IBcpzYEzfo5aJxc/7es6GWTAbJOzNOCnrPE=;
	b=Nf9bkvRMbUq8agGf/4HTgj794A0IKUG8RvUcvlDgV6MnYcNlHQ90UFnU5G3H7ijzquU3
	 UUuCuMGI+74sZq92EQRxjh8HyQ/jl7jCOAQC4030P4RmCtWLb1wg/EMsCzY+yxEWDNmE4
	 WBcU6SqUk4BzlrXvMUPkikxMqzChpE6lJ/PNrOsUqxMjS333vuQLWNd9+ImV1LwawZh7Q
	 7myi2KAkqqWYHl108FIN4ZFou2h5oBxR9hMJIDcEdolsnN+Zqbu4KQVIMkXVGCTr2ruA3
	 B0Nj9X1H0X7UhAzA6bJr5bpsAV4nzqeaBQMXPA9/wyhF2Olg/r2YtbCWXfneSaxiJHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk1ApHMF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D2E606A32D;
	Wed,  9 Dec 2026 15:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk1ApHMF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E511F00A11;
	Wed,  9 Dec 2026 15:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829353;
	bh=ajyuUPn4IBcpzYEzfo5aJxc/7es6GWTAbJOzNOCnrPE=;
	h=Date:From:To:Cc:Subject;
	b=Bk1ApHMFWN6VUH8SiFok3UC7/bRtJxw/0N36VnAojMB7B9iFC8DSFTPtxw0Gxzd0J
	 OBdNdo0BepJP7SMFL6j3fDF/hZfRSOdZ3caUGA1yoQpzQGY00F0rc9V/Qmv5Y552ak
	 pugX12aRnuaRiq6Mb6AT7kmi+CFsNqGg/iIcV+Qa+udt54fRv7b1mPEeQjoUaEezVx
	 LjsbonXtLKYxwC+Qfk/d2ZUOHJOxmS/I6wi0QjRAL/97c9ALF1HmIpA/nBQycYp4xR
	 wOA6Wgr99XJNU2GJhpb41VSFvz+IMXRk+0s04TkqwufFczRLpUI1wgQ/AYBj2SFKVo
	 HW1SyZS/oAMmw==
Date: Wed, 9 Dec 2026 15:15:49 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg KH <greg@kroah.com>
Cc: KBuild Mailing List <linux-kbuild@vger.kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Subject: linux-next: manual merge of the tty tree with the kbuild tree
Message-ID: <axlwpcOWZ7Hc0CUL@sirena.org.uk>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="QRbdtOUoKcLR7SKY"
Content-Disposition: inline


--QRbdtOUoKcLR7SKY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the tty tree got a conflict in:

  scripts/mod/devicetable-offsets.c

between commit:

  3727d0f61858b ("devicetable-offsets: Include the needed device-id headers=
 instead of the catch-all")

=66rom the kbuild tree and commit:

  011c25a116568 ("devicetable-offsets: Include the needed device-id headers=
 instead of the catch-all")

=66rom the tty tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined arch/riscv/kvm/mmu.c
index a0df19e924d9e,c2a1519741665..0000000000000
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@@ -85,20 -85,22 +85,22 @@@ out
  	return ret;
  }
 =20
+ static void riscv_mmu_resched_rwlock_write(struct kvm *kvm)
+ {
+ 	cond_resched_rwlock_write(&kvm->mmu_lock);
+ }
+=20
  void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
  {
  	struct kvm_gstage gstage;
- 	bool flush;
 =20
  	kvm_riscv_gstage_init(&gstage, kvm);
+ 	gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
+ 	gstage.yield =3D riscv_mmu_resched_rwlock_write;
 =20
  	write_lock(&kvm->mmu_lock);
- 	flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
+ 	kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
  	write_unlock(&kvm->mmu_lock);
-=20
- 	if (flush)
- 		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
- 					    size >> PAGE_SHIFT);
  }
 =20
  static bool need_topup_split_caches_or_resched(struct kvm *kvm, int count)
@@@ -205,15 -207,13 +207,13 @@@ void kvm_arch_flush_shadow_memslot(stru
  	gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
  	phys_addr_t size =3D slot->npages << PAGE_SHIFT;
  	struct kvm_gstage gstage;
- 	bool flush;
 =20
  	kvm_riscv_gstage_init(&gstage, kvm);
+ 	gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
+ 	gstage.yield =3D riscv_mmu_resched_rwlock_write;
 =20
  	write_lock(&kvm->mmu_lock);
- 	flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
- 	if (flush)
- 		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
- 					    size >> PAGE_SHIFT);
+ 	kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
  	write_unlock(&kvm->mmu_lock);
  }
 =20
@@@ -332,7 -332,6 +332,6 @@@ out
  bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
  {
  	struct kvm_gstage gstage;
- 	bool flush;
 =20
  	if (!kvm->arch.pgd)
  		return false;
@@@ -340,53 -339,38 +339,38 @@@
  	lockdep_assert_held_write(&kvm->mmu_lock);
 =20
  	kvm_riscv_gstage_init(&gstage, kvm);
- 	flush =3D kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHI=
FT,
- 					     (range->end - range->start) << PAGE_SHIFT,
- 					     range->may_block);
- 	if (flush)
- 		kvm_flush_remote_tlbs_range(kvm, range->start,
- 					    range->end - range->start);
+ 	gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
+ 	gstage.yield =3D riscv_mmu_resched_rwlock_write;
+ 	kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
+ 				     (range->end - range->start) << PAGE_SHIFT,
+ 				     range->may_block);
  	return false;
  }
 =20
+ static bool kvm_riscv_age_gfn(struct kvm *kvm, struct kvm_gfn_range *rang=
e,
+ 			      bool test_only)
+ {
+ 	struct kvm_gstage gstage;
+=20
+ 	guard(rcu)();
+ 	lockdep_assert_not_held(&kvm->mmu_lock);
+=20
+ 	kvm_riscv_gstage_init(&gstage, kvm);
+ 	if (!gstage.pgd)
+ 		return false;
+=20
+ 	return kvm_riscv_gstage_age_range(&gstage, range->start << PAGE_SHIFT,
+ 					  range->end << PAGE_SHIFT, test_only);
+ }
+=20
  bool kvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
  {
- 	pte_t *ptep;
- 	u32 ptep_level =3D 0;
- 	u64 size =3D (range->end - range->start) << PAGE_SHIFT;
- 	struct kvm_gstage gstage;
-=20
- 	if (!kvm->arch.pgd)
- 		return false;
-=20
- 	WARN_ON(size !=3D PAGE_SIZE && size !=3D PMD_SIZE && size !=3D PUD_SIZE);
-=20
- 	kvm_riscv_gstage_init(&gstage, kvm);
- 	if (!kvm_riscv_gstage_get_leaf(&gstage, range->start << PAGE_SHIFT,
- 				       &ptep, &ptep_level))
- 		return false;
-=20
- 	return ptep_test_and_clear_young(NULL, 0, ptep);
+ 	return kvm_riscv_age_gfn(kvm, range, false);
  }
 =20
  bool kvm_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
  {
- 	pte_t *ptep;
- 	u32 ptep_level =3D 0;
- 	u64 size =3D (range->end - range->start) << PAGE_SHIFT;
- 	struct kvm_gstage gstage;
-=20
- 	if (!kvm->arch.pgd)
- 		return false;
-=20
- 	WARN_ON(size !=3D PAGE_SIZE && size !=3D PMD_SIZE && size !=3D PUD_SIZE);
-=20
- 	kvm_riscv_gstage_init(&gstage, kvm);
- 	if (!kvm_riscv_gstage_get_leaf(&gstage, range->start << PAGE_SHIFT,
- 				       &ptep, &ptep_level))
- 		return false;
-=20
- 	return pte_young(ptep_get(ptep));
+ 	return kvm_riscv_age_gfn(kvm, range, true);
  }
 =20
  static bool fault_supports_gstage_huge_mapping(struct kvm_memory_slot *me=
mslot,
@@@ -450,10 -434,10 +434,10 @@@ static int get_hva_mapping_size(struct=20
  {
  	int size =3D PAGE_SIZE;
  	unsigned long flags;
 -	pgd_t pgd;
 -	p4d_t p4d;
 -	pud_t pud;
 -	pmd_t pmd;
 +	pgd_t *pgdp, pgd;
 +	p4d_t *p4dp, p4d;
 +	pud_t *pudp, pud;
 +	pmd_t *pmdp, pmd;
 =20
  	/*
  	 * Disable IRQs to prevent concurrent tear down of host page tables,
@@@ -469,18 -453,15 +453,18 @@@
  	 * value) and then p*d_offset() walks into the target huge page instead
  	 * of the old page table (sees the new value).
  	 */
 -	pgd =3D pgdp_get(pgd_offset(kvm->mm, hva));
 +	pgdp =3D pgd_offset(kvm->mm, hva);
 +	pgd =3D pgdp_get(pgdp);
  	if (pgd_none(pgd))
  		goto out;
 =20
 -	p4d =3D p4dp_get(p4d_offset(&pgd, hva));
 +	p4dp =3D p4d_offset_lockless(pgdp, pgd, hva);
 +	p4d =3D p4dp_get(p4dp);
  	if (p4d_none(p4d) || !p4d_present(p4d))
  		goto out;
 =20
 -	pud =3D pudp_get(pud_offset(&p4d, hva));
 +	pudp =3D pud_offset_lockless(p4dp, p4d, hva);
 +	pud =3D pudp_get(pudp);
  	if (pud_none(pud) || !pud_present(pud))
  		goto out;
 =20
@@@ -489,8 -470,7 +473,8 @@@
  		goto out;
  	}
 =20
 -	pmd =3D pmdp_get(pmd_offset(&pud, hva));
 +	pmdp =3D pmd_offset_lockless(pudp, pud, hva);
 +	pmd =3D pmdp_get(pmdp);
  	if (pmd_none(pmd) || !pmd_present(pmd))
  		goto out;
 =20
@@@ -590,6 -570,12 +574,12 @@@ static bool kvm_riscv_mmu_dirty_log_wri
  			break;
  		}
 =20
+ 		/* Let the slow path handle host-side write protection and CoW. */
+ 		if (!(pte_val(old_pte) & KVM_GSTAGE_PTE_HOST_WRITABLE)) {
+ 			ret =3D false;
+ 			break;
+ 		}
+=20
  		if (!dirty_marked) {
  			mark_page_dirty_in_slot(kvm, memslot, gfn);
  			dirty_marked =3D true;
@@@ -634,6 -620,7 +624,7 @@@ int kvm_riscv_mmu_map(struct kvm_vcpu *
  	bool is_hugetlb;
  	bool unused =3D false;
  	bool writable;
+ 	bool host_writable;
  	unsigned int vma_pageshift;
  	gfn_t gfn =3D gpa >> PAGE_SHIFT;
  	struct vm_area_struct *vma;
@@@ -718,6 -705,8 +709,8 @@@
  	if (is_error_noslot_pfn(hfn))
  		return -EFAULT;
 =20
+ 	host_writable =3D writable;
+=20
  	/*
  	 * If logging is active then we allow writable pages only
  	 * for write faults.
@@@ -743,10 -732,12 +736,12 @@@
  	if (writable) {
  		mark_page_dirty_in_slot(kvm, memslot, gfn);
  		ret =3D kvm_riscv_gstage_map_page(&gstage, pcache, gpa, hfn << PAGE_SHI=
FT,
- 						vma_pagesize, false, true, out_map);
+ 						vma_pagesize, false, true, host_writable,
+ 						out_map);
  	} else {
  		ret =3D kvm_riscv_gstage_map_page(&gstage, pcache, gpa, hfn << PAGE_SHI=
FT,
- 						vma_pagesize, true, true, out_map);
+ 						vma_pagesize, true, true, host_writable,
+ 						out_map);
  	}
 =20
  	if (ret)
@@@ -754,7 -745,7 +749,7 @@@
 =20
  out_unlock:
  	kvm_release_faultin_page(kvm, page,
- 				 unused || (ret && ret !=3D -EEXIST), writable);
+ 				 unused || (ret && ret !=3D -EEXIST), host_writable);
  	write_unlock(&kvm->mmu_lock);
  	return ret;
  }
@@@ -809,17 -800,18 +804,18 @@@ long kvm_arch_vcpu_pre_fault_memory(str
  int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
  {
  	struct page *pgd_page;
+ 	int order =3D get_order(kvm_riscv_gstage_pgd_size);
 =20
  	if (kvm->arch.pgd !=3D NULL) {
  		kvm_err("kvm_arch already initialized?\n");
  		return -EINVAL;
  	}
 =20
- 	pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
- 			       get_order(kvm_riscv_gstage_pgd_size));
+ 	pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO, order);
  	if (!pgd_page)
  		return -ENOMEM;
  	kvm->arch.pgd =3D page_to_virt(pgd_page);
+ 	kvm_account_pgtable_pages(kvm->arch.pgd, 1 << order);
  	kvm->arch.pgd_phys =3D page_to_phys(pgd_page);
  	kvm->arch.pgd_levels =3D kvm_riscv_gstage_max_pgd_levels;
  	kvm->arch.pgd_split_page_cache.gfp_zero =3D __GFP_ZERO;
@@@ -827,28 -819,38 +823,38 @@@
  	return 0;
  }
 =20
+ static void kvm_riscv_mmu_free_pgd_rcu(struct rcu_head *head)
+ {
+ 	struct page *page =3D container_of(head, struct page, rcu_head);
+ 	int order =3D get_order(kvm_riscv_gstage_pgd_size);
+=20
+ 	kvm_account_pgtable_pages(page_to_virt(page), -(1 << order));
+ 	__free_pages(page, order);
+ }
+=20
  void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
  {
  	struct kvm_gstage gstage;
  	void *pgd =3D NULL;
- 	bool flush =3D false;
 =20
  	write_lock(&kvm->mmu_lock);
  	if (kvm->arch.pgd) {
  		kvm_riscv_gstage_init(&gstage, kvm);
- 		flush =3D kvm_riscv_gstage_unmap_all(&gstage);
+ 		gstage.flush_tlbs =3D kvm_flush_remote_tlbs;
+ 		gstage.yield =3D riscv_mmu_resched_rwlock_write;
  		pgd =3D READ_ONCE(kvm->arch.pgd);
- 		kvm->arch.pgd =3D NULL;
+ 		/*
+ 		 * Keep pgd_levels unchanged for lockless walkers that already
+ 		 * observed the old root.
+ 		 */
+ 		WRITE_ONCE(kvm->arch.pgd, NULL);
  		kvm->arch.pgd_phys =3D 0;
- 		kvm->arch.pgd_levels =3D 0;
+ 		kvm_riscv_gstage_unmap_all(&gstage, true);
  	}
  	write_unlock(&kvm->mmu_lock);
 =20
- 	if (flush)
- 		kvm_flush_remote_tlbs(kvm);
-=20
  	if (pgd)
- 		free_pages((unsigned long)pgd, get_order(kvm_riscv_gstage_pgd_size));
+ 		call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free_pgd_rcu);
  }
 =20
  void kvm_riscv_mmu_update_hgatp(struct kvm_vcpu *vcpu)

--QRbdtOUoKcLR7SKY
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZcKQACgkQJNaLcl1U
h9DB0Qf/eVROuMPwHZB+AJ3Mq2FZq9PvhP/jW7MZdxvTD6uI+nn+AS20rWm+Uxi+
8NEN1F5+YnlLdNo7ncu5nqF99owm1HYRzXsaeD5yEUSydvGH0K79NP2EHHE+ka1i
Hpg+RnVSk63z2q5OwrOFEDltyOAiyciugRN3JC6DGejcrXdb2gXPsdC6J+nmxouk
aECoG5SrUFgSWeH/vEr7WzI1Lu9iTrXLEv0Pewk+zER31EddnZg+fTiOTkElv1zA
ve5CC+RWTK1TqKG0zdEZz04Oscxa0bosV85xmjM1Mdy8kpXgIht9vbpTZ/cN0Jx5
E60+Ejc0Kn8yYkP2Tw62Ay4Huw+NXw==
=8Oyo
-----END PGP SIGNATURE-----

--QRbdtOUoKcLR7SKY--
