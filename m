Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798063558;
	b=Rgn6If8tDGTZtMvV+9FV+zmZ8k+re/XdFKS8/tchbDC83sLW9ura9GOnmNINgKuEnbr+
	 oLRKku4zDfAdfz3tsRuUEDqcYLb3tUWO3Pe0tWB/HOdq3cMrcuX1XkrQ9UrwRYYXkpalg
	 kgcV/6DAv4YZnvXoNxFIVgATsfILiqiIJXpJDG+ngtyM2ejx/kTaBqFktIczvqJGUkoSI
	 cM9rL8NokNEXRSgO4axAE/VOZ+YmM4i1XER9re2Jl4C1hm4D+fA8Z9Q0vjAITKMLTtS+K
	 SaNra9z7hDPcVOLWvUHMnC105G0EWbLEqJ/DbJjN9hlhhR4uIUm/BiC1R/WERECaB5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
	b=4Yy/w9H+CWgRseNmOVcsvK2a2EPbWsGxwlgsSajBKyo644dvinsvwNOlZxIBqSyYFTHx
	 lAo8tgTv75sG+wNe03NBWV83kYVc44c9owWE48J9T95PtnT1LWZfs9NvSq0Dm8wTkObRV
	 xLR+txhw0Q6JtvlLzG2ZBzfSW87nbRQbtPAVsUWs169GILuWOeioA/4kb2eO0qtsvMw5U
	 bQ78zLCTza69QrXeUy0WRvBCpjLfrH5cb01pd7bXI/dEe8GoHEVrzV3xpm+jiY71Qiq5c
	 2tMdfOpK01M83SWLncVu1VXff46KLuBgoeyks+aC97PfmNU9H0B8AFhwvO6drxBtxBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=jdftkZcp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D229606A31F
	for <sched-ext@lists.linux.dev>; Wed, 23 Dec 2026 22:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D229606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=jdftkZcp
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9524f0aecfdso262861985a.2
        for <sched-ext@lists.linux.dev>; Wed, 23 Dec 2026 14:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798063556; cv=none;
        d=google.com; s=arc-20260327;
        b=lazifbsyITkJoJHiul2DNDrvjUfzg7PyyLOjbWSzpRMgEzhxIya+kOcIYJ5aKjlwlI
         eIIRWJ8FoRbHZ3ZKFn+ai5l9CBeSQKZ/L2oFwbnuooRkVuJSSkJNbgtC3gRehQWiktUi
         xH5Kyu3sGz6oajTtw6OkpBDhYzpvMB71UnNLDQxrutbbyUegRDXy3M9KKH6shl9YpkHW
         fHBVyl0M12bTFSsxSqN6TvGmTKfbmRjz8uE9J/CBmOwgVicmfBIJTIPyFwhSGg8rPX6v
         O2Cu8xkXq5rUY9vtfGZF4X+gYAPGWW1LnNq5Scr+uJFVacL4xG+XiQfiZLqC3IDYijDf
         G5TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        fh=5aYgcKaL8pmIQPbQV9QXB0Q6EBvQPUKc+7csd+7lAjY=;
        b=c6k7cacbw0Gboi+7GIKvA6ja3AFdp7nXLNDA/JDkVxPYxINFxTDaLvLViUoFXTtS0l
         BpedjyqGTYY3DykEvy/QZSSpEZ/bT28EjPUQf9rRDmqqGQ6/Kr4bPjv3Zh4GmYeLx440
         kyjdxHrXasghUglZ1N0T03kkFyJyn9iPIAYW/1G1q7ZJAPRHYGM5AeAf7PLBdYIbPsX+
         OfoPsRhFkGP/suPDPN7lwdyv4LBBeVztAsz6/nFbZ9vCFltVtBR7n/FMgG6MrfTLFR+9
         RZjexZmvOkP958r2PBFpVwTC8L1ynRAPyjuutxHtmSMKH7vla12YX406vzRAmy1b8LmH
         NfWg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1798063556; x=1798668356; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        b=jdftkZcp8Xs/ZjIOIqpJU4w1oabbSvWVvoeDft7hGL3QqnAGGgKiJumz7nvcTo/C+1
         HY/zqrfIzFlmlO/p4UlJBymJKTIdGI4vqeFCiTf6zC0NTyOugWchcXpG7gQdrlvIe6B8
         vdc2JdqddnOB6HYrffY6ZRpp5bg6bQSAZcqcCuQpKCs9opOUKGoGxO/hr5UMe4+DWRnl
         NQjwTzvHMGwUY9mdrFCr+oXuyvFA6dkxA7MijhSHgSrElJkoynnZipAx9tSnAktrqlAn
         F8nyHyv6DGBFPWa564zE7bj/sBbimWi31f0hzIWTTEpZUgu4+vqZVcyIQmBzv/ZzC5tf
         Bo8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063556; x=1798668356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3QxHThYYokwExog54Uf/+BIsTrJbnI9E5sHvbYzS28=;
        b=GZa75uAhz6npVfaEJVSMXoHHqWR48uRUh58/Ib49Kzo2tVe0PKQ7+cA7sORCWpMld/
         OZzVNxurJPSRlFlkgYtl9qIlFF+OmuplxZgQ+7o8ZPMJcigPkvexIuvCXqA4bGHweY1j
         MrwCP5ADlcjfDjDYPBIlI8UoajZtfnyiDUEmef6pMLlHpTefjWsRjgxbptNxwe1CRvoC
         RGiLhSCdStqVYS9jMq73CLhJHKXHu5l+1p4mhbUH3b2qpfWxgYVY8OoVNm6LSp2Dot1p
         hTLwWGklISb1btUUU4BHjgvHe6dTWIXaKyT7zlHMIToLJAec7MWmKG99M6HoStI5+cG/
         xHpQ==
