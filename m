Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718235;
	b=THqfSo6EtixWsT0u0ysn0C3xwm19E/niA+Uq1v6EtyKR90hZi6hqICXDH0QPV1k241M7
	 Vtx5ZrmEPL5QxY6f2AxYrOkzLxMwIi7bZiwvsJM40w9zOYlYkMqOqCipbyO2ATjyMTm+4
	 qswRqLv7LSjjJfY8nj638U96+yrqcW+kXYZD2frk4nHqBqr7b2TFf4lLjyqjXmzoITdlO
	 hEAbX2fJ8sgWQsflUhbfkpPLIXN4awHEwAG9S/JeaC1lvWbwTAj9w+8gwyzr7ZEGs/99P
	 kLixmnJij780tvZ5JnuZkxbIEK9FbmasMNDLxUihlMkG1oMJcf36gof5nHPThX/uB5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718235;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C60R7CM9aU7/Sg09uNQmu9YIbrpJsaZ+A+yrJHeeHn0=;
	b=Zdd9VvS/dco4JNF3AmwIcbx5E4SrU8QRCxm47e9LkZPuHwMVCSmXOI/E9OVOPgdLJyna
	 9e7i9as9r0Ddqz4R73XqEXHg0iwuKOPlDmSrgHVBtLhAstTJWV850C/Erd16qFYwybTTP
	 KTLYjiOURVqlARehLYdSRCqWHOfZmuVOjYbAMTL0QyumbayFhpJ6kaNZ1A4eP7V2OsyDO
	 MQDrbor7Fe3bE3d6zfODzdIG4Q8fWWXGhvhUmDt0lLu7kXo8gcW1BZBJChCXgtF3Fd3QV
	 DJtP9FEjIM8bZurvpxzVwBd1JAcJpiEZlM5Uww+j1EqFtKTO0/WLCO4AtVuJbpMhm+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=iZN8Q1Ar;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D63606A32D
	for <sched-ext@lists.linux.dev>; Tue,  8 Dec 2026 08:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D63606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=iZN8Q1Ar
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id DEDD280E23;
	Tue, 08 Dec 2026 09:23:51 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dspKR4o4PIIT; Tue,  8 Dec 2026 09:23:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1796718231; bh=vkk5gX7OhEJiARGVYA9xScCMNc8VIAPdrBp9dRWGyGo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iZN8Q1Arulz+6be4wShuSBvS+KqB07i9UjmTi6IipGjMIZUJ2+0ub1OIB50cWMF29
	 hNgIOgfitPVjd1zFSLrHii1MXQDQYiZXq7py+w14HyctUkCrxvt/hLyFpcuTwH3f2F
	 2Rp8eHwlXtm4+J3wW9hdwSWJ2BkE1I8TgA2mkNqqN+ctH57fPHxhcyJL/7+0qbNhzv
	 gKQrWYLTwlQjif4u/H+p64p2WGgvYBmCdYKG1Rp2dTNxpTIFghcskSAjblJr7mtlvC
	 OKRD7fZ0Ds27XouAmT8ivT3Bhhrn6ItdLFjIpZhzXEvcHVav6yXr7885q8/Z0twV84
	 ++I7iQ7d5Peug==
Message-ID: <338ae81b-49ab-4f30-81a1-5b753c24923c@disroot.org>
Date: Tue, 8 Dec 2026 08:23:45 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH sched_ext/for-7.4-fixes] sched_ext: Fix watchdog not
 detecting all stalled sub-schedulers
To: Tejun Heo <tj@kernel.org>
Cc: sched-ext@lists.linux.dev, void@manifault.com, arighi@nvidia.com,
 changwoo@igalia.com, linux-kernel@vger.kernel.org
References: <20261207124356.3756630-1-maghasi@disroot.org>
 <90637c4072ae2acea9574e77aaaf8256@kernel.org>
Content-Language: en-US
From: Masoud Aghasi <maghasi@disroot.org>
In-Reply-To: <90637c4072ae2acea9574e77aaaf8256@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08/12/2026 01:37, Tejun Heo wrote:
> Hello, Masoud.
> 
> On Mon, Dec 07, 2026 at 12:43:55PM +0000, Masoud Aghasi wrote:
>> Continue scanning the remaining runnable tasks and online CPUs after
>> requesting a scheduler exit. This allows independent stalled
>> schedulers to be detected during the same watchdog pass.
> 
> I'm not sure the watchdog should trigger multiple times at once. A sched
> that's missed in one pass gets caught by a later one, and if things get bad
> enough in the meantime, the lockup handlers kick in anyway. We also don't
> want to overwhelm the machine with these detections.
> 
> Is there a practical case where this makes an impactful difference?
> 
> Thanks.
> 
> --
> tejun

Hi Tejun,

Thanks for the review.

I think there are a few points worth considering:

- This change only affects the error path, after we've already detected
a buggy scheduler. Also, since sub-schedulers commonly share the same
implementation, I think there's a reasonable chance that if one stalls,
others may stall as well. The normal path, when schedulers are working
as expected, remains unaffected. The additional overhead is incurred
only when we're dealing with stalled schedulers, in exchange for
detecting and handling them sooner.

- As I understand it, the sched_ext lockup handlers are primarily
intended to recover from CPU livelocks. However, when a CPU has a
runnable task that its child scheduler never dispatches, the CPU can
still execute other tasks, including the idle loop, and service
interrupts. In that case, the lockup detectors won't help; this is
exactly the kind of stall the sched_ext runnable-task watchdog needs to
handle.

- Consider a per-CPU hierarchy with one root and 31 child schedulers on
a 32-CPU system. With the default 30-second watchdog timeout and
15-second watchdog interval, if all children stall around the same time
and only one is handled per watchdog pass, the last child may remain
undetected for roughly 8 minutes (30 seconds until the first detection,
followed by up to 30 additional 15-second intervals). I tested this
scenario and observed the expected delay.

- I agree that triggering multiple exits can increase the overhead of
scx_dump_state(). Perhaps there are ways to mitigate that cost without
giving up the ability to detect multiple stalled schedulers in one
watchdog pass:

  - Skip schedulers that are already aborting, and stop scanning once
the root scheduler is aborting. This also avoids redundant processing
while an abort is being propagated through the hierarchy.

  - Introduce a limit on the number of stalled schedulers handled in a
single watchdog pass, if we want to bound the amount of work done in one go.

  - Use dump_all_tasks=false for child-scheduler stall exits, while
retaining the current full-system dump behavior for root errors and
other error cases.

  - This one is just an idea but maybe we can make scx_dump_state()
CPU-aware, so that a child scheduler's dump, only collects CPU state
from CPUs relevant to that scheduler, rather than scanning every
possible CPU?

For more common configurations, such as a root with none or only one or
two child schedulers, skipping already-aborting schedulers and stopping
the scan when the root aborts should also keep the additional work limited.

What do you think?
