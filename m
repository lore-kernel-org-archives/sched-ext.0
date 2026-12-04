Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399968;
	b=cViVqjKZnjoztXZ7m1BrFAJmECAZDKgh2Cx4zPkKZypzOyZ6tNeszessg/3MU9yenwN+
	 vXNQw6nWjw67GWDAxRAkM2t7aB+bG1BZROSLP7HF/wTFODiwQX/08SU+HhJtsoEI9ofyM
	 yQ03tJ6+UYUNQ31x4xCNo2x2fu4qt7dJ39cvx68Q6k/yPnpMMhK4hIa9wJHb89gi149Q0
	 JuhdMh6xp2w19CLR+u4vGhAfjOAfW6IfKbEfyCHCdoypAZEOcfUs/OG6xr24EBnLXxZBB
	 KlN0BKS25F/Jx3UjYtYUYXf3rgMKkns3zoC9Tz1ikI4rpnruGfQ+8NnFVbETmTo9W7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399968;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Cwi4cPLW1NytpTWLiITsEkuZdBkhLuGkoCJGO7uy0JE=;
	b=kFq81IdD6MVIlojZ67OTULFtwao8aFvTQXfMwuF1VgIdUOFTkQ9aPs+DibgGAJA1LmY5
	 +Zz57N9zhqQ412vJ03+2wy1o4zZmxwBbzCD+MrIDGFcxh9pQPlMhOUSwHs6v/CJ8g6aEq
	 7bxoGhLKSV3arXF+Qsg+WShwixBIBm0h0SAibU3GMEHiBj5Elfws9nZewVYV1PaDqLuQJ
	 R1eMe2cd4O9N0mi0nKSZrWtNbj44NsJGjkusxT466HpvjuZf/e2UKJIwdpQSXiCJkiNcV
	 +m1CQsQWpT/knbB02VIiowosZPW+JMs2f46W7OqBlqv9fYN0JnY7zMg9+dRASx5ruPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=V7HxUpRg;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 280F3606A32C
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 15:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 280F3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=V7HxUpRg
Received: from omf13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E768FA7F6F;
	Fri,  4 Dec 2026 15:59:18 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf13.hostedemail.com (Postfix) with ESMTPA id 037DD20011;
	Fri,  4 Dec 2026 15:59:15 +0000 (UTC)
Date: Fri, 4 Dec 2026 10:59:14 -0500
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
Message-ID: <20261204105914.51a4c499@gandalf.local.home>
In-Reply-To: <axLe54vTUeRzDJdk@gpd4>
References: <20261204093507.424049cf@gandalf.local.home>
	<axLe54vTUeRzDJdk@gpd4>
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
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 037DD20011
X-Stat-Signature: rss5dt49wub7jqmharattb8qf4hyig4z
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+gDXQJRY5PDRh81EEcDc4A+uz+hReZCT8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Cwi4cPLW1NytpTWLiITsEkuZdBkhLuGkoCJGO7uy0JE=; b=V7HxUpRgRRywCuT6nxjyG04SAlA6eHyx7BMkNfAA890jZuPdrFgO2ksQNA7J8VTcqSnFiFLagSIb9q+ftgtCxyzblHIxlo+UN/cqpQ4U8c4xUcWsK7ZLpTIqRu3JmQP1SAfMDr9XQzf2rU7PsJn/bY+/eQiQl+cS/XIZANYc8zI=
X-HE-Tag: 1796399955-92017
X-HE-Meta: U2FsdGVkX1+KxMb01A0vpkwK4hCiAHn/2gCaXg62FTnYVK3q2fX7Lb5eAv6KqvFR42WvDLPb7pHCip6kKWeLaXoqh15nU71lHRGbx6NF87uv3W7Ug8rohENi/csxlGbUQMONuIGLri6kgtaYdN2AIJHtT4qxN7qliIfilRm7N5dK+jmR7TAcv1n9xeAQKMrQq4fXkE10f9Qc6hjFeB4lUpbCSIfdXIyAyeisiS2oDkqeWB9W+tJ2zYa5xvt4oRvK6IYkgnrDW2tSEr+z7FiVJWT8bDOhYeVvXVX/QP2MnwAHxz2tKKP8OvfdqhGWPdjZL1/1okA9tMZTcN6w2mkuGXYuLApBB49X

On Fri, 4 Dec 2026 16:40:23 +0100
Andrea Righi <arighi@nvidia.com> wrote:

> We already discussed this with Zicheng and Peter [1]. The approach we
> settled on was to rebuild the load weight in switching_to_fair(), so
> fair prepares its own state before enqueue, rather than having sched_ext
> maintain fair's inactive state.

Thanks for the update. I'll go back and tell my junior AI agent that its
patch is not going to be accepted, and let it cry over its wasted tokens ;-)

-- Steve
