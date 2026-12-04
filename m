Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403228;
	b=2jWYXsXHNmkVVVMjPMJFaTbRSGCiYVJlOWM9x4C+Wa9lW6MBskqxYgNDqbrJ3fN1Qdvi
	 /9ZD1tN5ZSJFrB1XlCq06S42DzDnxy+WGZ9gbA/NcL0LgoZvMI2CIuPStcdGjdpoT885X
	 4/bls64iubzIm18cJXJbcN+V0ZJKFXPBQV/ilHfm6J63DzD4h/wrqh+rYWgVM8TE78FJJ
	 6189XpYjsHcL9tei2v0i/nnTCEysVB3c8CmwE89hb1g6Q04hWl6WTH96CfAJ7pYSwFtal
	 FUK30eqq7iUA9yM5wX0F1eKogblRP8vSvAEDTGZtqqGWZh7oRZDkOvVEhFb7/RIBsIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403228;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=2BdS4tXOUY2i1U4Eiz/xVzu7HTPceXKeb5lcfbXcs5Y=;
	b=JGm9oHed3SdpVCPg85lNOUSJlRK3uJqCqnL0gpmfWzgm2rtyRfgkd0KGTrhdhp90lti/
	 cuHmT61/W8GGIlTq7dGSPlr5HswhiwIAs3U84myoef7ni2g59NGE+XJ2blaoTOOjKscIe
	 vCApEwycZ+64QImqrZOKopzWNkUxx9wD3/VNpdZW/+OIIK0yLgJKmB7MeMwrw6grWmNhI
	 5GYNugaFrvGiaQ3QLEvZqeIav4a5l38+jGJJT1UATaTNbQaUanS3JtwUc/hejPS7S7+LM
	 9DkmQBomkul/CFKIEUMNo4lxQchx2R03YCfggkJitLcjDYH/FF42t5vpQ/R4Y6bT4Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Rjypql8Q;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2688606A322
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 16:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2688606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Rjypql8Q
Received: from omf10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 693A5404A1;
	Fri,  4 Dec 2026 16:53:40 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf10.hostedemail.com (Postfix) with ESMTPA id 905B130;
	Fri,  4 Dec 2026 16:53:37 +0000 (UTC)
Date: Fri, 4 Dec 2026 11:53:36 -0500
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
Message-ID: <20261204115331.01dcd127@gandalf.local.home>
In-Reply-To: <axLrTuS-7A1nfa3_@gpd4>
References: <20261204093507.424049cf@gandalf.local.home>
	<axLe54vTUeRzDJdk@gpd4>
	<20261204105914.51a4c499@gandalf.local.home>
	<axLrTuS-7A1nfa3_@gpd4>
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
X-Rspamd-Queue-Id: 905B130
X-Stat-Signature: 4dif9soimf8owhue1cspe89yjm1sigz4
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18fC57lDDGLKXjRwVlNYxtcHId/WOm/OYk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=2BdS4tXOUY2i1U4Eiz/xVzu7HTPceXKeb5lcfbXcs5Y=; b=Rjypql8Qff1wR661DANdmQa3IyLDJFTUrAEG1SjIGEoIWQqFHKOpKypjgp/ylA6I4UvQr5WYlpLAk52aa+sTqdsyU8BBmL+0yqwXQ6hjdZr0Ut84mdoLRUkxYHKUTjram+g8g22eqs4LiX21HNHegwgQ0T94w31/FD06vExb1ro=
X-HE-Tag: 1796403217-563677
X-HE-Meta: U2FsdGVkX1/1chFIKAkseE36nMXZuuD0wnQ4iWoDCy3Wti8Se47n9B4RT99N8XcTSOKih5eiPJPcdh8v5RwuKmj1RP8d8YDkCWstz/2PAem8JDQzkhaZyalkGbHHlkGd8fOvkWuHLy0A+6jrOmJo+DN3GrYEE+8VJo7jAJCBEoSM57grMU5nqalSsqbBkBJoNmQs9gvp37g99uuwxfAFdWyXUvKLveIjCcCM0FAmqtSjc7WPb0jW3H7yntNYcuIul6HDDSyIgILHj1xLX0hk5sRtP4pDpLE4qCyoNgwSmDFJHVj4wrdYN2YJ6ae+pKOrhOQgGsBrUSr1SotrC5xQEclzgGFsdB46ehczi2/LIOZQYT6CwFI07Q==

On Fri, 4 Dec 2026 17:33:18 +0100
Andrea Righi <arighi@nvidia.com> wrote:

> Hehe, tell your junior AI engineer to check on the list for similar
> fixes. That should work. :)

It can't because lore blocks bots :-p

-- Steve
