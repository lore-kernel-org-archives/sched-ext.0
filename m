Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410050;
	b=zGdNtQQciygXIXNqibRJC8WVH0o0T6xmxjzFGYTH9SNl4KEagUEzYknKMcmIRt75d79x
	 P678hthLaqWzp1hulGfAvg6gAnF7EZo1+vWRElVjy2KXG6umUipkrYeHWvbKw7Gc66dxN
	 9WTVZoRQXgj4f9AU9jrG5vRXocfQMR9zIcMWZkSkSngy+Da8yEOaB1qo0XfZa7Yavd7Zb
	 jDCwuUWQvO7JdKyVaKtxm0acpOJD9oxVRZ6/lU6i+7VUXJ5WdUWRB3YZusD0JBthclf6e
	 wf8t+a4zU8T1VTYYlVWpOPysssgX6+yTHceE93nAo4kzRsLh5efBOTmSvbfoDIMMT9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410050;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=qWxPgm51AMeNnS/qOG5i6vz33PoTi/P5HiTiY7SzMrU=;
	b=bwuQin76swIUqaqWCLOrF39wnXFnNm9dK+YrOe5nWrwS4wTEkGoekO68mXDw6t07Fk2D
	 NcVoLAYWF3CzirGZyE1b7lKmaLsWqyvvjKtzZ8LVTd29tplReuKmqIDa66rSfL2MXDBQ3
	 uebRuytQ67cLsUcj7EWh/q0hBpgr9laKZCFhJcjtKsP1KZOKDfHHuQuQGUknw6fwmHq/U
	 lwcQgbT8Uy/gofF/XfLlunFyaAZp5e/+gltwQMid0n63nGzvRxTKTz409cjvEWi6tfXd2
	 /9IJNOzhjfQtMkzYY8UrhO1q/bPFNGvyjoWlSP4QK4hHvy3fj3qBK5OVU5bsIQ++ygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=dyIcN2Br;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FEB606A32F
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 18:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FEB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=dyIcN2Br
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 50847A807C;
	Fri,  4 Dec 2026 18:47:27 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id B273F2000E;
	Fri,  4 Dec 2026 18:47:24 +0000 (UTC)
Date: Fri, 4 Dec 2026 13:47:23 -0500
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
Message-ID: <20261204134723.235e373b@gandalf.local.home>
In-Reply-To: <CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
References: <20261204093507.424049cf@gandalf.local.home>
	<CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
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
X-Stat-Signature: dt5f8ijbojy5bytqwrns7nsi4um3xd65
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: B273F2000E
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18w1BEA84fhE06NEjEbgbreARmwmcPCJWE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=qWxPgm51AMeNnS/qOG5i6vz33PoTi/P5HiTiY7SzMrU=; b=dyIcN2BrODvrf4C8l2DUhcZntuAaRQK8KClUGxAIbOmvt64I98+TbIqxHy1PpwJXPAPWt/wt8KR8V+Mc3fRBn2fO+rvERHD3V7twDpZd4IlfszSEJKLGYC4aQ8qT5z9xmVjbM+/5AAnFqKHlCEs0JmLJ4J1LGIgY1titPqJw1ys=
X-HE-Tag: 1796410044-583722
X-HE-Meta: U2FsdGVkX18NsmspJ8SRmxmjR1DFwPh6icwOba0GAuH5KS/G9hXsRoI54jYgNcPJdyDmp9oflFVch6HKUlROdjDGF5M8jKarJX9P57jPT8UMoUEWufZlSz4Ed13SQUWLiU30/lAUHd/FPYKHxtROhiHzw7mPQlevW8n+Y4Xd2nb+jYyxYrjujDzxeZvpKu7kc2h+IkfhgeFQo1a/qV6di3rd39FcRpQrbCSnNzbWCznZhRyX/2JLPqzDpOzvYxmneXRlHLBAnyAzvCi2lxLdNoVraGjwn3uShL9RaMqqSHimS1XCdy9wHwxpEcCtGemtd39krDD67aBuawt/n/U8bopQBxI4Hv3oiZlz3gUrknL2NaTKQwDdK2T1sPHDaxAzQzsGFXCBO6L+mECy5DIgXdOcjdtLCKPKfnfokZg2jsX7NfRTLIN96tLanDJIZKL6

