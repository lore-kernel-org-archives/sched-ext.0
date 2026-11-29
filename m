Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954881;
	b=vv82Vn177xkItPTY3AT1VREiXCnxzoxzsvE6gP0CBT7CIhBarb6jPMkFMcUV98S5rCwa
	 xqmdIY1WynsYfTgvhzs8fSlyzCaTs9M9eSDouXrYzx1Qz+mqBwhHdKFX9o93VNMyNuq6a
	 /9k4TIbdUzeJdQthLbdUBAuH9LBYWHaRRCZZezPSZr8zDXmsKaqzKh7SqwvRXhSxMBulN
	 Y8auVUXBP2yBQi9LagGmdZPB4tmsF8reCxeR/8M4K6352kOVtgpu10G5hz7IYCIi9nLzb
	 WsrGMMFxOeaAJKyzHHecKlf/TyFg9bCeM36C+nsLfvKalSuTt8cP8pC76OVSdOmZHhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954881;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=APuAf5dYIwHhU+nLTO34g78pSxygP+k8FPwJxlQJ1gs=;
	b=UqzKYHcMtoxnYYpi2beSzuT8iQ/Iq31b4tjuCb73XMhw0BpQVp40sLsD+6Yf9lhG8GIV
	 QKbOsFJ1GnnjEiyLYaYvvrnO98VnEIFBRVffyC3l7UjHaUHHPihdWNR/gI25T5I0W6gAm
	 uzRR97t0UHacyQTvvWTh1CBPw0uqR10RRam4EtaTeKmrNYZgtOYUhr916+lqlrPWMrS9p
	 k+jVtJwaSDA7+G+ow5MmfQy622DQqPy3E6PFa+gbyzLR7F3QC159ke0vNpTzPDY+SwUNT
	 8UL93P/Yy2Gq+y2NWj8YRz2hd04YSzB2SbmTfojxHGE5rqewui6/Xv+aYfRA+++S1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VbCwDrV8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F6C606A31C;
	Sun, 29 Nov 2026 12:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VbCwDrV8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47DB91F000C1;
	Sun, 29 Nov 2026 12:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1795954880;
	bh=APuAf5dYIwHhU+nLTO34g78pSxygP+k8FPwJxlQJ1gs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VbCwDrV8xnu3fNw2Z1ClDJWQ78Cc3MTTkPoeUNF5sHq+kHupUYA5aZvw7wI8KeMa+
	 KARq60xv5SyDVmsgKo0jZlQItPDDDw8H9rtOkSYbLsTB3oRYH/98VpD0IuQKXWCW71
	 EqhxjaArb7lm/BtGf9poKqoqWwXoTsJx1gQCcPyo=
Date: Sun, 29 Nov 2026 13:21:16 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: stable@vger.kernel.org, Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, Sasha Levin <sashal@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	fangqiurong <fangqiurong@kylinos.cn>,
	Rahad Bhuiya <rahadbhuiya2021@gmail.com>, sched-ext@lists.linux.dev
Subject: Re: [PATCH 7.1.y 0/8] sched_ext: Backport dispatch and task-state
 fixes
Message-ID: <2026112913-sizzling-predict-0c02@gregkh>
References: <20261128102535.655465-1-arighi@nvidia.com>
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
In-Reply-To: <20261128102535.655465-1-arighi@nvidia.com>

On Sat, Nov 28, 2026 at 11:23:43AM +0100, Andrea Righi wrote:
> Backport sched_ext ops.dequeue() and stale task state fixes.

7.1 has been end-of-life since September 2, 2026.  There's nothing we
can do here with these, why did you backport them at all?  Why are you
still using this obsolete and insecure kernel tree?

confused,

greg k-h
