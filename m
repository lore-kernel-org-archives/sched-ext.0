Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401189;
	b=RCLTTz3TZ1tpa9MgX+rrTCa51lAwdxnmg8Oly3J5zNZce+jhLJ2Yo8jhGMF92crDIsQ2
	 KS3WQs/V9hRrwR70INggtBE60XtOShgIbW3zc/MjS4iTavxRoYUIGPriyuuCDT0NMiqmF
	 DmNRCx6q39nU7bmZsTnJbG3W0r2Trw4GlYVN9EeGWdtyP/E9z0CQgjj53aNnThuyA7jZB
	 nRC7b6TLASRZU/pnsuUtzjzB88Id2dkTK1Ngv5n0KxFeRCGg2cmVw8+TJsNr29uEteXjk
	 N+QhC8A1pHVd9gbTRXx1tZ4b97DyMbXhCpuljfaHlRQO8Mkb0kY1TqbfbKKE9ZQveow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401189;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cUsrcdXPYY5/BUi9F2vOOlE3sPkYymW29Doxh1grHO8=;
	b=Y95c48W9n8pqnmzswpvvLsHyALZjxHoDh6KkKLu0dm12vD2l9TTzBC4MOlL8+ShnLl1W
	 voJx/QEdKo9ckED88i8voBkEdlaGMCfNzoEJYcG3/2qIhL57WKQ0qo0FKVAlSRSkpko5k
	 SZA18KA12t7ek7NcJPTovad+4GRXEbFgn5zwCd5lPs56rZWss/6O1GKHcxZP8+kn4wjac
	 5PDsRHq+uRrYlGg9KrKI3QFxPIixS4HGXz1Fikm8enAiAbcuuFVMkjUb917haNja8RWBP
	 WcmKAnqpBJlyhMICywf2l45qPgWvW/GMojuXFS2y+MkDVVEO7brrCgKoONM2kSPWbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=V4fuat9a;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D1B606A335;
	Fri,  4 Dec 2026 16:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D1B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=V4fuat9a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=cUsrcdXPYY5/BUi9F2vOOlE3sPkYymW29Doxh1grHO8=; b=V4fuat9akuyFxL+Mqn05sPaWKI
	bsUD8xRABjRdiKArlq7TUXP0ORx9r170eRcndqq5Fw7mUD81gqD3f+XP5dT03rwNfkAEjHZUYBHIe
	jX4bNPaNGSbXEDnltrqCBfnnAnX57t5IQVHFyfDerPx0mI/iy2va7THQGzg+/E1ReE5C91xSIU9JJ
	LHglYTHOEYbYF7LxjzQ2biyfTUo2K4tsqNCsUlziCVm5qyAFUV+cRqnTvgSXBTzowhBDNK52jzFf3
	zqCM3Sl22ya3q7RN8xUrhCsQ2wdLcbmdBpm1jU4OsLUHgesu4uI2nDBM2AYedEdoNpzQ1ejCRCxdk
	m8A907ig==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZW0U-00000009iYF-0aZa;
	Fri, 04 Dec 2026 16:19:34 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id CA9723006DD; Fri, 04 Dec 2026 17:19:32 +0100 (CET)
Date: Fri, 4 Dec 2026 17:19:32 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>, Zicheng Qu <quzicheng@huawei.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
Message-ID: <20261204161932.GU2668804@noisy.programming.kicks-ass.net>
References: <20261204093507.424049cf@gandalf.local.home>
 <axLe54vTUeRzDJdk@gpd4>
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
In-Reply-To: <axLe54vTUeRzDJdk@gpd4>

On Fri, Dec 04, 2026 at 04:40:23PM +0100, Andrea Righi wrote:
> Peter, Zicheng, do you remember why that series did not land upstream?
> Was there any open issue to address, or did the series simply fall
> through the cracks?

Probably a combination of new versions being send as reply to the old
version (this is terrible) and me getting insane amounts of email and
just having missed things.

Let me go find it.
