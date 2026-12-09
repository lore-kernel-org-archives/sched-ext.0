Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796856336;
	b=TJIzMEMVmARXrrzsI1Qplw5pZfNESp5KPsTBss7Nx1Xvk7JoiXDPu7Zh3JnMePFZstWC
	 s9QFY6M/PfqI1ahpx+mKk554aZu8IUTD/zppfzrRIACl4gN0xsZ3jfLVIjqX6Y4onhvfq
	 k9WE10I5zCRGgqer0JdqmLL3VryCj7qNSU6ho396uP9KJJAXJE2w4zED7b7Na99OfNKRb
	 c01T097yn+mnl5LSnqMSvSeHA37VsuyoT3pzE68Ih+s1+z+7n0cNymFLndSERuQj1pNZH
	 jd5QEeudfO572hQ0GV1q/XmtJ6XeT7xhxYJLchFeRUHKZVRvA4brhge+OiUPv/NZIkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
	b=Hyj3UwnUdzGYmgvFFD23oOFNyYrWtCCXzAAZ7BRKaG29ayNUYUZwyhullbMTdT6NUxAs
	 hkH7bFqdfVfCE9hDINdjTwtK04+Te+QvSW7YlyqYsFz6Z8swFXqWHkCZwir7s1I/LiUfQ
	 2x86MMnnqJ3a0LaEmNFo8BqvceY2wHhoB4J0IJp7TVkUeE6acOzkZPq3utcidtM6ZIFXr
	 OFax+c/LQ+JzzZkyVJPJTgtV26i1uzsern7GKFrKRKM3LpS3c81ipt7/2r2NNDYHfA2gI
	 gTqFHBBj98LQOtwZlXdu4AI2K2/smYVmgY4y6wzNwZ3Lq71C5Huyx8bpFWQL2H1lkuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYrmoj7i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85E9606A31A
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 22:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B85E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYrmoj7i
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso433965e9.0
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 14:45:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796856334; cv=none;
        d=google.com; s=arc-20260327;
        b=RfzQfJhlvvROW7tW5Hr3L0Si60oiNW124WXkjqHgyzJbOMm7/prmXaBlFXotoi+f8A
         wxx/MksmGbA7DkIrTN1S5SOyWNfVfDqrpkf6CZxDiFMf9EPPG3c0C36Qt5jQuUexBbzb
         hzykc5V6IAahwyHy6nYSJrouOXyCfhYHmojnvqya/gLR+CFTT/jeP+K4RI/KV417pLeg
         3oJzpFqGIMB86A55VwgLWLulCsc5vBDSzGtnekCxTAGVikWZwppR3KZcTD9/gZPG8x43
         goJ60LEIi4XrDF6qr4dFFOwcDMW79i8dkQmxtHaMavvY8v68gbMa310RbG2jo+33t6NC
         hUvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
        fh=CsVJBgNr6he+bVPtTjeDhDpZQVx7ryUgbyeBNsXaC8Q=;
        b=aeOuQgltc5/F6V8482rXyoHtqU556+RsY6puL4ikapEJ2iq63D7LXyrwtueu8Vrivy
         aRGEoC3C2HvkrnqIQRaE9JZ4naBfWFjHD0en3JVoI28yCFXgScyaYJHYt/TF3vVoFlD5
         z/kFyuF4BUSMRRiT6o4Ap9eLvanshi2glgUNUZljIKWn6/GMCoAKsGd7h1tWZFZ1gqJN
         72aQ3wmA6zPfR71OKrMnF4ezmsOXa5nDGagq43jRl4S7IhKT68QMPesfyKX7FxJzdVWM
         SD1jpCfnda6x7quw+aEDdPpDUxkkqhXD1uk2QBlkDFlFHW4Y1CxiQEnr+OdRPFKBg99Q
         +o5g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856334; x=1797461134; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
        b=SYrmoj7i702BKIGejjgV59FUG2O+KwW6ltfLUn8tNG87q7A3Ff1eQxFaNELer60xhY
         bX+jDl6zSEEpVE47/rNtMLzNQTMntn0C87odk6DO87uhnCG0cL3dtl8LROgmhzD/Uz8R
         6Z8Dgqb7q9nwsHkcrwo8Br7aOY6ZlNfh0Pgex8AimA5xbzrkmjyuUn8mrSapRmYpteUR
         YNWbo0wN2TwOXpF2in6ZwqVJBPURZOanZMjeiRKO5mKkbIuaqNs9dRVcs+8hgqXTMSCL
         doGtB8T7JozcnvFJI2LzQihTDjpOE7knQj7QLs50nJgq21PoYM4ahkCUu5QPdqxDUSY9
         CqcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856334; x=1797461134;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXjMG4oWJqZk3ysWWcyzh7c3Hng/Ica4q3LXDYM3OzE=;
        b=ZHaLhnlUpiN2ujO6PcHYkNFgP92YudovqCbpy1eFcJP2e+8poVAbRVJ5NvjfWygp9P
         OporRqKCHhqVi8cOrWd836cdD0VXTZONcNKPKInhM+K+8neCMZ/qFeasFUpDldVkDbx5
         5LxMh/b/flfANs6S6iqtkHqSFhTzPLWtAQbTbTWcNYZBlF0Ofp9SpP20/aVjg2vl24xH
         4SfgHjCPEf4KAsJ7z8gW3EcRA+fqBL1tjlWH5zrckxi2h2661wx/aUf569rEjNtlSWS/
         VKYcG5yoeoeXinjx+LenrAUlxR2o3fJVtyBmyXOwrFVCfo1s62RRnuGC38UvfD3/9Ux9
         y9iA==
