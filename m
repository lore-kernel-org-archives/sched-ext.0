Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398628;
	b=wlwnjCdeUTfMHP2sQk/pNpq2Dm40PLzcLiNtToJAiWHg6A4x/DD1V5qCHdqo6C2FuiP2
	 Th0KfdkcU9jmO1dtL1Ynf5IoMnJzcq9HZ17MRyggbHnZgWjuxWuPyuSqS+RFuOdeI9zWz
	 xQ0G5rUw8OduNhwYhxNUj3Pcnbu/1iDIf+pe1DEunrVVkR7F4u4dscM9gmxzf+A2Iol3m
	 XspU0YZFnvQdQgc9fkEmra8ZOAA2jGz9L2KevqUy8G43t+ANiE35BiCUQCrQ86GvaysVK
	 OXXD0jb2UiMWxI3Zh304b8tGbi03KmVbuB0PB5Con8nQCOcfeSHlcaCWdD+SuChhsjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398628;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HfK/jojL3I8NJ+Zc64d+4+SMO1MJxGa6WUA13EuhnbY=;
	b=yC1pNpdwbcdfxXAdms7KLKLMDKv9ZFe4yQ2l8nxTsxxmdSqcWI3aTv1hIlKMWjW5RBJg
	 3yx1zbvrjMiCxHAqMqdMBoDGZ9ady46WbSkvpCW3OuC7lOR+HA7fWeQunUCxoOr/nMu2Q
	 BxZV+cY/2lm4u32oNfFlYq+ZYtMYxCMd65afiE0hhKGrvthC2xP49lPrVr5/9iy1nUVEV
	 gwXKFoRUWXvLwriYnS0TFSk7fkeZ3W3S57TrkiLP95BlQhUZQX8I4sOKHwQPnMbHlePPJ
	 I6pVHiOj31BsXYXRDpo/vLSHdXOB/oN1FHx5cEOeLBrVJlzb76dLrq87qdqwHbTwiXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XVO8VVA/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2494606A32C;
	Fri,  4 Dec 2026 15:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVO8VVA/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 119411F00934;
	Fri,  4 Dec 2026 15:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398628;
	bh=HfK/jojL3I8NJ+Zc64d+4+SMO1MJxGa6WUA13EuhnbY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XVO8VVA/lLYlnyJxR6E2W1YOuOz7nILRuck7op4cHQehri5IOUuoLEnMiGCHWWKo3
	 dRXgFWtNBIAnz4BDFurOPyRF1X5z5/Nw5Zzf6tPL+T/zGQHx40MTQ9yB5uiADc9XTK
	 xgG2kN2rfgR0mbfwznVMlHcRkE0RswR+Jag4M/BP0eVEC+8vQeQJvTLdWJaYoscEBZ
	 zxw+qbjs0lcfmie6T1x/65kYwsrsHxUsfRrn3SaR+i+pK+2RFZkwMsFmE1dB0W6941
	 1DB3sYl6viCqd1HModvXgAzxkrCNMGc95tl1XTRm804nodbgSYhoVf5eDdND+TgmdX
	 sZMU5lEItKh+A==
Date: Fri, 04 Dec 2026 05:37:07 -1000
Message-ID: <6aabb6d7293b3ecd8a6eb97edff93d92@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 sched_ext/for-7.4-fixes] sched_ext: Don't skip NONE tasks in sched_ext_dead()
In-Reply-To: <20261204091840.14930-1-mason@kernel.org>
References: <20261204091840.14930-1-mason@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Applied to sched_ext/for-7.4-fixes with the following changes:

- The rq locking in sched_ext_dead() converted to
  scoped_guard(task_rq_lock).
- Cc: stable@vger.kernel.org # v7.1+ added.

--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -5032,9 +5032,6 @@ static bool task_dead_and_done(struct task_struct *p)

 void sched_ext_dead(struct task_struct *p)
 {
-	struct rq_flags rf;
-	struct rq *rq;
-
 	/*
 	 * By the time control reaches here, @p has %TASK_DEAD set, switched out
 	 * for the last time and then dropped the rq lock - task_dead_and_done()
@@ -5070,11 +5067,11 @@ void sched_ext_dead(struct task_struct *p)
 	 * into ops; transition to %DEAD so the post-init recheck unwinds
 	 * via scx_sub_init_cancel_task().
 	 */
-	rq = task_rq_lock(p, &rf);
-	if (scx_get_task_state(p) != SCX_TASK_INIT_BEGIN)
-		scx_disable_and_exit_task(scx_task_sched(p), p);
-	scx_set_task_state(p, SCX_TASK_DEAD);
-	task_rq_unlock(rq, p, &rf);
+	scoped_guard(task_rq_lock, p) {
+		if (scx_get_task_state(p) != SCX_TASK_INIT_BEGIN)
+			scx_disable_and_exit_task(scx_task_sched(p), p);
+		scx_set_task_state(p, SCX_TASK_DEAD);
+	}
 }

 static void reweight_task_scx(struct rq *rq, struct task_struct *p,

Thanks.

--
tejun
