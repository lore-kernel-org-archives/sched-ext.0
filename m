Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258829;
	b=ePrHcYqxI1OW1IZ9izE8PD9vOO3ssOvzkeYFT0zh3euNGOn3U6PfqrIqbzwqfq0+dmyH
	 ihpJuLZ6zDsSqzRQH342RY9TF43TpzaUZxWtiX5QPSiDsJB6kjCyEDJkXh7lO762SHdZB
	 F0rjSiaZglIzTf5hipK1uGAlCMHWwJvRqL3q3kK0XXT25vJWiIAGNW5Jefo1GLCli9htd
	 DCbmBs8XUh1qZjvSBhu90vWoffrcxdR+XjqQHIcm5Y2/rnu2Q4RR2XB8djWlJx/P2xYcl
	 QRxRnHL1P/mkHP0IgrlnSoreqEGTBUHjrDLcjHgfI8dCjUcrPCDGrdLVgAaTOnDsMfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
	b=OfdpIs4ThlPK7fILIJ3wP2LPxMIO96GkCtxBqZXBk4jeJKOJBGBV37jbExtqXVQWxVG/
	 oESPwDf9cBiYy3a1mJgrhS7RVyjU8idKFxxK+KtGqnqeABEAcZQvGynfyU/Ddotu4V5Em
	 Q0aa0Y8TeVVXLHjRBs/DcdUwdLyyGuO4LoJFZN4mIugPTpnvnEKOf1IiuGesH9oTakInS
	 Z5apW9n4aIbEwNfuoSsfmv+eb2EyxwhbXcj4R4pqtUHXQkJYQbWHg410C8DA5YMjFd/OI
	 tRC63v3cxGuUsmNLnej4V/i5F3uRcEKUhllxyU2zskAXvz57bZjyGU7wKVysoLxqSJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="jPLhqIW/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA0A606A329
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 14:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA0A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jPLhqIW/
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso4161521a12.1
        for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 06:33:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258827; cv=none;
        d=google.com; s=arc-20260327;
        b=Cp/b3PQmEpfIpqUYMemCTegt8+l98YVpW9oCoavTXxkIpkXZJOJzKoLzngxYUuoIAi
         lqBFJO0IcMxEpFHbjLi/6s5O56DLVXicMGeu0FX/WmM9TsePLLtbdfTCa1QxLOI+ZqKt
         1NBKIS07iSKsS2yL0mivk5yoNUrnaXJuqjGonu1PQOsnSjl25rTseKssH2zeN7OR8qn/
         c/KV18Ra4aLQSjq09GGRG3ofM1j1fFtZjbZb/5eRzQ/gWuzYpPJXp7EblqkSuynhq5hb
         YrqBBpMHDTEka6VYK7sJliYiWa8XBrH+NDfduh8uHBMnIv9aOtc96dGHsgzmChgfSETC
         LAkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
        fh=chcLFYbPZcwSCmsr8/cYIULn8vk+5a59+yyIziWl2Oo=;
        b=VPWyd/SQmQfmiyEpVbuJyWFwS5y/Qb5WNxsymuPIQcDQdjC/+21nOmy47QRQ2p4Qhe
         8T2Rok6V9EvE/BL2+KEaGazXid2wMOqYkEI77+dOSnpvrSAvwGF4O51LMFasqk/n3cwC
         R7giAKr8WtJjwjM8nIUs8NzjGHkCbNk3epyP9Sb+2GSHdKXxNUNC08FV861VGrnCShv+
         wfvfwMA1tjb7dPBfY/SoudLrtWmjkSnvoURL9Z8I78g5mLIYCQMwiNyH7QrCuNO2NGpx
         5hEeYG70uKFvzyucamoZocwumyJRLfgZ9zNY0VriooRHMwXDNHZjyhd75oUbCb/E8yXG
         B16w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797258827; x=1797863627; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
        b=jPLhqIW/yqyhPrPk2Qlc3st4kudVPXQE6n5Bi83tYR27/da+WoDJ4fD0e4h+V6sveL
         MhAUYJncEIH2Gr07JcG4qPoJSuIxkfYmCBEXyklUvWB/nNJB2WhU9qxK7h86cpBYXpv2
         +qUcQuBhsU+vC3o5m5fOs7odhQjxRCpBU9mjZqUl1b8h+Ac2Pc9F6BA5x4tNz10EwUj9
         EGL5HK6AY9/1kK7vcBg9xeWNzURoIHPXooPwzmonB52LElc7sRCXJYFUODconSZh4LVF
         WGeYd81C5UcJ01uv0PJ9C4v+avR2HbTxEvQlIP81wr5BflKes8385fAjxf+8WLC+30hP
         ESSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258827; x=1797863627;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
        b=OHRNdIWrzVOShaCdyBqDXdipVR2KvTvy1bpgQrw1Vk5FQ0eIjRsgT83xN9+SehY0hK
         WEW5enGi2zj7pEzPiX8mu0te+6eHwEqPL+XZWDOVdV5jkmBsYk01nSLUsY9i8VAa3/p/
         MnNyWEtXZbsxtMFq1loqEfb2g0HC1ASSnPN7VindYSt5c5J9wEO/mxgM0shqRBSwU/w/
         fXjYNdxQUkY1UZX8anvzwhW0qmCosNEb48W1bgpyhJzPQUJ6HlVOtCirjFZ2lGeBqdIQ
         B6NbVPYHk/5yc3bQ3iNisvEqlsxU2qT26Zz/X4TcefIszTeOtPCJZjfop8f8lx7QtO6o
         fuiA==
