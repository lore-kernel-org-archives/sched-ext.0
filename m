Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798531516;
	b=GoCOkt4JRbcaAVKqD5mKNNqxg8aR3xC7EK4OMDaNKQKoCgwxsulS+KNx3tgbCMwaj4BA
	 yqpKBUliFCKHZ+zaaEQRBPnNJEubz1Wt7EgVLwaoeU7yCDmv1YFfTaMNBd6ut+7DRAPlp
	 vqWByCmKRon5HttiBQ4MsXXMAqredCbNC2X3ceOTiBb331XNGyqYmirBt2D3+B84+SQIn
	 yBSLCU2Te7dj98/QcHcGVt+g2kapPWYBIIstBB6HWONXq0+9ahwq19aammKvKJrEPlE0+
	 RcmI0XYYbcVelW0RXmcSeiOcUlCqf98uIAH28NEuniIMEPlqhbh/2yxQmOUHjfOQoMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531516;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:Feedback-ID:
	 X-Zoho-CM-AccountID:X-ZohoMailClient;
	bh=knapUfSwQDgcrC40HvBslT5sU92pUSh10H3n52Cb1Uc=;
	b=gqWiS9PcTmrFISbc7+cspqzk3fxb4E0eGpBctma+ol9dtsxF+lnEFGKE7jxLfLHSKxwi
	 IKeB78TBJ+a1C0NkwCnkGwao/dmx3w0BhQZ1Dgzrpox88cCoHybLPRYj9ELtSE+WuqRuo
	 tVowsmn8w6dlmU+60hCzd/h7Q+N2Iq70DgqKyumdOvRagXAANvscLTDpy0oya8AW873r7
	 fqjChr/iTcXbDfUbQXG7hrcD51aD662mTu8unzDbQ88+i69yH62UPSKL6fkRvLN+zIbJF
	 SsKMHmSFUl+R+q8kz/fAbx4qJTYVW+m6CWSMCn8G4kHAhtx6v6bZrm9RtMagPVy7IXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=D2zlGHXN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.92
Received: from sender6-pp-o92.zoho.com (sender6-pp-o92.zoho.com [165.173.180.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FC5606A31F
	for <sched-ext@lists.linux.dev>; Tue, 29 Dec 2026 08:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36FC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=D2zlGHXN
ARC-Seal: i=1; a=rsa-sha256; t=1798531493; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KVXsKYegDIwG4U4BrJjGXjyN7Z5s2s16vbImo6ld3fSDiFYFXv7I0Yz0GPhq6x4mYVzPRewGydnPmmvfZTCxPtBauztdUnRnZFtIKQgENxWlSiVCpXo9YOtB7YgV7V1sh1Y34VaBfaE1YD6OP6yv2NEC2FVCtxbsBijNmG/19Jk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798531493; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=knapUfSwQDgcrC40HvBslT5sU92pUSh10H3n52Cb1Uc=; 
	b=fstaMSL4ekA2St2bkb7m1ZO/EHlReaWtyxrUQkU5q58ufsdj17GZxKfgKnVL5WCUfkMnWYbduhg1oFCg+rtDyv41Bn2aj06ersZc6isNPsguvzRh750XzxGzCwAi08rR8woxGB/dpPhrkE02r4q1aQQOTPijqv5gEIBAgyXWcTk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=kingxukai@zohomail.com;
	dmarc=pass header.from=<kingxukai@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=D2zlGHXNwODifZZZIq+2WMK63YZic9l71z5u+dsM/098qW0FkzwW+mYPlVURUifQR9k7m4W5wweysE1BELzIDiLcBGYyW6ly5Is6Na39ZPnNbPdXkHRHTJVZosOvlbqTy9noC2wZyzTMrN4p5Th60BEpUydGrg8OyYEr4B/MFqE=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=knapUfSwQDgcrC40HvBslT5sU92pUSh10H3n52Cb1Uc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798531492378115.83353660589648;
	Tue, 29 Dec 2026 00:04:52 -0800 (PST)
Message-ID: <5f100271-4cea-493c-8182-2d377df58a9c@zohomail.com>
Date: Tue, 29 Dec 2026 16:04:44 +0800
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
Subject: Re: [PATCH RFC v4] sched/core: Separate task selection from donor
To: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>, John Stultz <jstultz@google.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org,
 Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
 Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>,
 sched-ext@lists.linux.dev
References: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
 <20261229031240.2368545-2-soolaugust@gmail.com>
 <e2826dcb-ef0b-4553-849e-90856939b6c8@zohomail.com>
 <20261229060353.2437824-2-soolaugust@gmail.com>
From: Xukai Wang <kingxukai@zohomail.com>
Content-Language: en-US
In-Reply-To: <20261229060353.2437824-2-soolaugust@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Feedback-ID: zu08011227cf651b61384dc1666ab253e10000261c63ba5fe96aa4ce8424a9c456f4a17ecef87e3b86a7b9b4:ZohoMail
X-Zoho-CM-AccountID: 2ee5dd3c83366259b2ba1e9826250ffebed1ef2dd213857d649ad25aba73b429
X-ZohoMailClient: External

On 2026/12/29 14:03, zhidao su (Xiaomi) wrote:

> On Mon, 29 Dec 2026, Xukai Wang wrote:
>
>> idle in those 12 cases? Did the RT donor always take over, or
>> did some of the retries end up back in SCX?
> Both. I traced the next __schedule calls after proxy_resched_idle() on
> 7.4-rc6 + scx_simple: 10 hits in 240 iterations.
>
> 7 with why=resched_idle: the retry picked the blocked RT donor as rq->donor
> (next_class=rt_sched_class, execution task the ext owner) with
> released=0, and the CPU saw no cpu_release()/cpu_acquire(). Later
> rq->donor returned to ext, still with neither callback.
>
> 3 with why=migrate: pick_again re-picked the original ext task (donor=ext);
> the next ext -> RT switch did call cpu_release(), then cpu_acquire().
>
>> resolution be transparent to the cpu_release()/cpu_acquire() pair?
> Yes. Skip both callbacks when SCX resumes; emit one cpu_release() with the
> final donor as args->task when a higher-priority class takes over. That
> matches the trace and avoids the pre-patch provisional-pick callback.
>
> I might be missing another case. One correction: deduplicating dmesg
> replay, my earlier number was 8/240 hits, all 8 missing cpu_release().

Thanks for following up and tracing both cases.

The migration case is exactly what I was concerned about, and
it's particularly helpful to see that both scenarios occur in
practice.

I'll make the temporary switch to idle transparent to the
cpu_release()/cpu_acquire() pair in the next revision, with
cpu_release() reporting the final donor if a higher-priority
class ultimately takes over.

I'll verify those paths before posting v5.

-- 
Thanks,
Xukai

