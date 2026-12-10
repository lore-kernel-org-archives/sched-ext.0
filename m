Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875356;
	b=kwDRcmW9ohzjhkNeTuXJdNsxv65IT6I73HSNusv2GpYBtJhEnP4o9vXYaXiHNptmLTvs
	 nVJy2kT6Chh8WDAOMz+vcNpxk9/e/4eLbVuKJMmkBwPqsBUD5mP0V4VWhOl8sW8fmOfIC
	 7ZT32BQbCLvwL7yohz8HHRmVh3irQNAw06dAO9qt/la/CbJibfEaRv4B2Ry+5bz0QSer1
	 /jZipAmD1CP69gAFSnqK2I+goVaY896JhX/hP4w05xmghpHRNqqFW7KIYcLwzVTl13qIV
	 ES6fGv4venHKt9JsVfdIKd4dsogP1WYPSPVCzxjFdFwkC0i+cT9GQUhOovd1hcizcTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=KjM5evJbyxImZ00IiB+uLTSfcKIT2Xjl5/JgdGjjxYs=;
	b=oFC9AhE2q+O1Dc1fhGBsvQ8Gpkwuv9LwQOHR01DUhmBfs8KBkcU7zmnS0JeHoR53+ixM
	 j753wGWreAeBR9+q02oS1AkcuLdKAjaNYwzrbohdAsKXfcmYsF7lDFMeRJHvKMXAyIwW2
	 iAz5FEZpl4fAJrHUNtaDjOQd5cqS09F5gn2H7otAbkITHQXtoZlIt7bIUcHwFMrG1E8RZ
	 nM4mMBcBQPnWT6MSqWsUJE6PqH22BGnx6melBI3EP2q0VMHzlLw5KRaQf0M3eUmNTCoD+
	 GlInU1KZNE+7qprYYUoWpCn6GF+JCJU4wGgtPz6Cr5S9FigH/06hmmj8OeC9GmaNTYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNOnFBBP;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FFE606A31A
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 04:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88FFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNOnFBBP
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso112440a91.3
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 20:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875356; x=1797480156; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KjM5evJbyxImZ00IiB+uLTSfcKIT2Xjl5/JgdGjjxYs=;
        b=FNOnFBBPUPLAsIBp0zE3HC3lS0ebxUrXMLgqJUcKJUXBxs+6uFi3s2cm2ZIArTIdcP
         guDltGPOws7JLShrT0L+wUoDGs6oaLEwlfI3PZWhXr/NrWaPEOw+BLLq9+7rZwhXvHnp
         oUhKIqFQtQnZDZBXnRYpxiEq9pYkWKCDoCI8NBPI11wWWs4HjaQTpg7txMgNz8sm14UY
         raOWevPyNri2NsslQZE2UpANzDzy0F7ILKgeZHmN2voUaRESrwTEAJIFIX5l/GIIlKyM
         cmN2AQMZkyuK0NbNPSPlH96LaGDTeDm4bEkO1UKByAmB/iGIHpAfkOOQ/qhggouC9X0z
         4CXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875356; x=1797480156;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjM5evJbyxImZ00IiB+uLTSfcKIT2Xjl5/JgdGjjxYs=;
        b=IGG+p5/pfEZ2nXV52WeHanCegYkG22Hq6DFEK7yx83SgUkFGzuPoUG4/PcmC9qcUBe
         GqblXb2KpaFEprPUYbTOoRoFp+c2AI8XhNFXeL1NAIhjVAcDtef/vDvGhnO1GVtKjrlK
         I0nuPy56YVDETe+WWtyeLXejDVK/Pc7shTBGi8MfMAsWfrQtDBpuiE3g1U/sDYo7P2xW
         +QtuARSkNIduGia6hNon/o+O0w7ysVkbomxRHeQITD1vGHhhNVFkyd3iPB7nJODTiyuD
         Y9xBbBvFbvgeAYmKDKTGNs4mIObErx6sZVuHiOxy8iUgwZn69ZLd/OXPlM4mlyaGFjZZ
         +JTw==
X-Forwarded-Encrypted: i=1; AL+hErFi+EuMUMgKfMFuGwBxHsbsFoIrpQvQS58cDOCgNyvbrhSup4f55g+gxgAQsQ7pQE39R2zCC6wmTFA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFGPSUxirPT1pnU2oGOLYe/+nFcMCPkISk56adyzK4AQmlQ1fbl
	zk3qofm7p/XhEb9uvbkwtSaztJn9hAcsFjSwL9/yGREqJnCi4DUr8bHT
