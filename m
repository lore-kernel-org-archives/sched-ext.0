Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035760;
	b=BFyYRH1vVsGqsdrz5kp84nV7T7bEtA7N/jDq7qS/HTSFcHA5/w9oa+zL6MG1P6v5+UwM
	 BNY2U2WbKVeM0ttIZ1REdC9RtmT4X+eAEYNgz1D0jT3/5IuUtOqxTayqQY5j3pvnRGyPr
	 MFPOGNN13hNq3vxbvzrdLjJ2gUv1NSi4p/dCxZJy+tnHSCldr5T+3yv/xasXthzJg9Ist
	 G8Ex+9yxafmQ5w9xb5sdbSMNK63uE7EYOjnH1q1zSAaogA50LPaWX4dIl3bhER2A/lzTk
	 P79MGwY6+NJ06zuzpj0HosJDqw+gXs+iQntbIbAoBy1CsufIg3ctJKydpUWtyrhUvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035760;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d3GtDylxmkwl8QATRWZrzJueth9eCQ3TMjzfaAtXKHo=;
	b=GQb7A1lQqn2zXGIA8QUms6LuizizG1XT9O/D40ZGy9y9FNFY17ycEFb8izba0/nRXgOS
	 bog62sLvGYILfTYaJTk9CsCpsRqijNacDaTZY+Zl0oAOr+iHO3pSzLXH/W+HIL4K7B9Ho
	 PVBOTTk23KcSJ0+DMZ55TLhtZkv77CmVgr9pJOwn/8nTRWV1uO3a7tCa2B4ntjXsLULpt
	 jKJJnXWvtYCTBlXDnt3xPJe2hKyiq830p3Gy9y2sh+kLS2zUKJ9uyeWQ99cQITOAoiGLG
	 BIpnmOXlDK7Y2DUEA0DEpNI3QVdHhEXIbdLO2vlMwtBrLUqHqd2ivd4tdQSjf1SdgJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=Xn+x3D8y;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E792606A320
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 10:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E792606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=Xn+x3D8y
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 80B1E82EBF;
	Mon, 30 Nov 2026 11:49:11 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ixQVEw7ZCNp2; Mon, 30 Nov 2026 11:49:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1796035750; bh=kGL2FCi5wI20zuKlTWqGRLEMSns2MIPF3SIqp9N6STM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Xn+x3D8yL5TUXYBaZ7Yt+duHi/oP6IXUh/VsTDnDuWvNyRRG6sWYaNIuEcSX5DM2F
	 t/LXKckxRzXtNQyURkwPRDF6abozGFFUM3hQNI+uP397aFXbfemZMaAIO27wxuj3Ot
	 Peh+hFncnjUrpf+fJNhh5BsRcJ0FFRb9twWkmJgRWYux2uQDA4ZgZO3a4q+AWrDUVV
	 CKnDZb3rCUnM6yXYeSH7IjoBy2RcyH/bBPA2aGYVH5mwUw0vY/XVu4R2C2SMcOfdjF
	 q/E30zXrb3TzrizRGRm6tdmDCvaLDyjJWTE8rjcV8MwL5wMNQsbkGUhX6ExnzRJnug
	 fVWU/hZENO7xQ==
Message-ID: <ee0ac918-ff18-486b-91de-2b8770cbe4dd@disroot.org>
Date: Mon, 30 Nov 2026 10:49:04 +0000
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
Subject: Re: [PATCH sched_ext/for-7.4-fixes] sched_ext: Fix unbounded format
 string reads in the bstr kfuncs
To: Andrea Righi <arighi@nvidia.com>, Tejun Heo <tj@kernel.org>,
 David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261130075303.1261456-1-arighi@nvidia.com>
Content-Language: en-US
From: Masoud Aghasi <maghasi@disroot.org>
In-Reply-To: <20261130075303.1261456-1-arighi@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Andrea,

