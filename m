Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038322;
	b=vlj6NGuFr3ItURQPfkc61F3qwCFuUr89sLE8UPvG3besxj0KFcvJRnfEAn8vHX0p0dDq
	 U+ma7jSCJjtU/uSG1gzRhI1Lny/c8e1bPUY5Rd75Cbs5jWojJOlXMHVJ8UtZ0U4SnrSPp
	 5FZek6eNl/8GVwCOe41G/SDn5d3tzge8iFgbVMYcKsNcSaaqqNfCuWqoymHwWp1TBzBDe
	 rY7RKwwPjS3Tc26gYWn1BVGvBNYqzjfZSTo7AVunsDyFVrFEkix6duI9yy7XJWwxMtuTY
	 tjRpRFmI0QuJX6ZQhxXZwSoXNBgYezb6ftwJk3eyBa46K0+LrhxIytdp6f+aUThjNow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038322;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tSqJdk+WpRtvaf5cgYsgg9nHiAw2muMHoenSOB1/dhk=;
	b=WBwjzifuiq+bRnQzqQyTV7yT4SaLCo+/cyXzWCX5KGvKcx7dVVU27a1rATGPwBfPKXBk
	 DrLk6VfrRqIvrOyPJPfYLPH+UwKKVeUFierUjEZqyuIdyj0SDOziPSf6+IAKHxZhZ7OKw
	 BkJgn+B52jApDJ0CS4lQPDeuncLjclT316U82Kd6XFUrx6SS/FosQIY3TMr06E4IGJf4T
	 xQuWznl+7ShkxR8nLhr4vnNlSJ3uysTxDj/epJ/YfJ1CyJbQc0xusEG9hxjTmXy2LISNm
	 TO5/g22ZOViOdy9YrObMW9vfiH9MsOoDFYK35dbH6EcCT1yij27HRF+4UnpxZ9pC36A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=jShnPl+8;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32EB606A31A
	for <sched-ext@lists.linux.dev>; Wed, 23 Dec 2026 15:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=jShnPl+8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=tSqJdk+WpRtvaf5cgYsgg9nHiAw2muMHoenSOB1/dhk=;
	t=1798038320; x=2113398320; b=jShnPl+88ZkvSRGErKWfNYBwTO+t/Ww1gb4CZ5o6Pa8oWxg
	jLMSsygRA95bGQJ/l9phAMcTKvohXdJJ6ha9dPFSijMTbwO67uCQelVo5U4EvjSVWyCbrFfzQDUaU
	AYz0SI5oPuxREs2w/f/LtCpuEGwZCXyjbt870Rz/S30uVAEe4RGp6P+SpWHYzsJonMRgpePSr7Zft
	25g+bjXsMrhP0nvfSdWqRKQCnGA9ulS4jsuDhH/izCBfPZZR4/Ot3dx7+O9ciwGVGhUkP2ctcRkVA
	1pXWa14FQywmnPJB1koLf/nQuPluM1euF/ZGpz8GOjwayrfw8amcGXDnEp54DGWg==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xgNty-00000009WEN-0E1r;
	Wed, 23 Dec 2026 16:05:15 +0100
From: Changwoo Min <changwoo@igalia.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	bpf@vger.kernel.org,
	sched-ext@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	changwoo@igalia.com,
	kernel-dev@igalia.com
Subject: [PATCH bpf-next v4 0/3] selftests/bpf: libarena: Add ordered-walk and lockless-peek support to the rbtree
Date: Thu, 24 Dec 2026 00:05:03 +0900
Message-ID: <20261223150506.447388-1-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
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

A sched_ext scheduler can build a task queue on libarena's rbtree, keyed
by vtime, in place of a vtime-ordered DSQ. Such a queue needs three things
the tree lacks. This series adds them:

- Serve equal keys in insertion order, as vtime-ordered DSQs do (1/3).
- Add rb_next(), so that a consumer can walk past tasks it cannot run
  in key order (2/3).
- Cache the leftmost node and the node count, so that other CPUs can
  peek at the head and the length without the writer's lock, like
  scx_bpf_dsq_peek() and scx_bpf_dsq_nr_queued(). Add rb_init() and
  rb_fini() for a tree embedded in another object (3/3).

Each patch adds selftests, which run with:

  $> ./test_progs -t 'libarena/test_rbtree*'

Changes in v4:
- Rebase on bpf-next. No code changes.

Changes in v3:
- Make the lockless readers static inline. A plain static function in
  a header fails -Wunused-function under -Werror in a file that does
  not call it (bot+bpf-ci, 3/3).

Changes in v2:
- Drop the comment on the insert helper and keep the name
  rbnode_least_upper_bound() (Emil, 1/3).
- Move rb_next() before the caching patch and into rbtree.bpf.c with the
  other traversal functions (Alexei, Emil, 2/3).
- Hand the head to its successor at the top of rb_node_remove(), before
  an RB_ALLOC tree frees the node, so that a lockless reader never sees a
  freed head. This drops the wrapper, was_first and the rename to
  rbnode_remove() (Alexei, 3/3).
- Drop the cache line alignment of the lockless fields, which showed no
  measurable benefit (Alexei, 3/3).
- Rename the lockless readers to rb_first_lockless(),
  rb_first_key_lockless() and rb_nr_nodes_lockless(), and document that
  a caller that dereferences the head must keep the node valid itself
  (Emil, 3/3).
- Drop __always_inline from static functions (Emil, 3/3).
- Add Reviewed-by tags from Alexei and Emil.
- Rebase on bpf-next.

v3: https://lore.kernel.org/bpf/20261111100951.230730-1-changwoo@igalia.com/
v2: https://lore.kernel.org/bpf/20261111073416.203153-1-changwoo@igalia.com/
v1: https://lore.kernel.org/bpf/20261028060046.549097-1-changwoo@igalia.com/

Changwoo Min (3):
  selftests/bpf: libarena: Order equal rbtree keys FIFO
  selftests/bpf: libarena: Add rb_next()
  selftests/bpf: libarena: Cache the rbtree's leftmost node and count

 .../bpf/libarena/include/libarena/rbtree.h    |  57 +++-
 .../bpf/libarena/selftests/test_rbtree.bpf.c  | 303 ++++++++++++++++++
 .../selftests/bpf/libarena/src/rbtree.bpf.c   | 120 +++++--
 3 files changed, 457 insertions(+), 23 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

