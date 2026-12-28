Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455622;
	b=UriODcQIJC0wGWhtxaqqB69EzHhmhTCsBXmZwgKS0ksnVGa40tJkFVJ7QpqliFvIRL5a
	 oIlGZa3xmXLsjy19nXlz5oE18ODy1N5qksaiIXtxE/C0tob6/RXVfU03CT0voK2/+l1DR
	 W7671n/aPtSV+cNmPgHgclKUI5ga3lOHGzPVKrpPrmRXutiJfjNamOGmc5v7tzer1TUgj
	 hn8eEnNNpGBt6FuHE2MOE0Mqm4Gv/6jaWltptP0QraDQk/Ec5o2QR6D1um42/6PhPz1D9
	 +/oTRY0rMEw+gHyMnJNdInnf/wGG7gLBRuoVGHTaF2E1TNFfjyoCaGi15226r0lcspg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B3RAMJZoV5gUnvGDAd5Xg4REmDE+75AEcLHEowqCdbc=;
	b=d9OgjwGlaGPY+AqMpy0hf+RpBuCFtX0+uqNBdodIGf2G9NC2EQbTigtt9r49+42ndqjL
	 lECKCSkvaSjK4zAQdVTsO7MWh/PvwDSl4tQfmvUNTbLbzyYYAcWbfXVYEGOH2ZeN0fEqf
	 QPJtltfIpAaClUZBO/3QciP5jmmQFzlL+3PcxiMDS9yDJYOw4G/SupaZZ6zd1p4v7apVB
	 PqfQZIT3CSU92LT0FceEbnJh4lHUAGggJSnw/+XShRGs+CnzZ9+qd+oj6rXob6x9F+ZLy
	 x9IR027FkscKSrL1dGW780pxgjewVAkhvPhm6okxYeP9v3QaIAzfghYmuS/eZZe8ncA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU0gduF5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C21606A31F
	for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 11:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU0gduF5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso46752235e9.3
        for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 03:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455620; x=1799060420; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B3RAMJZoV5gUnvGDAd5Xg4REmDE+75AEcLHEowqCdbc=;
        b=CU0gduF56pMaoV0wlZBf0WcTc87YGesdhYw5XBEkpIqwhiHZ9LNZvQ86lM/U2hyoC0
         1oTljLKqKL1xeRThTfROTmHsbb+IrW6GXXld90nOhehO5d+Z0Ok4ETHe3I7aefn10lOG
         PQDr26V1RC6NFSC6KVqZes6hJ2iHeK7jD/LN0Yem9LoHzao+WmvavDddVb4UV7zKl3OR
         qQXARYq7TH/kp2bitRFi77ezcMAgsrbmf0ZFTYOJVA8m5KszzmXFfAkp/bt3MxRbmCS4
         PddwU6/zYzYilUgmJddm7sOPDi1XRPiYhIcKnz3DzbqFS3h5T63VRXb41XBXkeNHzOJS
         4Img==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455620; x=1799060420;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3RAMJZoV5gUnvGDAd5Xg4REmDE+75AEcLHEowqCdbc=;
        b=1BTZo7SJ3NcNeE2tvNYwHOl2qRKI+9o3LV63GOVCSq7al+ttg4joJnYPOrJo14bSLU
         aAncLgr4Jo8K8pylyqp0xRmEOYXynTYLrCESRH3k19XKqSj69HE/Cu5PD/8FpZj3DR/7
         RwMKUKsxiGskhdPIulJLa/aRAZNo46Dpjpb6MC+K+QfduojX0nMVYayACIOz5sQMxUJG
         LGHh6eINa74D+sK59DDwa6dq2izfj6hzzO7eQ7oGH1aAqWNvkgNeX6LCyJQMPJ7s83CF
         jO6xpDsUKFpdZNILpnAHAWjJH6WKBQV8WKKu1EFRw1sYOA74X6we4n/fyv9htuZ0oi+S
         O+ag==
X-Forwarded-Encrypted: i=1; AL+hErE1jPvDulI+oGJNJsBPaZtDrAMFq9mYTm3mFcsclFRcFkNnlVGvR+cOenxMI6/pyw0MxFFLj/OO4tY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHnCcupgzvGCwjhlqm/YrdURxxvghiDpkKxPTE2dH/cIPRmoDjP
	0tLYhUJHseN3tQyszV4BPsGrPtqlq1IxZoyiyazaaaVD/Yv1zXjykhZ6
