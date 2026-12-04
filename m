Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351787;
	b=NyQ/a4mpehZs+cPeKGhtvXjHQYGYDxj6jJBhR5p0QNHZAci+A4P7Mhf0XDtSDWXTjv60
	 hJrDv89GXaAITis/uD4g7b0iqWQHmdFFb7QYpAQ7CJ8BGHoubkznlpocGQEy96Vs/TTnL
	 t66sWa7gucW298JZ0VbaLBUS8nrbCvjXjsg3b97t/3UOyeclT03IxjcMno25gpH1sPLlr
	 m5C3ihQM+a52a7TjUyQ+TUQBY6GeeCET9se70H+fz2YgdosDiMKEg1U6h3clFVYypFcE5
	 AXLYQCMTMIT8KSOqzP7+m2mjBIWKmU87j8rMgCYqvyOl2HeAkBruG3BhFXPZqKpQXmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=40JfYI7oj1oLsucgHB39Hz+sAbvqg2qF93AJdgMcmoI=;
	b=fQWyIs4+1ycyc2CJIdePD8N4c67/ito6f9Hn6SLjdtVcYdLLTUhX77mTKBGn/EnxBvQf
	 okrZOoYI2GgsB+3t0KUgv0nk/gZJs3zc93P3y+BbENBLN2UNzlbjluNNIHdbNKG+j4gIv
	 0PF7he1q4fUeTygQs1FtKlW2prpwKocWmWXtlD01v33geGyd1LeR/ngwv8fu4EjgKUfZp
	 f/BO/5jCqEf7+gqxExcYCAzIcIY34jGWBVW9D/ynbDrNxnTImDujE2aUidrNJEQXZYF0I
	 aJr3uFCbiqsTWMhhdsOuWNoGr2MH7Hw6MlNPgX6yl2fpt+wKsyvE/BBPn9CQf3dgEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/1RrNCJ";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7DE606A322
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 02:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/1RrNCJ
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so330254a91.1
        for <sched-ext@lists.linux.dev>; Thu, 03 Dec 2026 18:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351786; x=1796956586; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=40JfYI7oj1oLsucgHB39Hz+sAbvqg2qF93AJdgMcmoI=;
        b=k/1RrNCJI6rzOcPnXUcF6DhbtF65s3sc5ykzqz3rEEO6W7kZzhRhC4UxjGek3qkRxc
         KzM0NcDYlOiJWAVx83u76YPVEJzT0bSwBoS2D+iUf1wLRtNYPTfFe/n1j1OQnopoLEpQ
         vgIcymVUBAbMJEstrMJpMxAqkhHUfHB1tpnrnONQdXaAHf8WLqGvBstkbS5V/T5E4hgn
         x75LMoZ31Q135ZyYhkni3fmtw+kkNFvc6eXcrqnvZiu96Dj1oROPxDYS8w+jhFi7n/TN
         0y5RmygUOqq1cwI+eX9s/WN7zs65YLO4gYB0cRSn4eVjsdE06jmLZjOTJfRynSaEjrrt
         pUzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351786; x=1796956586;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=40JfYI7oj1oLsucgHB39Hz+sAbvqg2qF93AJdgMcmoI=;
        b=X5n4ZQHu2aTegf9KkoC+WvxaAZAgV2MepPq1Tqj5MXSS/dxi6B8ZMWsgC7j7nqPweY
         x+gt4FuUSD7tphzHOldFnWr+nLcBNkXQCExyKMK4APh+wP05T4l0c53eP+jR52ROiTRH
         NF8DmnHN39H5Xp6s/pIOGgwbUx6oSZU7KvnbiXYYQPfFyjfrAepQl5IwY31YlNTl4f6l
         BUjQyVqFmIqPjXqZgkWIwT+P/IaAo+Tt2S1WsutfWCn7CuP+/Dxpyeelv01X//Lijpfk
         4Z98zPu70r0HfbSNpDl5hX1/DtxPXpINrZH69c2r3cWDaQsdBnBqIP6yG61BU0tn6q2j
         Uy3g==
