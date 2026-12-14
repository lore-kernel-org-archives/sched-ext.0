Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259455;
	b=jd1R93zHrumnas4W9tdV6kCnI9XI1Qv4eJmlpfEyCBs3d5+4AzgKk1t3C1Q/ke8KJ8Cm
	 CL8hcW6w4bWPmvsR8dSOjw84vu73LaEEKFEbPvqTNb7Dfk32xY2K6o6aIxrRcNmFLDZWZ
	 sJdL8840sN4FtBEYN9aBSIHuabWJ/oDnNt39p6MEkVgTfA9JW8JqFETM7YCv4gkMSb3sP
	 R5RWURSO+S+byzJd8TiWdn0bGT+Rxv9ydDCMoflGst2EIwGCZ1RYLMpkRiMT8AXHWhF/M
	 6Mpd90af51O1S+ZrATFF8+xZEd0okA7M8K2Y1Xtd+E/aa0WkcRsNRklt2QAozbdsjeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
	b=rW6s7MvXe5jGmU9Ew3QgX9LRWuP96+tB0BPEe3rK+/5phuVHmzqY6c2/TD4Q3VWddFyw
	 Yc2CFQWMFzNw2r81zris9nGRMGdOz9NSiBPOQ8iEIlEpYRCsB2i0QvXc6AAYADFrSFm++
	 4IkbObpv0Ya8lZlT3E43SYwH3tEluFjeGbs71GBqefqKRsmYaI4YuCKy4BpKjqeddOduQ
	 lWSr3LUL/K9Yy355LJN2j4VJk6VCSi2q73+RKZRIHt/OMRawAAGD3sKNZWkC1O8N9mbUN
	 wzxosQBV3y1Nfeyxv8RS9fNdZMW6c+OOtlWtzOZhcqHTRoMDhYK4UuqbRaX4Ad29lyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=khlqWF71;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F052C606A33F
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 14:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F052C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=khlqWF71
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3665307a12.1
        for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 06:44:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259453; cv=none;
        d=google.com; s=arc-20260327;
        b=NcIaZe+YUC672EOyKBTY7KXn/KKhZH4vb9AHCQYa4Nr7djitCkBLDG6/nw6LH0wiI6
         mBqCwzej2lWibU1Q3Jkg6i3fmD87W3QQAffO389ePjfEqxOTk7N9WevfjqkkLfmvNU5h
         ruRz63hO2rqKfxvu0tzi2QCGjt3IGYHwveIiPKa2BU3cKRH2gL4iUmtspJtHhoM2dZQl
         d0UWpHLXz7MppnGGU1OoJP2kwvnREDjjFPCDrXfI8Tdbu1P+Ew4XQVF/khIb7juLXT0l
         GK+ppi9dnZnsgIi9CypqFmOvbxxS8kOg7b3psVpjMIrCMw7AZm0A7bYz8FiaoLaonRNa
         94YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
        fh=DfTb4Q+pieUcM/cTIF14ISjav6MI1SLWxF7K0Jip4AE=;
        b=Lqm80Rm0sfltu6y7LZpmBK0NiSo4yxbVuRrFE5fMBGkkubUmcuaiqlUp0fA4pLbXHL
         py1ggZH4zrrfGL28paFPXKZHshD19123bNgpRKxYvoEcvDUZHtO2CojyBOBEG6tv2ldb
         g0cPUr876mRtsMa8QxsZfZjGVLhSOqhSFO7fPZS8+FZmn4IYm3DMg2kdz7QbP5d2HdfW
         3l7EXVcpzuOPSf8hIejjx005iwCbTBxM7rqhYM3n0P7euJIR0Eg+s9gUhX/wVotYxvcZ
         F6vS6FiuWhohMYNQTeF3L3RPtXEUM/T7Wa3Nai2Cj6KiIqTXf11gBB+8HyXovfrvFpB+
         j0bw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797259453; x=1797864253; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
        b=khlqWF71EUdcw9ELwndeKcG3GTDK1y+w+grT1ylaUcx2ywDAdttHlPIrzyIMIy1l32
         GHS183C78tPhaQi53B86Cx1iQllVw0XDzQbqZR8a84GXMT0YgYX4Ckmu9//rGtYb9sNk
         puwFFRoOndHwyQjC12i2QTHskfvvLqiC2fczgX752WtitUCqa5ERiSB+QHyDFtEmgrU6
         HybAAKyGw2whWLYN2Fh7XKA9KIjiDcBYE7P2sFTUwnVjev8bzMR3TaoNcq4LE2slAtB6
         PXEhlq978nQv2OYtkZ6ELt/5IhCX9Qj5bxQLQmyHxUk4l8CYapwAJkYPG0fgUDSyuSQS
         xVbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259453; x=1797864253;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
        b=W9J2I/kFdF7XpMDlKGs2LFPc2OyG5F9jFFA4lREYQB3nLvAvHFo9PuAfDiTR8lJY5E
         MF1LGYw53BoOlAJoscn6yjtvK9gVchZ75XCATg6k2VfA4MTkDQN6z7PknXvwVWNEFi9t
         Ey5Va8aH0oF19nVywKlDHpH38WKPCtXTBjNT8e2H+WLau5BgwkDa3XTwyshhLRKsYy93
         GkDyVBPsQjJDXF0cuF8NIlbFMHKbXw6FWRki4LphoGCoBwZmVk1ssgIvJdDGntTkOLF9
         RtpWexRWjc62d5krdaFj4RA2vxqY9s/jS2ufpDxzj7v9N8yAGLQuNd09ncIddmdca5hd
         7v4Q==
