Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798495;
	b=pbt5rgT5RsUgCsydqSB4dRtxykI9llo3DuOCWaUs2L96H8nRt0iVpicQ/Sg8SKqlr82w
	 QtfbBgW61+GLJzNkixV7uqA4Fq6dDSHWds3w5rtRQhH66JOyZjfpydKvYngJhQA5DP59J
	 FFi5exk4dOv0z7FY5XkD4tUOBc/kyiS6wTph1kmNyWw81zUMRmTOX2r8kD9N0/4EJAeOV
	 PScq5sSfIA0MM8ugln8oNd6zimxwjOGU885VWBWfFHFxLBX6S2s2biDZMlFL92T2IcJRC
	 UuC6OO5F9YyhEAW3GVaCWgaqFaqTg1Dz/FFJFiwO4vs6Nj+uzMQG01ePV1HYyqvUM5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=buqZt/nodEHrgRPB14rr8ilquFbRgdtNjvrE6oYAM8g=;
	b=4jK/L3ZONUwEcKBP7rUEZFpFn2GxlDINaaBU6uDabUJJAA3n7ZzZOfcHzCKvlX0xUpCA
	 hoTBzfKj5B5gRSu6ZAhbruvUn9GwC4kM7w3XBvOm85o8oHb6DZRyb5EWATCB1u9txiqLu
	 GK2QA6jzTVJCKY+kW7GULhwm4OIyp+bAc+2DYyOupgjDbkDFD7fe1VT91JbLKTr5ljDmy
	 Gpp2PGMfxrlmrqZZMVFdLwaC5sdBczRf3XsINCfUWw3xQkP39MHWrVW8B2YxXkRkX0oGa
	 IPhumwFzd/YsmyUjrfqPbhfBVQnCyfEOC68AiOuPPxSMQRfQ1aajg2sqcTMgRE+wLsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hqs+m9Jq;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD0B606A685
	for <sched-ext@lists.linux.dev>; Fri,  1 Jan 2027 10:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD0B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hqs+m9Jq
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso5303709f8f.2
        for <sched-ext@lists.linux.dev>; Fri, 01 Jan 2027 02:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798493; x=1799403293; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=buqZt/nodEHrgRPB14rr8ilquFbRgdtNjvrE6oYAM8g=;
        b=Hqs+m9JqyGWjbGTZZEd7pyInZ1vV8eepORl3f+V37HK9KkJFvPWYqr4tS1Dab2fa7l
         qvep4O3Z5mlQUBvBYny8RsOOb7ai0fw9CBBW1SHA645yTVggqJut/l06ahVFELH6plgH
         EcKBiQEM7itvkZssPo4sjUDgtV9Ev4hioBWcxdacSK5g/9nvs/ybj1CqsjOxZVg+GFgq
         muu7wYqmVJhTZLjlK20e2JCe4jh/Uz1/NcTl5hZYR/rDIN+6y2D6pgY07gjkEi7tZmto
         xpq7CISB0zhHH1PLDGqqhRufqpHHl/9PB0QDvSYx0ExU9uaWdwitsadKlnuA+cPQSoi1
         lIog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798493; x=1799403293;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buqZt/nodEHrgRPB14rr8ilquFbRgdtNjvrE6oYAM8g=;
        b=Gv9ntsw/9o4VFLOPmmbHrBz5NdTu9djBqVn1KFxVps6W+qhHPPQRI7mpQtBi3AFuOi
         IaP/uTTB8z19FtS/ogc8wvaSQsRhzrqUkLPBXwjenw/r91hLMTzM0/JRP8/g+hYjCNf5
         cWsP46U4u27/FiTFhdKklRaYJAXKEzOsHddZM7xRfA0/xdkV0sZhKp7/E3iDNusYc7I5
         pSl5zen9FiD/AUGrBiFBRaukNWPmlJHVCUNTuFfWAs0zoe1alV7shu+kFfoRTSNMm8Ev
         2bwAPW2wl1Hbbc0FitRXqN459hrIuxExtd3U5B4FrH7c16MC6dQktovXA/WqACmG9KrV
         jbrA==
X-Forwarded-Encrypted: i=1; AL+hErE3WDVgyDDqouy39plO3n3vqAeIVWx4qJBHDVSWQvxoJGTvt3HEI+wJ3HXVQdhLsEoIIhsrIsLHFis=@lists.linux.dev
X-Gm-Message-State: AB4q+uFunrubdBwkA2zlbFxl+R8iqmI5vMiEx4cGU6bApt3gNF5eQstT
	f0zmGXB3xrI3Zp3yOtu28uQRfUm0j184zylJc+YHR34q+XyrTyU57BdO
