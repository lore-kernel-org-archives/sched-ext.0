Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340986;
	b=zGFakUcY4pIrFiJriakvADj2XMp4mBns+X7PdHTM9+MXTGph+0qp/BmRY9j5+XsiQaU6
	 ETqjNj0Ma6j/I3lzvm6voL7yVM367dmF/TPMatvB16Fe+zcOE8NNnFgd1YyHVBY9eV2u3
	 d7c+trkV4rssR8HBMPLnI4McSnCYedaXpJixRUmwOgDpJYKAbOGE4ytEaI124nxM75ZYV
	 9/1nCbFyya5E4FpM/jU+yevdWa4OCuUv+XLG9TxnLha0lGXqr8P/dR4poUhilE6ImirBT
	 eraLlgv/ejFh3OJ0WMnjEsJ+PNATwmS7Ihs6M+ZzMvpaUABnvd6K7BS0fy/66mTPrGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
	b=CsiK7hk2u11jB03/s7PBL5TQUsYsJkkKnTdH3T0jWoWNuJNlS1Fpo+EFuvhgxGqGozIp
	 8dzwyM5qVtSMuARs1rqOxrETblB1YMl1W2sfjqUEtn2byEG31zDpbgPbJDpyqToBjajK0
	 XcHJErmgyBKhxLHiX8ofE6WbbFaE6/AWtP2ivMR4sI8glnKUGoRLZSYls5RW6vfNEayVf
	 vSsi8XtkJKxC8SKdJVJ+iLm1ZTocQGXMeKxShBjjYcfqzKRUUwjePejEPACChjGYl/y6H
	 poC4CJP3CD9jE3dcKBVVH2ePpDWmZvUe6HjMTnn14jFiMAWjsdJApBXcwVhTSv6x0NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RiPcAUTk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1566606A32D
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 13:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1566606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RiPcAUTk
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1081502a12.1
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 05:23:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340984; cv=none;
        d=google.com; s=arc-20260327;
        b=TOw/UNLENxNy67pIGlFPNhJuuOuj+IgGt4kc0YOb446GtKkM7rBMuRW88wm3RnqKyO
         t1wkZ2DS86FBnmyiZw2h+mvyEgDyVyXW5XLJrXJf1fPDuTw9RfCQZj4xtpsWkE8sWYC1
         awbo00FAFmD0IlO2bLpTjkGFuzqqekpc096nlLBN1uPRAHqj4zONh4wBcoPuCyp1lV5S
         fHKpTiHywnHyVxDAYN1LzJxUzSwj1YHkmlFMXwF58qzQ/V1BG27/n6BwF96FpPVNFu4P
         IzG/MXfSw5SR23A9KvpSH8X9Gn6fRht68pbOXDgAGy4cwW0oRy9N+LIweqR/p1EAIz7Z
         A/7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
        fh=dsOrjDoJ5QiopkWB6l5xK7pHM4ABbyb7kGlfbzsqe9s=;
        b=D4ma3N2jMsDbQ5r7kYmdwby0SbugzaYb+gN1vyxZU/0JNHrJB7rXFZ0XP0nsdt1NXo
         14I/Zg0duWMOqdpx3uQlnny/xfJVQGvwvdapsFPLFt05qW1Ew0IfUIt122ELh7XglPjg
         6qOKRkgtZspF8izLVTkKbt23oCJFpRmzwnsSnnWT4kPx/OukoA78EbmDYWfJ4n2YEYQV
         G7Z+osYcML+oUaRE8rYIolQodzA2YDEr5BUWdssf1Gcst9fqxqFLh67VLx4hYzThYhTw
         +rNdRRj2AbEkzAk0U9A9KVwDwH6L85vPdYNwpnGxwr1auQ+IRFiYYPBlReIgaMzAyvU5
         ZGPw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340984; x=1797945784; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
        b=RiPcAUTkT3pB6mzLVJXSRCQwOxoVn9+2QaoFtqi0sLSFCKUVJI7ik/YczeHEiDfp8K
         KE/KjYD3iiwoWkWZv5uLhIoc5iQQEuey8Unk98yLPN3gIGmXbXX3A+VOUwNft36VXqQy
         Zavwctxme5vAWghWKYyO6M/FnVVOAmdHHVgqdW9wBkfm8y08hR2/2RpeGvSXtpi/HEOB
         KtFDd2n+pd1Z99QC6alWjpsUDTj9ltfRSXW9KqoGiDWdVJQArfmXAKjJcyAt3olHi9bJ
         D+pCW1PogMWpkpwk+uzeZ81i/4ds4JJIGeBjZquK41p39KqNy7N+LpaodgOBH0W96eZe
         xOjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340984; x=1797945784;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
        b=2gTwRmAI31hg1IO+yufsiV1LWLUQFobdSLOpBI+O5cCU6foa2R2csRIfONZQs+0fwl
         cyJGgO27vni/eFRIoEkZRo+IpniBvHyy0iA4qce28CVjVbSHqezHd9usV0ttd0PgRpgs
         5tKNzEBbbiCzdHAAocbXoVO8l3ZN75HjASN8DOF4OThyxoYo4eu7C7448bPTWbYSfCiQ
         aY1F3FHaqxnutkrQfch/x/+VOIhiyLdIqkEc2J/gQCa+dMd4LqsntMvub/yNJMPKdV0g
         qjpyvyebxrbDzbKslapWFLaVSRA3Vo49yzgxYdRBlgq8C/nXmx+IVa6c4JCkQjST4itC
         Udvw==