X-Forwarded-Encrypted: i=1; AL+hErFXQpH0THIfx0HzUBhHgVjk/nnMHKqJ4twMKEINS4NnCW46jkS6Woj5fk8yWI6mhFK1U7mMl1hJtkk=@lists.linux.dev
X-Gm-Message-State: APuU4Z9TKj4Yza47jPwb1qT//TTqE/02z3HDcdLNAfmawPxp/ffgwpkf
	QMHDTVuh0vVLQCTHvAyTPxY3UAzyff8qAGAc4HRYAD4pZ1JPBUrut2XQ
X-Gm-Gg: AZFdTZcNJaAdXU/37KgsfnjedB471Affg8KJfq5SjMqZ5L5E1LvqktcWmkp8BCTDKyC
	7mlYN4T2SJwb12sSb5rGwdZYNT30+J+ixPyfgYFBIp/E141PTe5Dnb2idTI9ZQ9oC4xkMHLj76p
	U9T1+fhndPqiap+6ngHhqNhK6qp1MlrJyoBZ0yWTGTRLDZm4bKTSR1YnK7+NrCZAGow8NxbRlsq
	oI6dnz3Zfc5Oj9/ztFSpA0+rHjAOeuIvP1slYP/zvnHD7P2vWLXsyWbrSuXWQ4VKoQX+JjG91NA
	zlT3r7sNnrZCyEdCrai0s8+BhNc9Vum0W8kJfssrMWWCG+SySZakv6haTrE9sgxmtJ2iIkr6zup
	ylYcAZdUZ1eleN5WNk0yJd0nEcsyuiuGViPPNKF/9Wqp2y8sAWGGMjUrAXMsBuFVe/zZ5yf24BS
	iIcIy+KEQBgAbDNuwDdc1H+WAcOYRR8L+v4hbGrIrhLL1XGU8IboGX3GWzBdGK8zs4Vxm27av/t
	nxfWcPdJjzWfsQ/vk4d+qkj4XZ5FF2VDYq2T9rkSIZ4crUlOZewr3ZCnZvX8PPDI0/f/U+fywd5
	0M4StgBsdgj9aIZ/Wbk6BZLF0MO/JxruEJKGvp8/nmfv2+3luHOVki6WcO4PUxIIJWSkBBl8UHT
	ig775Kubm4cHvSBALc3xS33xE6zTT6k0STl6pSnjGYCcMi2/18E32uAA=
X-Received: by 2002:a17:90b:3c84:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b5e06c42f9mr415060a91.67.1796351786496;
        Thu, 03 Dec 2026 18:36:26 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm1367425a91.14.2026.12.03.18.36.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:36:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 02:36:25 +0000
Message-Id: <DNBLK9RDUGDB.9IRD3EGPT1GZ@gmail.com>
Cc: <akpm@linux-foundation.org>, <peterz@infradead.org>, <mingo@redhat.com>,
 <kees@kernel.org>, <tj@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <yonghong.song@linux.dev>, <martin.lau@linux.dev>,
 <song@kernel.org>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <sched-ext@lists.linux.dev>
Subject: Re: [PATCH 0/3] fork, exit: fix BPF use-after-frees on task
 pointers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261203200612.26376-1-mason@kernel.org>
References: <20261203200612.26376-1-mason@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 12:06 PM Chris Mason <mason@kernel.org> wrote:
> These are AI generated fixes for a few ways that BPF programs can follow
> task_struct pointers into freed memory.

The bugs look real. fork and exit are the right place to fix them imo.
The verifier can't tell a released task from a live one.

BUT the title is misleading.
The kernel has the same bug without bpf. fill_stats_for_pid() holds
a reference on tsk and nothing else. Then bacct_add_tsk() reads
tsk->group_leader->start_time.

> Patch 2 makes a released thread hold a reference on its group leader,
> which I don't love.  If there are better ideas, I'm happy to get
> the bots cranking on them.

I don't see a different option.

Oleg,
pls review.

Christian,
if it looks good to folks, could you take patches 1-2 via your tree?
I'll take patch 3.
