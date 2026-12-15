Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334119;
	b=vplpM1ToQHaLzQQzRAK9bJPquIzBxNwZuk865GJzuMnTuqFdnRjpGt3EX8rmPVcrxFwy
	 /FvBFpw9ulWc9vdDQKFelfNXJoeH4pmM0tV3TgLU7sjFqhG2dqONEd9jblzW93fg/txqn
	 kTEf//N1Ur1w9bF0f5QM9fqmcNhssYybNXy9nKLNap1q05xC9fXe6rgLW0nkIrc8VH6OP
	 vtyM9AA/hVo1d+gphGu0iim7vqsjVuqO8LLclSofTo/CXZpfP2NmkEmEQVa6fYq73aLQ6
	 8aWc0haqOmshfZlT56O/M8SPRioabr7xxmHF/LHW6Y0ti+4NuzImc0GSNowEe0M8bUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334119;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lZ2Cj7xlt3yygBpbY1ldKfoXlwO+qU6IhjlBgy4s7DU=;
	b=dPQGH5UJnLrtNVEoIlreS4+S11Xw6vFAm31WpeRMLWqMPkenpzEyRBzUBjDCoXBhzU4p
	 pNc3T/9DcteLpdcclHTYwFdrzPWDkNwa2rawUs4quFwMVZkC68WCgXdyJIKE08qkdA8x9
	 0YEzRKZPwJcI1gB6fj5c7G0h7pawgAHB/MaNQUJN1LAWTJP7QV+5TbJ4XQz/TFndlTGIx
	 FnWZUcEC23eWGsqKaOeBw0LwjvWcDEgfQUQYY5I2BIGUzKq1i6vaC8J0FsrDfrCuctDgk
	 LeKCfEHS7QnmYinp9uCKA4GHHy5bqcGFOfZ07kj9Z0QMuOU3QoF9PY7iOuJvRD79sOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=MtYN6q7G;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B6D606A31D;
	Tue, 15 Dec 2026 11:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=MtYN6q7G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=lZ2Cj7xlt3yygBpbY1ldKfoXlwO+qU6IhjlBgy4s7DU=; b=MtYN6q7Gxrh4FhEXrxXhDLFCS7
	oTj+5qRfLbfBWm2LpOXLtfan8qBNkgJtW9FPIcSgdXgY6GVySyC+apTRJyncAj0sD99beaGbA1vWh
	sPMLp7eqt0poQPrQqkpAdlwNAgZ7+7ALyCOrhfscabumOxRirj86WKP0JsUrPcokIKgIcILOmhSrC
	lLU3+feimlOzKeEqAPwMoxHFxBPOqlbIUGHOZ6gHwcmVfrRb63Xq+LG132CHre3QpkuvT4OgCBphl
	lQ/A7mOuzpo1pLecpLIZnUywhF0ueG/TiamYp5+myv0WroVfNl1wfpdsWOOc2ZFI5GYOseXwVQ4gG
	KVrywiyw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQhq-0000000GPqA-45bT;
	Tue, 15 Dec 2026 11:28:31 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 8CC70300754; Tue, 15 Dec 2026 12:28:30 +0100 (CET)
Date: Tue, 15 Dec 2026 12:28:30 +0100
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
Subject: Re: [PATCH 14/20 v4] sched/core: Add rq flag to tick parameters
Message-ID: <20261215112830.GH1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-15-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-15-vincent.guittot@linaro.org>

On Fri, Dec 11, 2026 at 03:11:12PM +0100, Vincent Guittot wrote:
> In order to force migration in tick, we need to unlock the rq
> 

This is a bit sparse :-) Why do we want to go do this?
