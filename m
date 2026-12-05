Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477385;
	b=S2xvjwGvwBiD9cPG2nzywKFUDuG0IC/WZZVleyunytk7st20VbDbedZKxTZKZdJ51Cq6
	 kRFFm/JCa0Gpa+HSHnWG3ey0Eun6bDVP7wOPgS4SFQ3rv1ztOMGwrwCrxxREG3jdK1IyW
	 nrt11dgIu3a0eTTTrpHcedUoUq3uFQLAr3QcJPbDiTjz/pTv0oDldjBBxQItD4oibXJIw
	 ltiSHDMrJpHJjZOvlllukfPErLP3UqzQzVmKtKSuIb62tPi8MaWbE2UyEl9R8o8NVsYwX
	 3SzfLJ2mqSMp5k3ZUgSYX7R+OQ/chkW2PKtA25QbNnoncWBIjBgAPu5k9R5QvQyJyvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477385;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=xvxFjQCIADDqg9rzorHJ8zi8JRi0Yb0lNg3qYa7p4Jc=;
	b=drYqCpquK6GTTKIyfmBGYbtNWSKhwU5LBPOJFe/JXLBJIwb8tqHfK6MqYfdeV1m9SbVt
	 Hk19W1pwq5poKwPYeEH/P+uTM3zoH+KPSebhuuJt5vjhlNuUftnO3mty+rRd0Az+q/mn6
	 mklcwR93nDqTNpgAolN52v8kUYXgGrhHB6FGPz1IXFotkCsVxL8jj1H+t/25VtBAWSXEU
	 dzRKyq09p0LPb+3o60cnxctf0PBQC/xTHlopcfW+htZ/05V9IvOZYecBXtA1FMjBuXdxK
	 6G1lExsABkIi+KGPlyjLRzXycdZcshgjWhVbovPSRWFkrqD4XENNIs+TI49nQSzbMRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="539o96+/";
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1574606A322
	for <sched-ext@lists.linux.dev>; Sat,  5 Dec 2026 13:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1574606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=539o96+/
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6E3F214047D;
	Sat,  5 Dec 2026 13:29:42 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id D6DD52000E;
	Sat,  5 Dec 2026 13:29:38 +0000 (UTC)
Date: Sat, 5 Dec 2026 08:29:37 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, Tejun
 Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi
 <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, Thomas Gleixner
 <tglx@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after
 renice under SCX
Message-ID: <20261205082937.005adacd@robin>
In-Reply-To: <20261204142938.6e6d2215@gandalf.local.home>
References: <20261204093507.424049cf@gandalf.local.home>
	<CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
	<20261204134723.235e373b@gandalf.local.home>
	<CAHk-=wigKJ7fnNmt_Ree-6jLN0So6jYNhCra=5igksKo1Vi5LA@mail.gmail.com>
	<20261204142938.6e6d2215@gandalf.local.home>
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
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: D6DD52000E
X-Stat-Signature: 7abn5616k7e51mx7xuapdexz4ejquqzu
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+6f/paJ5nJqtHEs9oneybXdmlV1BvptIM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=xvxFjQCIADDqg9rzorHJ8zi8JRi0Yb0lNg3qYa7p4Jc=; b=539o96+/V5CRh2ljEdta/ukhRWv+MvHCy4eobqM89WHOieGiU15iH7jfl7mxog961Pqml2Ye2p+f6Ay0tlRFYi7r9mR4VJcGyJ+Yc5kS/rZjkiYV9FdRdHAXUX2jaqOVjHtxDjFsdeuJmXC36dlZ1s2ELwuh0c9DBmYA/pc2WuU=
X-HE-Tag: 1796477378-264269
X-HE-Meta: U2FsdGVkX18l2Kj13coRKjFwA8iq5FpFUZXXIP324BHv4/m6DVNCU4SccDLPClHxIErTbWD28gY5QB1zs52TAAYMs2d4K+StRtZdTCiqbBjkpajwyXj6B9Cs0nII9CsuloFVtGauGOcWJxKUyoL0YG8YGysTFY5t5we5KFQHJ34VEJL07ntgPi7mG7IArmXQ1eSGk7zeOsDc4sPmF//ebzLQoiclc31id/NKSmBdj50IWmcrpViLFE8W6kll/rSGmfTtt6aOLMlxFD2c8E9DyafmKk9ynTh71ycAttcAU5+RpnHMZSk1rZ0rLbI2R93Ig1fMVHyKyume0CHUx/WANnqLkNsnxHt4KCsPiEFYVfwRJTSdUozNVm5HT1MFZtHxuGTsRt5iw5+defkUyc2jDVdxDTO5GhZWp8jIL6gDiORIi5zdOPbtQwjk0jYG6oHM

On Fri, 4 Dec 2026 14:29:38 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Fri, 4 Dec 2026 10:57:12 -0800
> Linus Torvalds <torvalds@linux-foundation.org> wrote:
>=20
> > On Fri, 4 Dec 2026 at 10:47, Steven Rostedt <rostedt@goodmis.org> wrote=
: =20
> > >
> > > But isn't that what the Signed-off-by is for?   =20
> >=20
> > Yes - both legally and in a "if problems show up". But the first
> > author is special. =20
>=20
> I don't understand how much special it is compared to the last
> Signed-off-by. There's a lot of drive-by authors where if there's a probl=
em
> with the code, that ends up on the maintainer's lap and not the author,
> because the author is nowhere to be found. AI is even making this more of
> a problem.

I think this is my main issue. The one who is the author is seldom the
one responsible for the code (only the legality of it). If they walk
away and an issue in that code appears, it ends up being the person who
has their name in the MAINTAINERS file that has to deal with it.

If someone were to create a new feature in my subsystem and I need to
make a change to it. If I knew it was created via vibe coding I
wouldn't even bother reaching out to the author. I would just use my
own agent to do the updates. Why? Because I know the agent likely
understands the code better than that "author" does. I can't say the
same for someone submitting a Coccinelle change.

This is why I really want it mandatory that patches that were created
by vibe coding have something in the change log that explicitly states
it. IMHO Assisted-by was too vague, and works for Coccinelle and sed.
=46rom the beginning I stated I wanted something to say that the code was
written by a tool. I'll be more specific now, I want to know if the
tool knows more about the code than the one submitting it.

Maybe "Vibe-coded-with:" ?

-- Steve
