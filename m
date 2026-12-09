Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831186;
	b=BkTMJAbl01YnPdA3X03yv6sik5IHQHof6I/xnCgWa6/rPxxKKU7x/w/t//5LVO2f92ba
	 avuju/+XIOBGXectthMsfcin5SXrcQhOKTpleXXGZDs/J7fLS+634hpROFMBj1+8saUJ9
	 jOQL0/1eMYokM6LQCRiWpUJv2FvEQWrAH4Ip3R5VE2M706lEajoegDm/HjYscerqcNkFk
	 sgDb+jRAKTxPAPchCQsKRGTcYhZanLm/75QhcTb2I0rEr5dI1QKkWrmkhpXjJ5yry+3Jc
	 tlhn7MWSFXyCOZiD+ef1XLJxDyhtjIAKp2/qqVuGhmk5O3/yl4/MXhCBCXu/wYNcY4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831186;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ubQQ69YJUWvgUBWWGSiqWTHcUYJV940WPPf/iwNk9VE=;
	b=Hm+GH5dg60EVXy+Gfj74aqCsGPdGZsHLYly7Zf1UdM6a8LG0rvbZR7ydt2hgVrmxO/W+
	 2+AYHcAVQJiGUo7FgQuM5/IDR3CPZkg0PnJskS1nH3dC7dnR1DXs/yCOvtMOxuHBMpd0p
	 a+EtNJ7WijbSA2QSIQ5NEJg7EJ7+faMs9SLg4ozC0gmDp0vNuJr9TAqx1zWx5T712X671
	 xt/TRP7UtVgTki7qjgStQVd6KxnRUu169QEI5rRUGt1Yn6S+y2tuL81+nPL3c1UlKBg/B
	 p77eFLt+WItdwIOK6IZDS/GOROlW5MGRz75qCq10X/KMXFG6tVjl44Hr8jMv1lCVEFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=hfwXwDNV;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC39606A336
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 15:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC39606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=hfwXwDNV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=ubQQ69YJUWvgUBWWGSiqWTHcUYJV940WPPf/iwNk9VE=; t=1796831186; x=2112191186; 
	b=hfwXwDNVCC2BTL5s1PeOjqhMHDDsTAyLJwbUlDXFz0d0LZpm20xiagyMGN21PKYpAHk4XN1ViAM
	2XcWN039CankABrGDPp2VNVa5BIa5sshLi9z3ZgqXqQqs8xqpVa9iJh+s9W5tCPvVHuKQK+kfIRR3
	Y+3cKjxu+VpZ7nEorKwsrhQ+i44qC2nrRuIstlK3rW5PjT293g/uH04ZFNZ1EYks7vG7u+bTsKuvv
	KCnfr8ptVzNGhPy9w/hFnOkZL+MuDtOavh0JsQU4+yypJO1gYnPJQ8a935ddBubDqICiHSzVge8fd
	E8WFYmdknSe8v+Z1ACCuGxe2r1F/J6UNvC4w==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJs5-00000003zRQ-3KBZ;
	Wed, 09 Dec 2026 16:46:22 +0100
Message-ID: <03df7a4f-b2ad-47e9-b5a5-1a4ed50900eb@igalia.com>
Date: Thu, 10 Dec 2026 00:46:16 +0900
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/6] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-4-changwoo@igalia.com>
 <de52814856da3287b353abc48ca64358@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <de52814856da3287b353abc48ca64358@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 9:57 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Sun, Dec 06, 2026 at 02:37:25PM +0900, Changwoo Min wrote:
>> +	/*
>> +	 * Not in scx_reset_task_fields(), which also runs when @p leaves the
>> +	 * ext class. The value stays until @p leaves @sch.
>> +	 */
>> +	WRITE_ONCE(p->scx.bpf_priv, 0);
> 
> ops.init_task() should be able to set the value. @p may still be on another
> scheduler when ops.init_task() runs, so the value would have to be staged
> and then installed when the ownership switches. Maybe
> scx_bpf_task_set_priv() can stage the value when called from
> ops.init_task() for @p, and scx_set_task_sched() can both clear the old
> value and install the staged one? That'd also remove the above comment,
> which is a bit confusing.

Done in v4. Called from the scheduler's ops.init_task() for @p, the
kfunc stages the value in p->scx.bpf_priv_oob. scx_set_task_sched()
installs it when @p switches to the scheduler and clears the value when
@p leaves, so the comment above is gone. A failed or cancelled init
drops the staged value. The kfunc recognizes ops.init_task() by a
marker set around the op in current, and also requires in_task(), as
an interrupt on that CPU sees the same current.

scx_qmap and the scx task data library now set the value from
ops.init_task() too, which also covers the tasks that never get enabled
under SCX_OPS_SWITCH_PARTIAL. The selftests check that the staged value
reaches the new owner when the scheduler loads, on fork and in the
sub-scheduler handoffs.

> 
>> +	/* Fast path, rechecked under @p's locks below */
>> +	if (!scx_task_on_sched(sch, p))
>> +		return false;
> 
> A scheduler isn't expected to call this on tasks that it doesn't own, so
> this only speeds up a cold path. Maybe drop it?

Dropped.

> 
>> +	locked = p == current->scx.kf_tasks[0] || p == current->scx.kf_tasks[1];
>> +	if (!locked && (scx_locked_rq() || current->scx.kf_tasks[0]))
>> +		return false;
>> +
>> +	/* If no lock is held, pin @p by taking its locks */
>> +	if (!locked)
>> +		rq = task_rq_lock(p, &rf);
> 
> select_cpu_from_kfunc() has a similar test. Can the two share a helper?
> I think the rule can be:
> 
> - From an op called for @p, the lock the op holds covers @p.
> 
> - With no lock held, grab the lock. As only the ownership has to be
>    pinned, p->pi_lock alone should be enough here.
> 
> - Anything else can trigger scx_error() instead of failing silently, as
>    the caller can always tell from the context it's in.
> 
> select_cpu_from_kfunc() currently tests task_rq(p) against scx_locked_rq()
> in the locked case, but AFAICS switching it to the above should be fine.

Done. scx_kf_pin_task() implements the rule, and both kfuncs use it and
trigger their own scx_error(). For select_cpu_from_kfunc(), the only
behavior change is that ops.enqueue() can no longer pick a CPU for a
task other than the one being enqueued, as ops.select_cpu().
rq->scx.in_select_cpu had no reader left after that, so v4 drops it.

> 
>> +	/* The sched owns @p from after ops.init_task() until ops.exit_task() */
>> +	state = scx_get_task_state(p);
>> +	if (scx_task_on_sched(sch, p) &&
>> +	    (state == SCX_TASK_INIT || state == SCX_TASK_READY ||
>> +	     state == SCX_TASK_ENABLED)) {
> 
> If scx_set_task_sched() always overwrites the value, I don't think the
> state test is necessary.
> 

Dropped. The kfunc now compares p->scx.sched with the caller, which
works without sub-schedulers too since p->scx.sched is maintained
there now.

>> +		/*
>> +		 * Lockless readers may dereference @priv. Order the stores that
>> +		 * set up what @priv points to before the store that publishes it.
>> +		 */
>> +		smp_wmb();
>> +		WRITE_ONCE(p->scx.bpf_priv, priv);
> 
> smp_store_release()? For 32bit, how about just making the feature depend
> on CONFIG_64BIT? That should take care of the torn value concern too.
Done for both. The kfunc and the install in scx_set_task_sched() use
smp_store_release(), and the kfunc and those stores are built only on
CONFIG_64BIT.

Thanks,
Changwoo
