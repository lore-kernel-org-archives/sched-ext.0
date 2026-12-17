Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532764;
	b=X3Xubjc2DVs8gZpF6nMqalbRK3bnTPiIjNJf/xNjqfcsI9v1N5mJhSDIQutAcmjQ94Qi
	 j1HHYaiwRvnXoOOTj75WkVUPkDjqAKlQ8aHN3Ary6x6qvTc5sR422sJ2kfk6C3NoLOi8E
	 Y6DLMbDH/k7vU4ypt/pove3IW3PEPixuc8PaJm7HKUWd39bn5hhdGGon8mt7vMk0Mo5wG
	 0rQi6entJ0VOsHkUNyPXanPG7Wqhceg3H9PT1mJNnxnNatp4dK4PbBMb99soCTnECUlHb
	 sOB7cJK45738kBHJIAQqa0pxy0qrHdnNvRoY5ZuMawYaYOuSW1KzldsCC9QwzbIJI1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532764;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HxMUEhOR9xG9TAOkMkus9OZQWbRUmmFhONPLUgY4hhY=;
	b=HY26NLSmAY2+3mvf9jCWb+UYG+AnVSOr2cN274weWnez/SMJtIfnQH47k6zCI6YMuUN9
	 cdXssVgjwtsqBgZ+9xD1CdeRIXo+w61z6WuwRCipYqTUiD8zsslnJPulriNtDbI4d4gB7
	 qqoxScgQmkOyayIVo5BTgvQgVROJ+1rZYWvHwj+PwgGB7beFruQV5quV0xRgwqSne5y5J
	 0h2w1PkjI1amXEsKy6gYq8WmUgFNbkuk1iLt61BVvylvjU815X/dAOcDorCO6njxAdcg7
	 CLkzR/0tpTzUGQJfXkYYE7wLEuS/3DDFi63goEDFiUjzu8cdN0I67DsYnVLKLTkGmpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpWmVffA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A876606A31D;
	Thu, 17 Dec 2026 18:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpWmVffA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353BE1F000DA;
	Thu, 17 Dec 2026 18:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532764;
	bh=HxMUEhOR9xG9TAOkMkus9OZQWbRUmmFhONPLUgY4hhY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NpWmVffAa40rZHoHHaEPNjBu+s7N/zTvjD/3kum8Kin02JwQ5dGesP3tke396TR6R
	 qJY/q/bp1+wSZM1L8KkqeE19i4RBHiSnl9T/zJcGDv3zZ0HvS8iWtNi+DJ2FsU/s6Z
	 N3OM52YCyDbY032T7dh9qob+2TaWjqp/8g2AwVp33lWxeD87jZDH7ZOxisIEvP0r7S
	 q9nYPadwr4/X/adGANV/JVzQunm/ngN2F63uKbNTpI62gdGN5rLkgDnuafR13ycrB/
	 3Qih9wVJZ7afzTcqgFoHP+pNYt/eU5hiSWDXRzOL7ynlNLOOYhth0nthMKwbIc9rbM
	 D5DLKluKvHc1w==
Date: Thu, 17 Dec 2026 08:39:23 -1000
Message-ID: <e2288de7736dc8742884a3074175087f@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>, Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Alan Maguire <alan.maguire@oracle.com>, Emil Tsalapatis <emil@etsalapatis.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev
Subject: Re: [PATCH bpf-next v4 2/6] sched_ext: Prefer ___v2 kfunc names in compat.bpf.h
In-Reply-To: <CAEf4Bzbe=y4Xow6z7ZwA5FOiBr2Le1q8fYgQCuD+wfbiOkUUUA@mail.gmail.com>
References: <20261210203257.11814-1-ihor.solodrai@linux.dev> <20261210203257.11814-3-ihor.solodrai@linux.dev> <CAEf4Bzbe=y4Xow6z7ZwA5FOiBr2Le1q8fYgQCuD+wfbiOkUUUA@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 02:46:16PM -0800, Andrii Nakryiko wrote:
> Tejun, are you ok with these changes (and them going through bpf-next)? ack?

Yes, please route it through bpf-next.

Acked-by: Tejun Heo <tj@kernel.org>

Thanks.

--
tejun
