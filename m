Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831191;
	b=w5WIDe2UtgG7+ir9gO4L9iitZZpjLD6G50jfDhzq7iwVBl8z2bD1ONvAKZHsPa73A1OO
	 94vZttsqy/sM+YaGS1Di6ZiB9B3+J5weX0UtjOlSlLnDEbYnop5ZgUi8ncTRXJEaCNh3m
	 aARLdROUw8uuTybkF1VqViq0s77LsJue8UPEOCifYceh8LwmoSTzNdFYYs0ZifdulUtJI
	 Iy3dbmxTVV+08FYCVAj2fS8wuuf8CKqhFyb3ou3KU9FIboEueRhWj3IJ/sY+vHHjxzfZz
	 ASq7X8WdfW0srz5/KeLZB4eDfP4oHcvwRXvA5/hFGwYJBCaU75KGoLQbAQtx/A5589g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831191;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DIzgPVVkAGkxAjaLqpSd3ull/gcDiRH263nIm+6SsBE=;
	b=rm8mKdwhyW9YLacCPqJbywX0B95WGi5f+RZZk2kGLRnCmUEAjZ4jHAwYR4GBEPDvgXKx
	 SnB6RjBIvCYEk9lNw+8LhpAJ5JXTUofiDNWuslVVzxJABLIXVAt7lpsgzFJjBurGgNBB3
	 1cGAHTOhXw/2owouA1VXZd1C0fFX3ocEH03NL3WUYSIfyVzZXue77wxoQ+Iif3Q4YwIHl
	 RDC+MBbBm7RRAMCPGP6bgra79jgDoYqSsttbgHnNYHZOn4LMLwoA6a01zXzZGX68JZY4Y
	 ZVM0C6eEjER1r/DQMLgk0PUoChbVYUw0vdpjKj+DUjEEioeFdWwoFTfQ/tz9ex/hdZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ai6Er8t4;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D036606A32D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 15:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D036606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ai6Er8t4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=DIzgPVVkAGkxAjaLqpSd3ull/gcDiRH263nIm+6SsBE=; t=1796831191; x=2112191191; 
	b=ai6Er8t4wcMUXnbCdVto/0QcRVB0ThBhTStgLXJF9Kw4URDhJmR36LnsSACV/w10HapGwx1NFhS
	pnaFXm0EMeFE8HMfg4AqXa/760Wb8XRRfGCTgJrKAMwVQzGTPbtR9AT8EIwE0tGkdVAosdetK/CCr
	PNs3OSBTcKXmuJi5uErpE1PYWOf5pru03zbISb2NqR+o1tkJejOez5WeBXLT7hEu19rDoTc/S+F2A
	NAPBvlxpIDRjsCP8A5GVbWIfIK3rxA0eHmaVOq+EZ+yHB/AhIcn3jOgMXL46o/+paL2mzHq50GrZE
	OtrEkWoZTFBPP9BnZlGh7awI42pxyQLMwGWQ==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJsB-00000003zRQ-2uET;
	Wed, 09 Dec 2026 16:46:28 +0100
Message-ID: <b44512c7-4122-4781-bcb5-230f3b6295d0@igalia.com>
Date: Thu, 10 Dec 2026 00:46:22 +0900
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
Subject: Re: [PATCH v3 3/6] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-4-changwoo@igalia.com>
 <71f9b91812cf1ad0ac1aa4068e921c48@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <71f9b91812cf1ad0ac1aa4068e921c48@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 9:59 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Sun, Dec 06, 2026 at 02:37:25PM +0900, Changwoo Min wrote:
>> +BTF_ID_FLAGS(func, scx_bpf_task_set_priv, KF_IMPLICIT_ARGS | KF_RCU)
> 
> One more thing. As sashiko pointed out, can you also add this to
> scx_kfunc_ids_no_sub_caps?
Done in v4.

Thanks,
Changwoo
