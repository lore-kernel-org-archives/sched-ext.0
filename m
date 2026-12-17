Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520911;
	b=UFintVvOdQM0Lnk9dBNmTTBGT2pl+ildbyA5Lhb2IATO+GzxFaEWlQ1Mn3aAqSB7iDA2
	 99XhZ7Lq4cJJmbViXD8lUOejlj0RUgJrx16mKfSV3F0gRCVyaWF0jfiN5Qhvik9MYPiAT
	 DU7Bo2poMZoIhNrFR2ybT/4HkuzOb51aWjgBsGjlCRfS7Q1ps9WRf/o1yS+ERclvttZSW
	 Wapj/vOzPmJOcBxmDXysTY/d56DX9Lhq9uNvR1GApc4lBOKedSqY9zOgkGCC7eUfMQuEu
	 nEgSO2Nul4WSWBpBzS3i3cQQAZiUlMxfyATeZcTqLfrKI5N6n9Q2+Cl6AsB33UwkPEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KtL5UVGrU4j0L+Zgydb+9WDgNNmaqlr1WgZO7iYhdBI=;
	b=Ji8kPKhmB/D6ec1mElrkrDDWsSjMurrC29XBcFNL9YGkEDyxSEX760KFkRWHRj+vfy8B
	 bQN6cBhzd2mfcCAIrcM+cK5mwUFuimO1nxmd2udoAID9jto4kcKwOjdZM/M7A/7N5Fv09
	 IXRAex5z7G7eTTxJn+7XKeFLr0nPDeINm8OXBx+yKDoWj6Acz5tm9pb0qmVAue0BHYwnu
	 Ch4ddCWw8lMujJ4OnHtz/cOu5zz7eDMW6+PsSRI2s+Ba49XuG8QSda+XYFJaKlFSKEsDd
	 FViOnJtkoZSJ+dDOmcBW8ne0DPj89OTGmlOoNW0R55Xl87WS3WXsMUZpu/Ed9oMhDrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txgWoUtd;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C65606A329
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 15:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C65606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txgWoUtd
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec18bb49faso59432f8f.0
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 07:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520909; x=1798125709; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KtL5UVGrU4j0L+Zgydb+9WDgNNmaqlr1WgZO7iYhdBI=;
        b=txgWoUtd48ct8d3MAMU5A8JM4+X+1E3XUaHFZLi/TtyjJR0QPIIarFdNhodbLGFyOr
         lRydZ4W/B5Y97jMk6C/oVdQyimKGvUfjYB7+xVVWMckDh3Kek2JBaiKNfS+IeyRYeZnE
         j1zry4mX1NyfowtWUfgDla4G2SbNjrCEN5uWMC1EnGAc/3odHGgyiHPIhyHGWjAECBEQ
         gffj5WUll/T+9qr5lramWv4wsSB1OCDxNRP0CzIuVIpC3fqmWGu2XhnmLj6YzUoNfUTv
         K4y4R4O+Q1Q7F3nyLuLAb+uWQTpzZneQzY1wP/jwmTIgKwxogJdz+cV+lc8WlnP9XAMP
         lWrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520909; x=1798125709;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KtL5UVGrU4j0L+Zgydb+9WDgNNmaqlr1WgZO7iYhdBI=;
        b=R0/3+iHQUpa2LDOK40SiSF7dqZv+K+QGjMbJK0ta3E4/kTuCtTjYf/9AUrIDIJRCey
         qowAl/HY3ypkigeFI+1rFflqsvnOb4Ls9zgDS5MUAeqAcT54msc/c/pee0jcI3UbWQYL
         dnoxmCLRDz2IFzkIN1suiSMuR29w1Xqqtngs64OYN3yMu3jn8TC4gxBO46wf2vil7RAe
         d8tJHXZJnvnW8d6OfGq3YJAa/dcuAvxiR2wW3RHPaLNHR1rN0+jUNTANrh6L2cRun94/
         HfKMNVTs3F6ataaTnCtM1A6FJVCinJZR0ERJALBT0BI0N/ql1pRKwtk+yXovw505SAZN
         4Ktw==
X-Forwarded-Encrypted: i=1; AL+hErGXDnw5ofCXeB+g/r9utbA2HRFbM1Wwn9IqxoWutZhgNw4sW/bbUUfejEs9qMy+hoL7XAcVG/Noj04=@lists.linux.dev
X-Gm-Message-State: AB4q+uGXuyX7XmP3J53mrVkmHuhCw3xqrrWVQsWXl6xyKVROXSf+I1rP
	ah627VXz0CjZNJPeudKHNOKwyJPybkx5X0qX2IVtH+R9prwrg2U5jUIm
