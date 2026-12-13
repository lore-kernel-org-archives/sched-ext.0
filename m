Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177943;
	b=BPzIBAtW9R6DQMSAmiJ8FCJhHyStvAwWN3e5l3eUfZ/BeNeQ1yhLA7fWWENXcLr0Y+D3
	 OX6TliFDImQRgNT77uF8D7OAQ9wPZcEZ75bdhqcVyvCSkBziOcTNrBJJtL8Ucf+g1dbej
	 a+O8HGguTk4rdyrlDyaHRo1PVU7o3z7OyETBphpJEp3W2x9i/PvzLzxnoT+7tnHnn4kur
	 zRaTF8hsps36SJkeh96eQvhmKCtrznwaTawCHE5ffOnxntKgfXV2sqPPnfG5TxmbhVjtO
	 NLOpfTUbcNVdYyjkVxthVAt8EATQaOCPpuXqiLe3ETtZOLKqH+7vMSzpBtVP7lZMWoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YYwXqmpj84/B8IkFyVLTVe14s4gvg90Ivmuzuu/M40Y=;
	b=eSzpnKznPO7lJTINfwIJJ0VXqwwBpBd+TEwA1EISud2n+X95gaekoJOtha4O/pNOe9bl
	 1fRpHaA0mBTj7AOYDZZgmE2BQRDXr2MXplSb+GWlYpwqTyz90wukTjWRjlCSfyDBk35KU
	 YWCMsUqCZd5jCzD5nhTbDA1Q7ed288XPuSaTBPOFMdmU4B4wgM9keUO2hkco0nPVeNxhP
	 n0vrawM0Y193zzAcKoF6km6ih++OOrdF3f/ea/1ztDa8JWkmqc9IwqT9nf4x9kVKXubu4
	 T1M/bPG+fS1V2iOGijPTV+kcCeavcVFx8Skra+iY8gJ7S5bCpuQsYcdhNt5qkUcSxnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgWLHgqE;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A50606A327
	for <sched-ext@lists.linux.dev>; Sun, 13 Dec 2026 16:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A50606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgWLHgqE
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso333189f8f.3
        for <sched-ext@lists.linux.dev>; Sun, 13 Dec 2026 08:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177942; x=1797782742; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYwXqmpj84/B8IkFyVLTVe14s4gvg90Ivmuzuu/M40Y=;
        b=LgWLHgqEBVAMY6tK+iDl6ymcVzIY2FECq93LDQKcJjDLkRneLhRqzSHLcXzj1KmshE
         X9m9M5+xJ27oRhayHCHnFxvLo+AeKEh85maEku/ULn78mfm/GH/GAio1FMTn6N2XfNu8
         j3damcaynGnxMueNthLTsPztvIJa759WNTOTh8527idiMybD8eihav1U9fLtlJBP2oB2
         EP9Ul91f5bN+ESRCr3N6Tu50uGkFAvAhLDihgSFyz1Gz3TwRiMpArG9bzZaQzZ38H8FE
         vFxoScP7z+cUOQgbU2Hygik1Hsp+cRh3sEuR6kuqESK1SDtmWIb2YNEvx1JLl83gs/Jc
         qW3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177942; x=1797782742;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYwXqmpj84/B8IkFyVLTVe14s4gvg90Ivmuzuu/M40Y=;
        b=SKOHixE7cqbYraEgC0rHp6H8F3XCD4ZXyHH1V1d71m2G/XWp3JPgCHSJHw8zrTWzIH
         3Rqo9uRpU0YASccky30LXNk47KxiaDOk1KhjqoZk8PY8QOI3GWv5MAMyUmqJFksxYiG0
         ofsPN4UBOY1bRhUZvzhIjIojGBAg3vogwYL6SECOIbx35SsyFgqkRmETyGOuLAwH9l++
         uyBHBwW6rGmjZOIbJjRnq1uF3cN2T78J1swkseGF2twhgaZb2SpAYZI7JGWP+PtSeGDE
         E/CrFMuq6IpmrlMbxvveA8C9ssA7wgW4SAnK9u+/h5kBPLM4ca6CDWMXMS2lM75IL5wx
         lCrA==
X-Forwarded-Encrypted: i=1; AL+hErFD9kyqucd3NZNAe8Dqd849CfnKMsSdxHoL9pYgHEZT+yxxQgLfA1p3kLTOfGWSay2wFy2ffi1i2fQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGqK+wh0/q7EcaRh+Hr5lVFHEqIchpbi8e9Ude9wdTeg9TbjA09
	/V3hcw67nGR2OlXCO2boIHsXQ1zB5Cvoh9+2MNAkOQ3k0fU3a43B9RCY
