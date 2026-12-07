Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650989;
	b=bhzOfyYy3rnjMpHvybS92/Ud8iT6rxeNvT0kvnMFvxHkYLh8M3Lc33rYbOdIjrNS4I0O
	 8ZoSFSem52nTtACxtfnVO1W426l0pJdFOea148Ri4ps9V5GZLWq+EKBx/VrmwvM1S0ACa
	 SLi6YEWxSpmDPQoKSN40n6gxQ+U6Ao0nGYVYbyaEJLGK6SSIUiSFkSmOgfSfjqKiUUJFd
	 U+h5qkw4ltf/4g78X5waHyYtyImkAGfsURj58m8QLRsfI/aENZqF4z6fXtELvifkaO9ze
	 0ZMjqOQynmBfAt23Vu8EcSYhd87jIEFa0QXPkspgF92GZY4xmsQfJSsmCLh8IeqV6sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650989;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=LJ7yZobE+DPeFpmEx3OaHJzm9KbP0SiT3qNY8YQ009U=;
	b=NyDjZtgXKdniiXOF/FJZhqxYs2H5eaNnM5aSCZPwTO7nE+PUUH0mcOwGCfSBygWaHAKi
	 UuJkwZdV7kdeqndGe2rNmaK+mOmd8qwH8AaGHzEg4NX0WCnNpv+hHD2yQahNCy/wKXdgM
	 P6m4WWoTr1wZ9ZbYIdnnTp6Dhnfio80MydPQ4KEO2GOGi8fgSAYuwxJdddQNrs3/x/0DN
	 6GHpmcI3qnNrPkCUiiV7hoVQYhGdK5Hk8OWABex8gpR22su5SZnGpPBBtdt8SEisW7KlL
	 s6IsJbQCHJzoQHEEoUGDjAMB3Pv9RIrR/KxLoNeXyYfj/JpmpMEvKVHzYm2YB5wJHcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ZbSuR9fQ;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D1C606A695
	for <sched-ext@lists.linux.dev>; Mon,  7 Dec 2026 13:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D1C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ZbSuR9fQ
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7C086C098B;
	Mon,  7 Dec 2026 13:42:59 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id CA68C6000B;
	Mon,  7 Dec 2026 13:42:56 +0000 (UTC)
Date: Mon, 7 Dec 2026 08:42:55 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, LKML
 <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, Tejun Heo
 <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi
 <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, Thomas Gleixner
 <tglx@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after
 renice under SCX
Message-ID: <20261207084255.0a00f223@gandalf.local.home>
In-Reply-To: <CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
References: <20261204093507.424049cf@gandalf.local.home>
	<20261206072525.GA1047183@killaraus.ideasonboard.com>
	<20261206184055.541468d0@robin>
	<CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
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
X-Stat-Signature: e934mxtey946hbagp1hutouaf3zu44y5
X-Rspamd-Server: rspamout08
X-Rspamd-Queue-Id: CA68C6000B
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18HMiYRPex3hegv9W+Myw2/XoJlgk2pPGc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=LJ7yZobE+DPeFpmEx3OaHJzm9KbP0SiT3qNY8YQ009U=; b=ZbSuR9fQhLzHh3OHnEQF2FRMx7kugAWGy8gwpJL6YsJppeeT2pgCdr3vus2U/6nb8I2DaWHLL3SrRvE3+XmP2cJKbYA+qgXbhUy5C922ItddhPuAboQQFgUkyu84OjUiA5RmJ1ALCyhpq7T2QnqFCI8rfJce0gsFaIy+bF9XRcs=
X-HE-Tag: 1796650976-705358
X-HE-Meta: U2FsdGVkX1/9+0x4E3e+RmBO2poXV2WaAJpaHIrwb5XdRoyRpn8iQDAFXygRSwDvgSmgWn5u0JobAQkDKtZudSJNjU1g/OwtUMlMSONyLXo5T7Kz3coWqV/gYwuvlV/VYMprFZU+q77dRc4XefBdAJekkwUUlO3uBedG3+oSofZAntUHQnudobOMEypNIJ0d7ctw8kQTKrKp9B00uLJhrpnM/44p0HMpvPwErx322VulhUp4RXgX/AP9oakljtbifCeYbNo7fRRATAMBlRZ0gk27WwQEaLKcj8rX3P2V8OwccDMldH8fQfjoKhc4xPGjvaBnBf2B1Fpt0qm7Jbx5oc964VXy2EbsSqvhV9s7b8ejAzobI8lJwiEUnnImqjPkkdUX+TXPk0cvIzG5hRH+ht1tx9JPibc4ovEaJj4OkR+KDAMAscJwpi8vqMBsN2eN

