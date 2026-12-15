Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323235;
	b=OKx3Ut9qvpnzUmOkdL+D5db3H3qsGoq6uTvGkiRx+0B7/efOEYMwJteL/tQ2hA7IEO1s
	 i4CfYHqsIkr+PEL9zzSlA2PjliYXpMNkXwOBu57BvNDmKmZnL36/0kGMz0i9IwsWz0Rzw
	 1u0Zt3Ata+51SNPG+2uAFCquYnbCKmOlOpT2AQLUTNEKVlKAkS0QYimANyKseDojV2C5t
	 uaZlWg3BuHzsWnv3qIPABXPe4s/78ULacbUwLWXmeNuHE7Z8wI/scSpZgmhzD6apfA86t
	 1qKexRef9kSrG2IqCmvdV29MeSjAMhxu8BnBOWaCY96Zd4ZbLawxxUlFvSPqF5qTI7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4NdOd+j0bhRcoTrVWVsQ5x4ygzs4zufjkthzyXe9owE=;
	b=hQ1MGtfjufRXayY1Q6WVo0tattWei1ji/Xc+e/dg91V4+AsozyjhChP9pY7l0MvwGHYS
	 kWDU9T/Hs9E9Abl7I5k4yOQElPAwPK2ae1GYJu2RZaq5IyFSnJiEIFU+r+9LrE7Kt/Eu3
	 FM7kPic/ANZAJKzk6StP0tdZCU3prPcIg68MI3O4Uar+Kr0MD3yMZ/3MKFMoT0LfRoyWc
	 FGjeeJl5/vzNEE17TNWfUUSU2r9Y+QkQLyb989dsedD7s2KgdgVpqTpEFmp7qUEF3nl3S
	 BW6iLkjuodOhJgcmwPmB6juWdSScWJaAsZJIeBKt+LIqWgaySWQ3iFi8ruuQoR9ERAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vf/Ndnhg";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D202E606A31D
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 08:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D202E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vf/Ndnhg
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a41f145599so9091f8f.0
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 00:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323233; x=1797928033; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4NdOd+j0bhRcoTrVWVsQ5x4ygzs4zufjkthzyXe9owE=;
        b=Vf/NdnhgTk1xEk3bVb4nRe355nYDHAzlgvuuB65kS7bgX1yOZUlrg+Ti6HDfECZWfD
         gNc8gbAAFn6jBmmBj2rCYLpcEOE9RHOm/1tJqUplauifag/rIzufEMMjgOcYZrVRaoyF
         16/+xc6/ZIFF3sWbxq70yvNiC5IolBay1KTbWX3tTmyU0Ql9xfMyS3HSYed1KxXPBpcp
         rMq0m8Qla6ieHgLQRjy921vzjV5gVSiqx9fUnT9BBi6N+scMoUMTrAr7UC++5HhaB/dj
         wbi1tyNaL6asGkPoJf5a8D493+iHpFzDoG3BZbZVJ5sxMrA3TOECz8a5whJLAxrlClEL
         CBRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323233; x=1797928033;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NdOd+j0bhRcoTrVWVsQ5x4ygzs4zufjkthzyXe9owE=;
        b=q15SYZnQwBvyulemNXlN6SzDihOyVxEOVV6ukSFnW+O8aJlxpswcCJWM5CarWIRyLw
         Xh5E9NI4RZJrOoOyQW+EL1jPz9yeSypGXwEHEQ4u8Fdo9GcVQc58Pt66yZ7a7MXkHcZk
         yJt6uJVgqtmCCN4X7/P7PoWCxMnrSpfmeYTTlX2H1kya4JvfHbM/ptUV05izTJIk5InJ
         s1TXCcQLTWZbwIe+jaJGRs7C3ONIXilxuzJkXULu2khc81oOW33bw0rZ3BcF/8jsOM9v
         n1CK/huMsE6HnIOosgU+N5UWMRdWEKMfR0G2YMa/pTFM5C0HrcfKS+txBfGtNdfdyYI1
         jTaw==
