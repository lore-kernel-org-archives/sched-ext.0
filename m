Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404656;
	b=mCfu4Hc+j8j4/F1xYXtnM9p6rclr8Y4bDXcz2bgqLLq2z75j+Hm0i5/8MILcGKPXbgjF
	 EDSHQUUhupbFmiL18ISwOlySoH2dnyXctffx5di97UD6pNkdhSVSRHLOP2xTnpBTOs7c3
	 IUXv6Ac+2bktaY8tMEaaRf7/jREp8+9W1HuAbr8t4HyHMkm8wC7d2gZq9+APF29VrJfg7
	 nP/UWgP5dWyapiTngLBRIyufH89nuJRMHbAeZk2coEZfGCn4REfm0wYe5QKRI8Kbqugld
	 2qMVkgKNIC1ctUOzpOol3MB2jOA2LXXmyuHw9BqiDQ32SQXNAilH/xpXDf3+VITaV0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404656;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AoGwMttvS6pmhv79KssLsNXNlTJBh/IMVdP5AapvDHw=;
	b=gh9N60bLfSlD4WGi69ObqS5CS2JyOBUseUFShXN3zssI5C9q48dT2clTOGfSdQrL6Jcg
	 4wayZ2wPymDwdaVFbfCBV8LoapGcOhljcs+GDcKZ4Wa0PeGc36f+HHOWdeOkUwk7IzFQi
	 yvSHZF9tdAY9zGTKOwf//OTrZpxzpyidYMvrMY6ZVOYOWNdudmfsGVT8AytVnWB55zwpE
	 vwUiQGAwU4YGZezN+GWXlWKGXj9bOD5lN7KpsDrl9pgMb/qLRaITaOF/fyACHKkNNd1hH
	 8Bd9TPNJ6LxrG9Yq6SoBeuI4PJ26gRqWc4ktNxunz1rSEc+UjcvwBcsIqNuIdRePx7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOZkpGID;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45A0606A322;
	Fri,  4 Dec 2026 17:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOZkpGID
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32C471F00A13;
	Fri,  4 Dec 2026 17:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404656;
	bh=AoGwMttvS6pmhv79KssLsNXNlTJBh/IMVdP5AapvDHw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mOZkpGIDjssVWVVKfoTa/PDmwldxhhonuRkjohxnOT/ifTSyC43huRWtJyWDptDSY
	 ZKCiMSbum5cy2hXsoLeh8hWsYz40pj27nx6lOt3rmiceUR9MdCZcJN6WRbWOJMgH0q
	 ziG69PbVtyetibSgrGS75kx2aUL+CQ/mReyqNnL17hdVc8oiul9J1ja+AKB37wiApH
	 aPZy06PtrpfEvBs4X2Pb90JZybHI6IhKVkgdX3khyOxvog5nlAXSZJCxPfCxvl4NFF
	 wEex3bQu7VFTj0nWQSVJSxHGTQ4CCacYz2wiri+2CUOhebHUbJUHIXjICqU5G/K9LD
	 gz4pamcNKBXHA==
Date: Fri, 04 Dec 2026 07:17:35 -1000
Message-ID: <19cdfb6abd7a81ad42e57cdff168db38@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/8] sched_ext: Add scx_bpf_sched_id() and scx_bpf_task_sched_id()
In-Reply-To: <20261203045618.982539-4-changwoo@igalia.com>
References: <20261203045618.982539-1-changwoo@igalia.com> <20261203045618.982539-4-changwoo@igalia.com>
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

On Thu, Dec 03, 2026 at 01:56:13PM +0900, Changwoo Min wrote:
> + * Return the instance id of the scheduler @p is on, see scx_bpf_sched_id(), 0
> + * if @p is not on any. Without the rq lock of @p, @p may move to another
> + * scheduler right after.
> + */
> +__bpf_kfunc u64 scx_bpf_task_sched_id(struct task_struct *p)
> +{
> +	struct scx_sched *sch;
> +
> +	guard(rcu)();
> +	sch = scx_task_sched_rcu(p);
> +	return sch ? sch->id : 0;

AFAICS, without CONFIG_EXT_SUB_SCHED, scx_task_sched_rcu() returns scx_root
whatever @p is, so this returns the root's id for a task which isn't on any
scheduler too, e.g. one which is already dead.

Thanks.

--
tejun