X-Gm-Gg: AZFdTZcY3Fy2inGlUB2udb46R++mkqoxhj4xNFUxpEDOSIWWu5Q9mLtK3oiMnZoLuK2
	7nrtFCjdenhj2PQIsWzu3ZplNBxKsvOPZ6u0YLyKTaLTk3RIMFDpO4xy2wMftg76S9OD1dnPD5q
	YY/AjydaGY99ignYhjSGVJTBG6DJIXM8wpjRWGcuPuIP0mhKeDs5RpiA2heUNQ+d4hbbM1k+cjX
	atwUCYUcHWz47IJZF/q/zQcNzIHLdVI6eTMzCfwMyOKReyfQbMaMNHcLqC0QzgjZhbgSR8Plfn3
	CwZXfaHre5nUfH8UBDTkTxiMqfqQAg6ajtgLXGmTOSUn5FPT39exoIeCtvoJ3EHy90/J59ULJqs
	Tg5o0zRZ4xr5DR70N4LRgmfINhYC7qFmOYXQGAC7jJd8+i6aUpD8/gsGwd+VbjWj91aDe9VAWrJ
	rrtetpb9NO7VMCtUvn1nFXo9G1x28XLQC50fD98xUnPnBOH1XIucQ3gMHZPCW6fARH3gVfA44F9
	sDM+vZDgfLFHeUVe4nFZ96jRpjOmi5DcS1qe1+lkdhhtRQKtEaXPxlESv/O/LLgN1KhB4HmDiPe
	kwsNCz6k4WoIrvQGi+iBpKRizIaECsg6YbW/rZSd9r5Kcdqt8n/UAWaSdd0lovQ5dMr/JrvK0ZP
	2rsQs5fcYpCYF4DsrTmV0ozjnhU3YVTw=
X-Received: by 2002:a05:6000:2dc6:b0:4f1:6f75:1490 with SMTP id ffacd0b85a97d-4f16f75269cmr20459968f8f.28.1798798493116;
        Fri, 01 Jan 2027 02:14:53 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm60917276f8f.51.2027.01.01.02.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:14:52 -0800 (PST)
Date: Fri, 1 Jan 2027 10:14:51 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org,
 lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org,
 tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
 sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com,
 pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <20270101101451.7674fc35@pumpkin>
In-Reply-To: <azayLaKWcRtLXs_N@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
	<20261211141119.1442608-12-vincent.guittot@linaro.org>
	<20261228110012.7959bf81@pumpkin>
	<azayLaKWcRtLXs_N@scheduler.schedules>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 1 Jan 2027 00:33:09 +0300
Kayra Cizmeci <kayracizmeci@gmail.com> wrote:

> Hello David,
> 
> On Mon, Dec 28, 2026 at 11:00:12AM +0000, David Laight wrote:
> > On Fri, 11 Dec 2026 15:11:09 +0100
> > Vincent Guittot <vincent.guittot@linaro.org> wrote:
> >   
> > > Add a push task mechanism that enables fair scheduler to push runnable
> > > tasks on a better CPU instead of waiting for a CPU to periodically check
> > > the system load balance and pull some tasks. Because the Push mechanism
> > > applies to the task instead of the CPU, it allows us to account for task
> > > specificities.
> > > 
> > > Also EAS relies on wakeup events to efficiently place tasks on the system,
> > > but there are cases where a task no longer has wakeup events or at too
> > > low a pace. In such situations, we can take advantage of the task being
> > > put back in the enqueued list to check if it should be pushed to another
> > > CPU.
> > > 
> > > EAS will be one user but other features like short slice task migration or
> > > filling idle CPUs can also take advantage of it.  
> > ...  
> > > +#define SCHED_NR_PUSH_BREAK 8
> > > +
> > > +static void fair_push_tasks(struct rq *rq)
> > > +{
> > > +	struct list_head *tasks = &rq->cfs_tasks;
> > > +	struct sched_entity *se;
> > > +	struct task_struct *p;  
> > 
> > I'm sure you can think of a better variable name than 'p'.  
> 
> Nah, I'd say 'p' is alright :-).

Hmm p for process?

> >   
> > > +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);  
> > 
> > Why min_t()? a plain min() should be fine.
> > But I'm not even sure h_nr_queued is even a relevant bound.
> > It seems to be related to the number of items in the rb tree from code like:
> > 		cfs_rq->h_nr_queued--;
> > 		if (!curr)
> > 			__dequeue_entity(cfs_rq, se);
> > which seems unrelated to the cfs_tasks list the code is processing.  
> 
> Right, cfs_tasks is the list of the tasks in the cfs_rq and
> h_nr_queued is the number of tasks in the cfs_rq. So they *are*
> related. This is all correct if my brain didn't melt while not reading
> code for 1.5 weeks tho...

My brain is hurting from reading this code again.

cfs_rq->nr_queued counts items linked on cfs_tasks through group_node
by account_entity_{en|de}dueue()
But includes non-tasks so can be high.

cfs_rq->h_nr_queued counts items added to a rb list by
__{en|de}dequeue_entity()
Again the counting doesn't exactly match the number of
items in the rb tree. 

> > I guess the intent is to avoid processing a task twice.
> > 
> >   
> > > +
> > > +	while (!list_empty(tasks)) {  
> > 
> > This entire function seems to rely on the list being locked.
> > Since no one else can change the list isn't it enough to only do
> > this check once outside the loop?  
> 
> Hmm. Well look here, fair_push_task():
> 
> 	deactivate_task(rq, next_task, 0);
> 	set_task_cpu(next_task, new_cpu);
> 	raw_spin_rq_unlock(rq);
> 
> 
> We unlock the lock first before taking the other rq's lock below.
> So in that period another CPU could get the rq's lock that we just
> unlocked and could remove another task from the list. It can't remove
> the task we are looking at tho.
> 
> So AFAICT someone else could change the list, no?

Unlocking way down the call stack is a recipe for disaster :-)

David

> 
> [snip..]
> 
> Happy new year everyone. I entered the new year while reviewing
> so it's an honour.
> 
> 
> Cheers,
> 
> Kayra

