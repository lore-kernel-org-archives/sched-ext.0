Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039013;
	b=rzWGz7dm4ozTU5/FZ80KLGqp8NywRvQOKD0OwAcyfxwO/U4Q5vPM77SAs/asB/QYrWse
	 BgoCpgCfo4fwYPwlBGMs+FR1hwpiwPOANOR7T0P6uwRlimi7xnpiP6WIWwNh6FjRXSrHy
	 YM5TbjjZxU6VIyr6yqmRrC/XxoSxQqRkmbi5vIosyuQrbu9Yq3fpOybX3Tg6ZBPqDzFVz
	 YVZ9GzeMvLhSPol17Mt96NeQa6P9zG7ol6UVM6SrT+SKDQHMMVT2S72tr/l6Evqu4b0mc
	 XJqo+U5EdixVJL0dsAT+ysjOgGjYoLYdBPziAAEXaNsBbZh1XIyajAJA+Yorfh9k44g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MtaQsLyFJbhlwesZ5PY0xwau9ctfVbrKkya8cua6uwM=;
	b=qu05jWfjWDdrIjq/Z2j9cQVyofdmkl9f2F0x2jyGhb70nazCqYmk7l3HQhs7LIMB6bMk
	 rT1xKtEdZiE5/OeBeMAnLBdUcDfJembrRYuCEAii9UzplBog9Ot3n1iQ93HMmwolCCpbO
	 LJS6g0bw0KgtN+se/t4Yyw/X0ZA992Su0dDTOxo2x9ihVfnl/+CIV6MmivD8y99EioVGR
	 bEL9vghX644GAfLc8/Og7By75MxGrxikZGCd3PWyecrkRJAYiBlxVAlNVO5TPcj8geSMm
	 tIxlvDrdhF0K1p0+7QkbdeD/U2CSsQKMWUT72hl/VwsncV3I96a6FAuxoRAx83MkTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNAcDLLu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B903606A33F;
	Wed, 23 Dec 2026 15:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNAcDLLu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C2F21F000DA;
	Wed, 23 Dec 2026 15:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039013;
	bh=MtaQsLyFJbhlwesZ5PY0xwau9ctfVbrKkya8cua6uwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LNAcDLLuLMKzQfi8oFzhRNDWx7owu3F9DRwkV6m/kQ4u5VKSpTYEj6i/nV8wRSkWi
	 EJ2TfFJnSdLLBzxxoudysgap/Zfjjge9BipVo+XQJY9rDzSkhu3gwzIPmBWhpqBqpW
	 rDd4LCcKqz5xQrERqG0WPppEidkoeMhwDRKEwcEuFslbbOnielD1UROY7pMHHTI9W0
	 MES/tedkD8LpzDn1xxoPIuxL6Yz8O+OPRDP2hUrdCEyJB/y9vCSu2JDGt1zL3MEemu
	 5rgA+08Ghp91k6d3zZ27xA18nZVs2Bm+8YZAJhjjtPln1LtrWYkFsEztjN7rJYbQOH
	 MzmkJnnI4ma9A==
Message-ID: <sashiko-outbox-286335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 3/3] selftests/bpf: libarena: Cache the
 rbtree's leftmost node and count
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: bpf@vger.kernel.org, sched-ext@lists.linux.dev
In-Reply-To: <20261223150506.447388-4-changwoo@igalia.com>
References: <20261223150506.447388-1-changwoo@igalia.com>
 <20261223150506.447388-4-changwoo@igalia.com>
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
Date: Wed, 23 Dec 2026 15:16:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: rb_node_remove() updates nr/first before
  detached/error checks
--

commit 98e1261a1c4e52be2b50be96ce5fcbd78fc2e078
Author: Changwoo Min <changwoo@igalia.com>

selftests/bpf: libarena: Cache the rbtree's leftmost node and count

This commit caches the leftmost node and node count in struct rbtree with
lockless read helpers, adds rb_init() and rb_fini() for embedded trees, and
adds selftests for them.

> diff --git a/tools/testing/selftests/bpf/libarena/src/rbtree.bpf.c b/tool=
s/testing/selftests/bpf/libarena/src/rbtree.bpf.c
> index bf39cb2aa7517..90fa0036e9d22 100644
> --- a/tools/testing/selftests/bpf/libarena/src/rbtree.bpf.c
> +++ b/tools/testing/selftests/bpf/libarena/src/rbtree.bpf.c

[ ... ]

> @@ -601,6 +652,15 @@ int rb_node_remove(struct rbtree __arena *rbtree,
>  	bool is_red;
>  	int dir;
> =20
> +	/*
> +	 * Hand the head to its successor before the tree changes. The removal
> +	 * frees @node in an RB_ALLOC tree, so the head must not point to it
> +	 * by then.
> +	 */
> +	if (rbtree->first =3D=3D node)
> +		rb_set_first(rbtree, rb_next(node));
> +	WRITE_ONCE(rbtree->nr, rbtree->nr - 1);
> +
>  	/* Both children present, replace with next largest key. */
>  	if (node->left && node->right) {
>  		/*

[Severity: Low]
Can this corrupt rbtree->nr when rb_remove_node() is called on a detached
node?

Later in rb_node_remove(), the !parent branch checks rbtree->root =3D=3D no=
de
and leaves the tree intact on a detached node.  Because rbtree->nr is
already decremented here, an empty RB_NOALLOC tree underflows rbtree->nr
to UINT64_MAX, leaving rb_nr_nodes_lockless() permanently wrong.

Similarly, if rbnode_remove_node_single_child() returns -EINVAL without
unlinking node, both rbtree->first and rbtree->nr are left out of sync.
Checking that node is attached before updating them (or deferring the
updates until removal cannot fail) would keep the cached state consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223150506.4473=
88-1-changwoo@igalia.com?part=3D3
