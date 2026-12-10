Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870129;
	b=U64wmVVphuyYmtFMkG+zKb4PrYQf3goJYoJF6wohhgz0GxJF41LiC5mC6HKojvHI69K5
	 TSiZKzJJMl0crDEi4fIzAusk541THZxVdlT3OOkEbr5K5Tc2lL0Xh3IsA+PeMN1Rd/Zuv
	 tzvTvn8HYfxVvxJ/ENSf/YEFobmUWWAWvulAXiwjSv6O+jUC32R+xj7HqNvHP6MrTehyo
	 2/R6nbwNWgriTOptZIKX0qY8Mossb00e45wDKwP3K34nCrNQQz1ieIo9s7KVxYj3WfURN
	 rrusBAQMJIBaH21unNA1VpgHgT5mzeyBX3tv8WJbDN8QvlplF25j5wYDmEQxq/AN+5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=ipU5Be+W46OYQnZrb0GvMw9Wfrp9sDY2n4+FzSkJ570=;
	b=2FSMNNz29WDE5OitHMMIlnra43bV0RMwpL6kME/3WFHWc8TzkHaLmVyU4JA9YblTMdLj
	 9pLl2HWageSCd2HOOq0vkFl1Xqgzq6HOLvVbpTJXH7bIn2s6eiJIAq+p1dGiYN77oyToE
	 9Z/YCYruh8Y0NbDHiE5ZfrKsfGZ5kWwFtuti2iGeooVVnPzfFrycedq6RVNQCmchvnEUy
	 SCTaHUWHZWV5Hcl/Ehr2K+9MtJWdjX3oNquv13VSPDOBboMP95SLIBoZ7b7IHsk1fCHrN
	 4tuVwq4rcW8vov86bX/SypUVH90rhi1Z9nHCzqEbvTNWXefZ7HZd3F5yAdRirw+b75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8f7J1Qs;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A676D606A31A
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 02:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A676D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8f7J1Qs
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1169081b3a.1
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 18:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870128; x=1797474928; darn=lists.linux.dev;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ipU5Be+W46OYQnZrb0GvMw9Wfrp9sDY2n4+FzSkJ570=;
        b=R8f7J1QsTCaz+SyVHZVHtpPrhr5yFRJRkHa8x7GKV3pNxLN5BRxLOdZf1rhJVz3xyi
         RoYbEULFbLI9ycC3Z1Q4iWHFmbyWJKA/PbG2v83HwbvFMO5D1f0w2IuIV8GFKHg/qeQ8
         7sAlLDu9/bBkNwUSFTHbHUs1247ILc7wKTyJuvJY+iVAmIW8A1r98EsIrZBlb3FLNQLc
         Sp3A2+9WcfHaBhF5nNbyuuysLlFccUdirdUtTzwEmsw/GzHPjC9HuCMCriEYJzClOrvQ
         nRMLrJtL8FkDHZLXYH+TZl/alonQXAawSh23OG1klRMalTynVdEBWWROjYqrx3X0T4WO
         VRXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870128; x=1797474928;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ipU5Be+W46OYQnZrb0GvMw9Wfrp9sDY2n4+FzSkJ570=;
        b=kM3Gknj4uk4I+bPRPS8J18GP5Kjc9Ior3pKS8Va7ZfX8Y8UvLeLGu6D75TPDjxSmk6
         T8iyOH5irWVc2aBZjA7WpgNoiS+IEzx/vNv/V/yMU7mgWeAfwZIGTdcllowP8GKzT56S
         T/q1fuLf4Gaoh98Bx1qRXVJwkBAYF5qrWpGuq05EIOrPDHEbxEartJPtKZevpHFDpm7M
         uJbsa48aAJajYtSx9gnEZMFYWobuhmLvKonmaF3aU9m4ifb1oFS8FUBXnnIWykBf4GGw
         2hWujf7Hxf289KSp92Oryg2tDYx3EWeWinTjIwQRj+XQsKp9/N49kcbpB02jtftli6M+
         UlGw==
X-Forwarded-Encrypted: i=1; AL+hErGpm/0KUgif5yRQtQIk8CP1M2VDfHswdr6KR05v6JutFd+60xFv6oO7ta96mJu1XezXJdh67HiBCpk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFrHaJHUpptLGLC0LbgxuvBKy9/fdDJv5A5a3f9SmvblCDymxZy
	d1gLwtM28eqej/AvvTRE8X4giLRaiDbGgxCC+JXDtw7gk1B4nmSY8ksl
