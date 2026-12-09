Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835216;
	b=uiywGokDteB6nRsMHEG6mt4y52+oWWb/NN4gYgu+ViU3BM5ykPxEKUlvJyMpmotpQQZI
	 bgxJ/Fi0e6o9Bc21wmStg26byS6KJYhKjHeUfRkh6TA7Qmz+zWXFZH5ewrlpjOLvkABZe
	 FNaQAB9WNfuEoD+7v2CikWhCVY0a4NzCnl5ompQVJycCyGxFgPkSlsKvDN0lsGw8mPiKz
	 9qF7Gsg96AB4aiEDEpO+lz3kGXGNQbo6qV6rG5Z0HMSjrVf6w2qO1BN95yEk/fFn5eShs
	 zHo27Bb99tK7GDnBcJvrRA3xzbNIrtKhGovHbK788a4tvjNrWNDknZDZ4a+zco0nkvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=U962Cyt7jkC7JCdXCFCaMLmPTsuaJQXqVr68vm4aiMc=;
	b=GPNzZaasjcTxZtIav3C6abInJ+Us478kLMzih28M/nLIG8szENpxwETaKebKN0Z5xGW4
	 MOokdYU5V5DLUWuLDA+vrD7ladrqHuAex7XmTsdtez6dwDbL8S60sQzwgWEn1/qBbM7XP
	 Wvjllow24CY/Y1oG2DFkX8J93SzVA3Q1lHAims+DMqkLzmS7yxmy257hWhZ6H1YuBUnjS
	 kOg2xd6wGhdrAGAXIxPC3jDiO128yJXWZ8ddNqdVwidAFsDUk744GG8GeFO3GRiuRhtcO
	 ILrQBg5y7ML8rR/zVcgHimZ+EgRXnXWsZ2sph5T5ZChLGQ+QwvycF9JBOjI9q0SaBKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yseqlg6W;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD241606A335
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 16:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD241606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yseqlg6W
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a3c08d6928so1613591c88.0
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 08:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835215; x=1797440015; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=U962Cyt7jkC7JCdXCFCaMLmPTsuaJQXqVr68vm4aiMc=;
        b=Yseqlg6WqjNOoOQVZV4L92NtuW1PPP6w8gMc39oiOJfyxFLdG7cNagf/rKbkkv5t3c
         KELh1W5/J8hPNg3WctmVDawwKHUbfwvI45ge3WTTaSr7wJkUDcb6MXAUDj2Y3A1qbgRf
         lXOBgxGsBPAxWe6Rjzfku+ivpI4ykIDz1b5JeBfQK4thUO8M5kBnkcyzGEHYjjWmnSBC
         62BbZb9xvim88BokmeJWDpQ0PlRxXo79PAt/HpbVt0aRCI330WacUKjCCvgGGyDkT1h1
         pJL1p3gH/mYR4bIXibRU8BxijAmCZysFhMg9X3HD4FHEeOxsL8N0FFTU2rXTLz0F2ViO
         o5mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835215; x=1797440015;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U962Cyt7jkC7JCdXCFCaMLmPTsuaJQXqVr68vm4aiMc=;
        b=qTL1iS0Y6kE+mJev7FQv0BYWGi1eAbkcAYlN8GG42VBtTp4GcT3p/hJ0H5bQo79/Pn
         0NsaAzd3aB3uoTncgtRp3AO3SG/MQM5c+rw0UxGRm2emddyHi6eUzXHgXyBnAAHM2TA8
         wk+PCphtoHUtwIO0DBUOi2lL3xoTSZIrlmOdpLdhU8WtdWFtUhmdZ5OAocOCKpoxoLWw
         P129Yx5aQjrHwMD/eVw9b4c7OQmZht3yLwTN7ImZpuAnQtiJbYgPLKFpRLUovAG9i9ot
         B4bOF9J59vcwhyfAFdcV2W5agAJnyFvybU+/eMH4vuZ+GQb5P7qA7ZdjqP47e7P5CVw2
         8y+Q==
X-Forwarded-Encrypted: i=1; AL+hErGHBKZKnEBo0utlM9wdra3LQXaG3MkFGGws4Cc5nNnafz0mrKEEieoUyRETG0EEsAtV8JFM9JVEwqQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z9ntlXwotVYCQ/UvvsT3jDuFFmEDJ4VIBdskmAEEXbQi5sZd4bw
	i7rzgUGQNwf0ceUBP9c14Itlhsb6JD3s1Vt5J6CWMoUHU14R3y8qmZBn
