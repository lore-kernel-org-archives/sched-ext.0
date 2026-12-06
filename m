Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600474;
	b=KFYag2PfN/0+KrGaIfIXxVv9oShWPkbJKBvNcyNhNIksD4LueVdQg0izOTGhfnSsH1MK
	 LkHu8npdMAlj8NGixO6Gkv4Ncbn3LJDAJal1hbfzgv5dGpIiin6Xh5P7EHxSb0km/kNui
	 HU9uMsjWt5h1FcVfsezlzvP1cQNMrVPK+iXbI6vPzMTngSr7Sy7iVveeAieWKkfDRh0Sv
	 4fATz+RN5p1dcx3fnXT7H4om2+GbE8Xsy35p3p5kvtjs3yAta+/atkIcxNr+SJu7f+j45
	 8UP4sT0Dpgcc8eo981B4SDaF36Xt5sl4r8E2p5s4lqjrJGFcfB8HAru/0+8Fvyc0/1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600474;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=ilFnQHS26JPxMp6A40/q6CkOvOQ9xMGEBWILqcY3YWw=;
	b=2N7NF6+ZuKT3lqiWX88jq0R5poCSAUUkeG35pdEY1YlOsjMP6nXP5wmM1StlEe9QzMIX
	 jE92HRfzi3MHAoyRmb9Ab1urfeEdG6pbdQKb15vS6JFltqnwPCrZ3wTfSWjbO6j2UV2FP
	 CLcNnOV3qLAoEHkFKQD0rVPFRILOFCi8R3gY6glpSwGPR8LYGs5kQiwv/bBckh1iZItol
	 Xy26vnXM+SF2SNsGBF1l2LpbsUpJ5qbfuVSQr4CPLv6vJWg6K779IR0euK4KdSu5rRvtw
	 sQSfHz/ZKcx8UXMbcJBFQWNpt6DPib4zWzwU76q6Cpd2/yMlPenQszXzQSk7k+1B5qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=1U5N6hvI;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15062606A321
	for <sched-ext@lists.linux.dev>; Sun,  6 Dec 2026 23:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15062606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=1U5N6hvI
Received: from omf12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C1FC2120859;
	Sun,  6 Dec 2026 23:41:10 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf12.hostedemail.com (Postfix) with ESMTPA id 934A717;
	Sun,  6 Dec 2026 23:41:07 +0000 (UTC)
Date: Sun, 6 Dec 2026 18:41:06 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, Tejun
 Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi
 <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, Thomas Gleixner
 <tglx@linutronix.de>, Linus Torvalds <torvalds@linux-foundation.org>,
 Jonathan Corbet <corbet@lwn.net>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after
 renice under SCX
Message-ID: <20261206184055.541468d0@robin>
In-Reply-To: <20261206072525.GA1047183@killaraus.ideasonboard.com>
References: <20261204093507.424049cf@gandalf.local.home>
 <20261206072525.GA1047183@killaraus.ideasonboard.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 934A717
X-Stat-Signature: dicibrzrnnqhhs98wdjrd8n4gidzrx61
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/esD1l8MEWeXRzd5XwARqwEHvLsHsFOzE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=ilFnQHS26JPxMp6A40/q6CkOvOQ9xMGEBWILqcY3YWw=; b=1U5N6hvI3weahDoZKPpR9x1Fv0+su8Wb388Veyl3DM7UZPNPF1EPTdMH3dGLhPiKrj0T4mq+SWOjJqIsBAt6DYiyiELk7ld0pitPZw6b2ozZYUbF8PdkUD+7QBqpRRGRTPmY7MXCG7EwmWBq5/F5YczZ+W+qT57NuuZWPUOTTkw=
X-HE-Tag: 1796600467-290552
X-HE-Meta: U2FsdGVkX1+/UbUa/D4tlAaCEdFMZg74uYqxM3DmkXJN67XZQXM9ksCu5WNhqTaAZK+6u2lcgObLjcSNvnrcO8S2ZaJ9z+HXwGbcH8zmnjQppZ73d77SWYPJqam3rs8sOrOLcVFsxspE4saT5RNXwfSAbbDFfLxN82/pipyATuWJCn52jSSSmJAfY9jNd01SxgWMVLV7uyXcQ+a2AUcgQLtTw/QN7JaHmpb4pOrku4FewJMjmF9NpGpOBym9GUsGFLbnKN5BTNT21cF4cNsU7SHailuRk4G9grXmEc9nRIJcOf+IFDKdrO0OtjcVE/3y0Ob2ZL0VReqk9tU40+876/UTaaUfx6j7QGg10KbbbBQk7bSrcRKHZCNXbylAS9eA

On Sun, 6 Dec 2026 16:25:25 +0900
Laurent Pinchart <laurent.pinchart@ideasonboard.com> wrote:

> This experience seems to have left a bitter taste in your mouth. I'm
> curious to know why you decided to inflict upon yourself something you
> described in such a negative way. Or maybe I'm misreading you and you
> didn't find it that negative overall.

I don't find it negative. What bothers me is that I do not feel that I
am the author of code created from AI. It really did all the thinking
for me. I was just mentoring it. It found the bug, it created the test
case, it verified the bug was legit, it created the patch, it made the
change log, it made the commit. All this while I just watched the token
counter go up. I did have it make a different change than its original
one, but that's what I do with junior developers too.

This was a much different experience I had than using a Coccinelle
script. The tool knows more about what was wrong than I do. It bothers
me that the process is to give myself the credit for something I did
not do.

The second part is about how I feel that I should be doing this for new
developers and not for a bot. But that genie has already left the
bottle. Resistance is futile. There's really no going back. It's just
too easy to create code this way and trying to stop it is like using a
plunger to stop a leak in the Hoover Dam. It's pointless.

So, where do we go from here. I think it is very important to start
pointing out the downsides of the way AI is heading. The answer is not
to stop using it. It is to figure out how can we still get new
developers the experience they need to understand how programming works.

When I was first taught calculus, the teacher had us do limits and
calculate the area of a curve by manually calculating the rectangle and
making the x side smaller and smaller until we got a very good estimate
of what the area was. Then he showed us integrals and easier ways to
calculate the area. We all asked, "Why didn't you show us this
before!". His response was that he wanted us to understand how it works
first. This is way I think we need to teach new developers. They must
do things by hand before learning to vide code. We need ways to
incentivize both developers and companies to invest time to teach
people how to code manually so that they can better understand what the
AI agents are doing.

I'm personally taking advantage of AI agents now to do things that I've
always wanted to do but just don't have the time for. I think it's
great. The project I'm using it for is where this patch came from. But
I do see the dangers of what it brings and I feel its very important to
address them now.

-- Steve
