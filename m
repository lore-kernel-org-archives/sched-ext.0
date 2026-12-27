Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333445;
	b=M6ylGeV2OGpIpRwL2xuEy4EjlGi4DQc29yQKwHX+r38RrZhd8SOBhof1wipD3nndj3w6
	 EzO34nmW++/x+AesnzdFmbbE3IJIfIg1lYqlPidVEek6mi3L64w/4rA1T0k2kdFtER0NP
	 TjbCcG3M+DoCWQox4vdqZF7K6R6+0colQcAjzb4BOOzfpDZAepNRxJzSc/K6vTgfdfAhM
	 qqU7kQ1f+XIjK3saqfi2I/WE+hJuaDr3niagzw7Ne76h2Gx6UcUBgQPrVjH3bzPgDY8IX
	 HxItR2B9byS4Z/hCB6UN5wcsUyxPeV3QQkIqzx6u1q7UF8PoYkp1xebDdqWf0Svx6fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=09T09+ieaQgihXGJV6oNPD4GifE4LRspOM905KNl02Q=;
	b=cBUPXoGDw8cwENt+G8m+87p42o1qotHRmQCNoQulHpo7Vp6/2VQccZut52ZNfXTis2cK
	 ObN5TiZbgDfPSlknPzTm0T9PI19qQop+THHA9LcrFOnFb2iqnWzQjNom96IulWea8qa1H
	 rHNCtP01JMxtAHUSH7rx1abm8M1NJGmIkArWz22IRCzYv7OEjDoMmLBVXfd/+e2KKrPaG
	 rseOfFejxSe778PWlh44nraE+igzFvePpp2rToWF5D8Onzsq2CQs4KvL5r2llbCtiiHl+
	 Qm/zXco9oc5eODZ72ca9zR05JnKHXEKCtmcjZ4k97OMs7KLeMLXux9udre7zAcczNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FR7d3wYF;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3413606A68D
	for <sched-ext@lists.linux.dev>; Sun, 27 Dec 2026 01:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3413606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FR7d3wYF
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa42d64daso7142041eec.0
        for <sched-ext@lists.linux.dev>; Sat, 26 Dec 2026 17:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333444; x=1798938244; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=09T09+ieaQgihXGJV6oNPD4GifE4LRspOM905KNl02Q=;
        b=FR7d3wYFdmiVNixSRB6YTZMbkukokDNLfraMxu4uQS2eynrf/XHqHt5x4NO08N7QA3
         UFINlk4E0r111c8S5QMkLLDBgcYmOvwgbLXX+EpQ64fxRk+y2FofKBtf3NoyrjVAgphR
         EtbHqQl6KUku4i1C53s7OHlJ8xj0kIMnOSjxbG/G49Y7h78CBtuJuPanf5m1l0aGtojD
         KDZIgEyx2QdhoXDek3zfAH/YxJT5+swIWPInjFJZ4CblWR9VZdzsB7i/mT9YkSRE9Wdf
         vemiMYYTXhGjpDHrsHcO7ISU3y7galfgQnwepQBd34N9BRJxRI4iYWmhR9GWRGRht9HJ
         5i5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333444; x=1798938244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=09T09+ieaQgihXGJV6oNPD4GifE4LRspOM905KNl02Q=;
        b=2hpPMc2HUMbA7yOS0WB+rtCphA85Bxw0AKpF0yiiDtPQwYuBlpwOMEzuriFx5YKBZ5
         50zWA1XN1Gh7Vq8+H0wlML8ZwKe5iVD7mAYNycTGzhBxHDi2SQKftrylDDpSHyFmXtZM
         ROyszRq1wJN3zq5jlFxF8gA1fmiYXmW5oVTspJRigxU/jAv5fvez8pB8Arxzz9tf5iPm
         VeDMBHBA4clOehGhHwv3J/pPcBQwckjM33Uq0s55EA65MDvg1WSxT7kJG9MvVR0spxF4
         +AfiGbq8qVAUj0du9weBgSywC2yFNvqfgEM1B4bd7tIQ/hVZM7MEATKhz+AnNSxBlnXV
         ELsA==
X-Forwarded-Encrypted: i=1; AL+hErEOKuo8IO9cvLLiGAt2zuk+i1bNFRb1IA1DpRPVfhSUtOKe8BjaF1FwMVZx1nSveb4EWNfUWrMljaY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGt397RsqxL5ykfKds2gnIeMfrULhbD94Z2Ah+mCAZSr/EDfH81
	jTIiPwV6KKadiXC+hlwwXfLiVxq9QBsVI6egBzSpvDHk3zHGXKqgMfTs
