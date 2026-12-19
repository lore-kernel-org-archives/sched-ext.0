Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693365;
	b=pgTl+iBEc0bcPuZMH+wjP9xiONHWGjCIDKaaJYzluUCvXvziQP5Rh+zQoG5VSZNM3nrW
	 SNSC3LfvyLIUyieyVEWLoU/Z6vxK9mSp/PZjbLSF+n9KaN7vUhot/ZKe52wUYkY8V1iJT
	 ShaErf6sWU167LbpDZycAdzZYj83ebn/70/O3U/omwcIaS4Y04HsH7tHCvwEC68eJ6mkw
	 cjz5jqeLluFKiPsSX/OVt0OHXag/TZPyUle2/U2/1hEj6GkezpF5ui4njVKUeo1iGSqJb
	 +gN57EBlgbR4ah7CMoN24PdUqjz9pkspb71Gx8bFmHzCRPSbELI1iZyGD1wmQyPScMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693365;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y58eRscUjrIpUvhNw93ga7Z7wP0+uWSi121UQwrbosU=;
	b=0CjbTkKqkLk1mbMuqK7KRPsHOv8ZeH+M2ljwV/QKQXj32n/T91yRBIT82Pi79VxSndbA
	 /rNImfxZ6SXXIqY0bXvmwu+BDWduavb28O5+S+Bb8m0vTpCgXXun8hIkGBJcEMpz5EvGu
	 D6zNK5cEZxLytOHzBVLHUtTZ03BGeN5aj4V0iBo9yQ21ozjq9e/jJmdukP7KciPyTn2wt
	 +rmNoHKAvCE4AW40WVLmSpMamTHD6VQbCjqHErnhmilGtLnTiRSaGWXR1HhR+9LfeTmor
	 GWMndd+oxn7lG6DscvmSwv7hJgds8JAE7hOm0J+2vIvc9YvYhGPVjDcn/2Dq7Vizxvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nT9Eng/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082EE606A32F;
	Sat, 19 Dec 2026 15:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nT9Eng/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC6341F000D9;
	Sat, 19 Dec 2026 15:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693364;
	bh=y58eRscUjrIpUvhNw93ga7Z7wP0+uWSi121UQwrbosU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nT9Eng/UvpBgSjhyfIvkGHiHx94MFF/8TM+gH4EgziRMJNHBsGdfkrFSrWUXYbax2
	 tanJGVfwOKYQirWT998WXuq3OL1/2XfQG++W4s8UDNaLByskcATqrwBOwv3DmeVogy
	 o5PAB3zNrrLz9A/9fEdQK3xj+dhqabEqWpM6ZTqIPtkJOHEXQKYtS8VkTVUUWhCpxi
	 FfscPeTwlMHNf0igYhsUwC4y2RFSs8jQ+cUA7tCTGeWQZ07kngvRrAiHj1jcZJil+s
	 dKrooQbFjPA12fzt/qZ/t6fWY3iKB9TTBg60mRMv76fBMZACsmYoaqY0CgVWo8BZTR
	 woCe1+EQlLWJw==
Date: Sat, 19 Dec 2026 05:16:03 -1000
Message-ID: <614350aefe3b6c1aefbc15922dddc029@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Kuba Piecuch <jpiecuch@google.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 4/5] sched_ext: Drop the IMMED reenqueue on wakeups from wakeup_preempt_scx()
In-Reply-To: <20261209164840.1867875-5-jpiecuch@google.com>
References: <20261209164840.1867875-1-jpiecuch@google.com> <20261209164840.1867875-5-jpiecuch@google.com>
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

Hello, Kuba.

On Wed, Dec 09, 2026 at 04:50:31PM +0000, Kuba Piecuch wrote:
> -	if (p->sched_class == &ext_sched_class) {
> -		if (sched_proxy_exec() && (wake_flags & WF_TTWU_RQ) &&
> -		    p->is_blocked) {
> -			struct scx_sched *sch = scx_task_sched(p);
> -
> -			if (sch && (sch->ops.flags & SCX_OPS_ENQ_BLOCKED))
> -				resched_curr(rq);
> -		}
...
> +	if (p->sched_class != &ext_sched_class) {
> +		if (rq->scx.nr_immed && task_current_donor(rq, p))
> +			scx_schedule_reenq_local(rq, 0);
>  		return;
>  	}
...
> +	if (sched_proxy_exec() && (wake_flags & WF_TTWU_RQ) && p->is_blocked) {
> +		struct scx_sched *sch = scx_task_sched(p);
> +
> +		if (sch && (sch->ops.flags & SCX_OPS_ENQ_BLOCKED))
> +			resched_curr(rq);
> +	}

Can you keep the two cases in the order they were in? AFAICS the swap
isn't needed for the change, and it makes the diff harder to read.

Thanks.

--
tejun
