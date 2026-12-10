Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934802;
	b=aTWE7OS3bPJOLmNq29ftVsuwJOlvcRtIsEzSNFc2zzkfxqLrU5ONfQXA85FlN2GHXu7u
	 fzjEQDpTGo4iTPlqorBok5r8oyqPtTGyTY+GpDYq4GKwKYVpoWKxvPgGfzX9F0XkfH9Ds
	 H7LysqeKkvf9oxaV7GA4hK0TAxr8Q9kJdVJBdUeWPhgLdGP0UyXOvdT2QYCdJCf9Vdpkc
	 1a/dP/V5XjT+5kr/1cJ+0Bnk7HrmPJdeTKVumvBBT0TBf5MJUZofxGVmzxASqKaJ3YccC
	 zMgT/hI0LmVsd2HAAAgKzokq1/hjnVuG6Kso909GEqFLU/I1L1WmVnNhPq6idZ/t7yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934802;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=roLkjj264/t3SydCc6QUfANLQVEXf9rSN4g/hWAQywM=;
	b=Gb5VNdBaPojM+RmzKH/XskWJzqBz8H7jU+du+H2xQKebPKZ4V5llMKaI4jXmOZPKoWx5
	 2XVbSVf5gW66lxBikaw6tYlqxGpelAOwtS6YaGgA6QQmpzmSA2DHGrs8kt59XnMPBJ4Nj
	 TH8x1WaU942ecxCUvPkmG3nDEZZxgqymObgcjHs5F4tb7vLiqmfhEC4sp3V80hEFJYhzB
	 +FXl4UC1Onp9N9Bp3l5iLrMHl5AvHjPmqDkjot2z7EAGIO5WGjLP2ocVpnyFnUhE7inOV
	 J7bzZk1JK2EHnKkUHW3C0XJBXPUPSO9A1Fvo+EaC7nerO7z48h0L1VEfi6osCF6agPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i7LipgyQ;
	arc=none smtp.remote-ip=95.215.58.112
