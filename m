Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354287;
	b=LL4TdGGOau51wElUnPo28XkRhNdS9pD8VeZ1B+C7ta/aeYed3ey89QiGay0lwse+jUr/
	 ZWV6XddufNB+Egcg6Czg77MUk1CF5kbYBsVasNrf8JTNvpKhDpl2EHKj6Z6cfIdCw0Z6f
	 4MaCrhBYK5OBWlgj/e77UN192VCVlR+yiYaJlukbg4vGdggROdJ051HwNtIFb5CSDmzss
	 g++5b8ZtNe9Bv4xqHlkqUtLxHtdXSEmnUOuAbKJqNnUEJUhhzwPFQFct0rP2YhR0cCL1l
	 sBqZ06c/3peD1iTd4P6I5rLJzfhdh+P7HCtFUPxgDR2C/rx1duDYkJ6SsoQj/EeGjTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xWtgPfaIiobPzUByqDzVWkmqo/JPXMhQV0KB3Kvf8BE=;
	b=FLmVJt21Rb5ez8XhYikZoWOBsfnNL+8jKYovDAlt922J5LDYpVsaTzAfnl1OvRDmLK+q
	 77HxxQScPmmrfM+CrSwgGkigDTMfYSJVziAPcxdptNcP78H7AAuvOqo2JKfz2xv94OW2D
	 hpTDRf6aRawBF0FgUB5WUvs3pMmr+Apk2aZtxDbY+/df2faeqOYpscJt3UOhZm4LZl1th
	 bgx9s+3nGTqcSt3JDYmfIrXrj6dEYAWKpC7qWpYg0YYa/XNq/HJA+oVYuFvdNxg7vL3py
	 F5DyTzcDY56p18LKrHD3CWnTw1tXuny+iHCHgKkpoDos1es1dKRuMwuABQDB+old39Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ilb53tXT;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67D1606A31D
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 17:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C67D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ilb53tXT
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb549so852500f8f.1
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 09:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1797354285; x=1797959085; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xWtgPfaIiobPzUByqDzVWkmqo/JPXMhQV0KB3Kvf8BE=;
        b=ilb53tXTlDv3BVNjndQQaWu4wqBs2ckTHkyTyjwMUI2dbiwOvoalC+b7nSd6cLL/+N
         YEwJX0eEHwtcDTiWNm3KjtvFgd/rgHfCGJJR48K/Y/LVmobQ7xNZAYddimvjVW+Rh+PO
         9ygdp7F3h5AZYubZjw3Nunjev5qtPSFg7P5Q3zmczm6JMozKvrg66XPelYzzRwvFGoVD
         jlHhzmYHhitP9U/c4Vq0Tp0/AWadB5jt15Wr4DwFMuVQsju+b+kDEMrIjdK08MJu9zNe
         UVUs3a3SV053p+kV3fwAql56WQLp/vbZEU/pNsatNIp+2tupslOYWoZ2pBii36US+KPn
         lnIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354285; x=1797959085;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWtgPfaIiobPzUByqDzVWkmqo/JPXMhQV0KB3Kvf8BE=;
        b=0jwPGsBVfBlZV7nc4XgKix9yYb25nyvU2atfiJ4ScyEVtTCYwLvXlhGnEFeKHpc/QG
         oBL5Q1EIoFZA1JDTWILrSXG8egZ2ktCSm1RFNXN0KnoKxQzJW8IX9ZUBCHR1BX6hHvCg
         1U3Z7GjRuKGs2IWlPUZjuUpgC8wkk8kzcW1WBPx2v2aWb70OIYm1uzeYrUN/e4m+vMdi
         N7PW9J4jB2pes6US5PByIklwIP4cyeolaMxUJzQLrEluM+MCtM86c2qLnnxDtc464OGA
         fyh/uYr1q865FZ28kF+qjfV3TpUOmkRnAuuXsLUUBPNjP18EVzM7YpWsp/vUDbPg2OMp
         wqVg==
X-Forwarded-Encrypted: i=1; AL+hErGte1gZO151q8bNK+QV0FprlfahqAwzZDjVrNS+Ke6IjtuIOyNcKdMU0hs2RPq9K429OMrRjlJTkDE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEBXHzfTzwMe57ClDrAxE7c+6QqnDTU2LpQkwl6Z2i617baBOLy
	HGxD5KQzweeF5WxWcH2fbiJ8EHQsmU7BTS8QhiiBevEDIvgdhkuHLS9NGVKT8ERv/5E=
X-Gm-Gg: AZFdTZc4cxoIN9k2DQTGCs/tzkFJcUgR6YUEQVa7xfhcchX39rjMezUXXmcO4qdlbA8
	nIenXJiZNBnJMFpV9AqF2enqZYzgv/NQgLc/I0DcyJJhEOMy/SQ2iqjs+hJ5zdBtK2+cY0Ytr4T
	E8BMjCZR7ciMO3Fg3lm1DLm96VkCE0HvWmpFu/e7RhjYXkm212ygua++cPOVzu3RK+Gi64JAydf
	EXFHWy8s/NxuKUDgsSawDPS69uF7G0vobBiLW4CppJQhDQvVtkK8sz12kFQPVyq8psDTKgDhp/L
	bTmqGcB5xKERQk96yBy69PlBRAEEnI7vbTzGpmWGS4FYf7x4DKGiigpbbJjpzFSg7N/XDcoBMmi
	vqoI3XOAXHkv3blr3cGVauRNdkjpt16MWQa/YWV+AcxeT/iijI3oWy8+Bb+rjAnbLIqfQ6STbXs
	9uYCJkh8i8ye63n8FlYIpWGY1E0Xi+xZtJwZEhMF+o+JwfjEHHidUFJPZKh4T3ZcpCdmEV1jHHX
	VWyJ/WDrbAq3FFISciduq0yKL8bYNUfAZJEgavAOqHBJYbhjb0y2dzjAThyLA+p6d9MkW/xjHi7
	sxsmR2hZT5dkaisZyRur6Ox7BmT8a3qsV5eokO6if0fBcg9loaxgPyosRGSH
