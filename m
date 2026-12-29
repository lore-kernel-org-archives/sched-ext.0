Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555446;
	b=Xnzfk+SlHaDLJoTbOrb3RcvaEpDZu9YB6MF/7/zaFYoX+lYgYMvGVod1BxXXBGllvH3P
	 UdPjg1v4kxijwECwu8qxxuI9SzlxLmRtXXTeq3kgHCpvGpi0z4WLIiW0yZJHcyDPKJxq9
	 aYIa3YUa6CB/Xgf/ycyaBV4ZfLabeHk7Jf8OVsRlH3l0HtRokx6JgiUeI5owPexTm1C3S
	 YFtoCOK5dV1TVHdQPvxolIHc2+QxAHvusjd1ZOHGKeAkogvfjEYg4hecQErP38+brxnoj
	 wJA/GV0AMcgew6BoewvNXSLEqZ7NFbJbKuu1HO44Wtf091S9ajZbt71Y02RdNtTBMgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555446;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=h6oOz17MiLLLNVgEhFnptOSZq2yKq1c4q19pQapwnlY=;
	b=BuCwonzODIJrFf3+s0uK/3LlXPRge3e57/M5ilPb/La3Ykde0/dwo7lxWp2otYxELkuf
	 xsn1Y+4S3bfTcMyz8SJfrDWx697hL7sF2b00P3I0R8OVURPrDluTUo2a2uJ4FhHmzxZvP
	 /2+WibVRdN3J5SPKRR55dqeLchP6apw/NmXmADQjO18AMvkur1uZ+ukU19bAhvR5wo1DJ
	 wuKZ6heR9ZHlcZcILNhYQn9LTFVShufGeKy//ea9YTDhPikxMHZ8QzAu5s4MKx8Vbphg5
	 T9RroXRIgdgOPkPTpysAR+IfWu/a5Bbwxe6C3A5PZkcLatfFO6k+UH4PI3yP+EJ9l8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=lzF6hO6r;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFC6606A31F
	for <sched-ext@lists.linux.dev>; Tue, 29 Dec 2026 14:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=lzF6hO6r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=h6oOz17MiLLLNVgEhFnptOSZq2yKq1c4q19pQapwnlY=; t=1798555444; x=2113915444; 
	b=lzF6hO6r+wxxw5VSDVn+7u4NYXEyTtYGuetGhY3T4VyYPCa7VDGaWh7nme6MwyYqVRwr45JWoc5
	v8Y8jrGDgxxTtXbzUrryqSheeGffRfI8tshYaSFB9yauZ0InsxKP3u+UVArcjIpD+xvJQ6xxQy15a
	DljIu3L5cVt4bkBllGYhws4pIZxZ3LHXxLXVLzTeL2Jt2e0jGuTcP1yukx8grD4clpvYg2eZqJVoy
	35rUaF0LvjxirHQyQr4dkjT3cBYj/dQ9Gw84X4+mrfcsgFnSrbVDo5YAQ0uJjvPjPc/m6GGeQxVip
	mGZcO5gXjHlLguYT1qtVy9QHDia+ec4118kA==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xiYQc-0000000B4Cj-3EgS;
	Tue, 29 Dec 2026 15:43:55 +0100
Message-ID: <0b93096f-f958-40a5-b200-a4080caadb78@igalia.com>
Date: Tue, 29 Dec 2026 23:43:47 +0900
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
Subject: Re: [PATCH v8 1/2] sched_ext: Check the owner of p->scx.bpf_priv in
 scx_bpf_task_priv()
To: Andrea Righi <arighi@nvidia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261228144751.613288-1-changwoo@igalia.com>
 <20261228144751.613288-2-changwoo@igalia.com> <azK5oxjfPBXWoO75@gpd4>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <azK5oxjfPBXWoO75@gpd4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Andrea,

On 12/29/26 4:33 AM, Andrea Righi wrote:
> As Sashiko already pointed out, on arm64 each successful lookup now does
> two fully ordered atomics, just to order a few loads.
> 
> As a potential follow-up, I think we can make load_acquire work here:
> check_atomic_load() can pass allow_trust_mismatch=false to
> check_load_mem(), while plain loads pass true. Pointers that may fault
> are already rejected by is_load_acq_unsafe(), so it should be safe to
> pass true there as well.
> 
> But this would need to go through bpf-next as a follow-up, so it's not a
> blocker for this series.

I agree. Once this series lands, I will send the verifier changes to
bpf-next and switch __scx_smp_rmb() over to load_acquire.

> scx_bpf_sched_id() is not KF_SPINLOCK_SAFE, so scx_bpf_task_priv() can't
> be used while holding a BPF spin lock anymore. I tried to call it with a
> bpf_res_spin_lock held and the verifier rejects the program:
> 
>    function calls are not allowed while holding a lock
> 
> The previous version was a plain load, so it didn't have this
> restriction. Should we mark scx_bpf_sched_id() as KF_SPINLOCK_SAFE? It
> only does an RCU lookup and returns the id, so it should be safe.
Good catch, thank you. I reproduced it here as well. v9 marks the kfunc
KF_SPINLOCK_SAFE, as you suggested.

Thanks,
Changwoo
