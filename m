Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157141;
	b=S7sRKsy/lBxvXVRaojiqXa1OYwLRxYVm3mJ4FYBHD7D8Wd9O72zxi8WBviMSEP4ZOPG7
	 ijvfJm09H6rS/i2gBL3k8ETerZftDIR5uL2KUgKF2i+ZImbhrrE/uKp0kMuEUYo7yDUEz
	 87rMv5C7f9HqjrEuX6w9MQdpT+0L2QPsXlV5xtsbEXoLi0m3v87poyEiD/8s+WIBV8ypE
	 jtOeh+gflvO4hZDi3jkaqwRKF7rTmQvBMuuEaQRN3/SJDcknJhCYOnxbA5TAxCiPEjc3A
	 hpIdPIbeRbXWS9f0r2ezsJ/ZOmnq+6uPfIpPzOIq9SwLqsREp/QE9+mqvJOPVx2G5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=IVy7JkuUem7qdGn/tLwe6UXl10PoiL41bAiAQFuVsUM=;
	b=DfAtvTBBLmr398rnXURJJxwQylDDBklGLXbNFCyEdbBOjqQgl7PPo4I0N6byDbiKJl1L
	 F31ELxe/BzB90dhFrdMAgZf3UGM8/6Q1XO30N/WbMwFeqrCY1uShqZAb4BRAHTABRf9S/
	 SUnO4lL5KYij3SmBjJUFI5QqVFh5dZpwunqaE2oqQbUOq63Z6xdL48738CuddleW3IfRv
	 WXUUEHoxjTdqCafh8X15nQQsWVXwHtvVyCVmPt4UGCfcQnY7sS3FPm8N1OSs1VMwIhmwM
	 2qaS1YaA/dWmBqbRWM256JCbwrutmuInhbtnpjQEiiywhk0P+MYoohytyWpV1ISLqPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDzOiCSh;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A3F606A680
	for <sched-ext@lists.linux.dev>; Sun, 13 Dec 2026 10:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A3F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDzOiCSh
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc373b57c8so379335e9.3
        for <sched-ext@lists.linux.dev>; Sun, 13 Dec 2026 02:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157139; x=1797761939; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IVy7JkuUem7qdGn/tLwe6UXl10PoiL41bAiAQFuVsUM=;
        b=UDzOiCShi8Jb0TArvKG//tMs3/phPpI00Pzu5w9xAXXX4QmPXYnLl8Ga1wtMeUZNFm
         l/ZSAoqfi2QPyMIwMbE/LfQQwLNoowyAtmHK1/6xd0XirqQ/W06WZe05+mmYivnDYyv+
         Dow+MGb5wtwr0e8ZCNN3bGl3ctRf9FzSdRMteOXlPqU2HQLRoYxx4/67mG9fUyUITSr6
         BUGLZyni5HxBT4bYdfh0Hn01vGBUGa0Qz2eyrdIh8O9V3aLb10Uftqp4/TgQbopPDmHb
         DZrlwXWkDS5UjsPQqJNdJF5VB5X1WTZbvbNHHJNmZHGLi8rq6e0zKbOg2sVUMl6JgkxS
         p90g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157139; x=1797761939;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVy7JkuUem7qdGn/tLwe6UXl10PoiL41bAiAQFuVsUM=;
        b=Mc3r3/IOTo7zTv/kagX6TSDJEd9x7w2nMhabT0cgjqWb7ThPqX1KFM5Tq485+kE5t7
         A57DXCBIE3dU/olfSi67X6lONlOS+5gawu3lmnoLMchtus+K4jIfDiFmvKqRRvyZhYv8
         qqUEAtV2YHe2GfcYQgCAc2GuQryA7UoSUtopVq4S6ei4M0B/YOfsi4sNLamWS73cqse5
         36pXh80Lve3jQfKFgexNEiIOYhz1U1VsxVq/+oLjVDDihegPDHoquvj5iklNODrWHP9k
         p4L55pXCyfDP+IThdrraAtWpikDQakLQ8Y/Yh7SMiV+9v/0L03MN3N4uo2fs+io0WNIW
         pl/g==
