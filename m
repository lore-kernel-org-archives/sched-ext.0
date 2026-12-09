Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787324;
	b=GVYAt0LP70hwcp0O9G7XGU8qjp1Dgh5GIMNyd0V+lnK85h8YujxKJXCLCAAUc9DKUiiI
	 X6mQNxOUKUSjTOno7XdHPn9nM3DXagkLb4NKOpFttloO7XTtiLXXuTE6QUH7FSz71UVcq
	 O4KvfjshVubfDz8/4QVD5fbuuTPCKgZD22E3OAJ2TAAVa2Z6QfcBtFP3QFUrBDrH29475
	 zwpEaFJKjJWwiKk10jaIngZ4lh2WlAVUXYdqHtORt0RtuXBnMXa9OGFdiMF5yUq25qHRw
	 3Dp3yvCdgiwJIuDI4CRJLk/MehzyoTfQgv8qdvce4EhcjcVhS8NW7A+SSutUyxTIOog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WrAbPfFNw3SZLcbMe9I2NcMCdU8NiWNOpPTZkq0X1iM=;
	b=BpKSHb1DfQ4D0zd1j2r8HXakGNs6VUF5g35Lj4kmpLjMS30gW4UhSOoZXUKuLHg50zn2
	 9ztyrUpCEsSJfB1J9O74FN13K9pZOpgIwyKdM2E3vduCSiSB0XgzrfHEa3Kz0TXUYSxdQ
	 pAJEGWv3ud6ReLKdF8+jyuT9zL2JHRNaM7PvHlHmWF+dj7tGNZ+d+y0/kL34PfxcT/lOV
	 JA+jsOk9Ei6KJ8xF3SO2LjJqyDVg1uJPc2VRKo0aum5qNVVSLYsCD1eHgMZ0oDlzeWTZN
	 OPv6ahRKWTfDboNxGtiYaF17Aad6/zX0juxNjNz8nnJVCGg1/xKJEHApwvzd0M2+UPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iwETFjlr;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F36606A339
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 03:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F36606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iwETFjlr
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso768249eec.0
        for <sched-ext@lists.linux.dev>; Tue, 08 Dec 2026 19:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796787324; x=1797392124; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WrAbPfFNw3SZLcbMe9I2NcMCdU8NiWNOpPTZkq0X1iM=;
        b=iwETFjlrNWRjv9cLmRvp24QkdsLtyfZfPxoaZzEcWEWx4tSEmM813VG2UdIauyie7K
         8NlTQAP6w4OQ2MgQCEyMCgeeMayiTP3nDwVT/TxgrmGE8WzKloXWbGGk7FwyOq1/ay0X
         AgFCZ3KsOTBs/iIo54D8rygGraDnVlbl9T9OzsHCb1ljModyDKNQyqAmWmXjfFp+dhjr
         jXLZLh2prqUNejt9hKVQ2vvZKlNnbzrkmm9E66oiVsON62SD2p5ZIsCjjOU/a4YeqW7+
         lDI6PT1EGX9LXaqx1MuVuKLIcMvOm/XW66vPftYrVj5potJXWbXdIqdxrSl5kQxXqagl
         f9xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787324; x=1797392124;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WrAbPfFNw3SZLcbMe9I2NcMCdU8NiWNOpPTZkq0X1iM=;
        b=xQLadrCBVIaZFI8eDbSGIX7KPWP3Kpplu+kqQgqr45d9c/Dwxegz0uy0u9paSKYqPT
         KVQtFQLnH/y6Q523Bh82hDNe1iUuen56qrCjPyP9MLam7jLjO7s9rEe+JkzT0qOnBWhD
         FjmiA9Jgl8IlE/WaS7c+y569/nr7EGXPcu2HUEFfZvHtP7TPWDYQB+x18z4YnAfJj+O2
         HADshsND0V8LaC+EumBkE581Dvjz6I2fk4oHX9iWL4FEZDk0dV4J/H363TO+FjgrTPIh
         cN6x/h5TPJ3QUtiHRCvqAkDC7RdceCA/mFK58wFcdaiOIBl+CiDXDauGQysN8uzhTF+E
         Sasw==
X-Forwarded-Encrypted: i=1; AL+hErGTx50JcUKRV05KyDSI0vRDzApdqzGbnIcHZGyb1qwe43uth+zWuvimmvJpUInFlgyI+G7oRjUCpZk=@lists.linux.dev
X-Gm-Message-State: APuU4Z8ZrcQ9nXTUP/IPq04R2hm0Vsz5eNVxoIWhPnJgYRKp7mDSNZML
	SclfbOZvrSOuYQ3F52610abrZxc4BYkJpnPuLfj0vJG5E4E8lqLY5gilJPOmKu7IkksuegG91Or
	sHWtq0WAoJ9O5UCjBbQ==
X-Received: from dlep3-n1.prod.google.com ([2002:a05:701b:4583:10b0:1ac:f9af:14c])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:4207:20b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b5fe81d2demr1003025c88.6.1796787323232;
 Tue, 08 Dec 2026 19:35:23 -0800 (PST)
Date: Tue,  8 Dec 2026 19:35:22 -0800
In-Reply-To: <20261208141049.GS2883950@noisy.programming.kicks-ass.net>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208141049.GS2883950@noisy.programming.kicks-ass.net>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209033522.679884-1-penghuang@google.com>
Subject: Re: [PATCH v2 2/2] sched_ext, sched/fair: Drain blocked load on scx_switched_all
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, Tejun Heo <tj@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 03:10:49PM +0100, Peter Zijlstra wrote:
> But that is not what either Subject of Changelog claim. Clearly
> something needs improving here.

Right, "drain blocked load" was the wrong wording (my standalone v3 [1]
had the same text).

By this point switched_from_fair() has already detached all live fair
tasks, so there is no sleeping-task load left to decay. The single call
just flushes pending cfs_rq->removed entries on empty cfs_rqs and
propagates them up to rq->cfs.avg in one pass.

I'll send a v4 with the subject, changelog, and comment fixed. Let me
know if you'd rather have a narrower helper instead of calling
__sched_balance_update_blocked_averages().

[1] https://lore.kernel.org/r/20261202060113.1950478-1-penghuang@google.com

Thanks,
Peng