X-Forwarded-Encrypted: i=1; AL+hErGox8QG/Ux+Vk2uNRFSDyUq9U7DdF1Aj2YuePLTAAkqdYLCjFojsePieLryqgF54Vn127NHvZOl4oc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFeNOu/34ZJO5SMyn0ivRbfs8fgH0X43XigaeaIFPNQlqht3tdQ
	AjRFeNpCTFvuiflgsAdQG1PVMYTFzLmWDLj0TBmdM52XKMcJyTzf6LekhauBdNlW2kjFnd08w75
	RETq6OlyKJBSL9ReFs6yPD9RM6mZg4tk9k/13eBymaA==
X-Gm-Gg: AZFdTZffGARmqlVM+j16+HBdxz/NdYMqHKujkktLeSsOHG5G6QmgHNAH/nN9O38y7at
	vS7kcB5tJ38deoVQ4LSUnL54XH6q0bEzVl/KiYkm2D19OKHX71F0VKblYJDR25v2mosmJk/Nqwk
	cuGK+nE26GVshUOpMwF22JYSFKi3R1x/EBxYu2Su72bFtQLN1SPLFLb98Lcgz122TsSi8Yg+Emj
	y7Ju4EmJc7JZjlVcYO3sLzwVLA44lluZM2AWu7LY5f+hEnCekkBl+qG7Cg/H7LvZ1DYevmz7XpV
	hUTXvGsabGVU7taC871Q8bQWx+A0YLoFD6ciRRTVljQq+ahOFtcu5/0lxF+9Zu81BdSExoT7LN3
	Oi4/D3xZcquf7xsNZ/Ie0G639FCKpUcSXPAJ+N2J4W7rUf53WTGKT3+TvvvsAVEpQilI2+g==
X-Received: by 2002:a05:6402:ce51:20b0:6c0:d552:d02e with SMTP id
 4fb4d7f45d1cf-6c36ce31f56mr2682509a12.32.1797259453285; Mon, 14 Dec 2026
 06:44:13 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-2-vincent.guittot@linaro.org> <ax1iOMho4R5xnBeW@scheduler.schedules>
In-Reply-To: <ax1iOMho4R5xnBeW@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:44:01 +0100
X-Gm-Features: Aa3M54prDqXru9BgOKpZodRfPTBC9ejllBD8cIeThF7gkKkbJGZJe-PuUz9XasY
Message-ID: <CAKfTPtAMswVyGjtJKSLUyNeDQgdpFYqKE1rmTY0bcev9X1v2mw@mail.gmail.com>
Subject: Re: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when migrated
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 16:22, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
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

Fair enough.
Fixes: e1fad12dcb66 ("sched/fair: Switch to task based throttle model")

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
> >       account_entity_enqueue(cfs_rq, se);
> >
> > -     /* Entity has migrated, no longer consider this task hot */
> > -     if (flags & ENQUEUE_MIGRATED)
> > -             se->exec_start = 0;
> > -
> >       check_schedstat_required();
> >       update_stats_enqueue_fair(cfs_rq, se, flags);
> >       se->on_rq = 1;
> > @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >       unsigned long weight;
> >       bool curr;
> >
> > +     /* Always clear exec_start when task migrated even for throttled one */
> > +     if (flags & ENQUEUE_MIGRATED)
> > +             se->exec_start = 0;
> > +
> >       if (task_is_throttled(p) && enqueue_throttled_task(p))
> >               return;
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
> Thanks,
>
> Kayra
