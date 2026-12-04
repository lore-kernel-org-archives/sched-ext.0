Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387016;
	b=ElyM1eKcwtCtqU7XwNl/7XgB/dQ5yO9DcG2KZuTBE1lCShxuiR9iZqmAK8eOt8nDWinR
	 jbNK8qDohrnrUzn65Dp8gE+CuKaIKuumHZHW9BV8dC0mgjRuni3sBhm7QryFIZhjKmFlS
	 iQbLCJSApEmQ1iUuEwynLyDT5xh/sGr3in+8IENihCz39CCPShk2yW7yvtwIo/NnDesHV
	 7Xmlk06d/nCULmLTuuX4Nveim5YNl/PnoN5tiAKj5Dfbm6i2NxLxjDIFiVa2Gpa5J2M+G
	 l4j4TSLq56c/exNd2Z5/kPCILGGFYr8GWFXOOlfjft8VgZ1uSJOcZ678YtssqfXS2mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
	b=aGJWhUdBmw4ZfWtGXulSYmNzApK6u3gCEzj8I2M8XOfR29nnWJ3cM9hupYuk1SDWXx0g
	 AXaivmXXesmCyFgxLY2+SusLUqM26MOyb5WrA5BWDrbmJnXM4cOyGHEiy2x2hWJSeHNtZ
	 0aE8nncP52sDw8AXxntVs8Mr/ZZdhK9ZCLM8Kh3HEkyCAb7d1fuzJYrgRlKlKgdFJFRop
	 yi+BpeYQjLoT7yCUn/QkrEUFgDYyyBVFxkBEv95fEHBIGvrCdiRN5f4HgzH8QxcN9efki
	 pwBPqilh0ZFLTtAojQGlqDnM1XEMIeW2/uwA+J0HYhfQQ5re2ZZsEfG2j9dquNgSW8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIv1pqAW;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8311606A322
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 12:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8311606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIv1pqAW
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so1167708c88.0
        for <sched-ext@lists.linux.dev>; Fri, 04 Dec 2026 04:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387015; x=1796991815; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
        b=KIv1pqAWJbAHD4G8s6MPMDxTRmejUDH/MGzHs8eRSy44ZdpwBju8ECGQmoTPqDouwK
         0o4v8PhDMs3cO361D45rjFXvN5t0qOy2ZUo/Ck82mq9lhItv0FCSwGgWLhJSLktHh40H
         KMzal27CgzD17iinWBWntJ+3eh9DHh3o0L4eP7b0UpaCu0p67OGZW5vdftVpSTiZVZF4
         yexDjC1Pi405PG18x5GVFKAiCk7X96ErQVIlm2WKtQRJSzW+8kCtOG5BF/KAOA7sm95D
         iZlFdM+tan0BM3YVGrcNX4FWX9vGUjC1Qa6peWOIK1/kUkJCqVys31oyaFcbQBwVIXdS
         6BfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387015; x=1796991815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
        b=K2nmtXY/tpULRnrr/Bnuu88cZ1wXR4zalojgOmOPCqyJqZq+o6hQDbyYMg9HZlb5JA
         IMPLo3bGMJmauB/pPFjUb7boVoNvfUcDxoODCQxZ3wB1ecpOVa+kkH9AIYnlEC8M3WmK
         c+hKxMGql+oPoPy96kutHarChEq5rVJh8ax0VbvZH2to1oDbeP3c7/v5E4JtKPsM6cw8
         bRabrtDxwxUIHVfq6FIoHqJpt53kjaoKMLX5DrJHvTfM8N82qCZxzaymlc+0frLtRPN3
         COiDXKHHBiXws8G/a87B1RJoo3XAo09kbZTSYzb6gV4ZKheeGc4pDDYgRerrqBeV2lnC
         mgGw==
X-Forwarded-Encrypted: i=1; AL+hErHoe+6v6bwJsiyPAyWjHURWSy/qwwURVSGQNzL/QCf1nsNj05EmT4qwPbY4am0TRwXMemnL4FLvt3E=@lists.linux.dev
X-Gm-Message-State: APuU4Z/OabJmnojjou90kNE1xS2clpPuyfZbHW8KWXq2ih267Z5b2rEY
	7xQ4ijA0tR6NLYeV3e2uC1feELfRr9BNMtfWkCngVM+DT+s0fp3EBdSt
X-Gm-Gg: AZFdTZeMf6ZTJ1y3c26RME5UaPuScDbqUM14BRkCa5oV41LwcaX823f+nWEwl3ufCMf
	RLOedFC7CH5rL5HNAlcRMKec3irh0p+9Oag4ShuHaECXn3j/ikS7FcCsraV4MATKNsgd2+3rKBz
	kAQ76OWbUFhoKf2K4f5ND5znyiwXyudW5Ej9prhgDGo7Q3Z/AY23h8foTMGnqkO5y8ZZZQ3a/jK
	7Olf+dG9s0Heeaw3W9xucYBRMaO9BOoSbL3y1idwtMr8aycwYahz+5SlbnlmM53cOtXp0fkYaOU
	NY9G3OiC+dKtzXFAgGmtHNqfoXEaznDML4ExGuEoFfyW0uYs7AnnTsXjpfXwGIWEf2aRwCmtue3
	gaI+7etOKQWoQHjFCrqTeu4JqBLkwu1+LzNQwjnWuTCIhEZU5G82ImUdnNZi6Lg39i0vAko4kNK
	esFeSXtXYuP+S+ZYFSGF4h4Dv2e7Wdvk2bnKXD/XEYh9HErnag3Z4oDdLEp7wV/YF4dyqmgcID8
	WEDTMe9Lnsnw4PGv7nrwaUsxxByMVE49Z6nLIKBeyIiX5jugsNWDOUWQcI+OuPqQ57X5rh62pN/
	1+hkBgkyQrd4yxIkSdtyavg3mL8kJxM2IGOYuqcvGIXTvYqXaOJj2w4s5Hx+yJgspA==
X-Received: by 2002:a05:7022:b18a:10b0:1b5:87b6:2906 with SMTP id a92af1059eb24-1b5d70c37eemr1890729c88.13.1796387014633;
        Fri, 04 Dec 2026 04:23:34 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm7336851c88.5.2026.12.04.04.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:23:34 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Shuah Khan <shuah@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Hui Su <sh_def@163.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 1/2] sched_ext: idle: Don't stack a sync wakee behind a higher-class task
Date: Fri,  4 Dec 2026 12:23:24 +0000
Message-ID: <20261204122324.579433-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axJk5TQEcU73dz8O@gpd4>
References: <axJk5TQEcU73dz8O@gpd4>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andrea,

Thanks for the review. I agree that this doesn't fix the root cause,
but I looked at the callers and couldn't find a better fix that would
work upstream. pipe_write() and sock_def_readable() use a sync wakeup on
purpose, so that the reader runs soon, and at that point they can't
know whether the writer keeps running. fair copes with this:
select_idle_sibling() moves the wakee to an idle CPU when the waker's
CPU is busy. The ext shortcut picks the waker's CPU even while other
CPUs are idle, so behind an RT or DL waker, the wakee can wait for the
dl_server for up to about a second.

If you have a solution in mind, or can share the direction, I'm happy
to implement it. Or I can drop the patch if you prefer to keep it as it
is.

Thanks,
Hang
