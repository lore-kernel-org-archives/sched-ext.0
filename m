Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361743;
	b=34doVKlQVPoZ1xuaBoleSL/hv6wYjWN1pTWM8C3kJQvrX9SWOw8qu5fvpgW5satnb20J
	 nh9/JUOAB1CWUhWQO9oWt6arOtR/tQvejIBN1KV0dqxqfcivKGtUz4bU9dRFq0DYAYKA/
	 3NzOx4LuvcU0DCz33ZRxD42aUj/GMKYlBBuR0lBISbzzb+CE7wQLA5KyIJUQB4Jin+7SN
	 ouQeS+u2uRVpcaEXbfFyVr/PxXNzsjH4rg9gKxYWkErgttNwIhg6bIijfQDrK6ivYI02X
	 5ZfDKSfVng6Fx297M+T3r7wb0/5HEcQXIyaLYRFh4CPNJAAAoMx+Iwcz2kDfpPISaqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
	b=vB2yoxnSXQVg0wzw2t0y+URE4R2lUW4Zf9aJgsC57uSqlsiNaEPMjI0ZDas8Xanmfw7P
	 waVq2oLjCC5FXRQuktcZ+Gjcv/7fPQ7ug7QXQkrOkZU0dwQDRHsiVN76dR+yq15SjrNkE
	 B1p3ArNCxM5i3BP24+jckG31cik4TbPHeLu+jcQlEc4FQc/FCZYCOKh+gtVELlZQ9+EE7
	 d4dujgksxEe9f4IlUYbRcj/kwnwDdzGFKkgh9mq/fOfhVE/TDtTAtY68WIrHUQskS/lv5
	 xl8YDVly889syzCrbRR70CoTZrH1Tt9CjGylAQ4I/3oy/AQgvJPdekruIlrrZOdCUJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6jkOYer;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DEF606A32C
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 05:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25DEF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6jkOYer
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so759472eec.1
        for <sched-ext@lists.linux.dev>; Thu, 03 Dec 2026 21:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796361742; x=1796966542; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
        b=Y6jkOYer/xlU8ox38HG9n8hofGAzA1cRughYYLJA2aPTb+m0KdLA44+TEyq3SM1LMC
         jv07rlDzkbCSNDAX6BW8Fdqu30FE2SxJCT8d92Uvgo7oDl0/AJ+fV2NFvCoETaoombIu
         k4QW6LDnV2aoY1px8QXoA+ZFYplsAlMJvadbGnFL0mJGvluD5qil1Or2z6F4Sk2hKw8B
         qQBzTFkhGiWBjdlss9x6w5Gf8Hb2QbzdPqq0FLcpjhAfWn+tiHdRbKV0k5/SRu7s8n2g
         tVZvG5fUKy8/NRU5/CudvqesqevDT/SqPl7xWuSdW0QRC07WhbjFFVMAFVS+8NquWj0X
         e15A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796361742; x=1796966542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
        b=NMXFzQVszn1KRnQdFbhXs8jeCZrLbYBkqSh8tIoFFWfHKd4sWRUnpDOg7WPmGJoFyk
         D75D/KqJ8OWy09DnkdzsLeJ6hgTBzp+bUdKZ5R5Qx5m0r5deBYGX+2Q/sxvVBzygBZUj
         ydCQ4IancatEWjpJABzrG/I5Byg7VhrId4lFsqfG9CiISUnhEgFA1tFj+vF6zUgDoLSD
         pdOEP1FWhIWIAlGs7YKDrdHG333Km8FEm8ij+7XzMxluwcOs+sPpSOtiEcd2BCV/MDbK
         S6BTwQYlO0swFlDmjugoKYJJyW0sadga/ZAY2PdQ25uTUdC2StRp7VJH3sqIc7nbvXAi
         if5w==
X-Forwarded-Encrypted: i=1; AL+hErFx8FdfsFUIuUyq3e/xr/3FXoPkuvPBUpY1vT4tmuYI51yl56uxVNC8IYn3dSbL2H9iOUPMys1miY8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8pY/Qwmy8VIYbygz0xVk1SbxxQ4cK8wu+Q4bCzcYNKdZ1WoMD4
	psj89OWzuavzxj4pEsXk9eB9Fcx9C0gdM9NElTBfJ2A/Haob/qIgOYG2
X-Gm-Gg: AZFdTZdOoSd/cJ80hkrmLgJfrgQ8hfEFsZdM7iCaaNvtBc68pI8kW94/gbeM5RGo7Y8
	RjStPp9or9xWU8W6H/ZT3wmlQRHmxcxsxQMtNQO+xgOBzK/1zg4dOfAj28Vis8C+L+DzzTJIoCX
	1Nn2hInr+ggJwway1pJeG08Zg4B5nZLP4PnDK+6+8U8DGVGf3TDLuDsEzNrfqO7lf0nhN20Pm7d
	GdOQw7ZzFavATGdi5v7b72Q8Y3jwMJ34P72UZVmJDC42dkWs4i6Qo30Aymlohn9EDV3BHJcH27d
	JIH5u2UvVMNw+nz2QB90859Q1Hqq+Lgojv78cm+TNR9wfYhDPtJVIzBspngGki7wIfCoSE/TNxA
	3EOE6AsNxhmp6xtkHzk1EFmZzNnstlqNLSU/kSz9oh83Rui86p8gWR/Z+3PnkrbXbvjOTM09yON
	SBOc2b96AY239xKqoQEDJeqjj+hOr+oeJjqFsAC7oGhnEVhR4kjAuUJsDC3Bpu5xMKpRKBRMMQW
	FirF90yz2Sxj2qHPCj99yys3hsDx5zJBvPtGerqIuCkZruATxohFl0qRTrR/pmd2IxGN7ZNGT+4
	BGHgwVjlr5oB3bWJ6/eg7l9kd8Twxcdvd5boEZZ++yIp926t2kpZu0tUUfluu+P1DQ==
X-Received: by 2002:a05:7300:339c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3875201916dmr1150953eec.4.1796361741997;
        Thu, 03 Dec 2026 21:22:21 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm3933330eec.0.2026.12.03.21.22.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:22:21 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Andrea Righi <arighi@nvidia.com>
Cc: David Vernet <void@manifault.com>,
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
Subject: Re: [PATCH sched_ext/for-7.5 0/2] sched_ext: idle: Don't stack a sync wakee behind a higher-class task
Date: Fri,  4 Dec 2026 05:22:13 +0000
Message-ID: <20261204052213.239229-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120-scx-fix75-v1-0-254f782ff9b0@gmail.com>
References: <20261120-scx-fix75-v1-0-254f782ff9b0@gmail.com>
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

Hi Tejun, Andrea,

Gentle ping on this series. It still applies to sched_ext/for-next
(05fb9c3599fa).

Happy to resend or change the approach if you prefer.

Thanks,
Hang