On 30/11/2026 07:53, Andrea Righi wrote:
> The format string arguments of the sched_ext bstr kfuncs
> (scx_bpf_exit_bstr(), scx_bpf_error_bstr(), scx_bpf_dump_bstr() and
> scx_bpf_sub_kill_bstr()) are passed to bpf_bprintf_prepare() with a
> UINT_MAX length. The verifier only checks that the pointer is readable
> for a single byte, so an unterminated format makes strnchr() scan past
> the end of the BPF object, possibly into unmapped memory. If the scan
> covers more than INT_MAX bytes before finding a NUL, it can also
> overflow the int index of the parsing loop.
> 
> Moreover, the format usually lives in a writable .data map, so it can be
> modified by the BPF program between bpf_bprintf_prepare() and
> bstr_printf(), making the latter interpret arguments that have not been
> validated and prepared.
> 
> Fix this by taking a snapshot of the format into a private kernel buffer
> using a bounded, fault-safe read and using only the snapshot for both
> preparation and formatting. Formats of SCX_BSTR_FMT_LEN (1024) bytes or
> more, including the NUL, are rejected with -E2BIG, which doesn't affect
> any realistic format, as messages are already limited to
> SCX_EXIT_MSG_LEN.
> 
> The snapshot is too large for the stack (these kfuncs can run in NMI),
> so store it next to the existing output buffers, which already have a
> single user at any time: scx_exit_info (per scheduler, written only by
> the winner of scx_claim_exit()) for the exit path, and scx_bstr_buf
> (serialized by scx_dump_lock) for the dump path.
> 
> Note that the bounded read may still access memory beyond the BPF object
> up to SCX_BSTR_FMT_LEN bytes. This is not a concern, since loading a
> struct_ops program requires CAP_PERFMON, which already allows reading
> arbitrary kernel memory via bpf_probe_read_kernel_str().
> 
> The kfunc prototypes and the BPF-side wrappers are unchanged, so
> existing BPF schedulers keep working on fixed kernels and newly built
> ones keep working on older kernels.
> 
> Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
> Cc: stable@vger.kernel.org # v6.12+
> Reported-by: Masoud Aghasi <maghasi@disroot.org>
> Link: https://lore.kernel.org/r/20261130054957.570822-1-maghasi@disroot.org
> Signed-off-by: Andrea Righi <arighi@nvidia.com>
> ---
>  kernel/sched/ext/ext.c      | 50 ++++++++++++++++++++++++++-----------
>  kernel/sched/ext/internal.h |  4 +++
>  kernel/sched/ext/types.h    |  1 +
>  3 files changed, 41 insertions(+), 14 deletions(-)
> 
> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index a4a93ed97f7b6..e06bd464dbd28 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c
> @@ -7389,6 +7389,7 @@ void scx_bypass(struct scx_sched *sch, bool bypass)
>  static void free_exit_info(struct scx_exit_info *ei)
>  {
>  	kvfree(ei->dump);
> +	kfree(ei->fmt);
>  	kfree(ei->msg);
>  	kfree(ei->bt);
>  	kfree(ei);
> @@ -7405,9 +7406,10 @@ static struct scx_exit_info *alloc_exit_info(size_t exit_dump_len)
>  	ei->exit_cpu = -1;
>  	ei->bt = kzalloc_objs(ei->bt[0], SCX_EXIT_BT_LEN);
>  	ei->msg = kzalloc(SCX_EXIT_MSG_LEN, GFP_KERNEL);
> +	ei->fmt = kzalloc(SCX_BSTR_FMT_LEN, GFP_KERNEL);
>  	ei->dump = kvzalloc(exit_dump_len, GFP_KERNEL);
>  
> -	if (!ei->bt || !ei->msg || !ei->dump) {
> +	if (!ei->bt || !ei->msg || !ei->fmt || !ei->dump) {
>  		free_exit_info(ei);
>  		return NULL;
>  	}
> @@ -11355,14 +11357,35 @@ __bpf_kfunc void scx_bpf_reenqueue_local___v2(const struct bpf_prog_aux *aux)
>  
>  __bpf_kfunc_end_defs();
>  
> -__printf(5, 0)
> -static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
> -			 size_t line_size, char *fmt, unsigned long long *data,
> -			 u32 data__sz)
> +/*
> + * @fmt may be unterminated and writable by BPF, use only the bounded copy in
> + * @dst to prepare and format the string.
> + */
> +static s32 scx_snapshot_fmt(char *dst, size_t size, const char *fmt)
> +{
> +	long ret = strncpy_from_kernel_nofault(dst, fmt, size);
> +
> +	if (ret < 0)
> +		return ret;
> +	/* @size means truncated or NUL in the last byte, reject both */
> +	if (ret == size)
> +		return -E2BIG;
> +	return 0;
> +}
> +

Thanks for the fix. I see 2 potential limitations with this approach:
1- as you mentioned, the bounded nofault read does not establish
   the actual readable object boundary.

2- couldn't the source be modified concurrently while the snapshot is
   being copied? (e.g. through updating the writable array value
   from userspace)

> +static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *fmt_buf,
> +			 char *line_buf, size_t line_size, const char *fmt,
> +			 unsigned long long *data, u32 data__sz)
>  {
>  	struct bpf_bprintf_data bprintf_data = { .get_bin_args = true };
>  	s32 ret;
>  
> +	ret = scx_snapshot_fmt(fmt_buf, SCX_BSTR_FMT_LEN, fmt);
> +	if (ret < 0) {
> +		scx_error(sch, "failed to read format string (%d)", ret);
> +		return ret;
> +	}
> +
>  	if (data__sz % 8 || data__sz > MAX_BPRINTF_VARARGS * 8 ||
>  	    (data__sz && !data)) {
>  		scx_error(sch, "invalid data=%p and data__sz=%u", (void *)data, data__sz);
> @@ -11375,18 +11398,17 @@ static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
>  		return ret;
>  	}
>  
> -	ret = bpf_bprintf_prepare(fmt, UINT_MAX, data_buf, data__sz / 8,
> -				  &bprintf_data);
> +	ret = bpf_bprintf_prepare(fmt_buf, SCX_BSTR_FMT_LEN, data_buf,
> +				  data__sz / 8, &bprintf_data);
>  	if (ret < 0) {
>  		scx_error(sch, "format preparation failed (%d)", ret);
>  		return ret;
>  	}
>  
> -	ret = bstr_printf(line_buf, line_size, fmt,
> -			  bprintf_data.bin_args);
> +	ret = bstr_printf(line_buf, line_size, fmt_buf, bprintf_data.bin_args);
>  	bpf_bprintf_cleanup(&bprintf_data);
>  	if (ret < 0) {
> -		scx_error(sch, "(\"%s\", %p, %u) failed to format", fmt, data, data__sz);
> +		scx_error(sch, "(\"%s\", %p, %u) failed to format", fmt_buf, data, data__sz);
>  		return ret;
>  	}
>  
> @@ -11417,8 +11439,8 @@ bool scx_exit_bstr(struct scx_sched *sch, enum scx_exit_kind kind,
>  	if (!scx_claim_exit(sch, kind))
>  		return false;
>  
> -	ret = __bstr_format(fmt_blame, data_buf, ei->msg, SCX_EXIT_MSG_LEN,
> -			    fmt, data, data__sz);
> +	ret = __bstr_format(fmt_blame, data_buf, ei->fmt, ei->msg,
> +			    SCX_EXIT_MSG_LEN, fmt, data, data__sz);
>  	if (ret < 0)
>  		scnprintf(ei->msg, SCX_EXIT_MSG_LEN,
>  			  "exit message formatting failed (%d)", ret);
> @@ -11513,11 +11535,11 @@ __bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
>  	}
>  
>  	/* append the formatted string to the line buf */
> -	ret = __bstr_format(sch, buf->data, buf->line + dd->cursor,
> +	ret = __bstr_format(sch, buf->data, buf->fmt, buf->line + dd->cursor,
>  			    sizeof(buf->line) - dd->cursor, fmt, data, data__sz);
>  	if (ret < 0) {
>  		scx_dump_line(dd->s, "%s[!] (\"%s\", %p, %u) failed to format (%d)",
> -			      dd->prefix, fmt, data, data__sz, ret);
> +			      dd->prefix, buf->fmt, data, data__sz, ret);
>  		return;
>  	}
>  
> diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
> index c77f62cd7bc9a..9fa3bc0913beb 100644
> --- a/kernel/sched/ext/internal.h
> +++ b/kernel/sched/ext/internal.h
> @@ -124,6 +124,9 @@ struct scx_exit_info {
>  	/* informational message */
>  	char			*msg;
>  
> +	/* snapshot of the BPF-supplied format string for @msg */
> +	char			*fmt;
> +
>  	/* debug dump */
>  	char			*dump;
>  };
> @@ -2251,6 +2254,7 @@ struct scx_enable_cmd {
>  /* string formatting from BPF */
>  struct scx_bstr_buf {
>  	u64			data[MAX_BPRINTF_VARARGS];
> +	char			fmt[SCX_BSTR_FMT_LEN];
>  	char			line[SCX_EXIT_MSG_LEN];
>  };
>  
> diff --git a/kernel/sched/ext/types.h b/kernel/sched/ext/types.h
> index 38514d6bf1495..6450e94cc8405 100644
> --- a/kernel/sched/ext/types.h
> +++ b/kernel/sched/ext/types.h
> @@ -36,6 +36,7 @@ enum scx_consts {
>  
>  	SCX_EXIT_BT_LEN			= 64,
>  	SCX_EXIT_MSG_LEN		= 1024,
> +	SCX_BSTR_FMT_LEN		= 1024,
>  	SCX_EXIT_DUMP_DFL_LEN		= 32768,
>  
>  	SCX_CPUPERF_ONE			= SCHED_CAPACITY_SCALE,

That said, I agree the compatibility concern is real. I trust your
judgement in weighing the benefit of keeping existing schedulers
working more heavily than these rare potential consequences.

The INT_MAX overflow issue that could lead to out-of-bounds accesses
through negative offsets is resolved anyway.
