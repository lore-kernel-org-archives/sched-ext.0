Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697265;
	b=cjTYxjGZMaTorGjr3bU8dZkFpL3TqIH6JAVPOuPwXXF+iNrJ3poa2161vbKnvd0rtmDi
	 qSQ55aGrswaG2YY9lxr4omGaTQNsSEK1hBHOq7LzdF69Si7/lfq4RVxxHrtgC/fS0g3o7
	 Wh0/zH0LMDyJp9Y0u0aWvEPk7T6g2/8GbobhP38R8bY7cq5JgNv3Ck5Ds1uzrRquFlYRu
	 w1GOQ69uK5S/oihXAteXQ3wQwzPYjrfNJpN4YuPKVetvDZhGuvvKqC80ENB4zd2cYChmF
	 ak34oPPcQLWDZDU2gCb6Q95aSBYuP0tLtvH+0rMZtOoS8u4yXCZ7DHkK5vDRAtPwLPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697265;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=S6JXfvPTQEnELnWpO2b6Qi/Ab3YeNHIXzUoQSdQTtBk=;
	b=cEiwBVGWWJ6R2EQYRE9mEKJhuCnk2uj64X1rvwwGBY21MmLAEzPoOAaaXQQ4vxwx2H6O
	 ockZAnK+n0igkSkkekvmYCeMLdBaX/4CZt4bc5R3J8Hlc1/c2wFgsab3c2tS4G4ufJk3w
	 NtSz9k//eN3Pf+Mt6h0i9ilJKjnn//uRSaiwYZPU15TMUerGUxgUtANKodo7xh6/QzGby
	 a3SXlWkYIHmYl8Bagra479N4wQgCWyAc8HtqVwGZJakTKpymaUjyXPG1DjCRZYJEGqGH2
	 vmo2Ovnt6DKUsZkZBlE557PLCk+evSkHt+rvM89/XrFZRhtSbGppm5qmlo/3HlzX0eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eI98QLzu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF69F606A32F;
	Sat, 19 Dec 2026 16:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eI98QLzu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4312E1F000D9;
	Sat, 19 Dec 2026 16:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697265;
	bh=S6JXfvPTQEnELnWpO2b6Qi/Ab3YeNHIXzUoQSdQTtBk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eI98QLzuyjHDDvSH37el8IoGmmusx2PdHc7gCh9xagy9AqNvu+h7eNyzU4Yj9ZcD1
	 Xg49YGcdayIhw9dkjBL5tjxF5065ZPDODNfOzaPhJqE4vP7+pvnqAZxUv0VP93ANpB
	 Lc1TYira6QId1XZzH+D6PMuoQ/mcgIovkKPqgEb+Xg1K5iK33IiuBXToStlxym0FrE
	 b3SabExdljKQwduji26dg1flo8tM5dG6oIw4UQWpy6s1OjYKavWDq9htmkLpHTkEWE
	 cZTDaeOquA9JqxPWEjlYAd5mmGPPSec/T6ch++8qWY/kdc4j5faNBEGhzSDWFLT9iy
	 GTc9aAC2Z9sTQ==
Date: Sat, 19 Dec 2026 06:21:04 -1000
Message-ID: <ba9ed5345e8417fb01e8247af0187029@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 sched_ext/for-7.4-fixes] sched_ext: Keep the PM bypass balanced across root replacement
In-Reply-To: <20261216232109.2625703-1-arighi@nvidia.com>
References: <20261216232109.2625703-1-arighi@nvidia.com>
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

Hello, Andrea.

On Thu, Dec 17, 2026 at 12:21:09AM +0100, Andrea Righi wrote:
> @@ -7792,6 +7803,18 @@ static void scx_root_disable(struct scx_sched *sch)
>
>  	WARN_ON_ONCE(scx_set_enable_state(SCX_DISABLED) != SCX_DISABLING);
>  done:
> +	/*
> +	 * @sch is no longer visible to scx_pm_handler(), so a POST can't release
> +	 * the PM bypass @sch holds. Release it here, or @sch would stay bypassed
> +	 * with its bypass LB timer running until it's freed.
> +	 */
> +	scoped_guard (mutex, &scx_pm_mutex) {
> +		if (sch->pm_bypassed) {
> +			sch->pm_bypassed = false;
> +			scx_bypass(sch, false);
> +		}
> +	}

Is this necessary? A disabled root staying bypassed until it's freed doesn't
seem harmful and AFAICS already happens when enable fails after turning on
bypass.

> @@ -8951,6 +8974,18 @@ static void scx_root_enable_workfn(struct kthread_work *work)
>  	 */
>  	scx_bypass(sch, true);
>
> +	/*
> +	 * If a PM cycle is in progress, the PREPARE bypass was taken on the
> +	 * previous root, if any. Take it on @sch unless scx_pm_handler() did
> +	 * already after @sch was published, so that POST stays balanced.
> +	 */
> +	scoped_guard (mutex, &scx_pm_mutex) {
> +		if (scx_pm_depth && !sch->pm_bypassed) {
> +			scx_bypass(sch, true);
> +			sch->pm_bypassed = true;
> +		}
> +	}

Wouldn't it be simpler to take the PM bypass where scx_root is published, in
the same scx_pm_mutex section? Then a published root holds the PM bypass iff
scx_pm_depth is non-zero, ->pm_bypassed isn't needed and scx_pm_handler()
only has to act on the first PREPARE and the last POST. Something like:

  scoped_guard (mutex, &scx_pm_mutex) {
  	rcu_assign_pointer(scx_root, sch);
  	if (scx_pm_depth)
  		scx_bypass(sch, true);
  }

and in scx_pm_handler(), under scx_pm_mutex:

  case PM_RESTORE_PREPARE:
  	if (!scx_pm_depth++ && sch)
  		scx_bypass(sch, true);
  	break;
  ...
  case PM_POST_RESTORE:
  	if (!--scx_pm_depth && sch)
  		scx_bypass(sch, false);
  	break;

Thanks.

--
tejun
