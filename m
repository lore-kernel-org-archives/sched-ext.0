Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873881;
	b=1c9R3SLG0HDRisvVslD8J1dcRbLgiLQY62E/qSSCY/EmUQUrLFrN7owsr9Hn5g43UCXp
	 pdLHZn/GJpj3rGrWp4dfA6gY5VZ8I3FtVtZE1bwH62lZCavNNEQRaS1He9NueDZcsNVBY
	 dbbdi8pHZJVL3KrpZA7UWE+wSFRKdXYBgMUy3sbI+SQOj+FV1sruh4/aTSD8RFjyYQ23Z
	 MsQcii6KcXETmuL02fEABZXjLklGk1Yc0fbp78yL5oDihkqIKkEf3GXbpdnTNu9QPMucG
	 X8n2fPltvnJLElFdIC+5DK1quM6W64GHjP1lEyWuYF7QPQJV97sr4BO5mw1e+og7p8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873881;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/ysAt+XAr3uu/vSKEzioDD7uCzVtwfuZzTsWuoQ34Gs=;
	b=RFmK7A+42zFl0xpo9DRpYIDxJFOSS7e6i2xyF83iM3WSadRf408J2VGtSGABqTNNtZfX
	 SeR7oD/Os/OnWU7Ym89mFQndEjPiXL0bo/ykfzNId6lvMVZ8DD4F6X/EsrFRwA/e5P5Fu
	 oIAjml4QWHNePriUwUZQwr1hemGuMiBT70bdKc+PanKWhZ8rxHvGBt67TzsrsWccVus5A
	 DBUgfV7XLqMxH6enh3Cf0PeKxSSWVoJo12J1abQRHRXmb/NT6mvA1vh3fkxVlewWdPEs9
	 Kqa3oe9+TUWPgOsJFS6sKb2DUg/tZTDCyqZfvfRZpxGNqXD8ArKYBml/mVdhJDUH6yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=syGlEqDB;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF4B606A31D
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 03:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=syGlEqDB
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Y2sL09v669PidI1uxgoWinHl7AZcB8uvDzC/+RGx4lo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796873878; v=1; x=1797478678;
 b=syGlEqDBdM7j6sKw/48gL1Vt4VwLP89CW9zNGYOpiFFMLjoGxQAAX4za2pbodr5wu/1bTjrP
 6+nT2VehYsLVXjrQRAUTwk03k2dcx8BePMtoihA4eng4W6fWimyVRQKRTV5z8KzyHwIqBVbJZec
 UiCH8gtuB9LtuuBGkmC40r74=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d7afabcae18f6bce;
	Thu, 10 Dec 2026 03:37:57 +0000
X-Mizu-Trace-ID: d7afabcae18f6bce
X-Migadu-Flow: FLOW_OUT
Message-ID: <5380d2d3-c428-44b7-be70-520b72199553@linux.dev>
Date: Wed, 9 Dec 2026 19:37:52 -0800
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
Subject: Re: [PATCH bpf-next v2 2/3] sched_ext: Use GCC's __arena keyword for
 the BPF arena
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Quentin Monnet <qmo@kernel.org>,
 Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
 Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>,
 sched-ext@lists.linux.dev, "Jose E . Marchesi" <jose.marchesi@oracle.com>,
 David Faust <david.faust@oracle.com>
References: <20261209222629.36046-1-vineet.gupta@linux.dev>
 <20261209222629.36046-3-vineet.gupta@linux.dev>
 <DNGPIED00U1D.RS3R2EGEE4H5@gmail.com>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <DNGPIED00U1D.RS3R2EGEE4H5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 6:45 PM, Alexei Starovoitov wrote:
> On Wed, Dec 09, 2026 at 02:26 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>> -#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && !defined(BPF_ARENA_FORCE_ASM)
>> +#if defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)
> This will conflict with sched_ext/for-7.5.
> Tejun changed the same line in commit 0a5e9cf2525f
> ("sched_ext: Sync common and compat headers from the scx repo").
>
> Can gcc compile sched-ext?
> Is it a prep patch?

This series is not fixing sched-ext : that is its own set of GCC and 
verifier changes including the same header which exists there too.
So I guess we can drop sched-ext change here and it will be synced back 
up when GCC chnages start landing the sched-ext repo?

Making sched-ext work is a whole different set of can of worms: several 
GCC generic passes hit. I have it mostly working and loading but needs 
to be productized obviously - the main prereq arena stuff is still 
trickling in as you might have seen.

Thx,
-Vineet


