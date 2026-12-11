Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029190;
	b=KmAQixUXaADDCBBgiJxF1xYWeBFeCKUnktrnoGAG/M7TKeTQqz+QjfyiyUzL7KEVtpwl
	 s574z6i1zFM2Y5DMAALtKdp4a9hmmWL37WDILrjN+sNeqA0RCzzFygO9dS1D1/3P2iyOo
	 +c9O1kWg5Uwy6MQEgCV8+PB25Ch1Y1v85PSwp0TiSMd1XVH36cO74vRe3F5ptdevhVAln
	 i8YFERXsU5POuN6PRfBCsRWrHl1EkFJrA8Q7dZmYugaKpvm7I8LR1ENOYGKqR+L/7cGzU
	 QL8otEfaLydHKnoEmew+9jlEKXAOy35e3Gu9rtXFHAB3d75XSjF98qOuWrbFAAnv9lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
	b=LKJ8Pzb57lSPpVusTm71GrcwbmFca/bfXeI79iCzv3qrXL3Unt3Xi//3+x0cP3KAOYFj
	 y+o5gSZfIhL1IWVS0SwasxQgFiwG+avXzSUph3/u3wq9aqtCbv8qL2wf+MM286abfqPqE
	 hYwm5JHavjCd7YG3ZC/EnkSFILHL695OsmjYtPegj3BGQwY0SktweB4hFgOqqtJclXQ61
	 55x//mIlG0lOR/TZpJPB/CUJRWtGAF7MYvdkZJoy7/hWZ2Ef4RNCHGfHThdt/eei0OJCk
	 /ruYpO33Gv9TX5Vct55VTNzmcQKbrlXJ9nHLKqTu6XplXq8wWZWW1FXH+PKYACYLA7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1CQD6wT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B941B606A31D
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 22:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B941B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1CQD6wT
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so944093f8f.3
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:46:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797029188; cv=none;
        d=google.com; s=arc-20260327;
        b=rEdWAwvTLmCwkufJ3DLHqCbGU3Qhp+gcGQHEFODYtXXEgtEV8CsUU418sC/vBPXIRh
         I0vPx+V1+D1JcZ3jGzIhee3gR9fCoE0Wsy6an/UEF33Wpkdyeeb8ANY60dwMTZvTUQXq
         roaBeZ6k0VwMcXqcBtXt6Ys+Vo2McJa5to8b5ZBPxXl4dvFjh93Mqx2KBGKhgtBEYyEx
         eXqq5jMU9ME4NDFWBEIBWEy1JtbvIcM03iCQ+MkQ5VJnvRAM8FDAj2XMGqCyJPx9MHnD
         KxocDS0VOPbuV6eQOZHRZGd0wAv8ZPCX1rdVtwHcRUUGmlajt7JaZGQtVvipqt5c6D7S
         WA1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
        fh=Ti9wvFJfYEq2gNxDki/n8mdGV3O74Y9wsX1VCPb6agg=;
        b=Gbsrzt1CdLcwVJJzpx/1zHEmmKamM/LFsTU7UmCCv3Ii1H0jP47wM8ezr7XMM8GzCo
         Ksilpv8jXHvNDIBQDjbY3PHvfGhYXR2bvyXTAQ2AwLkbjKF0XMgOjKF8vOUNKnjG0Q/Q
         Lr9Bj+0pdLr7y7wAC6etFWclZvex+XpeqGEP9WhoMkCPXRGyMd89r1gFmyPstms8P8vo
         7XL3NZU5yC9T5k15s8gw9P+b1IHAjXAj9+CnsuHsDVqy7WLwnz0fb4l+uqRn4OU2F2lF
         /AkVd9m3MaJtiqxHtz/j3vuxOA03+ihx0BTr9Uk+7vHqlc2niurd5/5QIf2R6J3IzvBx
         QshA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029188; x=1797633988; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
        b=I1CQD6wTpHqwKBtmSOlRwIL5i2ZPmb1CCVqHelR5VAiwvO4lT/Q4cCio9rIfobFCMk
         Yw8DYh9vZiho/xIP8ccRSh7c3cOYSBXO5Dg/K5mWhNHXje17AYKFHQCDh/jSpk4LjB/0
         ocsQ/IipsxBoNHT2kwXMTFwbnLtAeLv7jpRKu9p0t+pQRyVjchOpoEVop/YfgsrN/idc
         pq59PGCyh9ZpQfgxpptnEDfA8rtFSDF74SsbHYPYFGiXJQreUOB4oi0Z7ahAEdcvopDt
         OnRod+rpYn/13OGw80Czb1aNO38XdKk5yqdyDe0GBXVUxSQJacB8yE+OV0d55Fy77vFx
         h6nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029188; x=1797633988;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsryf8tfZvbhxSoKdku1iGu7yyXRy6/+x7n6+ryEwJY=;
        b=Cw5IorFenrctCPYKPB+uMcH+LjVgqZzO6k30FrCwdYWRUHoCiEWk9hdXo7eENmArNK
         3Ubf+l8qm/idyTm+SNwvR/mhhz+a/aU7HVoUmxU6DiLoAbWE2S3m5wuDJ7Z26idyGHke
         niXb9iI/LGChRrN7G7Hjsq4L5BSwC63I30AZ6YdreI0+WTweewsp/5lbT2EdWemd+NF5
         7kbOSkLjs3RHLi9L962S9aRpM4jxRKiYXdOl+X2iy+cqGqDBWoGJrYG5fobDF95I75Or
         CF5CXvUugWVhhHrq4fgUsqYAAYjJ1DxQb8gQNDbzJcsgK9zIXOl/AcyS8rdJOoFsqgQ+
         3OBQ==
