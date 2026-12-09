Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831237;
	b=Xbpx8U63CzfMZETkxhZxn/NNBmnisuNHiALDpyokP2fi0Kjdt+wqiXnJu9rgZK5TH2yy
	 0gUrJjyrKMBtKgivuaRTCSpJXR7jSz4+50ScPRsgWcOrtkaKkVduViBxVR0AJTgKQfXtx
	 GUreRil6bWYulcKM1ATbeRf57p/Nvy/v4yDhzelhAJLXe3xkrKC0itWJlSZ57CN7GiMt8
	 pHUIJk68/F+5I6iPhjPbKWbAHRzzIubAhJfa3/e0j0HhJDY/t5uoZyyxzzAz9bhHilWEO
	 NqedBSEw6MlzhJWRaLw3pJWd0/0TeY4DGMpM5J73EGKApHK6sqF7WN0Ncvk7dJLssZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831237;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6/QxFYLOs+z00nmx617I4UCv+OK09LikaTOJV08Ra7E=;
	b=K+9weDq3+XMfgiQ/KMQvdlJJPQ09lgloy1qvEuHKokFFXayNfxyh2YBl7ksyL2YMldaJ
	 Ve2qnwLaoroc1kA+pOp9w+KTaMHpxKqOLZ2Lr1efgZdM+hZH5jtSERoYSfgHmBTwlRWU/
	 /5VHDHVSoW/i1Sx2HONiB4tHKkaggobF74zvkxX3n+PM16ThBbjSQrgn5McaoiQ3BilYb
	 sM4MM0vBW8eDU0wqZG61m2toy1ZZuKZ404sAjMe6uxiOa9Wiw7Z+E2czD9fevrDBhpl8i
	 TOJM1LRrmRC+A4h8i7bF9+xk2E0ns3oYoH17d+FENC4EfEzkpTlxVY5hE10at/V9QVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b="o/4Stj6t";
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFBA606A32F
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 15:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFBA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=o/4Stj6t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=6/QxFYLOs+z00nmx617I4UCv+OK09LikaTOJV08Ra7E=; t=1796831237; x=2112191237; 
	b=o/4Stj6tBNJ26l9UdPzmcSDX2oaSxrQL0JzMSHP4BMk4YbofA22VbyGMG22t9HTpeUxeDUqzbzf
	I8y7fV5Cpcau8hVfW0V/A9o9/cXtg8vf8C8Y+QV9wQY5Ri5G2B/KBRD8507Xuz/9nKzUbWAPc/fFm
	7ZxPl3oD5OudlgNydoSxSJc7TdI+UwnZ3hTx6FVr5ly/KyJ9n5n2e2x0XkGQeD8twRbSVEQxiIN8V
	WsIvF62fXy6d9/GsrH6gWpfMVrHYjIbRCvFV9HMwa1fRbxC1smlZ9Xj+YfNaBcy5aglQThXJrcAQ/
	GSopg32lGH3eVoAWfSTxMJqZKKirSNnYec/g==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJsv-00000003zT9-3vHJ;
	Wed, 09 Dec 2026 16:47:14 +0100
Message-ID: <7af32b65-7acf-4cfc-96ef-a4c84df29681@igalia.com>
Date: Thu, 10 Dec 2026 00:47:10 +0900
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
Subject: Re: [PATCH v3 5/6] selftests/sched_ext: Test p->scx.bpf_priv across
 class changes
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-6-changwoo@igalia.com>
 <bf90ea5e40dde3f000ac399b0959d228@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <bf90ea5e40dde3f000ac399b0959d228@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 9:57 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Sun, Dec 06, 2026 at 02:37:27PM +0900, Changwoo Min wrote:
>> +/* Whether @p is the test task or its child */
>> +static bool is_target(struct task_struct *p)
>> +{
>> +	return p->tgid == target_tgid || p->real_parent->tgid == target_tgid;
>> +}
> 
> This matches every child of the runner and ops.exit_task() runs for all
> tasks, so the test fails if the runner has another child alive:
> 
>    $ sh -c 'sleep 30 & exec ./runner -t task_bpf_priv'
>    ERR: task_bpf_priv.c:141
>    Expected skel->bss->nr_exit == 2 (3 == 2)
>    not ok 1 task_bpf_priv #

Fixed in v4. The test records the tgid of the child the test task forks
from ops.enable() and matches only that, without reading
p->real_parent, which may also be freed by the time ops.exit_task()
runs. Your command passes now.

Thanks,
Changwoo
