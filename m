Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679596;
	b=nZlabgqD5afjaDfBpwO1IVPccE+2t3VTdDIVWh26smUSArdQSAGsvojxSYQ62BtRzBas
	 AauTCUm8PWJGfawjlIwNtN12/7Szj5iTBauExOXvUiGQoGTOgGjEHWmnlnNI5cvmfWuST
	 phqDZVVpjTWIqfds9mtBtOQhYjdtW3tWt2td4th2MaaxjP4Wu5HnUUSU3Y88jSvFCubF5
	 y8ZmtOBNxjeMxsljeaXKfzZN9tclrOwhR63mF2okccUZQhVbBg6iBibJJfYQpWPCp25mF
	 s2nposSxrxd3HIYE6UrPGmpCU1EvBJmUkayfeY8ip/EiomERLH72Zy8og1SYW9bv0lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=HqJKh+cGHNGhTTLx/oAB49UyLBl8hFC8KcjvsgVs0uE=;
	b=uicHvzLwvXCHYk4tywGjHESfl4gFKCPLyZwvLHfyrAzMndmoaHv/j9UI0aTZ9Ma6BVO/
	 9YRJ8rr1N9tQBLrrXNvYWarlX7rzQZ6L+eVUWVCNjvL/GG330lac1XZ1o90ENBh7PkNfH
	 QNCoIvw5TG+yw1fzhnzZY9aJ+lbwf5oQQq7jiYxXIc6Y/qOBjLNuFaBuej3xzYf2LXdJQ
	 y0+yaZ7AB2chqhQlHVHvkWKCNiE2k3VCYsgdlHMzEGbJJTYakR16nLtZ4Hc5k30TNPkgy
	 TJjeS7blLYf0Bxg5mtYMkQTVrcpbhGlDVlvj8G4pP+MSoVOui6LE8wNPu4yf1zaaCUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MBzl0gro;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBCB606A32D
	for <sched-ext@lists.linux.dev>; Mon,  7 Dec 2026 21:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBCB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MBzl0gro
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67de22b31edso43695d50.0
        for <sched-ext@lists.linux.dev>; Mon, 07 Dec 2026 13:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796679595; x=1797284395; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HqJKh+cGHNGhTTLx/oAB49UyLBl8hFC8KcjvsgVs0uE=;
        b=MBzl0grobycaLS+tU4b5/stnuYzZ8WFNkLeHeb1Cze067tqA9NJ5FBMwoFuV5PX+L+
         A9UCJztrS0IHzjD+pgQXAc91CznIF/HjV2tSn7rJV65S91LIzxOuYY8dR/GFvEvZ8Kf9
         uc9C4blU1FvnBTMt01vcSolp9pilyGjaWd8Vk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679595; x=1797284395;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HqJKh+cGHNGhTTLx/oAB49UyLBl8hFC8KcjvsgVs0uE=;
        b=iNn454OcoKCIPoJK7YYK1I2lCRFKCM3mcIshlJI/ej18h3SgKjQQNBjMu/Qtxolfmr
         DL6DC4KDGUlD4nE0zC49EuuAC8412kDyuPdnk4c3sOYS337/MQC2cwhVAuYlb2wyuXAb
         NIx6bGgGlN8VIhv9zT2WCKpPT+1aIvBU5asHLp50wNFbyzhABFbGBSIQCMMCfUl+0ku1
         YphHRoPQ9jlCR0+1DcW/vljgud73PNOhCB3RbJPZZdzk51e2h22Rtwmf1B4ZC5n4y4oy
         ARN1tQ9olqpcsdTSV3kIkby9z3awvKdYTJ4UfpNvQ/vy6hGpYOhJAUcoz9QuzYgmDy4H
         iINQ==
X-Forwarded-Encrypted: i=1; AL+hErGoKoXvlyFpcFdPcHl1fcGS0vzmRZhisiTAgZU22fLo42Ae7dfprrHfybBItmMD+w6ZX0cCH1mLKO8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH3Hnf+JTJcfINqfVokvZrEXFY28d9H+l0jjHGrq5s0go0YA234
	yNazmC6j7x1MbDmscqAqY5TBQpVlmxgHOHoGHf9eWIm4TX5gOYtXerUV8QMoRChH7iw=