X-Forwarded-Encrypted: i=1; AL+hErFja6ri3Vv4R715r+Z/upmcqLZixdZAVUCpLW/Fne/Mz/TbsMK9ArdusVl1rLwXUSgEt+4/4deF/00=@lists.linux.dev
X-Gm-Message-State: APuU4Z9BGEAi0I+DoLzOL3I/z+yKltPqO4+w0vpQ+P+ym4Frlnvn+fTV
	+j3JOSNVxTeXdu2FIb50Ai/awOdu84MD2qMuJJBIAIOoY52GcS1VjR+lrO22E1nqvQzztczSQkP
	J8N2453XMhwiPh6td7eqkuQ83boNj178=
X-Gm-Gg: AZFdTZe739Egg4xLEwBkd6qVg6lgPPPZJ4CVIrTznWoIVSUE3qL/4q8PHQqo+7EGVCi
	qjrYKcQyuyTnkeqWUcJse4fnmE3+yO3HHbq3Mw0hPKjGENE1WEUfpVqS039PnDwLMz4ZaDlY0tO
	BoltePQRDcLG3NcioCIH2HO5F/I+AKrMZTkU36e89CMylTxwiVO6xB1wR8QY/JyqsQdnFazQHK7
	TWRWrR94loyHEc9BBH0p/LFkmMybF2zTN6tROePHk/osWS/EqfQBNC+yH0ycjlVfJSqx9Jv2m7G
	15cEtEKWoMSMRcgXjAQV0c4iWbTY4OGjVfiDf8MuRXDNwsKtkqoqtRRokcH6xzMa22esP7ocLYg
	srj2hQfrVFbgvGxMmTlJu2KcPYk9ijytKQsDZAb0ahYtYX3lh/bZlbgub0CSrzYhpa3THpKcQbo
	VUqQ81V7wDxr4aDZlfUjMsYb1pzOzahXrPkQF+hC0=
X-Received: by 2002:a05:600c:310d:b0:4a1:cfa7:e968 with SMTP id
 5b1f17b1804b1-4bc27a2f2dfmr88383315e9.21.1797029187916; Fri, 11 Dec 2026
 14:46:27 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210203257.11814-1-ihor.solodrai@linux.dev> <20261210203257.11814-3-ihor.solodrai@linux.dev>