X-Gm-Gg: AZFdTZdJf6xEvhllfG/LkvToFYdPvelDcmOYE7QqpxmpOuWtpHrIyYh19h/p1QKlazW
	Nq4KFqn/MSLthm165skPjDqAjHpt44a3xOcNttLFJxWJKcOnMHiMyHW/QPByEOapvQqykZgKxqw
	OFt2482G4YDYos9+JmswuDTLdz8wjvyMnkRnvzLbUwqu1T3eF6J5xx1znfQ2Ubsvp5buom9PR4z
	5ZTkLU7MDiyacqbMnfMCfqY1QgapKraVGiaomL9pa+DAhUI1ggP1auNYwZRxKDvnIpNuhlf1kBN
	//ZGxS+Kyr81xxvHxOj9TsSZCJSHV05u2L63XIMIHkGxK2nHJfgDzcsBUQbIXFcYdj+EE29Sm2J
	ZUNMPEGTfQi5Qr6IUhCrU0qTqahulmCCzGYobQuyzSiVtFvmIlverW/74J/+mHsnHf3BMtxzorv
	xFQqfm2dlZ2O+LcYhxhBeEBZ1zrpIGcIvZRdQCG6/gu7SY8Wi96IYh7WFLKD+zD4ymLvN4j/TbE
	ZrnE/q8EvdDhlvZRIgvHXIIi4NcDHD/veFypTILMMMXwj8ArcHs0W0VaTnE3aVrIYwfpGjhwXD0
	sA61+2qq7p8HfPgjBNGZgBx2InR6D37JLDoawUJQ95KZyX6jvPaqMx3cWFwoajE1MouQzbJnAPi
	zxg==
X-Received: by 2002:a5d:6f16:0:b0:48a:f5c5:d077 with SMTP id ffacd0b85a97d-4ec1af37981mr4019796f8f.2.1797520908936;
        Thu, 17 Dec 2026 07:21:48 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm15037472f8f.14.2026.12.17.07.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:21:48 -0800 (PST)
Date: Thu, 17 Dec 2026 18:21:44 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, 
	Tim Chen <tim.c.chen@linux.intel.com>, Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayPjyQ4cCiAp3t5e@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <ayKY7iNsNdyvJZuC@vingu-cube>
 <ayKdfqM1CY_RKCeT@scheduler.schedules>
 <20261217063727.4023795-2-soolaugust@gmail.com>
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
In-Reply-To: <20261217063727.4023795-2-soolaugust@gmail.com>

On Thu, Dec 17, 2026 at 02:37:28PM +0800, zhidao su (Xiaomi) wrote:
> On Thu, Dec 17, 2026 at 01:57:41AM +0300, Kayra Cizmeci wrote:
> > Let's say we have TA, TB and TC. That is by order their vruntimes are:
> > 5, 8, 2. And their weights are the same. Now the V equals to 5.
> > So the lags are again, in order 0, -3, and 3.
> > So now the real lags are:
> > TA = 0, TB = -3 and TC = 3. It is the same as above.
> > So, am I missing something? Which is a good possibility, I'm writing
> > this in 1 AM.
> 
> I think so, in the general case. I tried the same at runtime (single-vCPU
> QEMU, cpu.max=1ms/100ms, three tasks on one CPU, v4 at be663060d1 + the
> debug hooks):
> 
> - The saved lag is taken at each task's own dequeue, so the later-dequeued
>   ones see a V that excludes the earlier ones and often get 0:
>   saved=[-86285, 0, -3451] vs all-queued [-86285, -136183, -205603].

Yeah well my whole mail was to explaining that wasn't a problem.
Above.

> 
> - At unthrottle each task keeps its saved vlag at placement, but
>   place_entity's inflation moves V and the lags of tasks already placed.
>   The final set differs from saved and the order flips in about 40% of
>   the cycles: saved=[-9434, 0, 553706] -> final=[-123046, -123046, 553705].

We already expect saved and final values to be different. As I
explained above.

We wanna keep the *real* lag of the task that is to the V
with all of the tasks getting throttled with it.

> 
> One catch: the throttle task_work is deferred, so a task can run between
> the throttle event and its own dequeue, and its saved vlag includes that
> service. So "all queued at the throttle event" and "lag at dequeue" are
> different instants.
> 
> So your "back to the original set" holds for the equal-weight empty-tree
> case, not in general. I might be missing a path where the throttle is
> immediate, but that's not what I got.

I don't think so. If the original set is kept. And again, if I'm not
missing something.

> 
> For this series the unthrottle path matters: the task comes back carrying
> its saved vlag, and the idle shortcut in clear_entity_local_lag() would
> clear it on an idle CPU. Skipping it looks needed; my runs are consistent.
> 

Yup.

In any case tho. Thanks for testing!

Cheers,

Kayra