On Fri, 4 Dec 2026 10:06:07 -0800
Linus Torvalds <torvalds@linux-foundation.org> wrote:

> On Fri, 4 Dec 2026 at 06:35, Steven Rostedt <rostedt@goodmis.org> wrote:
> >
> > I didn't write this patch. Putting my name on it is exactly the same as
> > going to ChatGPT and having it create a picture and say that I drew it.  
> 
> Not exactly. I think the real issue is: "who takes responsibility"

But isn't that what the Signed-off-by is for? I've taken patches from
junior engineers before where they get the credit in the From (and
signed-off-by as well) but I have to add the Signed-off-by myself if I'm to
push it.  That's exactly how I see this here. I'm taking responsibility and
sign off on it, but I still feel it's lying if the commit has:

  Author: Steven Rostedt <rostedt@goodmis.org>

> 
> When you paint a picture, there's no "responsibility" involved. It is
> what it is. It has no other function than being pretty, and there's no
> "maintenance" of the end result.

But Author is (to me anyway) about credit. I've even done major changes to
a patch someone submitted and kept their From line because I want them to
have credit for the original idea. I make sure the change log is very clear
on what changes I have done, so yes, the responsibility is still on me for
the changes I make.

> 
> That's very different with kernel patches.
> 
> When you send out a patch, I think the important part is not how you
> generated it, but whether you take responsibility for it.
> 
> Maybe you generated it with claude. Maybe you used 'sed' or
> 'coccinelle'. Or maybe you craftyed it carefully by hand and it's an
> all-natural and organic human-made patch. But regardless, it's your
> work.

What made me see this as different than the few times I used Coccinelle was
how little work I did. My interactions were pretty much exactly like what I
do for an engineer I mentor. I simply told it do something and then I
reviewed the result.

With Coccinelle or even a sed script, I have to write the commands just
like I write code for. If I'm off a little, it screws up. I can't say, "Oh
Coccinelle, I didn't mean that, could you try this way instead?". No, when
the output from Coccinelle is wrong, I usually spend a few hours on how to
debug the script.

That is, Coccinelle and sed are just extensions of coding. I do not see AI
as the same. You do not need to be nearly exact with AI as you do when creating
a Coccinelle script. The work with Coccinelle and sed requires about the
same amount of skill as programming itself.

Also, Coccinelle and sed are both just pattern matching and replacing. It's
not saying "hey I found a bug, let me write it, let me test it, let me
create the change log with the test results". 

That's a HUGE difference.

> 
> And yes, I can find patches from you that were generated with either
> sed and coccinelle, and you verified the end result, and you sent them
> out as you.
> 
> There was no 'Steven Rostedt (Coccinelle)' on those patches. You took
> ownership of them, and responsibility for them.

I would be happy to add that to give credit to Coccinelle ;-)

But it didn't bother me as much because of the amount of work I put in to
write the Coccinelle script. And even after running it, I still had to
check every location and even fix where it missed.

Yeah, I need to check AI too, but it's more likely to find more locations
that were missed then I would have.

> 
> And that's exactly how it should be.
> 
> Saying so in the commit message is obviously fine - particularly if
> you don't necessarily know the code and cannot vouch for the patch as
> much as if it was code you actually know intimately.
> 
> But I don't think you should try to foist off authorship on a tool.
> 
> Tool-assisted or not, you are the author, and you hopefully take
> responsibility for the patches you send out (or commit directly).

Yes, I 100% agree about responsibility of submissions and that's exactly
what I would do. What I take issue with, is the assumption that I did the
work. I honestly feel like I'm plagiarizing even if I give credit in the
change log.

When I submit it, I take 100% responsibility for it just like I do when I
submit a patch from someone I'm mentoring and add my Signed-off-by. I just
hate that it looks like I was the one with the talent to write the patch.
It really gives me a bad taste and I truly feel I'm doing something wrong.

It also doesn't help that I've been dealing with a lot of incoming patches
from people who are obviously not writing the code and just sending out
what their AI agents are creating.

I take pride in what I create, and I want it very much known (even in git
blame) what I created and what I took from somebody/something else.

-- Steve