X-Forwarded-Encrypted: i=1; AL+hErH3/N5uplHaJ2GqqxPiHXdTVv+W+UFhT1jYjzY5USwoCG6v4O1SARs+uKwu2mqk1Q5BuZot7bimzLM=@lists.linux.dev
X-Gm-Message-State: AB4q+uE9luVZ3ylUpbm6pchoFAx0M2c2W1Oak378fld971j1oWq1bbXD
	jRl1GpZwv1VIfR12DZlPhckIBZF5PeTSJ49oWKYv4hHAM3sffKnc2RDTkHN21o7Djwv0UnlHkM+
	L2thOStgXuu4KwSSypA+2H5iZLq5Kr34a9H4Ki16X7w==
X-Gm-Gg: AZFdTZf4D6WEiI5s9q0+dpJAQSKD1U1fI9InLR+roRnIbYkoD7RwtqU+o6t0Ej9EQH8
	0APtKPUMQ7scckAkNwdYj65KnrP+bGaqVyBXiT44mUfxMemwAJ6ww1IJ+yrdBNHZctEo6BMcyVs
	I/NMIzTo48aVP4Z1g3X7jJZL+JUz0+7tnZM9Z2/8JtvcbgbVsrkuZW99KPraRgJ4kXBYCv1cgDU
	JG4/kt/iZNbqQ0JXqWvAzQ73i1dRCFKffMywCkOWrpXgjjK1dnkwSz7aOt0DEHG8y6dxI0090yD
	AbnDPOWpn56JuqAQA+65lUpeQvO46LaLiZiPkuvdT6fug5wK8F2BNUAed+p2QOLPvovSSYbyHnV
	dPtaNDdCGG8Y5Z+yysQYAQ5q+m0c3MfZubEK87k/ErNBEKxz3LkQa+8Skr+1DWoIcZtA2tc8BnG
	AniAvWDgiG6G764VxDjw==
X-Received: by 2002:a05:620a:c44:b0:954:6518:8b9e with SMTP id
 af79cd13be357-9562d183e82mr1238187485a.74.1798063555976; Wed, 23 Dec 2026
 14:05:55 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223150506.447388-1-changwoo@igalia.com>