X-Gm-Gg: AZFdTZcTUkcBuF8pspl8gG7XBXGSWemDT3C8PYeryeIbUUmhkliCenw3bA5L6qibUK2
	zrC8RA85IdB4GW4f5KCzrpge1geBZhELyN3i7rLR1t4spO8i0xp90v/R2Rw2P4mF2Zdf9yz7Ev/
	DwI74e4ZUzjwU5BdLMTf4qG3X9aQ3PnbfOinE3wodQRQZjLWsmNQ8Pn0LoPNSOG7+cikgW5i4DN
	W7gxKxB7m+2jPe3NB13mV/1FIfoznp0ue74RK4XkQ2wzJgH+0gaMM9QRVX619xj9J3GA5Zc/oT3
	ctZm9xJ7PKuZRGGR4r45sF+52nqutfPeUACeiG40R/918WC6jghxI0sEQPQcnh0wALzkrVM7Iyi
	7sSN7IGWXplc/m7b1jGmvFqaLNNL8lxNHBfdmvY79XYMF7ruq5hg+CjAGO08csCiHDJl+ty7d9H
	auXTmybxNOdC1/wJV8KYsFvI5arCc8HOiD5lL4QGnoDJtlTh4/vcmMqC9OJ1aMWkjZfJnLW5QVs
	qgoaOa165798zj96IzeGeYaRa2DifshFSmA0Rj4q+7lEYPdWzKXJAOP8fBzx9Nqeowfs747IEuZ
	ddFZpPQHGg1JYhOtvWSCFXYJgvHr63w6TfOGS+s0cGwq00Gk2imQ1zLVrpaCFK3wHlisl6eN5gq
	xiv5Q4yVz0PLIRQG4bPoq1BqOq4pN59uA
X-Received: by 2002:a05:600c:37c3:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bdcf8e856emr343137675e9.29.1798455618527;
        Mon, 28 Dec 2026 03:00:18 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm590609115e9.6.2026.12.28.03.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:00:18 -0800 (PST)
Date: Mon, 28 Dec 2026 11:00:12 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org,
 linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com,
 arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev,
 qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com,
 sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <20261228110012.7959bf81@pumpkin>
In-Reply-To: <20261211141119.1442608-12-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
	<20261211141119.1442608-12-vincent.guittot@linaro.org>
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

On Fri, 11 Dec 2026 15:11:09 +0100
Vincent Guittot <vincent.guittot@linaro.org> wrote:

> Add a push task mechanism that enables fair scheduler to push runnable
> tasks on a better CPU instead of waiting for a CPU to periodically check
> the system load balance and pull some tasks. Because the Push mechanism
> applies to the task instead of the CPU, it allows us to account for task
> specificities.
> 
> Also EAS relies on wakeup events to efficiently place tasks on the system,
> but there are cases where a task no longer has wakeup events or at too
> low a pace. In such situations, we can take advantage of the task being
> put back in the enqueued list to check if it should be pushed to another
> CPU.
> 
> EAS will be one user but other features like short slice task migration or
> filling idle CPUs can also take advantage of it.
...
> +#define SCHED_NR_PUSH_BREAK 8
> +
> +static void fair_push_tasks(struct rq *rq)
> +{
> +	struct list_head *tasks = &rq->cfs_tasks;
> +	struct sched_entity *se;
> +	struct task_struct *p;

I'm sure you can think of a better variable name than 'p'.

> +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);

Why min_t()? a plain min() should be fine.
But I'm not even sure h_nr_queued is even a relevant bound.
It seems to be related to the number of items in the rb tree from code like:
		cfs_rq->h_nr_queued--;
		if (!curr)
			__dequeue_entity(cfs_rq, se);
which seems unrelated to the cfs_tasks list the code is processing.

I guess the intent is to avoid processing a task twice.


> +
> +	while (!list_empty(tasks)) {

This entire function seems to rely on the list being locked.
Since no one else can change the list isn't it enough to only do
this check once outside the loop?

David

> +		if (--max_loop <= 0)
> +			return;
> +
> +		p = list_first_entry(tasks, struct task_struct, se.group_node);
> +
> +		se = &p->se;
> +		list_move_tail(&se->group_node, tasks);
> +
> +		if (!__check_pushable_fair_task(rq, p))
> +			continue;
> +
> +		if (!fair_check_pushable_task(rq, p))
> +			continue;
> +
> +		fair_push_task(rq, p);
> +	}
> +}
