Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581161;
	b=Yf14bzh1OMszf9fL9XOHAkUlGQzVtEQho2NNSlYFJv7haUy03deJ5T0CDnmRcuoPPwoM
	 V2SdBBxUx5jgBXWCUHFMZCu+Lz2kqrmidX3qz7fNZ6CHlA9hF3OgczubDj/oJBudCP/IG
	 zdwQiu8yJFqPyjeSbMgSl+pGhTbXEkTC9xAS4EEHlM3yX9zqbICN37UweUfzS4rTCxKzq
	 9i7rmWHOlmqqBAQGJUA/9TPCvJkgUelotznxcarNIsMBdh2pAMVewkFcKCTAzR71HuZQ6
	 9WH61E7yBRmbp+zf1vmssH9QOYWxskcuzkRO2tweZz1ftaiY42AqZJNmOy6Mg3fD8hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R6KH09dQ2FsGWU2fDqLNYBw+GyB3RWd0hnX7J+GgSRo=;
	b=QwueLJhkgaOwarSwgQLsJRk7MsC1RY236Ya0SP/ojHalxSTnpDbgNxWcqGsYrM+H3JQt
	 UlMVjNYlt9z7hk7BprmXzOM0IVUVly0GwX11qODleXSjrDYMvsCdKOBgwxK/HL57+zm6T
	 +52GzHblEgNSkl6lw+ZK02V63xElataMdxwgxqb5wYe/bSF5kmVivh3qQNXOkntl3qlXa
	 glqmdmBhxnNhoQrrKWwAe/PxAALwrAloH+XhcNR4YLqGjTBxEIVqgnAhpfEDDdn25RKEf
	 Ukyp3coJsE7nyFW6ohqSJrq+ZF7YjtNLEplDhPxq50ICDOqGEDO22ybRcVn74NBPQxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kqqbl0EL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D89606A31F;
	Tue, 29 Dec 2026 21:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kqqbl0EL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7931F000D9;
	Tue, 29 Dec 2026 21:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798581160;
	bh=R6KH09dQ2FsGWU2fDqLNYBw+GyB3RWd0hnX7J+GgSRo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kqqbl0ELLA7/dHuLRix0GVbkhQd7K4JBlOVsGjyf+OcTwygCgKqh1gLrZkC+N5dAB
	 TmbFPBFlJLjC0COkwpFO0/N/p+ez8S11dqaMJIXbZsd0tXSFBqNu41aOlDMWt7bsh3
	 u5nntOaVY06NmgW+AHwDEt+Z/7sVp2mg3BzSu2FHvnuOpPdzj9EnaK5sceUlQW2ovK
	 2l12MCio+MMiS4Ej5fUy6r6Kdqv1rmzYYLQooFaU1LjuSKP79QnRMkXXPGDYgoHAbw
	 jHVnEel6OYyvNgWcaJIq8wcI3pBKuPHd/PH71c2XDt2Hs01pXuqAPGDUaPhyPU4tb5
	 /AxRGZjF5sPdw==
Message-ID: <sashiko-outbox-292116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] cgroup: queue css release work from irq_work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohamed Bekheira" <moha.bekh.pro@gmail.com>, "Tejun Heo" <tj@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Roman
 Gushchin" <roman.gushchin@linux.dev>
Cc: "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Muchun Song" <muchun.song@linux.dev>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Alexei
 Starovoitov" <ast@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, sched-ext@lists.linux.dev
In-Reply-To: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
 <20261229214205.389094-1-moha.bekh.pro@gmail.com>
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
Date: Tue, 29 Dec 2026 21:52:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cgroup: standalone release_node shifts css->parent and
  doubles slab size
--

commit 05c47c2c8ac80d416a4d11b11994b71077671336
Author: Mohamed Bekheira <moha.bekh.pro@gmail.com>

cgroup: queue css release work from irq_work

This commit defers queueing css->destroy_work from css_release() to an
irq_work handler using a lockless list, avoiding workqueue pool lock
acquisition and task wakeups from contexts that cannot wake a worker.

> diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
> index 01b7b6ae1a07e..a26aa89d88bfa 100644
> --- a/include/linux/cgroup-defs.h
> +++ b/include/linux/cgroup-defs.h
> @@ -239,6 +239,7 @@ struct cgroup_subsys_state {
>  	/* percpu_ref killing and RCU release */
>  	struct work_struct destroy_work;
>  	struct rcu_work destroy_rwork;
> +	struct llist_node release_node;
> =20
>  	/*
>  	 * PI: the parent css.	Placed here for cache proximity to following

[Severity: Medium]
Can release_node share an anonymous union with destroy_work?

Adding release_node as a standalone field grows struct cgroup_subsys_state
from 248 to 256 bytes on 64-bit !CONFIG_LOCKDEP builds and pushes
read-mostly css->parent from cacheline 2 (offset 184) to cacheline 3
(offset 192).

On cacheline 3, css->parent shares a cacheline with rstat_flush_next
(written in css_rstat_push_children() during css_rstat_flush()) and
nr_populated_csets/nr_populated_children (written in
css_update_populated()), causing false sharing on hierarchy traversals.

Growing struct cgroup_subsys_state to 256 bytes also pushes outer structs
such as struct perf_cgroup from 256 to 264 bytes, doubling their slab
allocations from kmalloc-256 to kmalloc-512.

Since css->destroy_work is only initialized and queued in
css_release_irq_workfn() after llist_for_each_entry_safe() has loaded
release_node.next, the two fields have disjoint lifetimes and can share a
union to keep the struct at 248 bytes and css->parent on cacheline 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229214205.3890=
94-1-moha.bekh.pro@gmail.com?part=3D1
