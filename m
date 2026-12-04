Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404585;
	b=nmXvAekY4aSVIiSL3QU0/mcwg/J+cjDVLl40UhqWc9zyLSluPXjuIyUI9YlPJf7lmtl1
	 HifgvTwzhnWf1GhKwzPyGtjUxiOd/vm2eLuyJpvrcQW0+lC2t1YoIjsMDqy5Bvx5+5Hsi
	 Vj2UcueZqfYdDe/JTjw4plmzGdR+xtEMm0GtC8x2aa/2utuKH0B4OxkvyFbhw+dDbMmc/
	 +I3cbkfzL+tfsbF/baFH2Fd7ZTNxxTKTpTAVIO7eMrtjjCH7TP/7AJcfM1IZSrhAZ+b1e
	 ORm0neHJNQPXl9VuZR7Ar/xkRhz0cPY9CF3cvFqDDy9KxKf1HxDRrNRd6VvuBrHkWIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404585;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=69R8gG00LfzX5hbzc+79610VU8pDHV/HD6b3MqdQ26M=;
	b=szuPWtAb7WSrN9Npw5FlLXbcaKzBy21dlJXqJm5M3401WgKO/cMpPsP/buzUF7w4pAPf
	 ni/iBCIM3WsBxrb6ARgZ8jiZUiyZ1kc2GONYbd38321UzzVEJ6azbNST0NVsjbrhdRWAI
	 XsSibg2hhPFmqMHZEpeghhg/GzmzdbgQoOHZfDR+5hxPc6++pijwnaWWVy23JM9QRTTle
	 79viJ/raMqzrNzQ3mWnFEnFeDmeJi20cFMY2fggaNEF6xMnCtTj6j+RmueNO6Q72YIM9o
	 kHVHkIIoeZIORWESmkKoOjJlIOS5ndh5EBvSWmGSgrqkpegz5Ru762ehw2FOAih8dXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=cepb2AfX;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC03D606A32C
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 17:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC03D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=cepb2AfX
Received: from omf10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 614868052E;
	Fri,  4 Dec 2026 17:16:22 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf10.hostedemail.com (Postfix) with ESMTPA id 8AE633D;
	Fri,  4 Dec 2026 17:16:19 +0000 (UTC)
Date: Fri, 4 Dec 2026 12:16:18 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, Tejun
 Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Changwoo Min
 <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Linus Torvalds
 <torvalds@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin
 <sashal@kernel.org>, Zicheng Qu <quzicheng@huawei.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after
 renice under SCX
Message-ID: <20261204121618.2f8f71ad@gandalf.local.home>
In-Reply-To: <axLyrpPnFLGgBREH@gpd4>
References: <20261204093507.424049cf@gandalf.local.home>
	<axLe54vTUeRzDJdk@gpd4>
	<20261204105914.51a4c499@gandalf.local.home>
	<axLrTuS-7A1nfa3_@gpd4>
	<20261204115331.01dcd127@gandalf.local.home>
	<axLyrpPnFLGgBREH@gpd4>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 8AE633D
X-Stat-Signature: cypcciwq99gby8kq7httfx94tomdatya
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19xjojpZzU1gwtCl/xoPsqC4vQTwjIPmbQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=69R8gG00LfzX5hbzc+79610VU8pDHV/HD6b3MqdQ26M=; b=cepb2AfXpln93ASnGxXpU5O3Ft89OrO3Y8YLW6wwkyR9RQ5wM4hZaOz2G2zSK4N2jEDQflTwo9ZLRLZluKkXRj4jSK1rAlMMLjbdDV9H9ASiCB5cS/Uo61p6gJU4OzkNiBCwoPPAtfmwYqmrnf5l1TU7gWiRwL/X2MD29gXViM8=
X-HE-Tag: 1796404579-894340
X-HE-Meta: U2FsdGVkX1/M1rhA9VN2dOcV4LTv8+iRUB8WAbkt5EVTbpAId9rzet3jZt6HTjgNsGqtz9HvXyhjADqx0dr9l99kPAfhgFEWFvNg6Y9Zt2gRwEubdRgYXG/8zyBMa3hImE97x6/AgA0fglyOpGwgCbEpY5sF9v7oNiPIr/lJXJhPkIkhR1yzS8oHlru0SphpbY94L9lCDnkOmvSdxkHHme4TogBxb3+Ny8/LrFapWs+6XqrkEy8kO81Wsea20vWl/wZtvYraWHfUd5bWC24oPRqH7v6J2AmpGVCLsrfyyJFr+Eij6KKQClEHjudbP0QqaRyIK8kj8AlClTfsWBvbcSMDVv5cKBNh

On Fri, 4 Dec 2026 18:04:46 +0100
Andrea Righi <arighi@nvidia.com> wrote:

> On Fri, Dec 04, 2026 at 11:53:36AM -0500, Steven Rostedt wrote:
> > On Fri, 4 Dec 2026 17:33:18 +0100
> > Andrea Righi <arighi@nvidia.com> wrote:
> >   
> > > Hehe, tell your junior AI engineer to check on the list for similar
> > > fixes. That should work. :)  
> > 
> > It can't because lore blocks bots :-p  
> 
> Try the following skill.

Thanks, I added that, but that still requires me to pass it a message id,
as I don't believe it can browse the list.

-- Steve
