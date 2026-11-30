Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061824;
	b=y1feZVkwCjPdRILXuu+DkJWsZSN6CNtQ79jjL9eUYXfo6FQS3rUeOprGj0WkBaFFR0SU
	 BbfeZjhnofBcBjdLmh9ZdymjPSRIyUDN764a1GJetfB313y05K/G0FX59+yCw8xFEshwG
	 yoPLjRo39MLoGF01kPXASatAZ0RBDPmxFJ6aU9Hw8i4i5z4b1uSFS5lQpbnERQZKNv6Z2
	 +t8vQlOtaOwnqmQ3JNcnVYTpwOP8V3YEI6NA3d9f2LQ9w+Ghdi5tMxbJ/S2Z/R8TbnES4
	 eleqfU4tyUDm0m4Tz0p81qNQrHviwP4kuKc2OkOVL38ado3OfoQZvE5TAGr/l+EYsBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DcBNQ/W3DQzJ00lmKRLFdJ2PnZN662rAEnhMH7ie4qQ=;
	b=sebWPP5z9IWsacwM4hw4SZLkTKZfzbASVddE5hQc9YJ6TJV2cBOO3MhqMGi+/Vk6lsqO
	 Zs/Fn4kt6X2NhFNJmB6ImogdmvSiX8yp0CBaBsChVRTRWSijaBWWV/wLSIGrl77pV4D33
	 9AQBW8rbXSei9BPAbct11k/OYnu9KdqeeysSnEa+Hbw73NAo8zpHbjmcy9T0/HZRwgWxe
	 o9NcxgZqNW1c21czX95IwLmtyF4LamNpxgpv6vM1nM/dRJSF40CB5GTQvky9Lni29kuyD
	 mln5p34vWmSsTIO4rE9ml6riAB8tvkDC1d/90e2+ieHXH459Fj/q+4wXplb/u/MU4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjYYToH+;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF3B606A31C
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 18:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF3B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjYYToH+
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso4744037a91.1
        for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 10:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061824; x=1796666624; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DcBNQ/W3DQzJ00lmKRLFdJ2PnZN662rAEnhMH7ie4qQ=;
        b=XjYYToH+SLZkdVstGhcoI15gNMoGySCw1J0IR1Z6/dqMs9Fg2KBdRmT8TUr1tDjncZ
         8ysTzIfr9soR7/TqXLFRC8S+w/5Ra9QOFrYU1EP2cha0cYvBQvKUBI0dVq4E+15sGMQh
         SBJo9L2S+Wvag0Rd/zepGHYVzuqWxKWfc9/ULyzymLYYAlEmZGgJrt4hd2dg8SnzP9/b
         lUqluo2hch+SvmYI4AVWwzM1E1k9qYuqB9p/Dmr6Vh0kh0ZkROL/bE/Y/muKrq/cljKk
         HlEanLfFRiMbPmsWZhQcUAkcsWqHLPut3nD08awsl2Am/Tm8CqYPkwTnpyvy2y6NiXnZ
         pKmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061824; x=1796666624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DcBNQ/W3DQzJ00lmKRLFdJ2PnZN662rAEnhMH7ie4qQ=;
        b=cpPy4bq/ftS8K8WczFQA/cg0OrGVl9FLrJb61mUSUNwFgJizX1M8n9IUm7RiVilM3c
         ILwC5GWkFzz9cfNe7l6c0hkPGnoZTKDfU+rSC4wQ67VjhcqSLoxqIH2JF8VRhDXaHwwc
         TsyfvP2n8/u04jWTtMvgIVUda9mN1uU3PEjZvfjCUjnzKnsIHQ82firX/eExryQ4kBJS
         mfZu1OpF5bcF0eW2ZUdtwWag6Cin63LwNr/2EQ2iaADZrKO7NIeHwjRfFPIwoRLpL4HZ
         NUu2KJq5HLpZOS1M4xo/Yk0aQOztgs3E/0nQrTEX+uxYOEqw7DrHodaAi3Jwrp/Yu+Q5
         gQ2g==
X-Gm-Message-State: APuU4Z8pqGblkC9XWs6h2RuFoGLN/2/vCHQ48NpRMJrJdDTsMPXFthyv
	c6v6MUy733zWPZzZMWyfZb6Cc3zvXU3THDRGsx2MGlMtcc3jdWpbXwsg