In-Reply-To: <20261210203257.11814-3-ihor.solodrai@linux.dev>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 14:46:16 -0800
X-Gm-Features: Aa3M54oxQzGv_JX-B7hKg25AjtlQI2g-9Q9fFAcw0-ennU-IiOA75z8eRANmXCY
Message-ID: <CAEf4Bzbe=y4Xow6z7ZwA5FOiBr2Le1q8fYgQCuD+wfbiOkUUUA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 2/6] sched_ext: Prefer ___v2 kfunc names in compat.bpf.h
To: Ihor Solodrai <ihor.solodrai@linux.dev>, Tejun Heo <tj@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Alan Maguire <alan.maguire@oracle.com>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:33=E2=80=AFPM Ihor Solodrai <ihor.solodrai@linux=
.dev> wrote:
>
> compat.bpf.h declares scx_bpf_dsq_insert___v2___compat and similar
> names. libbpf drops the last ___ suffix of a declaration and looks up
> the rest exactly. So these names resolve the kernel's ___v2 kfuncs.
>
> The next patch makes libbpf drop the last suffix of kernel function
> names too and select a variant by prototype. Then the ___v2___compat
> names resolve nothing, and the wrappers silently fall back to the
> ___v1 kfuncs. For example, scx_bpf_dsq_move_to_local() drops
> enq_flags.
>
> Try the ___v2 names first. libbpf with that patch resolves them by
> prototype. Older libbpf leaves them unresolved, because the
> unsuffixed kfunc has a different prototype. It still resolves the
> ___v2___compat names that follow.
>
> Signed-off-by: Ihor Solodrai <ihor.solodrai@linux.dev>
> ---
>  tools/sched_ext/include/scx/compat.bpf.h | 48 +++++++++++++++++-------
>  1 file changed, 34 insertions(+), 14 deletions(-)
>
> diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/i=
nclude/scx/compat.bpf.h
> index 254882bd8ce6..fcbf7908defd 100644
> --- a/tools/sched_ext/include/scx/compat.bpf.h
> +++ b/tools/sched_ext/include/scx/compat.bpf.h
> @@ -29,8 +29,10 @@ struct cgroup *scx_bpf_task_cgroup___new(struct task_s=
truct *p) __ksym __weak;
>   * scx_bpf_dispatch_from_dsq() and friends were added during v6.12 by
>   * 4c30f5ce4f7a ("sched_ext: Implement scx_bpf_dispatch[_vtime]_from_dsq=
()").
>   *
> - * v7.1: scx_bpf_dsq_move_to_local___v2() to add @enq_flags.
> + * v7.1: scx_bpf_dsq_move_to_local___v2() to add @enq_flags. Older libbp=
f can
> + * resolve it only through the extra ___compat suffix.
>   */
> +bool scx_bpf_dsq_move_to_local___v2(u64 dsq_id, u64 enq_flags) __ksym __=
weak;
>  bool scx_bpf_dsq_move_to_local___v2___compat(u64 dsq_id, u64 enq_flags) =
__ksym __weak;
>  bool scx_bpf_dsq_move_to_local___v1(u64 dsq_id) __ksym __weak;
>  void scx_bpf_dsq_move_set_slice___new(struct bpf_iter_scx_dsq *it__iter,=
 u64 slice) __ksym __weak;
> @@ -45,11 +47,13 @@ bool scx_bpf_dispatch_from_dsq___old(struct bpf_iter_=
scx_dsq *it__iter, struct t
>  bool scx_bpf_dispatch_vtime_from_dsq___old(struct bpf_iter_scx_dsq *it__=
iter, struct task_struct *p, u64 dsq_id, u64 enq_flags) __ksym __weak;
>
>  #define scx_bpf_dsq_move_to_local(dsq_id, enq_flags)                    =
       \
> -       (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v2___compat) ?      =
       \
> -        scx_bpf_dsq_move_to_local___v2___compat((dsq_id), (enq_flags)) :=
       \
> -        (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v1) ?              =
       \
> -         scx_bpf_dsq_move_to_local___v1((dsq_id)) :                     =
       \
> -         scx_bpf_consume___old((dsq_id))))
> +       (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v2) ?               =
       \
> +        scx_bpf_dsq_move_to_local___v2((dsq_id), (enq_flags)) :         =
       \
> +        (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v2___compat) ?     =
       \
> +         scx_bpf_dsq_move_to_local___v2___compat((dsq_id), (enq_flags)) =
:      \
> +         (bpf_ksym_exists(scx_bpf_dsq_move_to_local___v1) ?             =
       \
> +          scx_bpf_dsq_move_to_local___v1((dsq_id)) :                    =
       \
> +          scx_bpf_consume___old((dsq_id)))))
>
>  #define scx_bpf_dsq_move_set_slice(it__iter, slice)                     =
       \