Received: from mta1.migadu.com (out-112.mta1.migadu.com [95.215.58.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4102606A325
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 20:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4102606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i7LipgyQ
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=k73q6NwLV+Y/+zZgcF5nYBFSzlZhZhopnRq8milAebI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796934799; v=1; x=1797539599;
 b=i7LipgyQzneFAAPHmvbvT7a5y7sGhUFL+uWz2rRkXYgPN5kfj5OlKhIxCcsDy3fg4/sjypZh
 Ck8+Qte9lG/3PnebGn/Amr0SzBQSnalMoorrix7Q5PmC8/EV8UuTxSzCC2y2mcM6w9gTFfjqnJP
 DSKFPtlJBVOiSHq5PR6DYIt0=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 9b9b95deac2eb940;
	Thu, 10 Dec 2026 20:33:19 +0000
X-Mizu-Trace-ID: 9b9b95deac2eb940
X-Migadu-Flow: FLOW_OUT
From: Ihor Solodrai <ihor.solodrai@linux.dev>
To: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Alan Maguire <alan.maguire@oracle.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Song Liu <song@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sched-ext@lists.linux.dev
Subject: [PATCH bpf-next v4 0/6] libbpf: Support kernel-side kfunc variants
Date: Thu, 10 Dec 2026 13:32:51 -0700
Message-ID: <20261210203257.11814-1-ihor.solodrai@linux.dev>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A kfunc prototype change breaks BPF programs built against the old
prototype. For example, 8fe4dc4f6456 ("bpf: change prototype of
bpf_session_{cookie,is_return}") made this change in v7.0:

  before:  bool bpf_session_is_return(void);
  v7.0:    bool bpf_session_is_return(void *ctx);

A program built before v7.0 declares bpf_session_is_return(void), and
libbpf can't resolve it on v7.0. The kernel has no way to keep the old
prototype available to such programs. sched_ext works around the same
problem with ___v2___compat names in compat.bpf.h.

With this series, the kernel can keep the old prototype as a variant:

  bool bpf_session_is_return(void *ctx);
  bool bpf_session_is_return___v1(void);

and libbpf binds each declaration to the function with a matching BTF
prototype.

The new lookup changes what some existing declarations resolve to.
Patch 3 describes the cases. The v3 discussion has a replay over
Alexei's BPF corpus [1].

[1] https://lore.kernel.org/bpf/fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev/

---

v3->v4:
  * Replace patch 1: instead of introducing libbpf_tools.h, let
    resolve_btfids include libbpf_internal.h by skipping the header's
    typedef poison (Andrii).
  * libbpf: search module BTFs only if vmlinux has no function with
    the essential name, as CO-RE does for types (Andrii).
  * libbpf patch: describe the declarations with kernel types before
    v6.11 in the commit message (bpf-ci bot).
  * docs: describe the module search.

v3: https://lore.kernel.org/bpf/20261124224811.16134-1-ihor.solodrai@linux.dev/

v2->v3:
  * Move relevant bpftool dependencies from libbpf_internal.h to
    libbpf_tools.h, so that bpftool only includes the new header
    (Quentin).
  * sched_ext patch: check scx_bpf_reenqueue_local___v2 too in
    __COMPAT_scx_bpf_reenqueue_local_from_anywhere() (bpf-ci bot).
  * libbpf: load module BTFs before the lookup, so that the load
    errors aren't reported as "no compatible prototype" (bpf-ci bot).
  * docs: explain how older libbpf and light skeletons resolve a ___vN
    kfunc (bpf-ci bot).

v2: https://lore.kernel.org/bpf/20261121003403.2928928-1-ihor.solodrai@linux.dev/

v1->v2:
  * Pick a kfunc by prototype among all funcs with the same essential
    name, without preferring the exact name (Andrii, Eduard).
  * Compare struct and union names, ignoring ___ suffixes, instead of
    using bpf_core_types_are_compat(), so that variants can differ
    only in a pointee type (Eduard, Andrii).
  * Drop the alias exception that kept ___v2___compat names working
    (Eduard). New patch 2 updates compat.bpf.h instead.
  * resolve_btfids: check registered kfuncs within vmlinux or a module
    with libbpf's new matcher and report every matching pair. New
    patch #1 shares libbpf internals with it instead of wrapping them
    (Eduard).
  * Call kernel-side ___ functions "variants". "Flavor" stays CO-RE's
    term for local suffixes.
  * Rewrite the docs for the new rules.

v1: https://lore.kernel.org/bpf/20261117192153.3384031-1-ihor.solodrai@linux.dev/

---

Ihor Solodrai (6):
  resolve_btfids: Include libbpf_internal.h in main.c
  sched_ext: Prefer ___v2 kfunc names in compat.bpf.h
  libbpf: Resolve kfunc variants by prototype
  selftests/bpf: Test kfunc variant selection by prototype
  resolve_btfids: Reject ambiguous kfunc variants
  docs/bpf: Describe how to change a kfunc's prototype

 Documentation/bpf/kfuncs.rst                  | 100 +++++++++++++++
 tools/bpf/resolve_btfids/btf_colors.c         |  11 --
 tools/bpf/resolve_btfids/btf_colors.h         |   4 -
 tools/bpf/resolve_btfids/main.c               |  77 +++++++++++-
 tools/lib/bpf/btf.c                           |  99 ++++++++++++++-
 tools/lib/bpf/libbpf.c                        | 118 ++++++++++++------
 tools/lib/bpf/libbpf_internal.h               |   6 +
 tools/sched_ext/include/scx/compat.bpf.h      |  48 ++++---
 .../selftests/bpf/prog_tests/verifier.c       |   3 +
 .../selftests/bpf/progs/kfunc_variants.c      |  32 +++++
 .../selftests/bpf/test_kmods/bpf_testmod.c    |  12 ++
 .../bpf/test_kmods/bpf_testmod_kfunc.h        |   3 +
 12 files changed, 444 insertions(+), 69 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/kfunc_variants.c


base-commit: b44c1fbc3808f72bebf59bad1cc1a00594b7d715
-- 
2.56.0

