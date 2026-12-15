Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334155;
	b=kAvh+XfAXDAJTVmE2hhw4FMk1seDurtoK9UkzaziERTli0uOxsAg6NIwUnazZALApAfQ
	 mWiXr/RVf1BnkwmzlCfYHIdJZ7cXFKHZaACWyRf3VqKvipdkkPcX2ZaR1lh4Gdg7ZBXyB
	 KBll6daeids41K2DVWZB2TC5/eefamee0/jEsA8Xh44OeFdy47wSsXoCVxXtL/Y1guIXk
	 vDWoU7cDClzDadHXtdFnaC75A8+S3EFmPCLAFkgk1c4jF/wAtv7fSYXal7RumlXbwJkwI
	 Cupv2a2Bek1xDwL+hki98V3xSpCh1h+U510wZD0MgdhpcABTUJPGoe9R1+8hSQ5iARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334155;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=w9dQvNFGSxfKMMAmC7WEp4IuxEctv6ccq4r4rlRSXVk=;
	b=QFA03IsuCw5Xm45EPj7Hu6giB94eJ+nwspYaZrFGBgLsS8vX4fB2n9XwfTJQk7b87RUV
	 eqbgmLGrHDue5oi9rZSMTtlp0tliJ9jsEVAqhoO0niV0f/1CR3u07hSxDghzlVc3PncA9
	 IsXxzwESk9LC+ss29MZ+rZQ+bvLgUMV/+Wu8QL6kcOPTOdB4sQEOI6UqCInF+hWRUAslb
	 Io3UO+KbTCKEqd8kRmho8IZY6AaT4VWtuhPI5YmEfIB+nhwHp6fifmLl2BXAjQa/pxzPc
	 jLAhTBJZS6dKMlrs0WR3vN3bcZBKcgdNyHRiEt+WXxW654dg7DRhwCO0h//lYnhp6qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=rg6i9XNd;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47947606A31D;
	Tue, 15 Dec 2026 11:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47947606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=rg6i9XNd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=w9dQvNFGSxfKMMAmC7WEp4IuxEctv6ccq4r4rlRSXVk=; b=rg6i9XNd9GEhdQuKfod0z7jPie
	Rq/BWTcBOozzBHDQNiaDCv1vIvIPu+CKYkc8ASSRdqzk7b3eMtYAkv66tVk2BfI1REheNDUOmdLOR
	opKOcFkoUjseIEgPpmagnvpsAoY9ghiIUHkMtWc6ChSxo7eXXrJh4LlzolTaHBs6XGbH97xqZ575t
	9EkVrvblZpwQcdOWApBRg27Wiwc/ZAaohMAzl1qCPBbbp/Fl01smozvbbxXpoKurrYavc2I/rFrJK
	8meNtq9hNUS9L8CMeqJXsIYHIEE05796U9itS2djbk1VXfQ6wwvz0dUivSvnDlKmaTjEZ+uuULiPz
	kByeAEOg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQiU-0000000GQol-0k9E;
	Tue, 15 Dec 2026 11:29:10 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id C7649300754; Tue, 15 Dec 2026 12:29:09 +0100 (CET)
Date: Tue, 15 Dec 2026 12:29:09 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com,
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org,
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
	sched-ext@lists.linux.dev, qyousef@layalina.io,
	christian.loehle@arm.com, pierre.gondois@arm.com,
	sshegde@linux.ibm.com, kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com, elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for
 fair
Message-ID: <20261215112909.GI1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-16-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-16-vincent.guittot@linaro.org>

On Fri, Dec 11, 2026 at 03:11:13PM +0100, Vincent Guittot wrote:
> When a task is alone on the CPU, it stays on CPU and can't be pushed to
> a better CPU. In this special case, we use the tick to check and push
> the running task on a better CPU.

If it is alone; what is a 'better' CPU?
