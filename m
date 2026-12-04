Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405252;
	b=hu35+bV1k/GlYCjO5TvSIveDLoyM8ttytm9lvVmdQmC+Ji/oB3I6+UfkD3R1nkgm/LRx
	 TAFk1Je80C7vY3w19+Zn3yWgBnoxE+/Zda9ErZDU5eqGtOm3QvnPf7OnyQ3kD8FCRLrDu
	 t2rHJaZ6F3jyRwnZKLJDS+EeeiQAS6UN2qqxyWPHwaua44yyPX2gB0WsHzW6l0Vln3WlV
	 eTFnynBjJHy665+y329Sa5udZgMgWJEuXUN89A88PAJE5s5Du+TMUXh2KWMd3ty2omDZw
	 QDaojN9Y4Ww30d7T0PCoe29vGM3jpog3jo9XvRlYflLNOFgoCtqBMOozPUo2J2yQD2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405252;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Cxfh5QmoVeRJXUnuVCsbe+m/CfKn7WKPbz5lPpzpimE=;
	b=PRjhOAMeY7vjqOk+omJ+p4HEEDP+71ocLlM2oOG1j6knVRUsf2CbsvjsVPCngp/bfu1h
	 RMs7tZIgH8a10PKnOb9VHYposLubuaC2Nc4Z8pPvWuj8ZAaeEzzsa/iT9h0kq4HOCwqH4
	 NAqS2wmtdWJPhMZFQtzf1ou8pHZ40+QuQdZEE+5XujYVmk09Rph6faoV1DJTrwgcZtPqW
	 X6Q68aswCMmVllyI/mfzNF62ZCOUL3HeD7GuesIsmw2rzGXgTOo1Lea3GCPl+AJ7f4WIp
	 sDTsey5aXlxfeovjs1puzPkytRi5451ED/p/nfeGYP2PCZ/fXmot9wxzJSmdJl/Zl6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxUts5QY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10B2606A69D;
	Fri,  4 Dec 2026 17:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxUts5QY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534581F00A06;
	Fri,  4 Dec 2026 17:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405252;
	bh=Cxfh5QmoVeRJXUnuVCsbe+m/CfKn7WKPbz5lPpzpimE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oxUts5QYNjrsPtuos2mRTdG6W0G7Vej9bGFoZgaEn+dlU4QFhgwdhC1uUgM8H/+Ab
	 XIeyL6wTRhT4bVFKwfj0SbbzCmkRKeImlJ8lYNnEHF6T5a1DYQDHCCrNlQPsnyP3eB
	 gurssvcE930CvYS8RZev/p9v1TmuPJYHjEtZB9m0wCHuk/lP8RpPMWiNHWS8BpQv0o
	 G2uoBUwAhzoHuiZvnrgv8E+vo0Cvp1xz8zLnU0WIbQCTDreFUvUAYN49kNHdUY6g+w
	 4CRbuVYz//czQcNnfsGj/kNXO7YmtZuK++lDFkCxvo2hdXVoVkLDCtYuhR+8lSUiNN
	 XmuZ+PNKBfV7Q==
Date: Fri, 04 Dec 2026 07:27:31 -1000
Message-ID: <94386bdc677ad17b19cb824584138dd7@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrea Righi <arighi@nvidia.com>, LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Linus Torvalds <torvalds@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, Zicheng Qu <quzicheng@huawei.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice under SCX
In-Reply-To: <20261204121618.2f8f71ad@gandalf.local.home>
References: <20261204093507.424049cf@gandalf.local.home> <axLe54vTUeRzDJdk@gpd4> <20261204105914.51a4c499@gandalf.local.home> <axLrTuS-7A1nfa3_@gpd4> <20261204115331.01dcd127@gandalf.local.home> <axLyrpPnFLGgBREH@gpd4> <20261204121618.2f8f71ad@gandalf.local.home>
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
Content-Transfer-Encoding: 7bit

Hello,

On Fri, Dec 04, 2026 at 12:16:18PM -0500, Steven Rostedt wrote:
> Thanks, I added that, but that still requires me to pass it a message id,
> as I don't believe it can browse the list.

FWIW, this is what my agent does for email / lkml accesses:

  https://github.com/htejun/kernel-agent-workflows/blob/main/mail/lore-thread.md
  https://github.com/htejun/kernel-agent-workflows/blob/main/mail/setup.md
  https://github.com/htejun/kernel-agent-workflows/blob/main/mailbox/inbox.md

The first one fetches threads with b4. The second has "lei q" for searching
lore without a message id, and the last one is for reading a local mailbox
instead. When lore serves the JS challenge to a web fetch, it falls back to
a headless browser which runs the challenge.

The headless browser is the distro's chromium driven by a small node
script, with puppeteer-core, puppeteer-extra and
puppeteer-extra-plugin-stealth installed from npm. The gist of it is:

  const puppeteer = require("puppeteer-extra");
  puppeteer.use(require("puppeteer-extra-plugin-stealth")());

  (async () => {
  	const browser = await puppeteer.launch({
  		headless: "new",
  		executablePath: "/usr/bin/chromium",
  	});
  	const page = await browser.newPage();
  	await page.goto(process.argv[2], { waitUntil: "networkidle0" });
  	/* wait for the Anubis challenge page to go away */
  	await page.waitForFunction(() => !document.title.includes("not a bot"));
  	console.log(await page.evaluate(() => document.body.innerText));
  	await browser.close();
  })();

That gets through to lore's search pages too, e.g.
https://lore.kernel.org/all/?q=s%3A%22stale+fair+load+weight%22, so the
agent can look for earlier discussions without a message id.

Thanks.

--
tejun