X-Forwarded-Encrypted: i=1; AL+hErEftnRffBX0c7v7VfXemrlQY5YM5LTTX7H57y7gVDu2BafWvnHEpm4N1/W2PrZIIoMazEfSWzMp830=@lists.linux.dev
X-Gm-Message-State: APuU4Z85bhcy4yWQAUzBl4L3kxRJFDJK1Nr0jifS5EVg8OnAX0cqTAMR
	dHGzTCoHylPoDkjyrK/WUXzdAyFO1iohrUSnuRCiiawb2psfMQMO99Nv
X-Gm-Gg: AZFdTZcZqjokrcUNkqGolZMSa+515yRtBGMAu2SL3Gh5tXRX8Zh8PtUbMVLQX3hGYPS
	m5jDhiG1V0pO31oYpxugpCx72G5udoaHR+A5C7ZSZVG+f5Y/FTrHYhY67jwPZB8SWftcc5VsDhY
	m05cb/0haF0mIpm0n/jpnmua/73dYxABFLcu9YAO8p9qct22VTcWY4T6b/H6BZccHMe5zevHjDm
	aCBPnRzfaR5F/n2oCX7/DrupEzCP0GzL2F8OjIfp3ingzb28qN05VKqPdkCD0sUuyS5SeFGWtpK
	cY35l8UbocfnEWL0V2FLYQQMcqxLuwAD00UFxfnazdH4Dg07kXMGJW+pVweIK4pJQMkRZEa8zEj
	R+EmaDXyS2arHmcvjp0tstEtTnC8VnoI+CXT+KBjzRUZD1+EkzSHccwG2HSLbyrWcIXeOS+1epy
	im/vd5KYZ4EgWoVwJoPWBk0HbJ30HpO3SVwkRVvzg7uumEMSB2f4PVCZwER/CYD1JbZvelJmpEb
	YU8Byjw/ZUPa3Ln9ijJe7Qtd/qAuYROLdOgVqtB1rJsKcR0vl204B115bJHcr9WdTxis94sTvOa
	USTL4CNdSJv2NNUnPb7N4qg/9jMlx/7A7SK6hB6eJ7vXbOyfrtwWWePnl5bebIJX7ZaWICaiDns
	g3HQ=
X-Received: by 2002:a05:600d:8641:20b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bc3a46fa13mr21844455e9.1.1797157139437;
        Sun, 13 Dec 2026 02:18:59 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm172577305e9.12.2026.12.13.02.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:18:58 -0800 (PST)
Date: Sun, 13 Dec 2026 13:18:55 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 00/20 v4] Improving latency of short slice tasks
Message-ID: <ax5vASLVp2oLRar7@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>


Hi Vincent,

On Fri, Dec 11, 2026 at 03:10:58PM +0100, Vincent Guittot wrote:
> This is another round of scheduling latency improvements which fix
> some remaining corner cases and start to fix somes cases when multi
> short slice tasks are running simultaneously on the system.
> 
> This patchset gathers 5 different parts:
> - Patch 1-2 are small cleanups
> - Patch 3-5 implement reset of positive lag
> - Patch 6-7 take into account slice when selecting CPU
> - Patch 8-12 add push callback for fair
> - Patch 13 pushes misplaced short slice tasks
> - Patch 14-15 add active push of running task
> - Patch 16 pushes misfit task alone on a CPU
> - Patch 18-19 rework feec to take into more inputs when selecting CPU
> - Patch 20 adds short slice support to EAS
> 
> More details changes are available on the Change section below
> 

[snip...]

> Changes since v3:
> - Use the current cfs linked list instead of a dedicated plist for
>   checking the tasks to be pushed.
>   I haven't ordered this list as also suggested by Peter because the
>   periodic load balance moves tasks in the list to try to not always check
>   the same tasks. This might be considered later on if needs arose.
>   I also use a max loop number to not overload sched_switch.
> - Removed the decay which was applied only on local wakeup as it was
>   creating an unfainess compared to task migrating at wakeup.
>   It might be considered later when both can be decayed.
> - Cleared not only positive but also negative lag at wakeup as a task w/ a
>   negative lag at wakeup when it prev cpu has been idle means that it has
>   been dequeued before the end of its delayed dequeue and its lag would
>   have been cleared otherwise.
> - Fixed some cases for taking into account slice in select_idle_sibling
> - Fixed support with SCHED_PROXY_EXEC

Well the crash that I reported on hackbench is gone. I ran the same commands
as on v3. I just wanted to check that first before running more tests.
The series also applied smoothly so it's really easier for me to play around.


Cheers,

Kayra
