Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691423;
	b=DgHD9QjA9eEF80sR6tKQelRHv9SJWaWIRhf3la49+F9d2xs/vwaubbmPRB8gPncW90Cl
	 p0R1ec0K6sxxaF2cdXGP66LQkmKe0dWKZJVaAdedFRvAWmXRF+2P1yOWX2SzSAgGuSELL
	 X+fe+rZ1BfgiBuS9ENpqt8DoxO+fcY3kO05biLRglzK6EkUmmk1+9JzNblOCYrBI0gBr2
	 K6mrD+OsPX076E41b65WCC8TZHVZ0kRyO1EB+gd/8ro2ZP6PSalUxjY3PNiDkf8cysZkP
	 CQZcPnyL3gUBhv3fINY/cI8mlALigTKPdgIpm+hYeN9EwOFkP8MPg1yg0F9qxD+KsqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691423;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xkOje4nBMyjyhozYD4lyAnwlcoKeYnzPFR40Ju8ku/4=;
	b=nH0PTlyrfsgfThlkDcoGxMPdUKVDXpYOKIIumf5MZE6kuCN0rV6Mv8/ca+P1LWbXeF0N
	 mJGfkP41I2XtQpJSjxyDRWs8ufBh+TtUypS3kI5UqK1lx1YD7v1Ts1NcOJLBQgsmvW1Lf
	 9TajblS44rPq7s4/3bP87lynHQc/bngScXKKuX0AcEkJYevkTK8zfPsrwbOkZevk1OYUH
	 ZHEb3FFjWbDPB5WCjA4Nnxay6mAgmgiutNedfH5t4/26DQMOMpoiZJMt8mAG+VcsOkiGr
	 2qhA1P41PT/VR3lsP34N1CI1CtY3/oYERWK1Mcvjkepab5ohsqSXtM4CTkyC0inaAxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EESqRAff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B50606A339;
	Tue,  8 Dec 2026 00:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EESqRAff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52E331F00A04;
	Tue,  8 Dec 2026 00:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691422;
	bh=xkOje4nBMyjyhozYD4lyAnwlcoKeYnzPFR40Ju8ku/4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EESqRAffJr5L0v2YB85YVqBrxwx1y0JiCbZ8emXKps/OXLNWYLb/iTzFeshZyX/nw
	 IKaIVKtFwaqCxghTPp+x4LFbesmcpE/6wgIYWGqEOdh5L/hlz4/K2tbtv4ebHt5kSS
	 FiB9Sa5tZeRV/st9P1NB+UR3NI1LxfowGdwAZmS/7WY0A+3GofYXCT2VOIL953QoOU
	 DzNAHZfhubFqxJx0JtT28ru/QJCzqrXCLGKsYrDq/QR87RPsJonKQh6dk6q7oGXdtg
	 M2GcrhNGUWbGn55HBWzCq8vJQnu1of9WzIsqxX5r8AiAFH9xbPon64xF/T+6Gaj/Gv
	 UQaP0yfGjJy/w==
Date: Mon, 07 Dec 2026 14:57:01 -1000
Message-ID: <de52814856da3287b353abc48ca64358@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/6] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
In-Reply-To: <20261206053728.2026272-4-changwoo@igalia.com>
References: <20261206053728.2026272-1-changwoo@igalia.com> <20261206053728.2026272-4-changwoo@igalia.com>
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

Hello, Changwoo.

On Sun, Dec 06, 2026 at 02:37:25PM +0900, Changwoo Min wrote:
> +	/*
> +	 * Not in scx_reset_task_fields(), which also runs when @p leaves the
> +	 * ext class. The value stays until @p leaves @sch.
> +	 */
> +	WRITE_ONCE(p->scx.bpf_priv, 0);

ops.init_task() should be able to set the value. @p may still be on another
scheduler when ops.init_task() runs, so the value would have to be staged
and then installed when the ownership switches. Maybe
scx_bpf_task_set_priv() can stage the value when called from
ops.init_task() for @p, and scx_set_task_sched() can both clear the old
value and install the staged one? That'd also remove the above comment,
which is a bit confusing.

> +	/* Fast path, rechecked under @p's locks below */
> +	if (!scx_task_on_sched(sch, p))
> +		return false;

A scheduler isn't expected to call this on tasks that it doesn't own, so
this only speeds up a cold path. Maybe drop it?

> +	locked = p == current->scx.kf_tasks[0] || p == current->scx.kf_tasks[1];
> +	if (!locked && (scx_locked_rq() || current->scx.kf_tasks[0]))
> +		return false;
> +
> +	/* If no lock is held, pin @p by taking its locks */
> +	if (!locked)
> +		rq = task_rq_lock(p, &rf);

select_cpu_from_kfunc() has a similar test. Can the two share a helper?
I think the rule can be:

- From an op called for @p, the lock the op holds covers @p.

- With no lock held, grab the lock. As only the ownership has to be
  pinned, p->pi_lock alone should be enough here.

- Anything else can trigger scx_error() instead of failing silently, as
  the caller can always tell from the context it's in.

select_cpu_from_kfunc() currently tests task_rq(p) against scx_locked_rq()
in the locked case, but AFAICS switching it to the above should be fine.

> +	/* The sched owns @p from after ops.init_task() until ops.exit_task() */
> +	state = scx_get_task_state(p);
> +	if (scx_task_on_sched(sch, p) &&
> +	    (state == SCX_TASK_INIT || state == SCX_TASK_READY ||
> +	     state == SCX_TASK_ENABLED)) {

If scx_set_task_sched() always overwrites the value, I don't think the
state test is necessary.

> +		/*
> +		 * Lockless readers may dereference @priv. Order the stores that
> +		 * set up what @priv points to before the store that publishes it.
> +		 */
> +		smp_wmb();
> +		WRITE_ONCE(p->scx.bpf_priv, priv);

smp_store_release()? For 32bit, how about just making the feature depend
on CONFIG_64BIT? That should take care of the torn value concern too.

Thanks.

--
tejun
