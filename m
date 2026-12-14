Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257531;
	b=kytnve/se/6Kz7ybITaPnP3cdPSF4Djl4YaI2D9PnmJOg9pepeQCqJlMVlqQdUDViBPY
	 4wTHGzkiW2yWti1GmVObDp52cTyRziWoPyxq77hR7vgrf7dIdfaORQs7Dcc7YmAtr6Arb
	 2uPHmVvyr0S4p6dAVJgZEFBp/lb7qb0Dkq9OCzWsu0HgMjkz+noQxyvDbPBDEIZGp542g
	 uGSm60FFJgs4SwQ5b1Ci7zfGsvODYiyR3SNDfGD9/Cc8DN7vQI+8lHisW+xUw5Dr0wL77
	 i/XpIi4jLBZk6UrtR8ws30Wd0rljmUkKuwfeSyNltdJtqVg7m8mAAZ9pq3mnao3DFtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
	b=0nTvWexiwr+WHihWtroTGPUxFN/S/QWNJpTme9Ok/rMjtWlmJ2AaLLthLYE3J572us8U
	 1hG+dQDn6PVG09le4mrVdohYyzaPcmIINa2ctdt5FS/RFY2muvN4YvtE1qXgcZZrklp1r
	 x1xehmByPqrGSRd+OIbKqnmfKn9mmMo1WLJNEVSqqJDUbave59C2pXIY/rje8kEjsY/OV
	 YakXoNXUFGucVzXilyv43aiHJEcxI+k/SOCFDdheT2qsH+AmYHB0bRgqGG4uN6MCUECqU
	 E4ZWQkJMp/rFG3Jt3iuH37T48Cq3VIHjzMA2fmu9cKK93T1SPr7HWKAoYix7nhCbKdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NgiTJkWW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D88606A336
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 14:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D88606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NgiTJkWW
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3618025a12.1
        for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 06:12:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257529; cv=none;
        d=google.com; s=arc-20260327;
        b=YP3GPJL0l7a2JFZIwCTH0aJ6moMAct09EanBMXVjLzgv7ILYGfZvaTuA6qwaAd0RQC
         M3faDjLyoAHJPxX3A1/bYmUMgTn6DcYKSrhm1b81+9fMSwVf8XS8eTb4blAkJlGsPk3R
         efByMH4ziSMPBz32K3ohTqDgXnLb3Dzuz0CT9Bz7ji0vZYI3iHdtu9j+HfmBr+fzs44C
         VJdIAuB+SL9oR1e0sGAtGgFsUjBHbHeRI8502xXDecfNWg9yMjRcPD/p5cEvphQV8Os/
         SjI9Oz+llIuYuCH9801B/71cS3zWJIqikGzV3xqunxApM4Fk1rZwOItqvFTXiyib7Qg4
         9TTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
        fh=uBivtVBa430Om3fJ6MdPqGcjgQoOS1DSQUlsoKMW7fw=;
        b=hYDgHUr0Z6wNQQ6q9FE1+JWn5xHODu1Hr10v8ZqSO2CuusKSDiLaOAfGScmSz1mBZa
         q6WtOBTti4GQOHQs9gZm27cHXM2D0hjCzRxAgD3IPgE2JrLyufJfMyersaGe2oiQazB2
         UlQEve4Qkw4My7w0avVOquIbdP7sSkmowM3J5gAG/HwZJiQlDOdei3I45KcIhfGbYtdv
         y51xfzUT3QZ2qUlcQvd2iviUf3BwPbwCTgmhupCXjBbWWygSsBVMVYSeHj1BLeEt1z89
         OaaUnYVnZveV7sVPGPHx1qZNle1MIyK2SWre9khPS6djf55WDS8KR1cNT1+ZSVgJk5+h
         HtNg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797257529; x=1797862329; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
        b=NgiTJkWW183MFqCsK3cM5KiHTuiwrHAkVT+tjJ0JUHNZdWnsMn8yPXos43BDRK7ZqZ
         dPE+OhbpgZOoUJ5vtBPH6+k1HvsUrRHOccjq1GVLNtpwN/BES7Arciz4tALImp6Ob7Nz
         M8JcDavpxxpJfI3Ug0Fcfu1WMEghKJ7I0GKCq9BN41S8ihYgvGDpIVWx3WHEsGutUB9a
         5rlOxY1Ac1NMAfQWSscLFlrENqVhuIsJnBrMmnUl4YJ6hwIsZRMqyvP8cETnM9XVg8CU
         x8mZRpEyzPF54dUX4m6v8QwC1VXZ7RSsGVUdvBW7C6whlKxJcdD/Y7dp9UxmqsYyxYAT
         kq7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257529; x=1797862329;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
        b=q7AqLSUiEc3N/I6niQ2LwZzE2S3odzh0hEgDfiCKLpRTHVyVxrawK31IVE/uSFi/D3
         +E8LeY/guQ4ygA3zhC59i/7x5FCmTkaL1JWzMCOSAsUP1CDVBPmg6cv+46j3zcEesknJ
         CMn4wleG0BLiFFuutCkHyjySQUjO8xaCjidtkJ3MFzlqRPDDIvOeOUP6CTsVLJI7W66b
         ylRmW/hSpZk0NqoIEbj2gMzZlYYS04Dc5pTJ8S7NEqP3XKOZ1h8DTFPs+7pWFx4rMRpK
         BWLBQe6unknNLDooV9QVpg+2VkAZip9BZj/JXT1eeVnB43a2Bo1NaVX8Fv3bLId3RqtH
         nM4A==