X-Forwarded-Encrypted: i=1; AL+hErHzSUOMA+4UbLdMKh3l/s4VI56OukGxBmHWTAV7irvv0BKGxae21KkiIqfrvCZEfSYiQzTryH9/5Kk=@lists.linux.dev
X-Gm-Message-State: AB4q+uETjLAXWLXvhOqKo8RayWdLrGhhLCz5Wt2XDHrSV4q+V4P8mEss
	rB2jm/QBEYMU/omRlTETmXOPlfPrRdwyiO7FwO0SxLOFDva9t3laekMW
X-Gm-Gg: AZFdTZej5hVDL4vqaOZwLSyPirvozp1pdFVlUv4aIemibBtnOImYZN8lQxtMtAZ/fSH
	fmvihKCRR6+1NPUxM61mF5E+WGBPzLMJwF0oH26H7OJ0CmBYssO+e+POmhmq8PNAXqRsMn0thJ4
	8EAjk0ylSqewy7jfLeh91ONJBU25/eM+pyhrjOoU36sCUWNiS4H2VUw+/KromEU3xrOUEWq4t2w
	MCbUC+3ksxL5waaKvHxjv5bqDyrLxBeTpTIjPQZeQlmUjEFIFSxUZj/bxUkWdBBgQP1ni5n1YbU
	DcBtocS8mb/cPhtxPPAFatHmTgaYDlpyVUns4nsFlqXztJ8sWTuRjA9sNc94Dz2OtdNLUOkA+r8
	rwxa8nyx4DKIhSQaTRN4cb/4a+/9822MOf2kujiJLmYC8UFZ44DRqvMwjLCQNAJGyt/drCeQxbd
	UjjUgw0nV9jCAuHxozBpPKS+dV/GhTR6HrdqHdLxq8I+6F5ugV5dV4Y/V63EfFEkDw6mfvnlxwo
	mpFZRN0y0FetvK9u3TLvBsFDxx21KToTBi446KEGFk/Xve0tg3ywH4tXVyzv7i6M/ctho07l0ff
	i3okkRiRZwLL8M85HSJg/zHxP6jk7NeSycoaJ3S/EILUxbhMJiB0u3BFbcNWpJtZHMaZeJgPCh2
	Go1g=
X-Received: by 2002:a05:6000:2489:b0:4cd:6af4:aff9 with SMTP id ffacd0b85a97d-4e92530ccefmr2279667f8f.6.1797323233000;
        Tue, 15 Dec 2026 00:27:13 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fbb6sm2673337f8f.5.2026.12.15.00.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:27:12 -0800 (PST)
Date: Tue, 15 Dec 2026 11:27:08 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: zhidao su <soolaugust@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayD4zAnI3elnFe_z@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <ayAUZrRcVaOU1I3L@scheduler.schedules>
 <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
 <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>
 <179732266065.1841082.8404506970906315811@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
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
In-Reply-To: <179732266065.1841082.8404506970906315811@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>

On Tue, Dec 15, 2026 at 04:17:40PM +0800, zhidao su wrote:
> > It was the easiest and also fix the case when there are scx tasks
> > waiting to run. In this case, it's "idle" from a CFS PoV even though
> > we don't run idle task. But that's might be acceptable to inc the
> > idle_seq when setting idle task as the runnign one
> 
> Makes sense that moving the bump to idle entry would miss the scx case.
> 
> But with the vlag_seq assignment in tg_unthrottle_up() in place, the
> rq->curr == rq->idle path in patch 5 still runs before the vlag_seq
> check and clears se->vlag on unthrottle when the throttled cfs_rq was
> the only fair workload on the CPU. I reproduced this under QEMU with
> cpu.max=10ms/100ms: the task unthrottles with rq->curr == rq->idle and
> ends up with vlag=0 even though vlag_seq == idle_seq.
> 
> Should that idle shortcut exempt the unthrottle enqueue (or only apply
> to new wakeups)? I'm not sure whether dropping the lag at unthrottle is
> intended here.

It is not what I intended with the fix. Since we don't wanna
drop it. And in that case Prateek's issue comes back. So
my fix only fixes my issue. My tests didn't catch that
because of the RT tasks. I think a new flag is
needed tho if we wanna fix that while keeping this in
enqueue_task_fair() atleast. Vincent?


Thanks,

Kayra