In-Reply-To: <20261223150506.447388-1-changwoo@igalia.com>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Wed, 23 Dec 2026 22:05:43 +0000
X-Gm-Features: Aa3M54p1UNg4CEzkVOAeYoXybwP-r_6RWw8Uhs2Fuo3d_3JPIhGrIyE5Tk_iKNM
Message-ID: <CABFh=a54WovW-EQ6k3j1dRrDqPf299bnVT7GV=xpEWGsj8ueZQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 0/3] selftests/bpf: libarena: Add ordered-walk
 and lockless-peek support to the rbtree
To: Changwoo Min <changwoo@igalia.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, david.dai@linux.dev, 
	Gavin Guo <gavinguo@igalia.com>, bpf@vger.kernel.org, sched-ext@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-dev@igalia.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 3:05=E2=80=AFPM Changwoo Min <changwoo@igalia.com> =
wrote:
>
> A sched_ext scheduler can build a task queue on libarena's rbtree, keyed
> by vtime, in place of a vtime-ordered DSQ. Such a queue needs three thing=
s
> the tree lacks. This series adds them:
>
> - Serve equal keys in insertion order, as vtime-ordered DSQs do (1/3).
> - Add rb_next(), so that a consumer can walk past tasks it cannot run
>   in key order (2/3).
> - Cache the leftmost node and the node count, so that other CPUs can
>   peek at the head and the length without the writer's lock, like
>   scx_bpf_dsq_peek() and scx_bpf_dsq_nr_queued(). Add rb_init() and
>   rb_fini() for a tree embedded in another object (3/3).
>
> Each patch adds selftests, which run with:
>
>   $> ./test_progs -t 'libarena/test_rbtree*'
>
> Changes in v4:
> - Rebase on bpf-next. No code changes.
>
> Changes in v3:
> - Make the lockless readers static inline. A plain static function in
>   a header fails -Wunused-function under -Werror in a file that does
>   not call it (bot+bpf-ci, 3/3).
>
> Changes in v2:
> - Drop the comment on the insert helper and keep the name
>   rbnode_least_upper_bound() (Emil, 1/3).
> - Move rb_next() before the caching patch and into rbtree.bpf.c with the
>   other traversal functions (Alexei, Emil, 2/3).
> - Hand the head to its successor at the top of rb_node_remove(), before
>   an RB_ALLOC tree frees the node, so that a lockless reader never sees a
>   freed head. This drops the wrapper, was_first and the rename to
>   rbnode_remove() (Alexei, 3/3).
> - Drop the cache line alignment of the lockless fields, which showed no
>   measurable benefit (Alexei, 3/3).
> - Rename the lockless readers to rb_first_lockless(),
>   rb_first_key_lockless() and rb_nr_nodes_lockless(), and document that
>   a caller that dereferences the head must keep the node valid itself
>   (Emil, 3/3).
> - Drop __always_inline from static functions (Emil, 3/3).
> - Add Reviewed-by tags from Alexei and Emil.
> - Rebase on bpf-next.
>
> v3: https://lore.kernel.org/bpf/20261111100951.230730-1-changwoo@igalia.c=
om/
> v2: https://lore.kernel.org/bpf/20261111073416.203153-1-changwoo@igalia.c=
om/
> v1: https://lore.kernel.org/bpf/20261028060046.549097-1-changwoo@igalia.c=
om/
>
> Changwoo Min (3):
>   selftests/bpf: libarena: Order equal rbtree keys FIFO
>   selftests/bpf: libarena: Add rb_next()
>   selftests/bpf: libarena: Cache the rbtree's leftmost node and count
>
>  .../bpf/libarena/include/libarena/rbtree.h    |  57 +++-
>  .../bpf/libarena/selftests/test_rbtree.bpf.c  | 303 ++++++++++++++++++
>  .../selftests/bpf/libarena/src/rbtree.bpf.c   | 120 +++++--
>  3 files changed, 457 insertions(+), 23 deletions(-)
>

Hi Changwoo, we already merged this in the userspace version of
libarena. Do you need it
in the kernel tree? If so I can import it, the plan is to keep the two
versions in sync with the
kernel version stripped of backwards-compatibility-related baggage
(meaning it will only
guarantee bpf-next compatibility). I was waiting till I finish an
allocator overhaul before
sync'ing, but can do it now if it's useful.

>
> base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
> --
> 2.56.1
>
