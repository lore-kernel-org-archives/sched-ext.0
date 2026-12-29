Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560229;
	b=SzvNsmqM5gFQDwpXEXtJtw8Ljf2acUqQWqeb2G/8Wsj2gXLUFtUZkx5gb8ioWLn/Oiys
	 VtJEITj/zm0dcTx/Os9EBjKwJfjtmTFjVHBp6u9F1/071Ij0/Wklflksw0457vKJBfXdM
	 VEc1GmShcc1m0yH5fcGmVNNXDXCJ+T8Wl/37VTiAh6wcnFAhv9G5aUavuVDazoJadXzve
	 epIJNHSta5qXuqU1M2qv0r1DoWKLPTfj9lPFEreIWg/9rairOwSGffEbGVXNQLTyeykuc
	 KM6iW1CtsTEU+jucZ/c0cGgoIt0NVvFAS7HT5+GHl9XlaiW9VkyXtyW7o70mmYa1R2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VSE6c8/3WWBkCJQdl9MR5uZsqWyYO0B2xTE95K0GS1s=;
	b=pA3/ER/6X/iG1Zuj/9/jY639ZeY5emxQCWv84q39zasF9+snrZ2xLvxJsMcvhug6LkK7
	 Rf47uE2QnPtUlgu3V+686PgEPcp5b+HH/VyAwXMpAcBHMVLIsOCaYJQDBluSZzRxG4y3M
	 8s0UABFCj408hGtNpIVW3ypEaTDeV3KBwdJftz06ARF21Odb0ORZ3doZqP4BDnVoNLd4m
	 n8EQgGIiq5d7axeN3fe2Dc+tH2AWoZWh97qWonWpf8zm82WN5YJVraXugRH79Fc/fOUfe
	 UK3R+1yLrABvDGiQzGl80ueXN90WQHY1lipnIrMNKkeVwexC9x8WgjKeXWBZPHkcrpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWm2qNZs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09DC606A31F;
	Tue, 29 Dec 2026 16:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWm2qNZs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73E21F000DA;
	Tue, 29 Dec 2026 16:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798560229;
	bh=VSE6c8/3WWBkCJQdl9MR5uZsqWyYO0B2xTE95K0GS1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WWm2qNZsvqlkHEZeIDbNai32RG082ejPd5YtfJX04TT4nmndHIMZV87O2sicVTV8i
	 GlKCflytkhgBgcNaH7nhm4S6gQDBain4ixbuLKxZ3+xnn2QyMK8z7Iq310rTazzsqR
	 2PAShCRNLI2myCcIXALo7ZI4S+6g8UPuGsNT4YRfUH704udAOKQFzh1k7mypM9Hq/J
	 78igpNchuLoZ+1uDQDkawPP+XScjAEamndKTk2NOVqQuufUew5M+tr3hnmIfp4vh16
	 IQoobAyX5/XRy2IHFSu/2cknALFY7KTivtWmIg3Pk7OR+lyMqGxANdLEtJB0gh3W3H
	 ZI1ahxA65nsqw==
Message-ID: <sashiko-outbox-291756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from
 kmalloc_nolock()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohamed Bekheira" <moha.bekh.pro@gmail.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Alexei Starovoitov" <ast@kernel.org>, "Tejun
 Heo" <tj@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, sched-ext@lists.linux.dev, mkoutny@suse.com
In-Reply-To: <20261229154955.141199-2-moha.bekh.pro@gmail.com>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
 <20261229154955.141199-2-moha.bekh.pro@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:03:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: memcg: skipping obj_stock eviction demotes kmalloc_nolock()
  to slow path
- [Medium] mm: memcg: obj_cgroup_uncharge_pages() bypasses memcg_stock
  unconditionally
- [Low] mm: memcg: obj_cgroup_uncharge_pages() duplicates
  memcg_uncharge_kmem()
--

commit c1e9b140bf6bd5b96bc93328d861eb1d7c3e5b54
Author: Mohamed Bekheira <moha.bekh.pro@gmail.com>

mm: memcg: do not drop stock references from kmalloc_nolock()

