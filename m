Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524242;
	b=QOIPCEQnYUN1JyAc1HfarjqSrbhqHR05mhMsUifhnSFAd0+BUjEbABMZ64Ps5MjPyNQZ
	 +6vgvteMb3Pgo1n+FuSCOEXXbEIUUuw1Jr32+GPy/ARKLtIFIw4CGq/TBbwJzxIGUM6/i
	 cXogWu7fw1EfVS3obljkQ6e8chAULTXkaaAS4ftMtZCtD3uCML5dT2Olcu2YJa2EzY7dL
	 EkHPPGMkL8eRFoNz8jiUWmZWB8GMCyhXQwTqevAC55wceywB+4bs3tmdfsTFvyrMI1v6L
	 j5fT1z6WkKfKa28SUx0WXVkuhKcn7IUz6iETQnRMa89kES39OzPKk8U7Q4im7QDXwAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Status:X-Comparison:X-Evidence-File:
	 Content-Transfer-Encoding;
	bh=nb14B4uv17Ollvuuj7cvEyKlsRuWeTL6M5okj/bvcEg=;
	b=WUGzY5ov01M/cpF0z5e2uR7rTaQHUnLFVLL9Wk8tl2bF0fyWU2OsoL7NY2XNleN5zfra
	 yvvecGwjlK3mttwNbFpo9X5iKNrzr7N0CVCMpsYeWQveNJnY2NCE8AaSc97rzkuRAx/uq
	 xRTf0QWca6VXje8Bif1X6MrjFjcb0lGdSHpMpWshidkUwon81xjFJPrnXnfIEp/uGSLJy
	 AVAgflGWlTGnpvCB1xfetvZd4jfOJHvotdKVfcWf8HNEqYKJ3sfDTvdPhCRtiySDRBmB4
	 7fjZL/Zi9Ep7IhcpGH/nobEqRRxXDpmfNeN13j8s3uFLNHQi0F8975WXgRrTgo3aIoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3xmn6up;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 75D6E606A330
	for <sched-ext@lists.linux.dev>; Tue, 29 Dec 2026 06:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D6E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3xmn6up
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so549314a91.0
        for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 22:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524242; x=1799129042; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nb14B4uv17Ollvuuj7cvEyKlsRuWeTL6M5okj/bvcEg=;
        b=V3xmn6upSGrFoFkYq0WfMD7hKE0rgmL3vZ5QOVoZVQ7EVkx7EpaZW8QXlffH68NsaN
         SCi1zHlranNFDp8HwHQiLyYJskASPQJLCHJADFjAlalmZGer9WBCo1nxTXfTMa6UEArI
         cOilA2ESUr1IpkxJ7z1Z2OP9aOEgafkPBIGxjcjRoqXPnr+nEvg7YauvHSxeYbK58rP8
         B/KekngHYd0cNJib+L0Hkz8UnBBdKsiK3Z+LoEXlkmtY3G3SD225f+oFv7n2NgsrjtRl
         +zUYbTk7VBROBcJ4zc9I8vjAZ9tdW2NTlmwd8GCY1VyBAhUeiDWsED8X3x2bgbheruFd
         lT4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524242; x=1799129042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nb14B4uv17Ollvuuj7cvEyKlsRuWeTL6M5okj/bvcEg=;
        b=Wc/7iq5YtpH1+a5N1gUFGSDBmjEmD02FUxYNQIibukZZ/dtztmb+bneklXD2EGYiEY
         8dl/k0Z0PDOpPQ2ibgtveGAdyrJGto1Lnb3fbwyImJ1j5030N3LBEWXhviU+LTjZW+8Z
         dpt5JLJiTCBqprMIVam96KtDjrz4pJvvKz3uCJXpbnptJuq20zNP86nFNf1JbqDcXIsj
         U7wdmkIJJ63sMoV70ZVAez2bv5vh1r/b0hePGAmAc2jIbacxhdKNBAPpC28i3v0o+Ftv
         Yyu9fnIjk9miF5bKO+UD0ENuvA8g61Dc84AdNM13Ivdd2X3yC8Wb/b6XYJjdYLnCBlv0
         mPHg==
X-Forwarded-Encrypted: i=1; AL+hErEPXjkisrW1fBN+m6GCvKlyj/fo1GuV+g1GqnUyIkMTkNWswLHD6EGsg7vPx6Ljn53TWUZiK5cSZaY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHrowgakD2QYLum+ZT8Tb0Qa5GR8VvMjmVnYqI6BzW+h/ojTdxP
	XcAHowoy/5FajE4qRjez85nt6cQB0PWWfpxqdu+EKaSn5sCgIzCLSOhl