X-Forwarded-Encrypted: i=1; AL+hErEolQJFG7Lm7NQqmxjzeyRKow71Y/ep3T00tIV7AqABVRuHr3WkE+ut4nEuFF7u9STWOYe86P8678w=@lists.linux.dev
X-Gm-Message-State: AB4q+uF9n3/HDsXox1uIHm6luKmttjpfdidJNghIa0JlRzIKHJfsV/Fq
	KxQR/PqgT9jGSZi1/zglX2enNPAtL3FPtqZJteqBIeaWw4hRwzDwJQl9Sra30KXXfMuYg+PCFJT
	obNmyH9bCouxMCVoLuyOyOQ+t6tkW0yWS+nfZlo3E1Q==
X-Gm-Gg: AZFdTZfbeDW6ZBGE+Vji1mP9/HTEMgjelK7gI4r608MUW2MvyvMfQUAnZSvfmsh3nAi
	5/cxXyG7/Dt5qo+P6x29WIh4dhxDBMo8hDPnkGZFrp0Ihyn3WAJ+E9XyU5IwOhr4kPb8JXAfqbG
	drtV05lHM4imClAhzvjikyC/abj/mQAoOCY3LqjQv2NWQLojuzVzklv54TEUwKa7z+4xoq0UPhD
	CoJzRMACJMw0OjZEDw/16B63apEnJUyPzIHUwQnFCyhcNL46PLC0E4j554Kw577Niv6rzbkNPI9
	bml6SU1eCqsJeNF9r05fklVaJbHJQrdqboRZQ+FboL5isBgqP+oo4qTY0FmzRWB6x9MKnTHrvGo
	P+MI501t2X1K4zkqbRv7TqPjLeCt7U1dYcPvmFX5m/C75NC89WrHzqmwU2P3Y8W6JK47ZdW5NFw
	l+f6nyYq293OldIw==
X-Received: by 2002:a05:6402:1f15:b0:6b7:f00e:5e56 with SMTP id
 4fb4d7f45d1cf-6c7c5a0807emr1652119a12.1.1797340984217; Tue, 15 Dec 2026
 05:23:04 -0800 (PST)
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
 <20261211141119.1442608-16-vincent.guittot@linaro.org> <20261215112909.GI1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112909.GI1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:22:51 +0100
X-Gm-Features: Aa3M54ruKGkwGrw-kyKgx9cMhnpwZ02MO90Xk_lXNa5VY9xp9cAnAeA6sJe9cJw
Message-ID: <CAKfTPtCZUDTY2-yE=hA_s=ouecNApfgSVP9NfkDx3qvWTmM99A@mail.gmail.com>
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for fair
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:29, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:13PM +0100, Vincent Guittot wrote:
> > When a task is alone on the CPU, it stays on CPU and can't be pushed to
> > a better CPU. In this special case, we use the tick to check and push
> > the running task on a better CPU.
>
> If it is alone; what is a 'better' CPU?

A bigger CPU in case of EAS as an example. But we can image extending
it to cache awarness
