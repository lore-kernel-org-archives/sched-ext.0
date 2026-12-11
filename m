Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984765;
	b=CM4hUm4B5L9vGV4hHSFXzJ2busXlktSfp7b+gKIvOVhERWyKo8IN84476sF3fTu8poLe
	 rmPFoD4Witte1K9+5Hg+EPpHs0iQ3cx/flEWf72oWzBOy4dSSqNQweYwxqTpfPiGsjqmK
	 4CkttWyO8fxLEmJnHLn6FPRjDSoWGviw8euaZkvejHJstrdi/gBlr9QwflNUrlDHFGbSk
	 OCEjgAK1SetEA1wV1a3grs0QVoAIF0baAll2F7KbST9o5EpIFtYeDw8pJVmAwI/NLtyRX
	 8AQ8ZbltjIn/oyF7PNQLnSWk4R4lUD999g0LuxvNnhtxd0eXaoXe7ZCWF/CFBcb2dtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984765;
	h=DMARC-Filter:DKIM-Signature:Message-Id:Cc:From:Mime-Version:
	 References:In-Reply-To:Content-Transfer-Encoding:Date:To:Subject:
	 X-Lms-Return-Path:Content-Type;
	bh=ivcFtPdtzpwkmrcDRPY/TX/YB9Ewm2uLiWC6UEEvqgQ=;
	b=s5Kntojg/cSthkcNTSM1C99Mtl0cR4cggD9TcrLoZn5mDTBAYJ9iHohYbATIz/c9Qtpw
	 MqNBZxov9ufW1SQ8Qq7Fyu/uvsVwgrDIrAXHyxBtQI2gp0LruIFzOaYyG70LRYa17W7NG
	 4+8/y1ygSONPHQ8++PDeQRHuX+Cx3WbM8Qo8rtHpH6qYwDLWq0weC+XLwpeJGnqSOJuTD
	 TtDf8G4pjzkC7RZGKq0bZTn+WeFSnftT52Y19GHlZDmX3QyUACi9gtvaIK6mOVVK7OYTc
	 10B3DBC/AP9KY6c7HsqLopOJfQf4AeZvKfUxMAWj/BNnWXsNdOCq5fvQvOZyq9f9W8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=V2pnNQyb;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486C1606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 10:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 486C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=V2pnNQyb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796984758; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ivcFtPdtzpwkmrcDRPY/TX/YB9Ewm2uLiWC6UEEvqgQ=;
 b=V2pnNQybPey1qytMuhL6mqhuk2JXaIRjhTY2MTDabM/GrH8AO6ksJFdbLIx9bprV12MvrT
 sCSwNp8Z454Prt19AGMeRGg42TRJwqi/6ZI91OX4Sk1jT31++Tr9P1XPGWP9wsrVASQzL/
 AF/hrKTL6nFSNgp4MgL40MXy1LdAhhVLCzHmI4P8dZncmfOyv4D8LcnpR2ueSeBiS8qyrO
 glgM+V4O99d4pL5NzZ4rzfSsY3JZ4x0BJ33vqVsJYxtWA3mrPv9WSSvKY4RoAGSw3nx7QE
 OGFu4LQtoWxMbbepr9X7i1Gc1XzawnCCUztfmm+MicV9GuZmQEGho5HH5GDhSg==
Message-Id: <8d8f9a8b39ed27a67a8467c38a871adcce9b2873.f0f4af04.3f27.4f09.ad6e.02ff635cdfab@bytedance.com>
Cc: <sched-ext@lists.linux.dev>, <stable@vger.kernel.org>, 
	"Tejun Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, 
	"Changwoo Min" <changwoo@igalia.com>
From: =?utf-8?q?=E5=86=AF=E5=BF=97=E6=95=8F?= <fengzhimin@bytedance.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261210125529.3102359-1-fengzhimin@bytedance.com>
	<axq8iCmAGcx8wKDc@gpd4>