X-Gm-Gg: AZFdTZfIc1K1ZhhNPtwbk6I8hYs2Viay0JpG4/+KQWUk5Vm4bHu+CzU/6GVOo8ZCPeR
	3TzYHMjUtz+JXC+ZfIRiM/2L/EOy+H2IpRrKdYocUZpLFEML27UwFjMgennQep6nvuZaXeqxLEa
	ZtHS5wxcDNrw7l5gjtPRs7enGIqfXGHMaysZqtAjxlyAQpfmNlrQ1WqusPNyUmSv+6MAGoojBaO
	3rlpvYvIOZTeTS6jDaeks/knVz0l/AqYOWkTBLCmYNoc77vhPjBcWKB6v8WAOzO8DD+KlurdZPL
	9m1zjcU8xetzbWuQAyHxlJX6JHNmHwNbKRQi3iAErVnxNWAIK70VrUQkulBUOQnfXQEfnEpqhKV
	pqW4HzakuLeNPL4wahhyJDjbih+50DHetKlp3lAbGFeaKx6l7U5eKSnyecLRXKakZQ8VEq/uSqm
	oV+10Mu0TjX5Hlxq6SIRvCS3PeOfOc5CG6hOkAIWqhS+THh+Qre/xRDngvHMFnJfOji4JO85lRX
	K+dugk2ROPbdEFXl3Wmw7mwq9BjPuDwm8+yCj3E6lheUEoxKi4Cvp6m1qQe0fGTVGMOXwpJCJjY
	Nded2v8QdpaZr7ibA8SfHNyY1ssOKtd8Y1o6M3ob4cctfL/b8wBYR73XcV+PuN783P2TULyJcbE
	Ijg==
X-Received: by 2002:a05:6000:24c8:b0:4e0:37ef:334a with SMTP id ffacd0b85a97d-4e3e30bff91mr14871947f8f.3.1797177941492;
        Sun, 13 Dec 2026 08:05:41 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d64600dsm5119678f8f.56.2026.12.13.08.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:05:41 -0800 (PST)
Date: Sun, 13 Dec 2026 19:05:36 +0300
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
Subject: Re: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when
 migrated
Message-ID: <ax66W5CFWDkNcVSA@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-2-vincent.guittot@linaro.org>
 <ax1iOMho4R5xnBeW@scheduler.schedules>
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
In-Reply-To: <ax1iOMho4R5xnBeW@scheduler.schedules>

On Sat, Dec 12, 2026 at 06:22:22PM +0300, Kayra Cizmeci wrote:
> Hi Vincent,
> 
> On Fri, Dec 11, 2026 at 03:10:59PM +0100, Vincent Guittot wrote:
> > Make sure that se->exec_start is always cleared when task migrates even
> > when migrating on a throttled cfs.
> > 
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> 
> 
> Well this needs a Fixes tag, no?
> 
> I already told this at the old version, here:
> https://lore.kernel.org/all/awAajVOu5t80Z0QM@scheduler.schedules/
> 
> 
> > ---
> >  kernel/sched/fair.c | 8 ++++----
> >  1 file changed, 4 insertions(+), 4 deletions(-)
> > 
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index ea90e0c3d0ce..f36aa3f31ddf 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
> >  
> >  	account_entity_enqueue(cfs_rq, se);
> >  
> > -	/* Entity has migrated, no longer consider this task hot */
> > -	if (flags & ENQUEUE_MIGRATED)
> > -		se->exec_start = 0;
> > -
> >  	check_schedstat_required();
> >  	update_stats_enqueue_fair(cfs_rq, se, flags);
> >  	se->on_rq = 1;
> > @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >  	unsigned long weight;
> >  	bool curr;
> >  
> > +	/* Always clear exec_start when task migrated even for throttled one */
> > +	if (flags & ENQUEUE_MIGRATED)
> > +		se->exec_start = 0;
> > +
> >  	if (task_is_throttled(p) && enqueue_throttled_task(p))
> >  		return;
> >  
> > -- 
> > 2.53.0
> > 
> 
> Yeah. Well something like this happens:
> 
> We have TA on CPU0 that is restricted to only CPU0 and CPU1. And we have
> TB in CPU1. They are in the same cgroup.
> 
> Both TA and TB get throttled and then we pin TA to CPU1. So now TA is
> throtteld, and it's going to CPU1 which is again, throttled for it's
> cgroup.
> 
> So we enter the fast path in enqueue_task_fair() and leave without
> resetting exec_start.
> 
> So later when TA gets unthrottled and unpinned we have a window. From
> the point that it got unthrottled to the point that it gets picked again
> and works.
> 
> And if in that window, we try to migrate TA task_hot() could read the
> old and wrong exec_start for TA, resulting in bad 'n wrong results for
> it.
> 
> I was normally going to test this, but I have a fever. So, I'll just
> trust my reading skills. And test later if I can...
> 
> Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> 
> 


Yeah well, my fever finally went down today. So
I ran the tests for the above scenario. To make it happen more often,
I changed TB's class to RT after TA moves to its CPU.
So that TA doesn't work. And exec_start stays untouched 
*most* of the time.

I added 2 traces. One of them to the end of task_hot() and the other
one in the early return at enqueue_task_fair().

So. In my base TA's exec_start never got reset or overwritten. To the point
from enqueue_task_fair() to task_hot()'s end. In any of my runs.

While with the patch, well. It got reset.


Tested-by: Kayra Cizmeci <kayracizmeci@gmail.com>


Thanks,

Kayra
