Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356350;
	b=5dqJr05C/iuMaUjOfRBfIjvXwu68Ao+aNpifqLs6xuzkiWzoLELNCyPASF99ak3BCADa
	 rBDp3kHhQW0mPwoOy1+93QmgCeilGuByvcBzMxmv8EO1S4LqtoAmivOQNklNvUBgH/IvG
	 Qj1bFK/mqMoNVU7REBPb5rM2RXb0xGQvFAe6I9Gx7hbUYMrr3teKbwqTLC00G/pKUYZCJ
	 wP0cI+/a7usrYeL73NCI2vTbyv4cnmg7duDkCldjZw8OkCQ5VJGeAfih3KqRdZsjFLzOz
	 3CttCZopKSO2EaD2LvZZa3c8GcUCnFKwXLtp7D/6u2t5heFCYSMm6ygKYpyJy73r+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
	b=uRtQBa1jvZYiOESaUWX9QhO2aE2KzA+ZUNH0aSkYxx65jVpcOFY679XAitchCRYok+s8
	 12usSyGspE2vjXXm7D9vSAHkXCwd7P6OM/f+7hT6s4LnYHCaUsw+K2wZbR3OH5CJA2Pf8
	 faatQ488J8YsWimOgknFe8Mle+1jYXxEusv5mNd669WPWXNZV2FsnYcmg5tbdNi7rBWxl
	 r0FPGM94He5NXVkEcbnp2Kdgwb1/ticx6NeX6TEdC5OXvBp0fpvm+F2jg2LIg+LgXtJJa
	 xkJ1tnLeDusH1CQNpIJ6dGSQBPzSDVcy7rQDUZjbw9mKjjkJa+jYoIziljBy+0w8gcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=get17YT3;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FC5606A32D
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 03:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56FC5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=get17YT3
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b439e37813so360600a91.3
        for <sched-ext@lists.linux.dev>; Thu, 03 Dec 2026 19:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356349; x=1796961149; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=get17YT363fXiCy3+aK4M9+TJNGrKzBHDHtcLv4d7uEt4XX2e/oKfO6/UCDo4AX7vj
         eHg5UmQh1MbK/XAur2C+i/JzxiiEuAQs2njwudOfsqGOHtKAmu7mQmmdYinpOzSOZF0r
         Z6ymhoQKLqziDp2H78qsMxgHVSVvM1LLqxiLx+gs6DA8OoDDt03WTlpOpI8ksQExbSa3
         YZOGn/SEBUpC39DgB5Er0jBg+NoeNX72IOMkcSGVNS/hLPsd1w5YMIUUg/htFoWIkgGj
         lvRJX2mbOKcVZcN0mnQ7sqy8WM2FKolHRVT08YobdpDmdYAgQ/GrkVxoVaY2/+zYvAsv
         fSAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356349; x=1796961149;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=VPzmq18VuWGPlgh/QvkciwwIjjMMi7NWxWydOVOxRG14O/bSR2fVUaIdGHwI1T5o3M
         XOeZ9r1b0vYeJkpsCha3MqIbBAwCqWfLUQOp3kkU5O3ULiSqe3Ry0TgRztYcRyOirQnx
         eJTfSD3At8cSbEtfOcgNYjxDWsXrluuBHOiCJFk5JXduq8DKpfnbxr2YVkQKjwa/WpSS
         dCKd/IW7/+ox8UeziMEu5rDs0Qn34pLrrccplenN4mZdbV+G66kKFKAApl3Qt3aDpMl5
         BZHlL1cGXE4TT4QP505k6CWRo8PbFH9ZM38PN0agQKYFNnbMpiK3ldxcCY8rv9ezO6Cv
         oFIA==
X-Forwarded-Encrypted: i=1; AL+hErE9ErMRXqucFhRgr/ud4TRVJudbTz9jqfvQjzpBmeasDSuS3GkoxFmGnGb/gnhVMoxwdvX+B88CkMw=@lists.linux.dev
X-Gm-Message-State: APuU4Z+7bc5M3d0YEU7sH+zqhzcgswS835izxve/coSxaDK+oSoAwB+I
	StnyxlQ7I2UCUqFhpZE0fHxZZRcrY0/BXJ7UmLDN9grIr0YsxXwaZhzq