X-Gm-Gg: AZFdTZfYnwcEIxI3zU6lJsn74FEY+uDJ8DFtqC9gKWzG7cyN6M9PRBRhpdDktqYE68z
	4x4j7JWSz/1361PtTAvXx6/x09dVLIdkzvoBfy3oojwuST27n1SeF6MBrTgCA7Inf08lP9RqxdS
	ZKIIdSavlkSUajPmr+QprxFl3WP0FZUHbfYxcB7QjsNkiGMMQz3LcOjZ8I11eXbIgamwTN1N0zh
	lY+sXsVw8W+EmROkxrkFftQluDLA3idrkrQwQMwWm5o82zkIw0eJpXVj38jvqVIhqnBzFvxxfYy
	p4jRfTC4OGp70FLnizcIYs/epX49PNgc5ynhRh4xna9IPpJS7vaSxtF/YA66pqdlhRH2BNV0Ete
	6VRzvX3RzjjqeZhyTCI9Yrq2WWgZSHTctkgiP/rl6xRTo9B2MzgfZmRR7u5tPiKt5KkoDVDZpnp
	7PbvYVkD5H6L90Xk1c+3UdtiHCwojDj5wcv7pmumj1zkueGUToXK1Wrq646ANwpVm35d/f2hdfd
	mtV6JBmHQ1+abl6kJwulbw//CBGym9SKX75hiu5WbkNF8sEGpyJqpG6MIsDJUo3/iE6OPqZill5
	IULq+q0RES6rkV8Patt5cn+X1dVtmA89Ek/hg+Zb6luJLRjF+HDRSDcgwwdrMohrKZeqmjsAL48
	otYdk+nJ3/pPOjtOV5VL7pJkLWIdz
X-Received: by 2002:a17:90b:39a5:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3bbbb7b4640mr11895120a91.30.1798524241570;
        Mon, 28 Dec 2026 22:04:01 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm47073136a91.13.2026.12.28.22.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:04:01 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Xukai Wang <kingxukai@zohomail.com>
Cc: zhidao su <soolaugust@gmail.com>,
	Ingo Molnar <mingo@redhat.com>,
	John Stultz <jstultz@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	sched-ext@lists.linux.dev
Subject: Re: [PATCH RFC v4] sched/core: Separate task selection from donor
Date: Tue, 29 Dec 2026 14:03:54 +0800
Message-ID: <20261229060353.2437824-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e2826dcb-ef0b-4553-849e-90856939b6c8@zohomail.com>
References: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com> <20261229031240.2368545-2-soolaugust@gmail.com> <e2826dcb-ef0b-4553-849e-90856939b6c8@zohomail.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Comparison: resched_idle retry (RT donor committed as rq->donor with callbacks skipped) vs migrate path (source CPU re-picks the ext task, no callback yet) — same proxy_resched_idle path, so the following __schedule trace adjudicates whether cpu_release() belongs at idle or at the final donor
X-Evidence-File: analysis/proxy-separate-v4-idle-trace-evidence-20261229.md
Content-Transfer-Encoding: 8bit

On Mon, 29 Dec 2026, Xukai Wang wrote:

> idle in those 12 cases? Did the RT donor always take over, or
> did some of the retries end up back in SCX?

Both. I traced the next __schedule calls after proxy_resched_idle() on
7.4-rc6 + scx_simple: 10 hits in 240 iterations.

7 with why=resched_idle: the retry picked the blocked RT donor as rq->donor
(next_class=rt_sched_class, execution task the ext owner) with
released=0, and the CPU saw no cpu_release()/cpu_acquire(). Later
rq->donor returned to ext, still with neither callback.

3 with why=migrate: pick_again re-picked the original ext task (donor=ext);
the next ext -> RT switch did call cpu_release(), then cpu_acquire().

> resolution be transparent to the cpu_release()/cpu_acquire() pair?

Yes. Skip both callbacks when SCX resumes; emit one cpu_release() with the
final donor as args->task when a higher-priority class takes over. That
matches the trace and avoids the pre-patch provisional-pick callback.

I might be missing another case. One correction: deduplicating dmesg
replay, my earlier number was 8/240 hits, all 8 missing cpu_release().