X-Gm-Gg: AZFdTZebe2V4FHQZPLDIUBAcaPZm6VHtIX/iBRT+C3A2AK3JLuSjQ9lt9xehxNEqV/H
	ro9FuBPgwBom3myhUAYD6/CeL3m27T/Yi/HW5Kc4Cm2N6CsjBl8kWWG+Mv3A4rl2oscr7GIyJGZ
	nMgDQpCKIuJdzx103qaDLPXW8SV+Uq0PEEtzLuMiTlkghUxVdtKHpzqutdQLr/rHtrbXRYj0O5N
	UXoqsxuHrjuHigLh28kTwo35hbbau4xxwitrjpewnVlB8a8Sc0yue0qOKcbK9bM7dVT9+7wkU2n
	S+PKqM8pDU7TR2SZTpGm6454/0nEQh+4vePzwSsrxwx+jDhwg/0NMPlRVxlUtjFtleggkcYlu/V
	elt6yfyD1W7qdkmEE7YdON55UrKwREmzzR8OoZsd33n8w5GS+SwDSNnfUrjiy2FVbFImlyJbuZz
	V99x36hRWvrpUi/Xuk5rkPHbXbhUJ31baBJHm3kIqaWGX6Yl1oliMnxeKEDFYCY2rO4IjrkJ3OI
	FOyJia+M4leh6YDK1CN7+yT25xcgnkBnW8UXDKJMd4Syf6uyDeuKRAWGykPNA39yBB5tat3qTFH
	XhfBcMdqKamVPE48LiYa6JLJ/dy24l5coM/pJgYuQMCwzJlxXiy0BST+bkdUNHD1SMWPE5Ic2cT
	w9JF4WgllrB6icRx5
X-Received: by 2002:a17:90a:e184:b0:3b5:6bbc:43c3 with SMTP id 98e67ed59e1d1-3b56bbc4859mr6922254a91.45.1796061823287;
        Mon, 30 Nov 2026 10:03:43 -0800 (PST)
Received: from eric-hp (36-225-94-109.dynamic-ip.hinet.net. [36.225.94.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b48b41928esm44564233a91.9.2026.11.30.10.03.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:03:42 -0800 (PST)
Date: Tue, 1 Dec 2026 02:03:37 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: sched-ext@lists.linux.dev, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, chengyang.chou@mediatek.com
Subject: Re: [PATCH sched_ext/for-7.5] sched_ext/idle: Skip nodes without CPUs
Message-ID: <67o3wvfeifbbsftumw3dgbkxxd4r373isa4uvowkwa7rntle3e@yg7mpqq77fjk>
References: <20261129163536.15478-1-yphbchou0911@gmail.com>
 <e89bc79ed200cc40699ad62bb3d762b7@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <e89bc79ed200cc40699ad62bb3d762b7@kernel.org>

Hi Tejun,

On Sun, Nov 29, 2026 at 06:59:50AM -1000, Tejun Heo wrote:
> Hello, Cheng-Yang.
> 
> On Mon, Nov 30, 2026 at 12:35:20AM +0800, Cheng-Yang Chou wrote:
> > On a Raspberry Pi 5, the firmware adds numa=fake=8. That gives eight
> > online nodes, but cpu_to_node() puts every CPU in node 0, so a search
> > that leaves node 0 visits seven nodes that can't have an idle CPU.
> 
> AFAICS, with numa=fake, cpu_to_node() puts every CPU on node 0 but
> numa_add_cpu() also sets the CPU in cpumask_of_node() of every emulated
> node, so all eight nodes claim the same CPUs and have N_CPU set. No real
> topology looks like that and it doesn't make sense for a testing feature
> to break that. That looks like a bug in the NUMA emulation to me.

Thanks for the explanation.

> 
> rpi5 seems to be the only real user of fake NUMA. How about fixing the
> NUMA emulation and then switching sched_ext to walk node_states[N_CPU]
> instead of N_ONLINE?
> 

Make sense, will do. Start looking at the NUMA code now :)

-- 
Thanks,
Cheng-Yang