X-Forwarded-Encrypted: i=1; AL+hErHhF3cVrvd/f6SUl9m8i9MWB+RKOdRWIzj3qvyhZjhOOnni1EptGYi33L+l0Hp1OLJImdxTM07UQSg=@lists.linux.dev
X-Gm-Message-State: AB4q+uF76gJhdhMPBfL3xA88k3BNee0M3SpkohD+kwTQnO5KhOXl6lYm
	XiZfVoRsP+w4BiPXpq9UnUvZBsHB70ls8UYEHlp/QBZmoaEiD2645n1yW8NVqWV6tr14wJPhZ08
	kv0fKu7s8smw/XFacT0zoatfaqbPxEhlxFHkQhsIhQQ==
X-Gm-Gg: AZFdTZfi5LRboaerO25oUofwlEm8M8CYMDe/XNIVqnUwYQTrHddnRQ5onmuDicU769r
	ifaldmtq4Lq3sXodzGb49XnhYFsUa1edZ67rdUiFdnyE7zzvFn2Z3ntI/e98gT6L0Zbihw7ZS58
	RqK8tSgno0Yu90ySoXF09jnlTpDXUyUYYM18qU9Pk87oB0EOTu89Rp/y68sPOFHxZkY1U/X0h+4
	7ukkNFGEWfTccw5pQ3BakbjQvOM8v9ggLulloxKJfv9N21SLEuqXhGOyPFm1QefngB+RnK8vzIb
	fdwwjNB8MDrQB+6GRKd0C7C4PhaM6b3Qnzl3Kfz3ggLk27fksTGOiCuZ6Y+94Q9dtKjgC8PIX1O
	IO2sWB0Co8JMnCLRkkgAfy9DUtksQGlA1nodooqvpaqCs13srzaG5rkl19ACchNP2RHHPfw==
X-Received: by 2002:a05:6402:210b:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6c36ce33cbdmr3411751a12.33.1797257528636; Mon, 14 Dec 2026
 06:12:08 -0800 (PST)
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
 <20261211141119.1442608-18-vincent.guittot@linaro.org> <e21b4201-5727-4f96-85e5-d7661ffbd78b@arm.com>