X-Gm-Gg: AZFdTZfMhB/9qxVnZujQ/W7V6Kc7CwwY5AB7L2c4qnwwSFVVsEHpoNEyS5rhls77ELJ
	hSMj55EB/u8j8ODfou4e9P50Y20JmJ5FK2VDj1o9GehDXn32KksgfBnppKINDm4dhlT4E6UqTaX
	mN5weX67FA4vLEMG/6FL/AyXxdxuVjrlevAG0lnqe39qerfKaaB3Qvv2Ib4zs8njeLVP2ezAYR0
	uUOM+Q+RwAUlmsl8tqRDxiTq7bPPoEWel8rcPW4cnEe+3yYhA4krVxDpwjpGc6N0eD1phJTdzcm
	Lh2RqK9xpthyzcuUFkIZ59yeqyDmuvb8kIYTlTuPrHlvRFv2F18Z7zR+4lDrdgivT7h6Eo6QWSh
	mt6R1DkDYudAQsQ49YGRgtvzDqg429Mep/B2ec9SXuqjtembkDJUlVS+3U62UKKscJcotwNGhC+
	F/PQ9iHtSsldtxrsHXuFF/voTQN3g1hYaJXhhEEEHHKAmyh/DiG0lAz03RiQP2aKeEqnjvFqjCN
	RW6ruBIDaBrggadUxvP2/46EmJgZp+61+rKRGmXVVIBTmvCc1Q/7wG3lAOMjHeDS9vbMZa/5I/5
	X8y8h40v8WWhBeJu1KjGpgIjkh6pUlCLT+3W7UcG9SlBzrfqx4XTOd7+8SkfsIQIqHwg93SO2gZ
	p7ipqGpU/dV9Jnfruwq/WokRL6c2vbASYDhk=
X-Received: by 2002:a17:90a:2ce4:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b86f3c1854mr3875219a91.49.1796870127771;
        Wed, 09 Dec 2026 18:35:27 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747456c8sm2535177a12.23.2026.12.09.18.35.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:35:27 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:35:26 +0000
Message-Id: <DNGPASIDQT7N.3MROT4Q5GP8LP@gmail.com>
Subject: Re: [PATCH bpf-next v3 3/6] libbpf: Resolve kfunc variants by
 prototype
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>
Cc: "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Alan
 Maguire" <alan.maguire@oracle.com>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Jiri Olsa" <jolsa@kernel.org>, "Song Liu"
 <song@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <sched-ext@lists.linux.dev>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261124224811.16134-1-ihor.solodrai@linux.dev>
 <20261124224811.16134-4-ihor.solodrai@linux.dev>
 <a5ece3a1e01d2557b4b39fc89670df677e4f3b0f.camel@gmail.com>
 <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev>
 <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
 <CAEf4BzZL+uGuvnEvHXLGW0=Nscknc9YH046_EV_Udu__P-gnag@mail.gmail.com>
In-Reply-To: <CAEf4BzZL+uGuvnEvHXLGW0=Nscknc9YH046_EV_Udu__P-gnag@mail.gmail.com>

On Wed Dec 9, 2026 at 10:45 PM UTC, Andrii Nakryiko wrote:
> On Wed, Dec 9, 2026 at 8:53=E2=80=AFAM Eduard Zingerman <eddyz87@gmail.co=
m> wrote:
>>
>> On Thu, 2026-12-03 at 21:51 -0700, Ihor Solodrai wrote:
>>
>> ...
>>
>> >                                           kfuncs  objects  kernels
>> >    kernel types before v6.11                  15       43  v6.1-v6.10
>> >      BPF selftests                            15       39
>> >      bpfjailer, libbpf-rs, bpf-tutorial        5        4
>> >    stacked ___v2___compat names                3       46  v7.2, bpf-n=
ext
>> >      tools/ and selftests/sched_ext            2       28
>> >      scx repo                                  3       18
>> >    bpf_cpumask_populate()                      1        3  v6.18, v7.2
>> >      BPF selftests                             1        3
>>
>> Selftests are irrelevant in this context, the question is about
>> programs in a wild. With selftests filtered out:
>>
>>                                            kfuncs  objects  kernels
>>     kernel types before v6.11                   5        4  v6.1-v6.10
>>       bpfjailer, libbpf-rs, bpf-tutorial        5        4
>>     stacked ___v2___compat names                3       46  v7.2, bpf-ne=
xt
>>       tools/ and selftests/sched_ext            2       28
>>       scx repo                                  3       18
>>
>> 6.11 was released two years ago. We can follow-up with bpfjailer
>> internally, I don't think there are many external users.
>> The scx breakage was agreed upon with scx folks.
>>
>> My preference would be to avoid accumulating name resolution rules if
>> that can be avoided.
>>
>> Alexei, Andrii, what do you think about statistics above?
>
> yep, scx change was expected and agreed upon with Tejun back when we
> were discussing this feature, I don't think we should be working
> around scx.
>
> Generally speaking, we expect to have valid definitions of kfuncs
> coming from recent enough vmlinux.h, so I think we should keep it
> simple and not do any extra backwards-compat work arounds.
>
> I'd go with the proposal as is, and fix bpfjailer and others with
> pre-6.11 kfunc definitions

Ok. Fine by me.