X-Gm-Gg: AZFdTZc53RY6fB6R9uT6wCnqYGKeJi0i9l3gDjK9urf7ofdhzSFzLmYAJqPdsBPJlTn
	KKm2Aabsnz0VsE/8EJpYWdeRUOnsErC/AS/ram3PO5h2bL6c+JfnwrTCn+7YpdGQWwKRwjbKWZ9
	jA+S+BQ5/NtaOT6dDlnZ3UnoTgpV/Pf/e7EXo/DdWurKBtWjNU7YN+zWLezP4Lg1P7PU5DlzkVn
	UNLSDzFPldj3uFT4sTcvjCfpv5bc0zwIFAeuju+CXHcGw7bevKUbZty5idY3A4x2VkEVZWMh+EJ
	w9ZNyjgs4g+r/S/R3tVfwphGVEDmKipzb8bag1bx4xzfPJwcrxUybk7iX7Uf2Bactyoj3zTkyO0
	WjNPvD7YsuNlscVs6GpHjiDtjzeNg21TuL7HAPaRzQ5yT3hX8+u4nVSS1kv6+BwTGJdi6KP+VeJ
	mtHQfK+rJaiO7iA54cGcal+MWjEWKJMuOo3IKmBYk50CiMUGhoXsT/BkLU3nVmGT0T6/YONshMk
	4Sisd3I2bsZfhvSbObQLMspUnAeObC9filspizE6a99Fn8/KeU4OxmRPHurKxA/PFtNYXwuNwAg
	NpuRs6NgMjjaXySCtfbjjLsM2j/BlB0rhRMn+BM0vFSUB8oSBBjq7CaxuKXtX3JIvGJfLDzr0dI
	0cUIvEGuS1Hns07wO4sXcQTuZDQh27zE5q3A=
X-Received: by 2002:a17:90b:1650:b0:3ac:c98e:345e with SMTP id 98e67ed59e1d1-3b5e064624amr476629a91.45.1796356349592;
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm1653687a91.1.2026.12.03.19.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 03:52:28 +0000
Message-Id: <DNBN6HYLSK0C.2Y915DYJ40L34@gmail.com>
Cc: "Alexei Starovoitov" <ast@kernel.org>, "Konstantin Ryabitsev"
 <konstantin@linuxfoundation.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Vishal Verma" <vishal.l.verma@intel.com>, "Dave Jiang"
 <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>,
 "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Tejun
 Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Changwoo Min"
 <changwoo@igalia.com>, "Josh Don" <joshdon@google.com>, "Vineeth Pillai"
 <vineethrp@google.com>, "Peilin Ye" <yepeilin@google.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Lee Trager" <ltrager@nvidia.com>, "Balbir Singh"
 <balbirs@nvidia.com>, "Shameer Kolothum" <skolothumtho@nvidia.com>,
 "Himadri Chhaya-Shailesh" <himadrics@protonmail.com>, "NchangRoy"
 <royfru44@gmail.com>, <bpf@vger.kernel.org>, <sched-ext@lists.linux.dev>,
 <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 3/5] bpf: Let kernel code import pages into an arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrea Righi" <arighi@nvidia.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
 <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com> <axESaU7dczuVf6Jt@gpd4>
In-Reply-To: <axESaU7dczuVf6Jt@gpd4>

On Thu Dec 3, 2026 at 6:55 AM UTC, Andrea Righi wrote:
> Hi Alexei,
>
> On Thu, Dec 03, 2026 at 04:25:33AM +0000, Alexei Starovoitov wrote:
> ...
>> Only half of the patches reached bpf list.
>> In this shape is unreviewable.
>
> I'm hitting this issue quite often recently with kernel.org addresses
> that forward to Gmail. I checked the bounces and Gmail rejected your
> copies of the cover letter, 2/5 and 5/5 after forwarding through
> ast@kernel.org, reporting an SPF failure for kernel.org.
>
> But it looks like all five patches and the cover letter reached the BPF
> list:
> https://lore.kernel.org/bpf/20261202182648.2239421-1-arighi@nvidia.com

Sigh. gmail oh well.
Pls resend.