X-Gm-Gg: AZFdTZfxy4DN/Sgn1gFWEAPXEAiFAZ8BlKJ2rc2OPn1WYIzwDbmfYc/DIjpFl4U9vSj
	pXzGgrXa7KbDjNWiZRQ9IaM2BPtZxUWBFb/80Kw01NMM+Cn8cUpiElLktCMOQQi2sIOQpOuGuvf
	RZUi4PP+wJ6Ihok+8vFJw/m6sxlQE65aXCVMXce9hVdUYcLX3ovJNElMP7TKFK5WDSQ5krLegq5
	ogZlLRDz9FfAXdy0vKB0nWXQc6ahWoLcoFYRqiOejDFnMne8DkNSUNJ8NwBcQ5hYDMKIUZom62w
	I0FF71f/cBKfyLNfR7UsymNgwGjEjuc4XX02VZrjLzWB0vD1NkzJkPcbZk1NSJJ0Pdqr93+0X/Y
	ZiUUBA5yGgYXm46GRbhxeaMm08QgS/jTMmWFl332NgpX0j+FDXO2IO5y6GYym1jwGIcoGHQLZTo
	zB42BsMX+Ude49GRWT5cAvfvfZN39/XJ3+BNIOwczQv+eE3vNtX+1hPKF8Zqzo2w7L77FY3lVRU
	8+ogY7ZO3O72dwQ89b81BJDXLX5EEcsL61Vg+X/2ExephodTpr3Mxvemb1CKYbXkSilMmtxr7HP
	clw8+CCFtDerBai9TN1fs7VH0FgVMHpibrWLfz8XQAxmfcEwJyX1mLbg75xUKRdgcqJUuObl3XV
	QY8ZMNObEwKEn1V+52aFJGGzr9TRgV8l7CM/I
X-Received: by 2002:a05:701a:8149:20b0:1b7:796b:290a with SMTP id a92af1059eb24-1c9b3831faemr13355421c88.1.1798333443882;
        Sat, 26 Dec 2026 17:04:03 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm77334295c88.8.2026.12.26.17.04.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:04:03 -0800 (PST)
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
Subject: [PATCH v2 2/2] tools/sched_ext: scx_flatcg: Free the stashed cgv_node on cgroup exit
Date: Sat, 26 Dec 2026 17:03:57 -0800
Message-ID: <20261227010357.231-3-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227010357.231-1-alizademhdi@gmail.com>
References: <20261227010357.231-1-alizademhdi@gmail.com>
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

stopped flatcg in each of 17 runs, after 5 to 296 cycles. With this
change, the loop ran for 60 s (about 2,160 cycles) in each of three
runs without an error.

Turning the cpu controller of cgroups off and on again hits it at
once, as that runs fcg_cgroup_exit() and then fcg_cgroup_init() for
the same cgroups. With two busy loops in each of four child cgroups
of /sys/fs/cgroup/t,

  echo -cpu > /sys/fs/cgroup/t/cgroup.subtree_control
  echo +cpu > /sys/fs/cgroup/t/cgroup.subtree_control

stopped flatcg on the first try in two of two runs. With this change,
three runs of 30 tries each passed without an error.

Take the node out of the stash and free it in fcg_cgroup_exit() before
deleting the element. Also drop a node found in a fresh element in
fcg_cgroup_init() instead of failing: try_pick_next_cgroup() can still
put a node back into the element after fcg_cgroup_exit() deleted it,
which the commit above mentions as parallel users recreating freed
fields.

This doesn't cover every reuse of an element. If another cgroup's
fcg_cgroup_init() installs its node before try_pick_next_cgroup() puts
the old one back, the dispatcher gets the new node and still reports
"unexpected !NULL cgv_node stash". That race predates the commit above.
The dispatcher, which runs with the rq lock held, has to stall between
scx_bpf_dsq_nr_queued() and the xchg until ops.cgroup_exit() has run
for the cgroup and another cgroup has been initialized in the recycled
element. ops.cgroup_exit() runs two RCU grace periods after the css is
killed, so the stall has to be long. Tao spotted the race in the code.
I could trigger it only with test code that keeps the cgroup on the
tree until its css is dying and then stalls the dispatcher there for
300 ms. Describe it in a comment there.

Fixes: a3a81d247651 ("bpf: Cancel special fields on map value recycle")
Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 37 ++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index 9849306..29956d1 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -718,6 +718,14 @@ out_stash:
 		bpf_spin_unlock(&cgv_tree_lock);
 		stat_inc(FCG_STAT_PNC_RACE);
 	} else {
+		/*
+		 * If the cgroup is exiting, fcg_cgroup_exit() may already have
+		 * deleted @stash, and fcg_cgroup_init() may have reused it for
+		 * another cgroup and put that cgroup's node in it. The xchg
+		 * then returns that node and the error below triggers. The
+		 * window is narrow and flatcg is an example scheduler, so the
+		 * race is left alone.
+		 */
 		cgv_node = bpf_kptr_xchg(&stash->node, cgv_node);
 		if (cgv_node) {
 			scx_bpf_error("unexpected !NULL cgv_node stash");
@@ -898,17 +906,19 @@ int BPF_STRUCT_OPS_SLEEPABLE(fcg_cgroup_init, struct cgroup *cgrp,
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
@@ -918,8 +928,21 @@ err_destroy_dsq:
 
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