On Sun, 6 Dec 2026 16:21:54 -0800
Linus Torvalds <torvalds@linux-foundation.org> wrote:

> On Sun, 6 Dec 2026 at 15:41, Steven Rostedt <rostedt@goodmis.org> wrote:
> >
> > I don't find it negative. What bothers me is that I do not feel that I
> > am the author of code created from AI. It really did all the thinking
> > for me. I was just mentoring it. It found the bug, it created the test
> > case, it verified the bug was legit, it created the patch, it made the
> > change log, it made the commit. All this while I just watched the token
> > counter go up. I did have it make a different change than its original
> > one, but that's what I do with junior developers too.  
> 
> I really think people need to just accept that this is the new reality.

I basically said the same thing in the email you replied to but cut off:

    The second part is about how I feel that I should be doing this for new
    developers and not for a bot. But that genie has already left the
    bottle. Resistance is futile. There's really no going back. It's just
    too easy to create code this way and trying to stop it is like using a
    plunger to stop a leak in the Hoover Dam. It's pointless.

> 
> I realize that some people are still in denial, and think that LLM's
> are hallucinating and making stuff up based on random pattern
> matching, and think that they are just doing predictive text entry on
> steroids.

This reply seems really out of context to the email you are replying to.
I'm actually saying that the AI agent I'm using (which happens to be Claude
Max as Anthropic granted me pretty much unlimited use to do my project). It
is very competent. Which is the point of why I don't want to add myself as
author, because all the credit really goes to the AI agent, not to me.

> 
> But those days are gone.  Sure, you can use weak models, and you can
> give even good models bad input and bad prompts: garbage in, garbage
> out.
> 
> And nobody claims they are perfect, but neither are humans.
> 
> And yes - those LLM's are still technically doing pattern matching.
> And you can argue that the steroids have just gotten much stronger and
> bigger.
> 
> As do you. Every day.
> 
> So the important thing wasn't that "the LLM did all the work".
> 
> The important thing was that you reacted to the problem and asked it
> to do so and got the result.

Actually I did no such thing! I didn't know anything about the problem. I
didn't prompt it to find a problem. It really did ALL THE WORK!

I'm having it work on my scheduler governors, and in doing so, it informed
me that it found a bug in the upstream version of sched_ext reweight logic.
It asked me if I wanted to make a patch to send upstream for stable. As the
kernel I was working on was 7.2, I asked it, "Is this still a bug in
mainline?" and it checked out your tree, came back and said "yes".

The AI was actually prompting me! It was asking if I wanted to send it to
stable, and it was telling me how to do so. It was telling me to use
get_maintainers.pl, it even found a few authors of the code that were not
listed and probably should be Cc'd too.

I'm saying this is way beyond a tool like Coccinelle. This found a bug I
wasn't even looking for and suggested to me I send it upstream.

Code being created by AI is not the same as code created by humans. I'm
advocating that authorship really belongs to the AI and not to the one
submitting it. Yes, the one submitting it is ultimately responsible for the
code. But you are saying that tools can't be the author. I'm saying it damn
well can be. It just can't have the Signed-off-by.

I just called out someone for sending me an AI fix that they obviously
didn't know the code. The patch was technically correct, but it was
removing things that were done for a reason that a bot wouldn't know about.
The person sent me a private email to apologize and said they didn't even
know C. They just wanted a patch in the Linux kernel. They did say they
will learn the language and hopefully submit something themselves in the
future. They told me they just told the AI to find something and create a
patch. I can't see how that could be "authorship" of the resulting code.

At least with Coccinelle, you know what you are looking for to fix.

-- Steve