X-Gm-Gg: AZFdTZf0M/aF6ePo/STWlLUy+v4Nc5WS2Gzkqnsjxew73nVXnvaCMhmIwACzO3y/Pi0
	Ar9KM3xXnXKbukMqrUFpahb2leD918qwlWijeSHZryn/27Z5uNNloxjgXAEG8VMFDVDzee933WY
	kf7m3655W5fipCkNapxmCbUZ8QxGwKCjuAtodfJtib7H3yAC1LnNK4HYp20mYXoQJ2sMKkY63y5
	2/4mBqNG3CiXyHlaMCY5HUE9AI8GNocDDIfhslA8G9P+gSY84FXTyNF0o6XLKYsZLueZ2Q38p7V
	j1zk2VzDIq0WhjolUcRzfR2a/JdvidEsnhMZJR7CBpsh3NJmk/qMFJO1QMq7YuHcNQMdNp7C8Jj
	A4A8eKFFabHNxORlvriaUH71HdaBzXnMJmSwqoZSHya9qRkNVFUy6i98a1VEsNwB9P4zQZQqsRm
	83sDTPFnhTBIWRp0h/WhjfS2uNHOlEEFRZn7gE0U4hqPKEHGCL0amlt4uVts7TjIlqJgbUwhG/4
	KxbxW1sqsqJNO9nxsk/+lwuX0xgUsbSZ1jSNt5Ld5duGQu70gwD/5HKInhn0oONE4LCNXtP18K7
	+K6+5yu+WcKFAYZyffbsfTnTVdsdzJ1D0gODUp93OC2glN4vw3/PJCIkW96lhVylGsi+0E4SbJr
	4LXo6fPW/sY9m48ErxIapa+qmlT6OqrQBmihkj+szdCGNDfcY0dvwVJB1SqlSIsrIKLI387TO3v
	05K54xo4RL7wAOAh8n41jeu7MkPJXKyFfW2oDcU+mbrfz4X8lpmYhIdptcqBGpYO5OcCE/Meh5W
	uWUkTq6hMyMCugMzE+I5FI=
X-Received: by 2002:a05:690e:12cd:b0:67d:b7ed:26cb with SMTP id 956f58d0204a3-67f724bf500mr6650998d50.84.1796679595410;
        Mon, 07 Dec 2026 13:39:55 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd06396sm5259163d50.11.2026.12.07.13.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:39:54 -0800 (PST)
Date: Mon, 07 Dec 2026 13:39:53 -0800
From: Chris Down <chris@chrisdown.name>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, LKML <linux-kernel@vger.kernel.org>,
	sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
	under SCX
In-Reply-To: <CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
References: <20261204093507.424049cf@gandalf.local.home>
	<CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
Message-ID: <axcnqVv8DIFubBnG@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Linus Torvalds writes:
>But I don't think you should try to foist off authorship on a tool.

Hmm, but we do have some history of that, no? I mean, 375 commits have the
0-day robot as their author, like as a random example 0b86f02d91c8 ("usb:
xhci: fix minmax.cocci warnings"). Although it looks like that got stopped
after some shenanigans [0].

In that case it runs sparse or some Coccinelle script, wrpte the changelog,
sends the patch, and for about a third of them the only person to sign off
at all was the maintainer who applied it.

This is of course slightly different because the changes are in some sense
mechanical, but I do think there's a general question to answer about
authorship, AI boogeyman or not.

>Tool-assisted or not, you are the author, and you hopefully take
>responsibility for the patches you send out (or commit directly).

Just to give a little data. Going by Fixes: tags, when a commit gets
another commit with Fixes: on it within a year, the fix comes from that
commit's author about ~40% of the time. That has hardly moved since 2015
(although it's 36% so far this year). Somewhat tellingly when the commit
was one of its author's first three to be committed, this drops to about
20%.

So in that sense I would say that who writes the fix is only a rough
measure of who took responsibility.

Chris

[0]: https://lore.kernel.org/lkml/YqAcYYydYqMef%2Bwi@rli9-dbox/
