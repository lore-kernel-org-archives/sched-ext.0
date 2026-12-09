Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831171;
	b=mLjGQbFfgY4p4VG7Ks3APD3MPbm/8JLXk1zdWW8Uj9EVOXWpgYihQOJjvCtHNrWMQDgw
	 iD6WWQsxQjQqCDLouRqhkF2feHjiq2bpt6sSEsCl9zpAEmHrfDJiDHlzgPDreiFM6G7ft
	 6HpOSwYWgMr4QSQw5tVUmD8AHnzLf6gaXcnZshd67djlCUduLSbd9ajDxMNsvhXgJi4Tm
	 IkPjZlgE4v5sJNAZDcVH0VHIx9d82C0VCw/reghbn2t/X9MEJIsGaN6xl91yMW65QGfrV
	 kfonuURl3JtF69d5dFD6aOEenwJr5pqtrDeocObbVCwxReBEdtebjY/czWgfdqkWU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831171;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vZoWAY3QOzZTbiwOByhG5MYkeK8AJGIfDfRxiMxHbBI=;
	b=YPsb5dDV0pbYCRofRp+Ga+GVn4/LzxAs7tRcOePwfKJsdMR+gZUAvgM5VPL1WPpB5/Y7
	 IbinzbFFbMuy1LTpKnzzV7AKjUDsZZy2oA/R0ySf/02kOEEfETJjllNQFZxLP2mVG+8jf
	 jprlVtI/i6y3iS2vzvPnZq2SJ33Gk/NoFTkjDixEx+ICS1bdsE5LdBVIJRIYbVkVp+cVn
	 Bkg8yyhvZsNY9zSHuTwXB1pysOchwoAoMtq2dQfsP3vXtCnKunM21hZypg/bOgtytdpO8
	 GFK83pPB+PuctPKtXOHbrQQlzEXBvzhLHWB487A6qAUh8+Fw0IujgjcwTwMZsCp5rIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=buSCFJmb;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D5C606A335
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 15:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D5C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=buSCFJmb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=vZoWAY3QOzZTbiwOByhG5MYkeK8AJGIfDfRxiMxHbBI=; t=1796831170; x=2112191170; 
	b=buSCFJmbK3SwLCurhJWPU8aysrlh9xZ5/UAgwdRMIjzJBdZe/i5rHY73aCuuhD7yI76e1kAEZ62
	+7KAasYoTST6dnePaNksBRi1PImGU+w6DsHltD9EcwphwQPScP+PKTEWQJuTd7pHGy7o1dp3wzC1O
	+YQq5P/oZdKlVwh/31T7Le/vowwaMxZOr/6x3sgftE6+yDsYcCycm35rh4TMQkQs64ohJq+3TcQzT
	84xpwRcouQba8cAp1mxIqVPhN8l9Y69ZDMCmXEhZIGYktsC6La2EZCpSa++qfRrefXr4IRxOiD/tk
	JjQB9lM8eme/TQl2nl0uvZjInVDjW2P1dxzA==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJrr-00000003zQx-0z86;
	Wed, 09 Dec 2026 16:46:07 +0100
Message-ID: <2135ad0b-959d-487f-a72f-0abcd29cab75@igalia.com>
Date: Thu, 10 Dec 2026 00:46:02 +0900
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
Subject: Re: [PATCH v3 1/6] sched_ext: Add scx_bpf_sched_id() and
 scx_task_sched_id()
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-2-changwoo@igalia.com>
 <84775a9809aa951d7a3f17063b3695a2@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <84775a9809aa951d7a3f17063b3695a2@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Tejun,

On 12/8/26 9:57 AM, Tejun Heo wrote:
> Does this need to test the task state? AFAICS, with sub-scheds,
> p->scx.sched is already NULL whenever @p is not on a scheduler. The
> exception is a task punted by scx_fail_parent(), but both the sub-sched and
> its parent are going away at that point and it doesn't matter what gets
> reported for it. Reading the state and the pointer separately is also what
> opens up the races that sashiko pointed out.
> 
> How about maintaining p->scx.sched regardless of CONFIG_EXT_SUB_SCHED so
> that this can always be a single load of p->scx.sched? Then, the
> scx_set_task_state() change wouldn't be necessary either.

Done in v4. p->scx.sched is now maintained in every configuration (it
was under CONFIG_CGROUPS), and scx_task_sched_id() is a single load of
it under RCU. The state test and the scx_set_task_state() change are
gone.

Thanks,
Changwoo
