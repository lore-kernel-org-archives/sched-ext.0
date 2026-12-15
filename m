Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338898;
	b=lHbISFUlIbKKm92iYgxlfTQdHwRGAxPChGn65/sRfvHXp4kLZAOb6BsH2ZHMJ674pF+3
	 hF4gul4jpKpUmmJMABccUVGgvUqE5EA0GNiHmK7/kopZ5XVrn8VACKcoor9ZuNgFSiKFl
	 QjRLtvSsQGNYRLRf0VSUZg9jYnGeXzLSEV2Dl6JIls8/XOvhh7s3MaHiWC9QBx+DL1Bze
	 GroKY8YcUnvm9hLab3A28Jk39/Bf3OzoSL+fCVkAnNKrXieQ4F2Y93rjk54KpOL9jY8pb
	 5ppCufiVh46pjtuPslL9FLlbKbtcMH+OLv922KZ8KqUyJViRtZmxJYLxeSjJWFts37g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YQIzhdOHbOJaItqmLzvDwVi6HAr/b6j8Fe/cg4r9FaU=;
	b=YP7hbxuCzb5A+V0ujQho42alEHPteWxoZM5PJftciGHvbJLafuG1pjKywC8SPEhWjS56
	 htVVS6xulp0x6ISVEoQuLgFfTpBAwAFhLmWOkWUseUnbBw1ra3TzOfFlDt7WtcdZ/IW3m
	 qy9dIupCDYICmth07kDj567t8lBGGMK0T10rpyujxuZ63/RuaH6P0feSpOeFAdTrhdBb7
	 I7Qkk+FhC8rbFuc5laRPbsmNC7/Nfp9of9PxYuMQ7y9B0JF6gwZH+WYGmGJ6FwJx9ScmW
	 QR+UXCG4ov+OmuhAr7jouLM76ql5msBZ4B+4QIFGJPvdNpiULQCHCNi3iCjWakNoHCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2UUy6Ro;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17399606A31F
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 12:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17399606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2UUy6Ro
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490b7266f7bso55352f8f.0
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 04:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797338896; x=1797943696; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YQIzhdOHbOJaItqmLzvDwVi6HAr/b6j8Fe/cg4r9FaU=;
        b=E2UUy6RosOWhbV9c7Q4oGVBRGqJ25j9BnBdEnWfIyOuj4Zh9DFI+S7nTzAlfhgABF1
         Tr6BC9B2va/MejLxpCFxBwaz1W6ru5xj9UZbhF4xjygzJd7vS51Yy7aIpJ0qfop0v7QR
         Lp3+CHQguO9j3ppEtvCLokAtIUdi87emfJqFxXZ2YJN1FDYG/fhsUWe+pEY/QAMh17BY
         5FaN3mDhi+5PRikYHeJTv3iSZseSa55hwEo0tw4zN8tKbX7jbIC/R+G3HEBuyHCZZZCx
         yB3rzSbiic3vQX13zR/G9RdR/9OkdB5TaZ5Wj6+1UaIuEo+flHW1dzja/oWvLIgXYFSN
         I/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338896; x=1797943696;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQIzhdOHbOJaItqmLzvDwVi6HAr/b6j8Fe/cg4r9FaU=;
        b=fuVneyCxUtlDy15LN9eKfg2brAmkPbXsZ1yfFKx2KXt9RGpg8zZIPM5S0zE6DaIQZf
         q4+jCBvFe/AypJC1nZfpfa3aarRHsanWPsk0etnQZNOKRnWkCJGcvEvJ7BpnxgJslfmH
         Ap1GEuJWH7ByCCUyG3i4JG/vGBJtRrZ0QG57IlygegHsgCAxtyYYxHDFtcT5JM4YH4HZ
         aMBFsw61IzyCGnqAoS7mNFCDI/c+GleaC7Lit2RZXB1jnyVv9zKQB2Ef2LuFrYCfHfQ0
         wA92RtwRlIIpXkONBkiXwQa3SG7x1oJ2uYJ3biBxgAa/vYxVYTNy3wHaaCu/Hc+3Ox8V
         wHrw==