>         (bpf_ksym_exists(scx_bpf_dsq_move_set_slice___new) ?             =
       \
> @@ -430,12 +434,13 @@ scx_bpf_dsq_insert_vtime(struct task_struct *p, u64=
 dsq_id, u64 slice, u64 vtime
>  /*
>   * v6.19: scx_bpf_dsq_insert() now returns bool instead of void. Move
>   * scx_bpf_dsq_insert() decl to common.bpf.h and drop compat helper afte=
r v6.22.
> - * The extra ___compat suffix is to work around libbpf not ignoring __SU=
FFIX on
> - * kernel side. The entire suffix can be dropped later.
> + * Older libbpf can resolve scx_bpf_dsq_insert___v2() only through the e=
xtra
> + * ___compat suffix.
>   *
>   * v6.13: scx_bpf_dsq_insert() renaming is also handled here. See the bl=
ock on
>   * dispatch renaming above for more details.
>   */
> +bool scx_bpf_dsq_insert___v2(struct task_struct *p, u64 dsq_id, u64 slic=
e, u64 enq_flags) __ksym __weak;
>  bool scx_bpf_dsq_insert___v2___compat(struct task_struct *p, u64 dsq_id,=
 u64 slice, u64 enq_flags) __ksym __weak;
>  void scx_bpf_dsq_insert___v1(struct task_struct *p, u64 dsq_id, u64 slic=
e, u64 enq_flags) __ksym __weak;
>  void scx_bpf_dispatch___compat(struct task_struct *p, u64 dsq_id, u64 sl=
ice, u64 enq_flags) __ksym __weak;
> @@ -443,7 +448,9 @@ void scx_bpf_dispatch___compat(struct task_struct *p,=
 u64 dsq_id, u64 slice, u64
>  static inline bool
>  scx_bpf_dsq_insert(struct task_struct *p, u64 dsq_id, u64 slice, u64 enq=
_flags)
>  {
> -       if (bpf_ksym_exists(scx_bpf_dsq_insert___v2___compat)) {
> +       if (bpf_ksym_exists(scx_bpf_dsq_insert___v2)) {
> +               return scx_bpf_dsq_insert___v2(p, dsq_id, slice, enq_flag=
s);
> +       } else if (bpf_ksym_exists(scx_bpf_dsq_insert___v2___compat)) {
>                 return scx_bpf_dsq_insert___v2___compat(p, dsq_id, slice,=
 enq_flags);
>         } else if (bpf_ksym_exists(scx_bpf_dsq_insert___v1)) {
>                 scx_bpf_dsq_insert___v1(p, dsq_id, slice, enq_flags);
> @@ -506,23 +513,32 @@ static inline bool __COMPAT_has_dsq_reenq_task(void=
)
>
>  /*
>   * v6.19: The new void variant can be called from anywhere while the old=
er v1
> - * variant can only be called from ops.cpu_release(). The double ___ pre=
fixes on
> - * the v2 variant need to be removed once libbpf is updated to ignore __=
_ prefix
> - * on kernel side. Drop the wrapper and move the decl to common.bpf.h af=
ter
> - * v6.22.
> + * variant can only be called from ops.cpu_release(). Older libbpf can r=
esolve
> + * the v2 variant only through the extra ___compat suffix. Drop the wrap=
per and
> + * move the decl to common.bpf.h after v6.22.
>   */
>  u32 scx_bpf_reenqueue_local___v1(void) __ksym __weak;
> +void scx_bpf_reenqueue_local___v2(void) __ksym __weak;
>  void scx_bpf_reenqueue_local___v2___compat(void) __ksym __weak;
>
>  static inline bool __COMPAT_scx_bpf_reenqueue_local_from_anywhere(void)
>  {
> -       return bpf_ksym_exists(scx_bpf_reenqueue_local___v2___compat);
> +       bool v2 =3D bpf_ksym_exists(scx_bpf_reenqueue_local___v2);
> +
> +       /*
> +        * Without the barrier, clang folds || into a bitwise OR of the t=
wo ksym
> +        * addresses, which the verifier rejects.
> +        */
> +       barrier_var(v2);
> +       return v2 || bpf_ksym_exists(scx_bpf_reenqueue_local___v2___compa=
t);
>  }
>
>  static inline void scx_bpf_reenqueue_local(void)
>  {
>         if (__COMPAT_has_generic_reenq())
>                 scx_bpf_dsq_reenq___compat(SCX_DSQ_LOCAL, 0);
> +       else if (bpf_ksym_exists(scx_bpf_reenqueue_local___v2))
> +               scx_bpf_reenqueue_local___v2();
>         else if (__COMPAT_scx_bpf_reenqueue_local_from_anywhere())
>                 scx_bpf_reenqueue_local___v2___compat();
>         else
> @@ -541,6 +557,10 @@ static inline int scx_bpf_reenqueue_local_from_anywh=
ere(void)
>                 scx_bpf_dsq_reenq___compat(SCX_DSQ_LOCAL, 0);
>                 return 0;
>         }
> +       if (bpf_ksym_exists(scx_bpf_reenqueue_local___v2)) {
> +               scx_bpf_reenqueue_local___v2();
> +               return 0;
> +       }
>         if (__COMPAT_scx_bpf_reenqueue_local_from_anywhere()) {
>                 scx_bpf_reenqueue_local___v2___compat();
>                 return 0;
> --
> 2.56.0
>

Tejun, are you ok with these changes (and them going through bpf-next)? ack=
?