This commit adds an allow_spinning parameter to obj_cgroup_uncharge_pages(),
__refill_obj_stock(), and the slab free hooks so kmalloc_nolock() and
kfree_nolock() avoid dropping stock css references from contexts holding raw
spinlocks.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index d2f747b0c5614..8497675b9f02c 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -3267,12 +3267,34 @@ static inline void account_kmem_nmi_safe(struct m=
em_cgroup *memcg, int val)
>   * obj_cgroup_uncharge_pages: uncharge a number of kernel pages from a o=
bjcg
>   * @objcg: object cgroup to uncharge
>   * @nr_pages: number of pages to uncharge
> + * @allow_spinning: false when called from kmalloc_nolock() or kfree_nol=
ock()
>   */
>  static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
> -				      unsigned int nr_pages)
> +				      unsigned int nr_pages,
> +				      bool allow_spinning)
>  {
>  	struct mem_cgroup *memcg;
> =20
> +	if (!allow_spinning) {
> +		/*
> +		 * The caller may hold a raw spinlock such as a runqueue lock
> +		 * (e.g. a BPF program in a scheduler callback). Refilling the
> +		 * memcg stock can evict another cached memcg and drop what may
> +		 * be the last reference of an offline memcg, and css_release()
> +		 * then queues a work item, which may wake up a worker. Neither
> +		 * the css reference nor the stock are needed here: uncharge the
> +		 * page counters directly, under RCU.
> +		 */
> +		rcu_read_lock();
> +		memcg =3D obj_cgroup_memcg(objcg);
> +		account_kmem_nmi_safe(memcg, -nr_pages);
> +		memcg1_account_kmem(memcg, -nr_pages);
> +		if (!mem_cgroup_is_root(memcg))
> +			memcg_uncharge(memcg, nr_pages);
> +		rcu_read_unlock();
> +		return;
> +	}
> +
>  	memcg =3D get_mem_cgroup_from_objcg(objcg);

[Severity: Medium]
Does bypassing refill_stock() unconditionally here give up per-CPU
memcg_stock batching even when memcg is already cached?

On high-rate kmalloc_nolock() or kfree_nolock() workloads across nested
cgroups, every uncharged page will walk the hierarchy with
page_counter_uncharge() instead of buffering up to MEMCG_STOCK_HIGH
pages for local reuse.

In refill_stock(), the hit path only takes local_trylock() and updates
stock->nr_pages[i] without calling css_put() or evicting a slot.
Passing allow_spinning into refill_stock() and falling back to direct
memcg_uncharge() only when eviction would be needed avoids the deadlock
while keeping batching on hits.

[Severity: Low]
Can the four lines under rcu_read_lock() reuse memcg_uncharge_kmem()?
That helper already exists in mm/memcontrol.c with the exact same body.

[ ... ]

> @@ -3628,6 +3645,13 @@ static void __refill_obj_stock(struct obj_cgroup *=
objcg,
>  	if (slot =3D=3D -1) {
>  		slot =3D empty_slot;
>  		if (slot =3D=3D -1) {
> +			/*
> +			 * Draining a slot may drop the last reference of the
> +			 * cached objcg or memcg, which cannot be done from a
> +			 * context that cannot spin.
> +			 */
> +			if (!allow_spinning)
> +				goto direct;
>  			slot =3D stock->drain_idx++;
>  			if (stock->drain_idx =3D=3D NR_OBJ_STOCK)
>  				stock->drain_idx =3D 0;

[ ... ]

> @@ -3657,10 +3681,17 @@ static void __refill_obj_stock(struct obj_cgroup =
*objcg,
>  		stock_nr_bytes &=3D (PAGE_SIZE - 1);
>  	}
>  	stock->nr_bytes[slot] =3D stock_nr_bytes;
> +	goto out;
> =20
> +direct:
> +	nr_bytes +=3D atomic_read(&objcg->nr_charged_bytes)
> +		? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
> +	nr_pages =3D nr_bytes >> PAGE_SHIFT;
> +	nr_bytes =3D nr_bytes & (PAGE_SIZE - 1);
> +	atomic_add(nr_bytes, &objcg->nr_charged_bytes);
>  out:
>  	if (nr_pages)
> -		obj_cgroup_uncharge_pages(objcg, nr_pages);
> +		obj_cgroup_uncharge_pages(objcg, nr_pages, allow_spinning);
>  }

[Severity: High]
Will skipping obj_stock eviction when !allow_spinning permanently demote
kmalloc_nolock() and kfree_nolock() to the slow path once all
NR_OBJ_STOCK slots on a CPU are full?

When normal allocations occupy all five slots, a BPF map's objcg can
never be installed into stock->cached[].  Every sub-page
kmalloc_nolock() then misses __consume_obj_stock(), charges a single
page via try_charge_memcg(), and misses __account_obj_stock() batching.

The direct: path also contends on shared objcg->nr_charged_bytes (in the
same cacheline as refcnt and memcg) and ignores allow_uncharge =3D false.
Small allocations with a near-PAGE_SIZE remainder then trigger a second
hierarchical page_counter_uncharge() walk on almost every call.

The comment assumes draining a slot cannot drop the last objcg reference
without spinning, but obj_cgroup_put() already defers release locklessly
via irq_work in obj_cgroup_release().  Using an RCU obj_cgroup_memcg()
lookup in drain_obj_stock_slot() would make slot eviction safe here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229154955.1411=
99-1-moha.bekh.pro@gmail.com?part=3D1