X-Forwarded-Encrypted: i=1; AL+hErF0UQtSze4WnH7BdTnX0GvqrhO7sqti+zL6owKT4gjnpqHZ/zyYKpIftpwl2e/S7gZHmmryaEtLlog=@lists.linux.dev
X-Gm-Message-State: AB4q+uFBUSC8EhmSttPX0Uf7DTGzoVdqmzqES523MGrsK4rmdZXMe36Y
	1Q6psUcq7MNEftbIOkxz4SpUdrLwoQbcBALDHQ06z4mFpr3/k3t3IIuSnLRAAZsJ/c3uNSwYw7Q
	5fCtk+YfyYd4BUWxmp3FPgxb9JK0YL2O++wyb7QOh9A==
X-Gm-Gg: AZFdTZcWRmQxBGdpfzm40Aoh/EETKzMGSj8jeC+qRVWHZBWivFUj8BRknFz2R+IA2dc
	9WeZNpUW9Io7pGHyo77eKcV7RT4lwU2yrvLZ6fMz/gycYGuPEagRFZlEa5PnqedEBD32p7NVBRs
	iuQoe/8PtxPnJL+C4jb5+s+bduSCzXonRYWX+aJkYEZ6fGNiQli+1OcbIpHwnkSM0euVH4mfQJ/
	uhqtuqMyzpbGaFRhPDSJhkabHMuc2HUBt9ADS6VtBSDmxa/5SDsOVj/+SVGArf+SKM6vFQwF0oC
	RiZXcIPJfCiATBQc67rfI/I+hoUQzCDs870F0Lnbm5GOC/2IvbC0ohGMgXxiBIpH1z/ePTcKAFS
	DYI5nVY2CCAhqbi+nfbA8fCfcPzHCCwRahtuhDfI53p6rKDNjy9xC9ZuLqUWjv8/RR6O3LQ==
X-Received: by 2002:a05:6402:916:b0:6bb:7b26:d01a with SMTP id
 4fb4d7f45d1cf-6c5c9563ba7mr1692354a12.11.1797258827103; Mon, 14 Dec 2026
 06:33:47 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org> <77d48803-c571-40b9-a3b1-b6ba89356400@amd.com>
In-Reply-To: <77d48803-c571-40b9-a3b1-b6ba89356400@amd.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:33:35 +0100
X-Gm-Features: Aa3M54q7dQ-Ulq_ZBEjdnTNv7C6FJ1VQL9GenHoolMjXa0dwl9AH3K_ugbpCRJ8
Message-ID: <CAKfTPtDYqfrrphVxGtvbwGkhXMOxPZjxRTuLGtrYEiHOf6B-1A@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 10:34, K Prateek Nayak <kprateek.nayak@amd.com> wrote:
>
> Hello Vincent,
>
> On 12/11/2026 7:41 PM, Vincent Guittot wrote:
> > +static __always_inline
> > +void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> > +{
> > +     struct sched_entity *se = &p->se;
> > +
> > +     WARN_ON_ONCE(se->on_rq);
> > +
> > +     if (unlikely(se->vlag == 0))
> > +             return;
> > +
> > +     /* Lag of migrating task is handled during migration */
> > +     if (flags & ENQUEUE_MIGRATED)
> > +             return;
>
> I'm wondering if we should preserve lag for enqueue from
> tg_unthrottle_up() too since otherwise, a throttle event that leaves
> cfs_rq idle will always favor the same set of tasks - the ones with
> shorter deadline - after wakeup if we reset the lag everytime.
>
> This can lead to tasks with longer deadline never running since the
> cfs_rq is throttled before it can run, and on returning, the ones
> with shorter deadlines will be preferred again unless I'm missing
> something.

Fair enough

>
> > +     /* CPU has been idle in between so the lag has been removed */
> > +     if (se->vlag_seq != cfs_rq->idle_seq) {
> > +             se->vlag = 0;
> > +             return;
> > +     }
> > +}
>
> --
> Thanks and Regards,
> Prateek
>