X-Forwarded-Encrypted: i=1; AL+hErE4o8d4YqAFYsvFvtqYoPQm43m7p9cyqtM3FuGyJ80cODWhk3bTwGXP0vyL29yKKcbNJoH0jEF7O1I=@lists.linux.dev
X-Gm-Message-State: AB4q+uExqdHeDSTfYP/xcG9/Gc/eTdiu42PTLWQ+BQlM95H3IWbgmUkK
	ZvMTMVFYdJ/PMjO1mHB5s+KlfXGHVuDbfH6b5ZGO/co9/ggcOXNPCJn6
X-Gm-Gg: AZFdTZeZW596uRELfo2adva2PpgHRbUWPd7vyTLoo3CExYjv/SXEwQTd+eWoKXoFngE
	pvGLAEMcNN+rnnY3n2uJSiJQmjYOsckM0OqV5D/xxG7by0qOP6DBcCqa21W5T0Tk+Saqj59qLGe
	uJ959Pfs+GTvNn9snvhtheYTXsTeWAwWe9VPmiJ0dCy1F9ZRnxB63lONmXU5DrVsmrf9gKOYa3U
	dhdneG7Hu9TSjG3HCChpUrLdZfnXxHyWfPmzecsnsYz0/fPP1rFKvriripdzzhWXQhUN4VdL0pz
	yX7yJrMLJvjREZgfzZFD6FfXBA7aDT8NaFny0eTD3L+l13KSz8o8cTmH1YGlHYAg8ebqg7FdUeA
	dFdOUy6XygQXrs/aviAibreuaYJ1h5HxTlEsRXDTltf5BktoYZ8BF8Iy7yqa2DgOXN3kGPcsiZX
	Lz1gR+0j5b94qCnaftfz3jXx9XrbNRnh9NM9ekw6Wx9SJI4hO6Qhtq5+wlwTPg661X3D+FIvMzB
	vE2TPkX48tk29sEP45euGNne4WBGBXUUYEfeFE6SNlWrFhdwJClosIMNz8UiRoqy5nc7JUy9B+K
	P//2HR3o2nhJUoZEg2IQXMD74eJcg0155Ng6ixMEORRLumglyFc1HWYTNRn5IY2LhQHnCCR3vnE
	t/z+5nNJMis57G2q4Dfja1sg=
X-Received: by 2002:a05:6000:3112:b0:48e:5d5e:c27b with SMTP id ffacd0b85a97d-4e3e4113360mr22846404f8f.6.1797338893947;
        Tue, 15 Dec 2026 04:48:13 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95802edbbsm3787033f8f.0.2026.12.15.04.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:48:13 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:09 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 05/20 v4] sched/eevdf: Reset lag when waking up on idle
 cpu
Message-ID: <ayExeq9UAtv8jdDf@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-6-vincent.guittot@linaro.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211141119.1442608-6-vincent.guittot@linaro.org>

On Fri, Dec 11, 2026 at 03:11:03PM +0100, Vincent Guittot wrote:
> When several tasks wake up simultaneously on an idle CPU but their prev
> CPUs were not idle, their final vlag will depend on the enqueue ordering
> as the first one will lose its lag but not the next ones.
> 
> Reset the lag during the enqueue if no fair task has already been picked
> and set as the running task.
> 
> As a typical example:
> - CPU0 is idle
> - TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.
> 
> Depending which task grabs the lock 1st, the behavior will be different:
>  - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
> be picked 1st.
>  - If TB is enqueued 1st, it will lose its positive vlag and both TA and
> TB will have 0 vlag when eevdf picks next task.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> ---
>  kernel/sched/fair.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index b0bfa5d98760..be48bca84081 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -939,12 +939,21 @@ static __always_inline
>  void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
>  {
>  	struct sched_entity *se = &p->se;
> +	struct rq *rq;
>  
>  	WARN_ON_ONCE(se->on_rq);
>  
>  	if (unlikely(se->vlag == 0))
>  		return;
>  
> +	rq = rq_of(cfs_rq);
> +
> +	/* You can't claim any lag when waking on idle CPU */
> +	if (rq->curr == rq->idle) {
> +		se->vlag = 0;
> +		return;
> +	}


Shouldn't we do this when there is no fair task in the rq? Instead of
looking at this? Let's say we have only an RT task TB in CPU0 and TA is
waking up there.

In that case this is false, so we don't reset TA's lag. I think we
should, no?

Ugh. I'm going to lose my mind missing too many things in my reviews in a
row :-(.


Thanks,

Kayra