X-Gm-Gg: AZFdTZfgQM+xV+sYnp5b3dKmdhjYx8/F4n5Zkr6qtAkArFosAGO80qVlFCLEl2izQx+
	SsXxq53J9JE89x+vNWrIHiaogLo2NsAbWmblTTj9ENj/fpPkwDLcVUp5dqpTN2io7+ubRe5ewb7
	1NdXkmMOWOvYn/5fuBDkNyyaWqVfIFJWkZeHnduvwDkePfxiPNHjW7W/rRvNYKsJS421mbNo4VH
	gOwqY70PQC8urSvaizdESINPhIFcNUsdQJDyyAaYeirhq6WQC/YXDOtQs/Da9vb8e7f+22EHGzr
	Dfry1+2pB/ALiZfFCiyaQ1lrcYq4xiMROoez05dvJ1vIfs6l/J5EIm4AFSzAnMd7AlJmyxgG+qs
	0YvswDbGr5B/kpDY04PflUQeRcAzCz2li3eB1Y0W9wPFolBmg4UwEXQY8a9ZRtZ/Gq57LCyMb6X
	Xlfjy47Xcem9qjfRmFXHXoWvsT6FRSN8fr0VKVTtR/hRzyVFi2+5ucY9xPNy76rrDxmBAnv+0UM
	qaCshh+dXCjZJN8lj5xe3ZCwCWDuLS4Tcxfm3hvE0PeV+cNV8uUUsttjIG+50IRM9lmDB4EfhIq
	J7OLVRvzgKj0Bb/AMapXEaxUN4QVphtACcsHfF8BsGgVWsdaiftLu5pKmZPQLn3dHwT7NenLL6/
	4vgyxV4c5E8Nbl4dh4enQqxkc+X26KijV
X-Received: by 2002:a05:701a:8148:20b0:151:2e62:fe6d with SMTP id a92af1059eb24-1b5fe844150mr2441659c88.22.1796835214729;
        Wed, 09 Dec 2026 08:53:34 -0800 (PST)
Received: from ?IPv6:2a03:83e0:115c:1:1711:43ff:7032:1957? ([2620:10d:c090:500::4:f067])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm8871226c88.4.2026.12.09.08.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:53:34 -0800 (PST)
Message-ID: <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
Subject: Re: [PATCH bpf-next v3 3/6] libbpf: Resolve kfunc variants by
 prototype
From: Eduard Zingerman <eddyz87@gmail.com>
To: Ihor Solodrai <ihor.solodrai@linux.dev>, Alexei Starovoitov
 <ast@kernel.org>,  Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Kumar Kartikeya Dwivedi	 <memxor@gmail.com>
Cc: Alan Maguire <alan.maguire@oracle.com>, Emil Tsalapatis	
 <emil@etsalapatis.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu
 <song@kernel.org>,  Tejun Heo <tj@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev
Date: Wed, 09 Dec 2026 09:53:32 -0700
In-Reply-To: <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev>
References: <20261124224811.16134-1-ihor.solodrai@linux.dev>
	 <20261124224811.16134-4-ihor.solodrai@linux.dev>
	 <a5ece3a1e01d2557b4b39fc89670df677e4f3b0f.camel@gmail.com>
	 <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-03 at 21:51 -0700, Ihor Solodrai wrote:

...

>                                           kfuncs  objects  kernels
>    kernel types before v6.11                  15       43  v6.1-v6.10
>      BPF selftests                            15       39
>      bpfjailer, libbpf-rs, bpf-tutorial        5        4
>    stacked ___v2___compat names                3       46  v7.2, bpf-next
>      tools/ and selftests/sched_ext            2       28
>      scx repo                                  3       18
>    bpf_cpumask_populate()                      1        3  v6.18, v7.2
>      BPF selftests                             1        3

Selftests are irrelevant in this context, the question is about
programs in a wild. With selftests filtered out:

                                           kfuncs  objects  kernels
    kernel types before v6.11                   5        4  v6.1-v6.10
      bpfjailer, libbpf-rs, bpf-tutorial        5        4
    stacked ___v2___compat names                3       46  v7.2, bpf-next
      tools/ and selftests/sched_ext            2       28
      scx repo                                  3       18

6.11 was released two years ago. We can follow-up with bpfjailer
internally, I don't think there are many external users.
The scx breakage was agreed upon with scx folks.

My preference would be to avoid accumulating name resolution rules if
that can be avoided.

Alexei, Andrii, what do you think about statistics above?