X-Received: by 2002:a05:6000:2789:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4e91d723fe3mr3762199f8f.0.1797354284591;
        Tue, 15 Dec 2026 09:04:44 -0800 (PST)
Received: from ehlo.thunderbird.net ([149.40.48.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f592bsm4516608f8f.25.2026.12.15.09.04.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:04:44 -0800 (PST)
Date: Tue, 15 Dec 2026 17:04:39 +0000
From: Qais Yousef <qyousef@layalina.io>
To: Vincent Guittot <vincent.guittot@linaro.org>,
 Peter Zijlstra <peterz@infradead.org>
CC: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org,
 lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org,
 tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
 sched-ext@lists.linux.dev, christian.loehle@arm.com, pierre.gondois@arm.com,
 sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_16/20_v4=5D_sched/eevdf=3A_Tr?=
 =?US-ASCII?Q?y_to_push_misfit_task_on_a_better_CPU?=
In-Reply-To: <CAKfTPtAMO629GOrWFRoSKoBh41-qW6Bmh3nXaVo=B1Z5Q2Kmpw@mail.gmail.com>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-17-vincent.guittot@linaro.org> <20261215124419.GA2160990@noisy.programming.kicks-ass.net> <CAKfTPtB9xinMP+0EZEcKVDbt9m7u6Ge+q79Fvpi1pzcjs5OK7w@mail.gmail.com> <20261215135657.GC2160990@noisy.programming.kicks-ass.net> <CAKfTPtAMO629GOrWFRoSKoBh41-qW6Bmh3nXaVo=B1Z5Q2Kmpw@mail.gmail.com>
Message-ID: <834A744C-981D-4625-8E8F-4F1F2B7B5569@layalina.io>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 15, 2026 2:05:27 PM UTC, Vincent Guittot <vincent=2Eguittot@lin=
aro=2Eorg> wrote:
>On Tue, 15 Dec 2026 at 14:57, Peter Zijlstra <peterz@infradead=2Eorg> wro=
te:
>>
>> On Tue, Dec 15, 2026 at 02:30:49PM +0100, Vincent Guittot wrote:
>> > On Tue, 15 Dec 2026 at 13:44, Peter Zijlstra <peterz@infradead=2Eorg>=
 wrote:
>> > >
>> > > On Fri, Dec 11, 2026 at 03:11:14PM +0100, Vincent Guittot wrote:
>> > > > When a task is put back in the runnable list, we check if we shou=
ld try to
>> > > > push it on a better CPU, i=2Ee=2E when fair is preempted by a hig=
her class or
>> > > > the task is preempted by another fair task=2E
>> > > >
>> > > > Signed-off-by: Vincent Guittot <vincent=2Eguittot@linaro=2Eorg>
>> > > > ---
>> > > >  kernel/sched/fair=2Ec | 17 +++++++++++++++++
>> > > >  1 file changed, 17 insertions(+)
>> > > >
>> > > > diff --git a/kernel/sched/fair=2Ec b/kernel/sched/fair=2Ec
>> > > > index 9599645b8cb5=2E=2E1272226c7c3e 100644
>> > > > --- a/kernel/sched/fair=2Ec
>> > > > +++ b/kernel/sched/fair=2Ec
>> > > > @@ -10180,11 +10180,28 @@ static inline bool check_pushable_short=
_task(struct rq *rq, struct task_struct *
>> > > >       return false;
>> > > >  }
>> > > >
>> > > > +static inline bool check_pushable_misfit_task(struct rq *rq, str=
uct task_struct *p)
>> > > > +{
>> > > > +     int cpu =3D cpu_of(rq);
>> > > > +
>> > > > +     if (!sched_asym_cpucap_active())
>> > > > +             return false;
>> > > > +
>> > > > +     if (arch_scale_cpu_capacity(cpu) !=3D p->max_allowed_capaci=
ty &&
>> > > > +         !task_fits_cpu(p, cpu))
>> > > > +             return true;
>> > > > +
>> > > > +     return false;
>> > > > +}
>> > >
>> > > Ah, this is misfit stuff=2E But doesn't this wholly duplicate the t=
he
>> > > existing misfit thing?
>> >
>> > It's faster than the current misfit because it doesn't need to wait
>> > for a periodic load balance and it prevents cpu from being set to
>> > overutilized=2E We might even consider that the one in periodic load
>> > balance would be not needed anymore but we are not yet there
>>
>> The only 'problem' is that we're building a new CONFIG_HZ dependency
>> again=2E Because now people who run HZ=3D1000 will get more frequent
>> balancing over those that run HZ=3D100 and we're back at that game=2E
>>
>> That is, I thought we wanted to remove things from the tick=2E We spoke
>> about moving load-balance softirq trigger into a (hr)timer as well=2E
>
>Qais raised this while we were discussing moving arm64 to HZ=3D1000 by de=
fault=2E

I still have to review Vincent patches, but yes the check is important and=
 I managed to drop the need for overutilized with push lb=2E

I have these patches by the way to decouple from CONFIG_HZ=2E I think I fo=
und some bugs against hotplug, but if I get feedback it is sensible I can p=
ost v2 with fixes so that we are forever consistent ;-)

<https://lore=2Ekernel=2Eorg/all/20260517040740=2E444729-1-qyousef@layalin=
a=2Eio/>


--
Qais Yousef
