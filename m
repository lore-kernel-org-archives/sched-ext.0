Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935862;
	b=SNlWgEIoXuvI7av2aV8yUo5JCmU740CuNsX+NdA8ALQdIfpNmrU/ajNsk/4o9OyekLz2
	 8293DO1RKkywA8BQNTc0OIAwDzzrhxWvikG5eb8VuIatwoa3i2lQ0vr/UbaJVDWEjJAPu
	 y3j5ryODYk5fQo+ruZNA9XPyOB3BdTdSkZJpVsbi0PmZLR41vnogXr24FVkmRkscHTJhw
	 HHyd21BeadZhVaSvHspLI+SU93fi+tv/xTs40b1EXbN6pLOso78lUMIelIG/ZbVNe6eSK
	 ltFH2IwxAhsDOZgMo22j0cTQ26oL57YTJXBfynfgLarhmWRlyNl65lVMlDXmn5D+6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935862;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sHtI/4oaq1y4VfUWmkNmZYwrax10w6aBKUU2jVt+uBw=;
	b=EEz1bl7k1es/qGvQw8bzrlxmV0A/IpIMTIz8Ocbetd+vlVwG/nTohrXUVXhRCx9QUW2m
	 71W/1+3IJUAafTLqys9U2zfrJuvjFvuRiW134rclBh7LFnjF2vhGQYw49VdHfA4DZ1EAH
	 qCYi6LGYIlpaZR+Dkh/lI3CRFPadGYhqH8cA5VBIKCoP8MeG18UyswS+qSx4XbuVsLDKe
	 NtIM7TxnBINjAiCyfUnjrzpwZzokgcGbRlbpfx7sFBGdqUBg5Cjn7pU0+QmezZxr2KVkc
	 DF/q242juEynF6vOSCHJ4+m2lp1lAE4nA7N0foJ+ZUH+0HyuBiWa7aneWcNhCJEL9Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mib8eXmT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06961606A31A;
	Thu, 10 Dec 2026 20:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mib8eXmT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742521F0092B;
	Thu, 10 Dec 2026 20:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935861;
	bh=sHtI/4oaq1y4VfUWmkNmZYwrax10w6aBKUU2jVt+uBw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mib8eXmThZdcfKdQE/rOCoRp0jDpQL71njUoOMHS2af8k9l5cNfbnpdOqTYNI5x7Z
	 qPz8a8UyXOiykSgd1FL56mpEfuSj73G7IicbQSuzsA6X8+96/E1cu0OKpgoqdEZXYF
	 vNFAKKCc6ArnQl0i86txQ+ojjPijPIfF6XUtVJ4VxJwYQSy1pJWU6NAuKbyGx9PwxL
	 whnjdpIrC37qiKeK2vtgGKDdgbgDbT4X3CoR38o//tH7Lac+X6woJF63J6D6WUzMSh
	 PoDNMMkIiWAwT1/uo0Yr3GDVg8QuDPXx9uTjkFdNV/OpcXHnoJI0g6SDPiSkx9x6Ko
	 1o9PVFjyCSDqA==
Message-ID: <sashiko-outbox-262057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 3/6] libbpf: Resolve kfunc variants by
 prototype
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ihor Solodrai" <ihor.solodrai@linux.dev>
Cc: bpf@vger.kernel.org, sched-ext@lists.linux.dev
In-Reply-To: <20261210203257.11814-4-ihor.solodrai@linux.dev>
References: <20261210203257.11814-1-ihor.solodrai@linux.dev>
 <20261210203257.11814-4-ihor.solodrai@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:51:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libbpf: btf_is_kfunc_candidate() rejects stacked-suffix kfunc
  declarations
--

commit 25ebb17832590e77d848f4091d9853d4b7c08bc1
Author: Ihor Solodrai <ihor.solodrai@linux.dev>

libbpf: Resolve kfunc variants by prototype

This commit changes libbpf kfunc resolution to collect kernel functions
matching a declaration's essential name and select the unique candidate
with a compatible prototype.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 11768129e5dbf..91e964776ee4e 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

> @@ -9903,41 +9893,100 @@ static int bpf_object__resolve_ksym_var_btf_id(s=
truct bpf_object *obj,
>  	return 0;
>  }
> =20
> +/* t is a FUNC whose essential name is the first name_len bytes of name =
*/
> +static bool btf_is_kfunc_candidate(const struct btf *btf, const struct b=
tf_type *t,
> +				   const char *name, size_t name_len)
> +{
> +	const char *tname;
> +
> +	if (!btf_is_func(t))
> +		return false;
> +	tname =3D btf__name_by_offset(btf, t->name_off);
> +	if (strncmp(tname, name, name_len) !=3D 0)
> +		return false;
> +	return bpf_core_essential_name_len(tname) =3D=3D name_len;
> +}

[Severity: Medium]
As reported by Alexei Starovoitov on v3 [1], does this break pre-existing
compiled BPF binaries that use stacked-suffix kfunc declarations such as
scx_bpf_dsq_move_to_local___v2___compat?

find_kfunc_btf_id() strips only the last ___ suffix, leaving name_len for
scx_bpf_dsq_move_to_local___v2, while btf_is_kfunc_candidate() strips ___v2
from the kernel BTF entry tname and rejects the exact match with -ESRCH.

Updating the header in commit "sched_ext: Prefer ___v2 kfunc names in
compat.bpf.h" only helps newly rebuilt programs.  Existing sched-ext binari=
es
using libbpf.so.1 will silently fail to resolve weak ___v2___compat kfuncs
and fall back to ___v1 (dropping enq_flags in scx_bpf_dsq_move_to_local()).

Allowing exact matches against the stripped name (tname[name_len] =3D=3D '\=
0' ||
bpf_core_essential_name_len(tname) =3D=3D name_len) would keep existing bin=
aries
working while still enforcing btf_kfunc_proto_match().

[1] https://lore.kernel.org/r/DNCISMX8XG7N.2D5929H777Y2E@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210203257.1181=
4-1-ihor.solodrai@linux.dev?part=3D3
