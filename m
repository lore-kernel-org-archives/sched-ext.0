Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028465;
	b=PHkahTStS8itBcXmrQqAmDSTxo44JUt9G31SDhGrIAtPiFH0TThA2/ueS9tnAI8bnRij
	 Ac/mTeccJnfuA5JEem74k3M0EpVcWnVjlv1tgD77m/OPI/ipG/o8scrAuxNgyA2TjnSwH
	 HMFUhRj/FHNGalOCu33pWqGc3S0V2LUFPAHj2LA4YvYg17kvDhKXsbMPwO3FsIC+R+awr
	 adzaII1HfZbo++YGooi77vjA9OJnweaDwyJQ4demzDOthRm3NG/paWi4toyHhhTzcODxw
	 /qFyqCN4x9+RoJTZ7FOxt3TYHbRhGToKLKUKURcRNxH5eW2oHJxuOauN4hudNVk0knw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028465;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=52nwg9C8bZtJdQaaeCJrThxYUfF4EeGHjhDzGdeflCk=;
	b=djKJfOFM3GC+h2NZLxDl/YoDkrDrEM3Fi3SwVd0gY9e96qOOF3yYsLStsKSR9V64z+oT
	 JM2gVhHK0qJaCpLZNgAitnicxhQ9R+zkkQQtrUsrdyYnIQYk/UsQXw+AOdL98H4L0Lbcj
	 xwoBeQUUNVjbQSzovIc8b4ZiRg5h3waE0RVrD/44WXyHb5ga2evERLcWBNkqkNCizo39c
	 sV0V5VEQZ/Uq7g5xChDvhwcxxkrpFm4qS6H7ttlT9UdnZ6QNsxJ+VWKawQZo1Hz6PWavI
	 n6kFaSE6uNwtn7kaEFDlG7XRdV0bCzUmvmcWQUpRec3gKcRn7pBPfVZfQANotGySLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e0DXyW8M;
	arc=none smtp.remote-ip=91.218.175.135
Received: from mta0.migadu.com (out-135.mta0.migadu.com [91.218.175.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CBB606A33F
	for <sched-ext@lists.linux.dev>; Wed, 23 Dec 2026 12:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6CBB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e0DXyW8M
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=gBR1LEb3rvVyOnIHg7bXZbnVdro5SPD0DwpL960ft+Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798028462; v=1; x=1798633262;
 b=e0DXyW8MJvkd+wn97YnamEutP67vqaDkX3P1gpR/uc0AqsiW88S6IjBJFizmIMkg1X6PuygX
 G83sdLrKSZ7DCHs+Fn4ZpCdsBiNEllETfcx3vLBzXALZ4LCL217KJcH/Htswn1tDSfFZHha1DkV
 u6Ia/aQrVvd5N2QgBFkWP3fA=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 79099babf2baeba1;
	Wed, 23 Dec 2026 12:21:02 +0000
X-Mizu-Trace-ID: 79099babf2baeba1
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH sched_ext/for-7.5-fixes] selftests/sched_ext: Fix sub_caps_kfunc failure
Date: Wed, 23 Dec 2026 20:20:24 +0800
Message-ID: <20261223122046.11075-1-cheng-yang.chou@linux.dev>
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

Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
Both commits aren't in sched_ext/for-7.5-fixes yet.
This patch should wait for them.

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

base-commit: 72b3a0e6557f818be7b3c23b27c6e65cb9b501c4
-- 
2.56.0