In-Reply-To: <axq8iCmAGcx8wKDc@gpd4>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 18:25:55 +0800
To: "Andrea Righi" <arighi@nvidia.com>
Subject: Re: [PATCH] sched_ext: Don't kill scheduler on cpuset/affinity race
X-Lms-Return-Path: <lba+16b1bcfb4+2ba1e1+lists.linux.dev+fengzhimin@bytedance.com>
Content-Type: text/plain; charset=UTF-8


> From: "Andrea Righi"<arighi@nvidia.com>
> Date:=C2=A0 Thu, Dec 10, 2026, 22:52
> Subject:=C2=A0 Re: [PATCH] sched_ext: Don't kill scheduler on cpuset/affi=
nity race
> To: "Feng Zhimin"<fengzhimin@bytedance.com>
> Cc: <sched-ext@lists.linux.dev>, <stable@vger.kernel.org>, "Tejun Heo"<tj=
@kernel.org>, "David Vernet"<void@manifault.com>, "Changwoo Min"<changwoo@i=
galia.com>
> On Thu, Dec 10, 2026 at 08:55:29PM +0800, Feng Zhimin wrote:
> > BPF schedulers pick a target CPU for SCX_DSQ_LOCAL[_ON] in ops.enqueue(=
)
> > while holding p->pi_lock, so no cpuset or affinity change can interpose=
 at
> > that point. =C2=A0When the chosen CPU lives on a remote rq, however,
> > direct_dispatch() defers the enqueue via ddsp_deferred_locals and relea=
ses
> > both src_rq lock and p->pi_lock before schedule_deferred_locked().
> >=C2=A0
> > deferred_irq_workfn later dispatches the task through
> > dispatch_to_local_dsq(), which calls release_dispatching_and_lock_task_=
rq().
> > Between that helper clearing DISPATCHING and switching src_rq lock,
> > __set_cpus_allowed_ptr() can race in, update p->cpus_ptr, and remove th=
e
> > CPU that the BPF scheduler committed to earlier.
> >=C2=A0
> > task_can_run_on_remote_rq() then consults the fresh p->cpus_ptr and, wh=
en
> > enforce is true, calls scx_error() and kills the scheduler with
> > exit_kind=3D1024. =C2=A0This is overly aggressive: the callers (dispatc=
h_to_
> > local_dsq() and move_task_between_dsqs()) already carry
> > SCX_ENQ_GDSQ_FALLBACK paths for exactly this class of races, and the sa=
me
> > helper already degrades to a plain false return for the offline-rq bran=
ch
> > and the migration-disabled race branch (see f3f08c3acfb8). =C2=A0Treat =
the
> > cpuset/affinity change race the same way - let the caller fall back to =
the
> > global DSQ instead of aborting.
>=C2=A0
> Do you actually have a reproducer for this? As also reported by Sashiko,
> the deferred dispatch holds the source rq lock through the affinity
> check. If the affinity change gets there first, dequeue_task_scx()
> cancels the pending dispatch before the mask changes.
>=C2=A0
> So, I don't see how the race described here can happen. If you're seeing
> this error, could you share the reproducer or a trace showing which path
> hits it?
>=C2=A0
> Thanks,
> -Andrea
>=C2=A0

Thanks, Andrea and Sashiko =E2=80=94 you're right.

The `scx_error` I saw came from a downstream 6.6.151 backport that's missin=
g clear_direct_dispatch(). Its `dequeue_task_scx()` only cancels the deferr=
ed-local list entry but leaves `ddsp_dsq_id` set, so after an affinity shri=
nk the re-enqueue re-dispatches to the stale CPU and trips `task_can_run_on=
_remote_rq()`. Mainline already fixes this via `clear_direct_dispatch()` af=
ter `scx_dispatch_dequeue()`, so the race can't happen upstream.

Removing the `scx_error` was the wrong fix =E2=80=94 the check is doing its=
 job. The proper fix is to port `clear_direct_dispatch()` into that backpor=
t instead. Sorry for the noise.

Thanks,
Zhimin
