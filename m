Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535530;
	b=NEdosb9SvoNSu/ZPM21pisQEMSdps7KgjHKEBsFjUUXwW0Wm5Ns3jIoHNWW5viVsf31z
	 WaTcVHBupySVhO0c423R6buw0aPrWTddj8jFC1SVjDoEcs4SnBfjCRZGzzWfO63cl2Exl
	 Vwq98X+kBlGwObFotCkeuy5TGge5MfAGLBSbVuAvwJ1Zj3JHIAz2Ipb58YMFNdYFeiRSx
	 3zgt5B7ex/hb9YCeoQ4ARUj5FS1xUdT33RPtaY48QepXsv5XHa0pJhE0yNfXnRGl3pucz
	 1xWmc5Q2n7qsAMOO9j4uTppt/7eOc8NczFsZxs6m4driQgs8u/e8Lm9Z76BH4tFUYwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535530;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3doIUJxUUWsVarxJlKtFvzBCzlL5Lv3p12NF74gxYjk=;
	b=qrJ3Ctfs1B2Lzkq99CYZcdg9IiEMcO6yIskBnVKEeVnlSQg0SaEj+6HncdBDW/oUu0tQ
	 ykLe9MWGKiL7Xfsrz9SZyA4VCdYD5h91OXBBfyiB1RBoa6r0Pj7dqcC0pT3O+wd50WAxN
	 GptjZ5qPtk5QO2gmClihdp19CdWw/kbD2B7ZDoFTrTQ4/e+ySpjEJrygyszH/MlE0kCuT
	 VR+DS0A7UCedipr5BY16qsbbGQrrBmXcGCMFv5sEPrSz9i2XNtm2jdn1+7MsaOv5yf27U
	 4hIyE2O+NMMLHilH/nTe0baeiJpG0edzTf/7VwZW2LJcKSCPkZvfEMLfsCpx2KO/UhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=FL0s+rnk;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EA1606A322
	for <sched-ext@lists.linux.dev>; Sun,  6 Dec 2026 05:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92EA1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=FL0s+rnk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=3doIUJxUUWsVarxJlKtFvzBCzlL5Lv3p12NF74gxYjk=; t=1796535529; x=2111895529; 
	b=FL0s+rnkhslHGt9YcGgJWKpgwrl1V/H4KM3PUuKfv4KhYQktvfCMGz1BMmD2SWQ+KtNXHUq2tPo
	WEHPrl5bOu6WRX5pY5Rdz+Bchytbk70gUMZP93wddwWRjjPhmuNeleVFes1c0wY41CDem6uEaQvFY
	L7RPiNviHYuPJaX2ILoStTseHeike2Giv0m0QFrQZn3yaxOxvHrPZZIahzSAi1VH819gObW+8KWFX
	hzxJS0GARGUD0uuJK45eW1pDhiXmdRKsTbgxXBUYww00cdM2tSLxULoTMS87HY4lOPGVBUqN0hLlc
	1Zjue12jfB1wZj1sJ3brmEegaugyRHDhP6iQ==;
Received: from [58.29.145.179] (helo=[192.168.8.237])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xa4xS-00000002dPU-1xTw;
	Sun, 06 Dec 2026 06:38:46 +0100
Message-ID: <12855448-ea4a-43d8-b653-b001c4d605e4@igalia.com>
Date: Sun, 6 Dec 2026 14:38:43 +0900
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
Subject: Re: [PATCH v2 2/8] sched_ext: Mark a task enabled before ops.enable()
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261203045618.982539-1-changwoo@igalia.com>
 <20261203045618.982539-3-changwoo@igalia.com>
 <6e38c0f79c19c05a2821c4b609fbe4ac@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <6e38c0f79c19c05a2821c4b609fbe4ac@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/5/26 2:02 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Thu, Dec 03, 2026 at 01:56:12PM +0900, Changwoo Min wrote:
>> scx_enable_task() sets SCX_TASK_ENABLED only after ops.enable() returns.
>> A task kfunc that accepts only enabled tasks, as scx_bpf_task_set_priv()
>> will, then refuses calls from ops.enable(). That is where a scheduler
>> sets up what it keeps for @p while controlling it.
> 
> Why does scx_bpf_task_set_priv() need to care whether the task is enabled?
> AFAICS, now that the fields are reset after ops.exit_task(), the
> scx_task_on_sched() test should be enough. If the sched owns the task, it
> should be fine for it to set the value, and then we wouldn't need this
> change.
> 

Agreed. v3 drops this patch. The value now belongs to the scheduler that
owns the task, from after ops.init_task() until ops.exit_task(), and the
kernel clears it after ops.exit_task().

Regards,
Changwoo