X-Gm-Gg: AZFdTZfb598r+RBezocvJtfbIzg9msL9DcNefs/M8IoEXKgGRxfsMu4yMyVxwsiHJ/x
	wlmEB/Y4DIO00ZWlGlUGIwE+vs7GPlh+j2UWUFGHf+uRNV/oNmCk7ufARrbcGeTPYk8OqZmWjRj
	x/hH9khKU9i3LF0MVkouF//ycxODfWtALTqHqH4/MKDXym2wYQ4e7BXVNKlaSnndDvRTi739HbR
	C+DgAHA4R1O6aRQnDsz+VCJDXZqxQp0rXuUHOhGi5hgBZ6ZmKgZp8fX+PhjMC+u9CxcWEJFki5b
	lFHQBHOGn+KJ20rSOZ9uv61miq9yLfFw/agS04z1sDXpZNAy1viW96hm19KriuhZg6131O5bfKQ
	t8v1zN98nz420cWhn7Yhl7VzYMbgBXB1eqw4CDSL09UQkQA9WOvy3O++YhxZ8TID77uavS17rvj
	HtTcf/1b/DGFL4CUtISp59ZofZST9sS4o8K3/CZC7GMJBlUCq3PkCdaXjW+7Ifc4KR+zhvfRtv+
	FDVuT9MqOLZKFzLc+mZYKCl7HZSTeZVb3lMXb4ehfYoosKq5lNzZCz4uMW4RjCDklSlTGl9SJ4O
	ju60Jjr8tiLVlCgleNr0/Gm0pMygNXPzbpWDFHjDeX52bFJLZdF6iHE/PD4fWd/R91wl42+qbHg
	Fq3/PsDpwbI+iZfKP6FKEr+sLgUrRETTdjNec7CXVXq3mjmBLY//o9VTs
X-Received: by 2002:a17:90b:4fc5:b0:3b5:dd3e:92a3 with SMTP id 98e67ed59e1d1-3b86f85829fmr5313903a91.67.1796875355606;
        Wed, 09 Dec 2026 20:02:35 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm1869822a91.3.2026.12.09.20.02.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 20:02:35 -0800 (PST)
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
Date: Thu, 10 Dec 2026 04:02:34 +0000
Message-Id: <DNGR5I1QUDWP.I4W22D7H4ZHV@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Quentin Monnet" <qmo@kernel.org>,
 "Tejun Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Andrea
 Righi" <arighi@nvidia.com>, "Changwoo Min" <changwoo@igalia.com>,
 <sched-ext@lists.linux.dev>, "Jose E . Marchesi"
 <jose.marchesi@oracle.com>, "David Faust" <david.faust@oracle.com>
Subject: Re: [PATCH bpf-next v2 2/3] sched_ext: Use GCC's __arena keyword
 for the BPF arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-358-g389521ad7f36
References: <20261209222629.36046-1-vineet.gupta@linux.dev>
 <20261209222629.36046-3-vineet.gupta@linux.dev>
 <DNGPIED00U1D.RS3R2EGEE4H5@gmail.com>
 <5380d2d3-c428-44b7-be70-520b72199553@linux.dev>
In-Reply-To: <5380d2d3-c428-44b7-be70-520b72199553@linux.dev>

On Thu Dec 10, 2026 at 3:37 AM UTC, Vineet Gupta wrote:
> On 12/9/26 6:45 PM, Alexei Starovoitov wrote:
>> On Wed, Dec 09, 2026 at 02:26 PM Vineet Gupta <vineet.gupta@linux.dev> w=
rote:
>>> -#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && !defined(BPF_ARENA_FORCE=
_ASM)
>>> +#if defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)
>> This will conflict with sched_ext/for-7.5.
>> Tejun changed the same line in commit 0a5e9cf2525f
>> ("sched_ext: Sync common and compat headers from the scx repo").
>>
>> Can gcc compile sched-ext?
>> Is it a prep patch?
>
> This series is not fixing sched-ext : that is its own set of GCC and=20
> verifier changes including the same header which exists there too.
> So I guess we can drop sched-ext change here and it will be synced back=
=20
> up when GCC chnages start landing the sched-ext repo?
>
> Making sched-ext work is a whole different set of can of worms: several=
=20
> GCC generic passes hit. I have it mostly working and loading but needs=20
> to be productized obviously - the main prereq arena stuff is still=20
> trickling in as you might have seen.

Understood. Applied 1,3 by hand.
