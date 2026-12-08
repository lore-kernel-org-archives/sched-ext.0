Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706293;
	b=qV2afRQHS5SG9JMg2e3EQXLV5IgYP7qfab3k9R015oFehipnm6ezocPvrJ9kemL0/jmf
	 RiUk3QFRorwk/MGZy3m5Zc5BAX7/b33SGqxCyw8jAqgATAuxGHg4o5DGTXz3y1zzowkE8
	 GZons9SRqNT1eE3kfiWTVLcp5uTLguzPrhycBFJtcFQSoYc4KlK0MUB4GjvwBp1gRkevO
	 o5Vk2gEeNalGPFkDB9hgUVKqdraruhFrYEexDhPGsSxoLaF0HYFaagiukYy8mhZR1FkR6
	 z3tSAX0d/tk4Woa+0i1bL6kw+ESI1K4Glv3wmTxgP+m5K1uFWbpoljNU4EfbhbQPx4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yLyqH3t2ibB5/Gqh/lR1pvd7wVwzMN+megtZOEItVqk=;
	b=tNVjZ/zD1SAVNT0ecxnfiOa/YLfrAIuKNNCJbSpSjUPfjBvQtH1+6ijUeMhrwpod1pI4
	 2/SK81aMUsVHxgPunDOOp5yFYSqb+JV+WK1LWZf0xWDoHW2FzE8ao/Wx9EudQJluPbSil
	 C/lqbKyr7FMMapoaAP3BPhtBTblnYVIxq609L5nDOO2IV8wK/b56icsV7Z9IQ7GsQ7Uox
	 hywbPAKzNvnFg4cRxbdpBBt3c315RCPuX5lBrQ+8lJ8/3H/urYu/L4swqhS5bWQMBBTyT
	 Oj/+RqpPJqIBKUZfFhLRbGxHnEpaQ6irdNR3eOozUZdGSOcX1hPdBksI/469ijyy2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QVf2hlg+;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11CE606A334
	for <sched-ext@lists.linux.dev>; Tue,  8 Dec 2026 05:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11CE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QVf2hlg+
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3425098ae4bso502188eec.0
        for <sched-ext@lists.linux.dev>; Mon, 07 Dec 2026 21:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796706292; x=1797311092; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLyqH3t2ibB5/Gqh/lR1pvd7wVwzMN+megtZOEItVqk=;
        b=QVf2hlg+wSf4wuHsVWfgoEXbhvtsiRpNqQkwyX5IlXYVHbwfqt5dzQ0eH6RL/Pfk7M
         kMTq02xNx9G97EJ9iL1Og4KGpmmSxDsCDv4r4fQywZalEcuZToByJ3xP78JwoB69zUaL
         yJOzHakXFbk6/9ITbZ5CIfD6UgkvciariUSAMZ1u7M/LLws8aQXjX0wAPBKuMs1+s1hc
         lqtk7fnFRYmMtae1OEOiBB+C96NkLZSqjeZIxsDFpibiKtdRuOu36IWd1by58ljlepsn
         hfFjXsBzkRQGztCF9stFa2toIHcciFK+GWl7JC/RZGkln3uA7MmXcg9lwUfphh5e/lvu
         JzsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706292; x=1797311092;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLyqH3t2ibB5/Gqh/lR1pvd7wVwzMN+megtZOEItVqk=;
        b=rPHqKPTKqPT+syTRaozvhU+8GWTKyUWfbOdMBUsBOxGGTwHw168olCPXCTVi0KhzaF
         3lBvhld0Wb1GODfJuGBxA52Egg5d/Td2J26cP+OOBaBy2KVEdz5gB8gT/sDclliqZGhg
         wVVO1bCMFMovGQ+sAg81GdPO7e1AmaxAN+CwUdAFtVeZslezbJfUKBVUVoO10cZavaLv
         e+Ctph3pBwdDviQteaUqKESy+zbH55mOn/NuR7apszyKd0Fs7x68+ht76UUk6/lpo/DA
         vP9Wpl6bh7zFSeTyte+jrsw1AqbJQoqNSX/Qq0HJ7WFVlWgzTC+F98ZgImXwQ+Lgn1DC
         JlVA==
X-Forwarded-Encrypted: i=1; AL+hErHA0zDJvefGEjAiLLNzHCj6rgc9Gbx4ZFUANduUk9uN2I8hKdrWCRRJtP4CvIMZ0Pv9XxPbZJreHOk=@lists.linux.dev
X-Gm-Message-State: APuU4Z+qQ9cN5IElB/AcbkCOfzxvYJ4gFq+QfcyXJshP2/NR/KTQAYu0
	4fuOB2tkvnNXrkRMcZ4vdT2G8BBGwPluqhdss/n0/sWjR8tAeRKLFxhRL1gNr1uNdc7JObw6jqX
	sA0qfRDiKAdl7UdmdlQ==
X-Received: from dloo11-n1.prod.google.com ([2002:a05:7023:a4b:10b0:1b5:58b9:e078])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b053:10b0:1b5:b09c:c575 with SMTP id a92af1059eb24-1b5f377a37cmr1617992c88.10.1796706291545;
 Mon, 07 Dec 2026 21:04:51 -0800 (PST)
Date: Mon,  7 Dec 2026 21:04:50 -0800
In-Reply-To: <20261202060113.1950478-1-penghuang@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261202060113.1950478-1-penghuang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208050450.121038-1-penghuang@google.com>
Subject: Re: [PATCH v3] sched_ext, sched/fair: Drain blocked load on scx_switched_all
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Peter, Tejun,

Gentle ping on this patch. It carries Vincent's Reviewed-by from v2 and
still applies cleanly on top of sched_ext/for-7.4-fixes (c65f28c86c4b).

Peter, could you take a look at exporting
__sched_balance_update_blocked_averages() so Tejun can pick this up via
sched_ext?

Thanks,
Peng
