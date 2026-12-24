Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127143;
	b=1bvqVGO4zLl0txs/SAEOm5Y1hm5/HTWmpq+dtC+uNomr9uaxVWvDnyVR0Zw+KMxYNp6y
	 o14TAImlOdidVhfMhHqlODTXslTOurwH3xh9bN8KZ7X91WJCD6rJdj9zexdZimgNdu65P
	 AKi+4Q3zu5ipoqM+vviXLYcUs/K6HMXrZ3yvdF7sjn5xH8GlzyVWkewzogglfqQ/STsYG
	 asuI71OZJA9ocHsuAZ2pOGirOT3flu80Z2/LzfrgwBpUlEYudJB8WGIgU+fWrb67ruSK8
	 laQMsJkq6gBtSpImuNco/uXP6AAh4ozg1HeBFN/izLyKBvS41k/snbUNzBDW8fNyCpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127143;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RrYYnXr4qjC5nx+TinmKE7mLTHX5vxuLzk8LOrCokS0=;
	b=4f2vfG4CjfCX+KyOnKaTYdrBRL4KdQliBkXSrWGS34BiA7k6ScD/E6vRzPtNPDTmIzk8
	 oGtPvIvpcdqMggNDXN9eHGQmbXj0cXR2t7tAthNUxNpnp4/rrv+LoqpXYNgZ7Ka8U9uFl
	 Pf2Ys6PfNmb/rRwW6ZKbR1XNHBOE7CRInpm0zqTyqUD2HVS2Wg7TSMo8C4x/ssyRTC6iS
	 fLQ7vM/K8Fku2yrdibOFuPGhPxyPuhWC5s4PnbvCoHw3bRSPuZ0t/xxJ+WRCz3QR9SzUE
	 rpHjbCgmVbjH05eJX9LlZUA5XB3im9tImVmCHjxMJhcivsCJbZsk1fzo3WFztvgjVLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S6Ii9ZOT;
	arc=none smtp.remote-ip=91.218.175.37
Received: from out-37.mta0.migadu.com (out-37.mta0.migadu.com [91.218.175.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A39606A320
	for <sched-ext@lists.linux.dev>; Thu, 24 Dec 2026 15:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A39606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S6Ii9ZOT
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=jndjdJdSHXerYpXMuqBrYdnjE+u8sjF4d1jNxzCC2Dk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798127139; v=1; x=1798731939;
 b=S6Ii9ZOTIzA26LifWMRkBbvq8GgnbfaK5pcTkVukBADbascLpOG/mOXZYb1kzaphr0zSKgfe
 lakocKNQ6L1vScxbx6valG8xFfYDqUwYeHJzM/twWxQkGf/hJClMFb+fs3qF83LECtoJGXz5l+z
 S9CQbXq/1j6GPlRzubKJ/AWk=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ecc565da15d895e2;
	Thu, 24 Dec 2026 15:45:39 +0000
X-Mizu-Trace-ID: ecc565da15d895e2
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: bpf@vger.kernel.org
Cc: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Kuba Piecuch <jpiecuch@google.com>,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH v2 bpf] selftests/sched_ext: Fix sub_caps_kfunc failure
Date: Thu, 24 Dec 2026 23:44:11 +0800
Message-ID: <20261224154512.5846-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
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

libbpf no longer resolves scx_bpf_reenqueue_local___v2___compat() since
commit 222a47a64742 ("libbpf: Resolve kfunc variants by prototype"), so
the test program is rejected with -EINVAL, not the expected -EACCES.

Call scx_bpf_reenqueue_local___v2() instead, as compat.bpf.h does since
commit fb54cf39d92b ("sched_ext: Prefer ___v2 kfunc names in compat.bpf.h").

Fixes: 222a47a64742 ("libbpf: Resolve kfunc variants by prototype")
Acked-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
Resend for the bpf tree with a Fixes tag and Tejun's ack.
v1: https://lore.kernel.org/all/20261223122046.11075-1-cheng-yang.chou@linux.dev/

 tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c b/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
index c33e030c62df..b091ce7e0289 100644
--- a/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
+++ b/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
@@ -74,7 +74,7 @@ SCX_OPS_CID_DEFINE(fail_dsq_reenq_ops,
 void BPF_STRUCT_OPS(fail_reenq_local_cb, const struct scx_cmask *cmask, u64 caps)
 {
 	assoc_arena();
-	scx_bpf_reenqueue_local___v2___compat();
+	scx_bpf_reenqueue_local___v2();
 }
 
 SCX_OPS_CID_DEFINE(fail_reenq_local_ops,

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