X-Forwarded-Encrypted: i=1; AL+hErG0Yt4tAz7i77BuM/G9Qz4ZA5dmkHRDURdkxLvtiArUtAflrUhvHrAnLmWPr111RrZ3/WpN2iSfvHA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+DhchjTmnvaO9IDcUMnPQEGXW+Q1Ec0jCCQ0uNcp0PAP8SHcX4
	ayVq+41ORGJm/k2BI+9XHdsxjj0dTBXgLJ84krveBwHh9s+psLe0eGLNRF2WtKg33XUQUgBsFzq
	GDJ8wh4OYDklGlaW7yCij1iuVAuuCoK2ktQ==
X-Gm-Gg: AZFdTZc7ck09FblgazeECxoFbWnoN+lPj9kaPV8kFg484Ja1OFPe/al1oOjgRPW7iFF
	ZkG820TXijCpA+M7rTQacYnl3JLYpM/wvPhjsGLf8Q64bu0tRsdqD3ABxvQGQcb+wDD7ezO3Qpm
	8KEdSHPMBB402np+a0UUO76coduHrtgnFltb6UPdgpWiOrOjIiEQSOGp4O77V4H6n4Q/+3FdpAe
	XnGR5759//D7RJI6M8Gu34DS0h9Y/9ZG+ldGu5YuZ2mgs4N/f9d4MNk/YIaSVaylYUpnO3BUiCz
	hoCQuDH267R4so8zLhWgLLNTKmqkjVpLXuAsSLkcjM0Or3ODQkGaiRMtBsuvCjsCH/WBPQniYai
	eUysKCaxdw8c3o1rVjLzEBQ81IR6D1blqW7fIYKJnjkuImAoPfoN0QwWmfvi35laBefkk8gq08R
	UrDClgV5kvGmuqr4XoA2nCRYfLTD5I6hnlVpJxgaI=
X-Received: by 2002:a05:600c:cf:b0:4bb:6c71:b269 with SMTP id
 5b1f17b1804b1-4bc0ed3a190mr59093215e9.28.1796856333832; Wed, 09 Dec 2026
 14:45:33 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124224811.16134-1-ihor.solodrai@linux.dev>
 <20261124224811.16134-4-ihor.solodrai@linux.dev> <a5ece3a1e01d2557b4b39fc89670df677e4f3b0f.camel@gmail.com>
 <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev> <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
In-Reply-To: <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 14:45:21 -0800
X-Gm-Features: Aa3M54rlQiTG4ijw8EEQyVqUo3hLwlX6G2qi6SFwnNG3ZqAWYh8UE_8P7kOM7fM
Message-ID: <CAEf4BzZL+uGuvnEvHXLGW0=Nscknc9YH046_EV_Udu__P-gnag@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 3/6] libbpf: Resolve kfunc variants by prototype
To: Eduard Zingerman <eddyz87@gmail.com>
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Alan Maguire <alan.maguire@oracle.com>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:53=E2=80=AFAM Eduard Zingerman <eddyz87@gmail.com>=
 wrote:
>
> On Thu, 2026-12-03 at 21:51 -0700, Ihor Solodrai wrote:
>
> ...
>
> >                                           kfuncs  objects  kernels
> >    kernel types before v6.11                  15       43  v6.1-v6.10
> >      BPF selftests                            15       39
> >      bpfjailer, libbpf-rs, bpf-tutorial        5        4
> >    stacked ___v2___compat names                3       46  v7.2, bpf-ne=
xt
> >      tools/ and selftests/sched_ext            2       28
> >      scx repo                                  3       18
> >    bpf_cpumask_populate()                      1        3  v6.18, v7.2
> >      BPF selftests                             1        3
>
> Selftests are irrelevant in this context, the question is about
> programs in a wild. With selftests filtered out:
>
>                                            kfuncs  objects  kernels
>     kernel types before v6.11                   5        4  v6.1-v6.10
>       bpfjailer, libbpf-rs, bpf-tutorial        5        4
>     stacked ___v2___compat names                3       46  v7.2, bpf-nex=
t
>       tools/ and selftests/sched_ext            2       28
>       scx repo                                  3       18
>
> 6.11 was released two years ago. We can follow-up with bpfjailer
> internally, I don't think there are many external users.
> The scx breakage was agreed upon with scx folks.
>
> My preference would be to avoid accumulating name resolution rules if
> that can be avoided.
>
> Alexei, Andrii, what do you think about statistics above?

yep, scx change was expected and agreed upon with Tejun back when we
were discussing this feature, I don't think we should be working
around scx.

Generally speaking, we expect to have valid definitions of kfuncs
coming from recent enough vmlinux.h, so I think we should keep it
simple and not do any extra backwards-compat work arounds.

I'd go with the proposal as is, and fix bpfjailer and others with
pre-6.11 kfunc definitions
