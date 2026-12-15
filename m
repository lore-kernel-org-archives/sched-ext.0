Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342715;
	b=xpFteBtxA/arb4VyLre7dg15acFubSGT4TwYjeJ77UIjH4dl7g+Xu8/pIH3GRNAXjOb3
	 ADE7hpB8dtl9lQE9pO0+0Keqqem8lH9gcYKjLtcASW7U4jZJG1I9VFrOdtGaoPcUBH2K+
	 BfmGrl2aCJIPGmCfb8Xbj9UJMXS7OropiyC8kLb7umznfU7DfsyWuntWbi58NFyI30FqK
	 6GFXYN5mk6SLzZ6us1e4mA1nE9UoFuHvRudhAM5oz7tGwPo+8u/iJUuCzquYkO3cSNFWG
	 aS4ajF11Vru1OR+hOFwpaDUzc+A/+2UOcAwgZbAnUKqOA4f0S7N/4lu6VVjz60xYHpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342715;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fvOMosAwCzCyft9ERDAO1b+SIHuhqxuAix01nyN3sZo=;
	b=SDLuvpdYqJIrIqZneYsivjnB0Sc03ODFz4pbcghvlO0Gjdik0su6HlwQ3Y2mh/LlThSl
	 nz+zUlHMVruSlm1DrmlKpQNy+alcyFxEPW0t1sz7teT7e8EQLNMkMYOpS97bstAeVKchp
	 4L+Rhy7wn1ZhXedKisX4mTbiHSeNex9VBYu+eBZBiVgiQJb5nayzTIFFIxW2d+WwJUItC
	 q3CWJv6C3wzH7aCSFI5odmqlSN2kaPV6wX0oZnklxztQ9VjSwGuHzBXCpRFZX4NDpoudE
	 aFkOpQbHgDuQsB/ZzWruI0hkyFE+QlT/vN6xPSjBl2TLiN3yLC/0gSloKlZtuQst0wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=LtCTBxlX;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC46606A329;
	Tue, 15 Dec 2026 13:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC46606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=LtCTBxlX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=fvOMosAwCzCyft9ERDAO1b+SIHuhqxuAix01nyN3sZo=; b=LtCTBxlXritFQIYMxsu91NylWX
	SkKKNsOegGyPnh5B2sha80HKJLvGFS1k8jIt/adB/SOWMa9kFJZfXsUPC950+ltVyBoBJ/EzuHy0g
	iPZldL2NV1n2y5yAqQ2YFDJ+NOdkjrojTYH+Dt1XmUYZVYFYSEqAjWyKrprUmI6JwtBNqXldf2q4l
	H+/2vCIXWmITMZzZaRPWtkj4HK+Hhh6Px5fDj+/Jqac8rK8FUELG1XgA3kJY7UOA3QK3IQJj2OpQa
	XIBW7Ijm/XQTmfRNyugokEaHG16p/fVEw3Mes24WdQyjtDzSQ7tOoGAKKSIdipO+ZKEnpROanTYzZ
	1Ds+JfHw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSwP-00000005epb-3JD2;
	Tue, 15 Dec 2026 13:51:41 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 81ED6300324; Tue, 15 Dec 2026 14:51:39 +0100 (CET)
Date: Tue, 15 Dec 2026 14:51:39 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: zhidao su <soolaugust@gmail.com>
Cc: Tim Chen <tim.c.chen@linux.intel.com>,
	Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com,
	juri.lelli@redhat.com, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com,
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org,
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
	sched-ext@lists.linux.dev, qyousef@layalina.io,
	christian.loehle@arm.com, pierre.gondois@arm.com,
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <20261215135139.GB2160990@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
 <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
 <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>

On Tue, Dec 15, 2026 at 08:51:21PM +0800, zhidao su wrote:
> > Strictly speaking, a single fair task will, per definition, not have
> > lag. So resetting lag on a change to the only remaining task is no-op.
> 
> True for the task being re-niced, but what about other tasks sleeping on
> the same CPU? They hold the previous idle_seq in vlag_seq:

Ah, that is not how I had read your message. Yes you're quite right.