In-Reply-To: <e21b4201-5727-4f96-85e5-d7661ffbd78b@arm.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:11:55 +0100
X-Gm-Features: Aa3M54qmxKSqJwBOIWku1nhXSpcRT7k7dahZpmOQP9_wNN65GOxRFeptnnCZ9kI
Message-ID: <CAKfTPtA9sASa8Cp2dBkcER9Vu+Ptt+jafuoSSLWKH0f9XW1NpQ@mail.gmail.com>
Subject: Re: [PATCH 17/20 v4] energy model: Add a get previous state function
To: Lukasz Luba <lukasz.luba@arm.com>
Cc: qyousef@layalina.io, christian.loehle@arm.com, peterz@infradead.org, 
	kprateek.nayak@amd.com, sched-ext@lists.linux.dev, changwoo@igalia.com, 
	bsegall@google.com, rostedt@goodmis.org, dietmar.eggemann@arm.com, 
	arighi@nvidia.com, void@manifault.com, linux-pm@vger.kernel.org, 
	vschneid@redhat.com, mgorman@suse.de, mingo@redhat.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev, 
	tj@kernel.org, linux-kernel@vger.kernel.org, rafael@kernel.org, 
	juri.lelli@redhat.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 13:48, Lukasz Luba <lukasz.luba@arm.com> wrote:
>
> Hi Vincent,
>
> On 12/11/26 14:11, Vincent Guittot wrote:
> > Instead of parsing the entire EM table everytime, add a function to get the
> > previous state.
> >
> > Will be used in the scheduler feec() function.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
> > ---
> >   include/linux/energy_model.h | 32 ++++++++++++++++++++++++++++++++
> >   1 file changed, 32 insertions(+)
> >
> > diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
> > index c909a8ba22e8..89cf109cbca6 100644
> > --- a/include/linux/energy_model.h
> > +++ b/include/linux/energy_model.h
> > @@ -224,6 +224,26 @@ em_pd_get_efficient_state(struct em_perf_state *table,
> >       return max_ps;
> >   }
> >
> > +static inline int
> > +em_pd_get_previous_state(struct em_perf_state *table,
> > +                      struct em_perf_domain *pd, int idx)
>
> Please generate the comment with description of these fields.
> We have that style for our API in the header.

Ok

>
> > +{
> > +     unsigned long pd_flags = pd->flags;
> > +     int min_ps = pd->min_perf_state;
> > +     struct em_perf_state *ps;
> > +     int i;
> > +
> > +     for (i = idx - 1; i >= min_ps; i--) {
> > +             ps = &table[i];
>
> This one is a bit dangerous, since we always use our
> internal stuff to avoid some mistakes in API.
>
> I would recommend to compare 'idx' with the 'pd->max_perf_state'
> before the loop, just to make sure...

Fair enough

>
> > +             if (pd_flags & EM_PERF_DOMAIN_SKIP_INEFFICIENCIES &&
> > +                 ps->flags & EM_PERF_STATE_INEFFICIENT)
> > +                     continue;
> > +             return i;
> > +     }
> > +
> > +     return -1;
>
> Hmm in the scheduler code we would check against 'i<0'
> error, so I would suggest to keep the style for this header
> and 'return -EINVAL;'

Ok

>
> > +}
> > +
> >   /**
> >    * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
> >    *          performance domain
> > @@ -375,6 +395,18 @@ static inline struct em_perf_domain *em_pd_get(struct device *dev)
> >   {
> >       return NULL;
> >   }
> > +static inline int
> > +em_pd_get_efficient_state(struct em_perf_state *table,
> > +                       struct em_perf_domain *pd, unsigned long max_util)
> > +{
> > +     return 0;
> > +}
>
> That is odd, since 0 would the valid state for existing EM.
> Why we cannot return the -EINVAL ?

Yes probably

> Do you need this in fair.c even if there is no CONFIG_ENERGY_MODEL?

find_energy_efficient_cpu() ->
find_pd_cost()->em_pd_get_efficient_state();
em_pd_get_previous_state()
and find_energy_efficient_cpu() -> find_pd_cost() are always compiled
but behind the static key sched_energy_present

>
> > +static inline int
> > +em_pd_get_previous_state(struct em_perf_state *table,
> > +                      struct em_perf_domain *pd, int idx)
> > +{
> > +     return -1;
>
> I would prefer to align with other functions there, so:
> return -EINVAL

ok

> I can see you check 'if (i < 0)' so should be OK with this
> error code.
>
> Regards,
> Lukasz
