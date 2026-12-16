Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451337;
	b=wpGaFRuffbOQATMRcI/U5zttMwYGm8RAcV79ucH/ElbL8DD3EZcMKcef0K/U56LzXlN9
	 Ec0F2nhQkRPtdOL7jJGm98ul1W+n09VzcOZTpUV8JTSRTaUNjCCiKWj8/CsuMKSEdhKu3
	 OEFlUFqBsSk5dbRkeaEtlIh76sSNkI7k5i5Va+iapdAHzHMQ6pIRUnRzPw86lOaqd23nS
	 Mw+CNcBIZ00TluVEKIqdj6THvfC6+p9yJCRYeqvA+mU3mErBeLb10mpnZsmWy2Lk0aOph
	 H1VGZtjyuDrlN3toTkM9CHs7GIT8b9glEpI9WAI3AcWoOH1tkWNBmwsFNStDwTMhMZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=taoDTs1rmL/xd9vyEYXk+ieglbJ7OW9f1OEcdYQ5qkw=;
	b=QAlRjIKFH8x00R+mblVZGvmKpBmx3q4HyLBCWNl+WuJAI+/UwSSIDW57MwoB5xFcxzRm
	 HGeAAIZmP7hfZBsKSGSmjBh/5C+KUlSIjh9kp2FjrktY6kxlYKHeksbUcql5UrNO0QY/8
	 83Sf7VdQOJ2svlchY6mVciAEz2VB719q0GZdBPRA7SVaRqoug6QsOcCyd9lHJScnEUjFv
	 E7jdZ0dBOYTy3cjcswLatflu8Sg2MALt3bZnjIFQPmxRUDIB5Vd09osXF776X21l6sRKg
	 SS8c7C+j+X6MDMi0irw0zAa4eYe0/rlLkVeyByJEsq45EoPDo0NhMoK/3JmpFPGNeRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M2d/U8cy";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A73606A333
	for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 20:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A73606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2d/U8cy
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so5624478c88.1
        for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 12:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451336; x=1798056136; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taoDTs1rmL/xd9vyEYXk+ieglbJ7OW9f1OEcdYQ5qkw=;
        b=M2d/U8cy2GJYwKf9Eutx4LV1YEaQow3Ui8e3J8GsIe0awsMznO1SHn+Him7IdY4uGb
         Jkxiw7YEZohSr+mlrtyOHxognNutDrJ2Ib0Ptvc5a+mRKxxUoafJEps2irzyGzSpz5Ib
         1g5xE2kpoOprMa0PI2pwSoZPoFTWjnmxZS7++r8caNwY0DIV5Holnrr3IqIjFTDCWf2v
         ppztC3CzNeUQ048Kw1aOJPaXhlJ0mXYSSI50dUKOmf88qk/vrOM+3Os2noRJ7t4rr5p+
         +rS+ZdQeyM+Mn03EBv09HZE8O2Y4mYtldmhpFTGIkrw/MQYcMczVAh5URHKTUYL7mfaB
         3bWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451336; x=1798056136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=taoDTs1rmL/xd9vyEYXk+ieglbJ7OW9f1OEcdYQ5qkw=;
        b=asJYVuspRlfIb8B23hydl/XAwxStuWGZov70b2daPBkllWomDG1mmCyJugHXzHjLn0
         Iz2RAgiPp+qYc8MXlH/Rqb51zTTn0dtTw//r6hrLEGPETXZV6sEIupdbvK+/b+2UhjTz
         SYjvfhQ4yw0y5TqgaZq/yH38DiJkTXmoLXZgAtLsxoaqNpDRLkpxYWg7rLEf2ISai77d
         5cGqLaCFeOgjX6eesG75igXTtZbl+Lu5IZK5yf0HPT0jeijIY8m+4h69tTqEfryK9mKG
         wZk4zxSMLph4I8esIrEYmA+7s3HiwUoG5HN0l+ckVNXxOsPgzLLIZ0s9lSGirQUt6K35
         +nIQ==
X-Forwarded-Encrypted: i=1; AL+hErGlCKglAK2Sh2JPEbxOApAzfwzV+1jkCaytXC//xjEYIYOgxtTQ0CtekRiecm0V74zjZAKti7Lw5Jo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGzNcRKxgiruiWQQWZM/nlpYYV2/ECXgBo4N/hXhfcZVPDaRUY+
	EHLYYr/zikVvClcwZoHms2VEGD622CzZXkD3iUejx4M5tHrkVNxUmWhk
X-Gm-Gg: AZFdTZf7sqXjd/eE9ECVnmqnYhrFIzdwHQXl3c8Z5dTFwsx0wf09eoT0YbcjC6+On37
	Sc0NIJD0sy/ct+JUzLtFJiI3mpDtgQcsGB8lOfCmJVgOm9XxxYcX3H7qWgR2d/EbJDpUuJZpJBK
	XSlS0Fk3U2roJt0pnbEmaUudIJXz1jh+Gc46dwmrf17NXlA9sPNncIsAZqK97oxgQSLH0N5amrW
	j/waXvWvDh5Cg75k9aWzcTiKPJRr4KvhoR5FdjqDCgWnbXuFprTY4jNLYKZ5a1bX2AhIRHjltli
	oH7h0LOepEhUYFyGKjL86VhqenAqaMcXaWOJ7E9ajE6Q3+XeZmS4TQJNriw6e9MxP9IN4/rNPDY
	lkFeSfNYJ5FxIFljXnRlfrQ/ph/mv4eK90ebS7K5jxCqiosirvb43OYk+ven4jrs1fOvFd0wYio
	TgENGCHNPMoULDwzwH0l0GJE4Ci96IPJ+4K/Eh7ozZS7uvKctKuYYs3oQ5y2I1RHD8kQMzd6LnZ
	4B9hku1p3hhQKxVdWA0ar6hjOPvxeu6zEsWWmviWoSD5j9JfMYUcRWPWHLp1nCvm+a3qizpuq4F
	7CWPDxdHoETD+I6Zvxy/WAq9RweWKn5vXeWaQHX7NMV6cbXURmMkGnEpBkWHEmdnupKAdOGY3U1
	AmUs/jVhN+hJkOzgXRqiY2335JsjXJfQaHs5GTjt3Tfcv3lsbpMfFuPXgtj4CHjAqIrBN3gn/EF
	ykJMu20CQ=
