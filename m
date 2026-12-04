Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403748;
	b=e98KNH0q7VPtg1MOMuRBf1DK8oTh7ccBWtr/8g6XPidbSYr6H+mmRjnB7yN7zI0s7bQG
	 xR7N2f91Txi5hj9VJiBFm6Q43V7VoAPwoh9DuKtlUkxF3jxPRMsemw2EC1bAYgy+7Uqxw
	 Ob9Huc3P0dC5nkw8Q/OF4MXAOo0gelYa+vy7m7CSIuPEBe2i9U5+5ixjralqHAxTD29Z+
	 stHAzYv089YdaqP1HVvkVeQlCLp4/9ki605JU8BM5iGG9cDQrV3ghwCDUG9JUnkFaI8YI
	 8VltxuRzFCMw6R8aq5+z+hyScvC+ct5zlv35KYoU4OVPj8hmnO7l1hJd1iGMhRlUY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403748;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PDItbVaK98oxbKdj0X+EI6VnFTdDWHuCvan+qhhWOuo=;
	b=ygCq2c0fVsWHbF74KsEdtZu/tOAVONukWqgv8BQgXqoxeYhGP1W482cRvwdS1KXQonvi
	 2Qz5b/Vs1ru6fjuiImY5HTqs4FwYZ47bgYyKC+tJEKSmhh0584eSjdff92ml9U+f1oyzo
	 kyEufWaWFhNG37AJbgbba/A41bw6HDPu7fNIgnGNmdoXcvYfNcylcqQYXQZ3r06eXq2rw
	 5G2H9fG4VKc2RGvqjaASAWM4bkFQoWVR1OS8B8nNx+t0fxV7TDCAWrBBZ5zvr6uq+s9OH
	 hmIxbKrI1uMmHW/lvKn7oy/NHYvfzR5yQRCxKr2tpJYO4L+khx3xPXSFHhFlYNSpXtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cjQRhy/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF74E606A322;
	Fri,  4 Dec 2026 17:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjQRhy/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAD391F00ACE;
	Fri,  4 Dec 2026 17:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403747;
	bh=PDItbVaK98oxbKdj0X+EI6VnFTdDWHuCvan+qhhWOuo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cjQRhy/YgH0Bp81MTmz1uK3LHjizhD/FeHAjkVva/YIZbypTQVsEZcmOBY1Ssyy0x
	 SEbBtUddpR77FApHIJT3eZhvB2U3stMJXiXdX+HAGOHY3Ub22M+dZ150mOlrnzagVP
	 yHZuXEywoEpvmlom+3SdE3oNExjMWFObNqvkZMp7mHxIxfOZjGZ+T7ma9j3l6fnCGU
	 zqmaIkiHbxaKGd8CSd3YkuRG28IGqD03f+DbgKsO7wBQB5dV6QIuIwn3In81Aq/S/E
	 bAK98aQHnW1lYOfXbN3dul1UB7LT9GF0PZonOn5ne3oIUU2+Os+BtbsB/3lS7xE1Bu
	 DcszM/WScXLCQ==
Date: Fri, 04 Dec 2026 07:02:26 -1000
Message-ID: <6e38c0f79c19c05a2821c4b609fbe4ac@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/8] sched_ext: Mark a task enabled before ops.enable()
In-Reply-To: <20261203045618.982539-3-changwoo@igalia.com>
References: <20261203045618.982539-1-changwoo@igalia.com> <20261203045618.982539-3-changwoo@igalia.com>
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

Hello, Changwoo.

On Thu, Dec 03, 2026 at 01:56:12PM +0900, Changwoo Min wrote:
> scx_enable_task() sets SCX_TASK_ENABLED only after ops.enable() returns.
> A task kfunc that accepts only enabled tasks, as scx_bpf_task_set_priv()
> will, then refuses calls from ops.enable(). That is where a scheduler
> sets up what it keeps for @p while controlling it.

Why does scx_bpf_task_set_priv() need to care whether the task is enabled?
AFAICS, now that the fields are reset after ops.exit_task(), the
scx_task_on_sched() test should be enough. If the sched owns the task, it
should be fine for it to set the value, and then we wouldn't need this
change.

Thanks.

--
tejun