X-Received: by 2002:a05:701a:cc8c:20b0:1b3:a8a3:c6de with SMTP id a92af1059eb24-1b8ebdf260emr3446930c88.5.1797451336084;
        Wed, 16 Dec 2026 12:02:16 -0800 (PST)
Received: from mx0b-00164701.pphosted.com (68-181-17-225.usc.edu. [68.181.17.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12955554c88.1.2026.12.16.12.02.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:02:15 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] tools/sched_ext: scx_flatcg: Free the stashed cgv_node on cgroup exit
Date: Wed, 16 Dec 2026 12:01:45 -0800
Message-ID: <20261216200145.99303-3-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216200145.99303-1-alizademhdi@gmail.com>
References: <20261216200145.99303-1-alizademhdi@gmail.com>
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

Since commit a3a81d247651 ("bpf: Cancel special fields on map value
recycle"), deleting an element of a preallocated hash map no longer
frees its kptrs. free_htab_elem() only cancels timer, workqueue and
task_work fields, and the element goes back on the free list with its
kptrs still attached.

cgv_node_stash is such a map. fcg_cgroup_exit() deletes the cgroup's
element without taking the node out, and the node is still there
whenever the cgroup isn't on cgv_tree. A later fcg_cgroup_init() that
gets the recycled element finds that node, and flatcg exits. On Linux
7.3:

  scx_bpf_error (scx_flatcg.bpf.c:901: unexpected !NULL cgv_node stash)

Creating and removing empty cgroups, with the cpu controller enabled at
the root, is enough to trigger it:

  i=0; while :; do mkdir /sys/fs/cgroup/t$i; rmdir /sys/fs/cgroup/t$i
                   i=$((i + 1)); sleep 0.02; done

stopped flatcg on the sixth cycle in four of four runs. With this
change, the loop ran for 60 s (about 2,160 cycles) in each of three
runs without an error.

Take the node out of the stash and free it in fcg_cgroup_exit() before
deleting the element. Also drop a node found in a fresh element in
fcg_cgroup_init() instead of failing: try_pick_next_cgroup() can still
put a node back into the element right after fcg_cgroup_exit() deleted
it, which the commit above mentions as parallel users recreating freed
fields.

Fixes: a3a81d247651 ("bpf: Cancel special fields on map value recycle")
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index e08b73fb02..02b5658685 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -899,17 +899,19 @@ int BPF_STRUCT_OPS_SLEEPABLE(fcg_cgroup_init, struct cgroup *cgrp,
 	cgv_node->cgid = cgid;
 	cgv_node->cvtime = cvtime_now;
 
+	/*
+	 * A recycled stash element can still hold a node. Deleting a
+	 * preallocated hash map element does not free its kptrs, and a
+	 * dispatcher can put a node back into an element right after
+	 * fcg_cgroup_exit() deleted it. Such a node belongs to a removed
+	 * cgroup and is on no tree. Drop it.
+	 */
 	cgv_node = bpf_kptr_xchg(&stash->node, cgv_node);
-	if (cgv_node) {
-		scx_bpf_error("unexpected !NULL cgv_node stash");
-		ret = -EBUSY;
-		goto err_drop;
-	}
+	if (cgv_node)
+		bpf_obj_drop(cgv_node);
 
 	return 0;
 
-err_drop:
-	bpf_obj_drop(cgv_node);
 err_del_cgv_node:
 	bpf_map_delete_elem(&cgv_node_stash, &cgid);
 err_destroy_dsq:
@@ -919,8 +921,21 @@ int BPF_STRUCT_OPS_SLEEPABLE(fcg_cgroup_init, struct cgroup *cgrp,
 
 void BPF_STRUCT_OPS(fcg_cgroup_exit, struct cgroup *cgrp)
 {
+	struct cgv_node_stash *stash;
+	struct cgv_node *cgv_node;
 	u64 cgid = cgrp->kn->id;
 
+	/*
+	 * Deleting the stash element doesn't free the node it holds. The
+	 * element is recycled with the node still attached. Free it here.
+	 */
+	stash = bpf_map_lookup_elem(&cgv_node_stash, &cgid);
+	if (stash) {
+		cgv_node = bpf_kptr_xchg(&stash->node, NULL);
+		if (cgv_node)
+			bpf_obj_drop(cgv_node);
+	}
+
 	/*
 	 * For now, there's no way find and remove the cgv_node if it's on the
 	 * cgv_tree. Let's drain them in the dispatch path as they get popped
-- 
2.43.0

