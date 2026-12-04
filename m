Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401697;
	b=VeZZ8JU9g8otd0B5JJFooiGDyypiTIv6qfmZfqdjwLrUhyiOoifScxxaHWgmgQXwRwJ4
	 ZqJKSzIzHUwhRMEC7sAmEdO5A3JkytVjupM1FYl6k4f4GVd4XBw1W7hntfwVZjfcp4o2r
	 t5jyYazIDRh097jDmVYIcPFr8AA9mnMw+cQmwnu58quXNb1JuHA5YptRHSp9rOCQ3JrLI
	 fRRfy/y7VcB7U4fMfIrxfIbY4HYL3JiqgNyMShxw13ZRSGO6+zkM9o/Z/VJ8CwXx7oIHC
	 RjX43Y+znvT5GFDlC9H4GDmoD8frHuzUo5A6ixLVc+j36tQ7Ud+LADRuKdphMvtoYjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401697;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=tJjBMqqOaBu84ms7G7CLk8tG4qVlZFu1QK6o50tk6D0=;
	b=nKIqyYWHLCxagoEll1coUsYQleWBj7wU2drEnOVXmgbVwgJkZvfu4fNLQHm5De3Yhu88
	 MZY4gPo0xGcjX/4WWzdzY73SxR4mRl40R2gMwDOkmMPkATtPe2KBNf2AG0Aw5jch3jUJf
	 j3rQfJvV4cyF7YhEzLTxYIOdCSq5UNGf2iiJHZmeMrRfN1ZA7M3Faz1E/Vjhrvo9PodTB
	 884s/K5yPa5eRLay8igWQpf8GU0gIlkcNhqgtjYvFPNPLYF5bMYITpQv9QQUdI1x7Yk1I
	 iz+Qilh8RaEUFyY4jMD/2FmBerSQ28jjFr4onx58vXfhp7CXHrvUdMrfCx8hUbhEJcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbRfdzaN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F05606A33F
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 16:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbRfdzaN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AAD41F00931;
	Fri,  4 Dec 2026 16:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796401697;
	bh=tJjBMqqOaBu84ms7G7CLk8tG4qVlZFu1QK6o50tk6D0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GbRfdzaNT0FTH5ACxR+zHovaf2aW3WJCseOWPceGZGeP2W7HzJ5K3rcMcbJJmYXOM
	 XFXmZ2LjTqqdsqHfktxEVsrSBHr7npSBKYK+EVTLp3ZXf05Rn/qQ8JYp+rW8Ua42BU
	 qlC8cHYHAy1/h0pQO/IDiA8HmqJByARhCmUTpeMJuQN8AuXvMIrYdBJ13UErU471G6
	 OCYLnO8BFAmQZtTJgpNZP5j9tO4z1bjPn3sxrCdn5Op/kGzx3Xa9rQArdtU6jWb2S5
	 AG7DX68C4rfavgihchwZsMo7KcZUR+ODdhow6bJkEeTmPVcX+RamYWKjmulAK3nrXV
	 tfT+MvGRhQcbQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 9C20A780043;
	Fri,  4 Dec 2026 11:28:16 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 11:28:16 -0500
X-ME-Sender: <xms:IOoSa0UwK1l534WgfuhitboyOQIg9WUbidwB2aciDmCkCYsaSIIL6g>
    <xme:IOoSazZf7PVdkILJeaOn6UV0Aj9YF4D1Vgtko-fHzKOeqh77kutSakuqlbJPGRHO7
    EQbO-4byUMO3KA4ci4T9rwlXw17LS-Qob6ljoK6SOTLeWy0hvrWEoNk>
X-ME-Proxy-Cause: dmFkZTGf3uWrDovG2JWc3D3vd50Xcyo9rpCGXAiy2gLuZ4VuM/YHrvynQfaeIF4VhMBx9w
    8NshTuzZnrPhecaHOcidaRbLFxS0BCd+ynbufOPm9N8S8JWnHfk2BlpxmzyduoTfTB/Hfe
    OvIdC41MvejpAu4K2GIlV45AoNSUEDmY5p7mWOXlBIsjlCkfBdcjCkg8luo/XUOa81Amv6
    DtDdK4zhCCLdDQHK+GuDBu37g5uZ5GwCLZeZILj5T7iS1TD7uRb5Hp0Oi7SNpZWlxpQDHZ
    RhPcy6tiAZA4MNPlvfqb0WAuns+0pofVEd/tF6p+i37gspkGnkaPOkGm2lDFuW0D1HRAMo
    97VR3UlylRSwzm5x7b3vXVazW1fmOBmmiBn3u5U3q8vJoelHdiBIDIaim8S1zWe8fG6e9d
    5MGK75j08wZKPw/ZPbvcObMRoT3vFTuxv4fWWTZXGLtrJkIGEO4Vp9NW0/pRsqbAY+ZcPZ
    GQ9i/04NsEUY1yfzO/78KtTOCQdkgJ2QWnZbvV80gd4jNVr/HVb2o4wMzA4xoSc4MdRbR6
    yemU7QUSYWs0dV3aOqflKwzbdkMnpmn1x6HX3Or07aUCKQnobLYFYQkOI7Ub7k0ObTNrHC
    ikNVAXSvBvU+8CIVkV4X1wwK3kww3FoxYASS4GtsQK0cmy9lc3P4jxQu+XmA
X-ME-Proxy: <xmx:IOoSa0tmtllMPseFieU1c9tPeKnCDwhikXJGhZY8G5LQS2QmhT4Kjg>
    <xmx:IOoSax2kwzM2vXcPYZGePiebxaCKpj8F1Hlts-XUR7pTqa4BgvvwuQ>
    <xmx:IOoSaw78NL9Yszwh-doO7SVl3pD3nDM9oxKKpaijdhPrRNJTh2y1iw>
    <xmx:IOoSazOXvSKQNR8dTnaJ9MEN29IWsuusN0eUuFCYXUEsfSs6ZR6dcw>
    <xmx:IOoSa0E3xFgLO9xtZ8bfDHvty3dbjOZXBPJWOsSZs6oKSm-svNx8t8WE>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 63AD0F60088; Fri,  4 Dec 2026 11:28:16 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AEKH2CvLZZlN
Date: Fri, 04 Dec 2026 11:27:37 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Oleg Nesterov" <oleg@redhat.com>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 sched-ext@lists.linux.dev
Message-Id: <1796400641.3.26376.2@kernel.org>
In-Reply-To: <axLb_tZ5NJfIFrkb@redhat.com>
References: <20261203200612.26376-1-mason@kernel.org>
 <20261203200612.26376-2-mason@kernel.org> <axLb_tZ5NJfIFrkb@redhat.com>
Subject: Re: [PATCH 1/3] fork: make the creator the parent of an unlinked task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, 4 Dec 2026 16:27:58 +0100, Oleg Nesterov wrote:
> I know nothing about bpf, could you add more details please ?
>
> OK, B, child of A, does copy_process().
>
> A exits right after dup_task_struct(). p->real_parent points to nowhere.
>
> Who exactly can dererence p->real_parent at this point?

BPF programs...security_task_alloc() and sched_cgroup_fork() call them with
p before it's linked, and they're allowed to read p->real_parent->pid, for
example.  The scx_lavd scheduler does this now.

> With the change in dup_task_struct(), why is it correct to pretend that
> p->real_parent == B ?

It's only correct for a plain fork, where B will be the parent anyway?  For a
new thread, the parent will be A, and copy_process() sets that at the end.
CLONE_PARENT is the same.

Until then, bpf programs need p->real_parent pointing to a task that can't
be freed.  A can exit at any time, but B can't, because it's busy with the fork.
The downside is a window where a bpf program sees B as the parent of a
new thread.

(I don't love any of these fixes, just explaining the crash itself)

[ ... ]
> OK, this change suggests that we have another problem: copy_process() with
> CLONE_PARENT or CLONE_THREAD can fail and drop tasklist_lock after it sets
> p->real_parent = A. A can exit.
>
> Who can derefence ->real_parent of the soon-to-be-freed and not-yet-linked
> task p?

sched_cancel_fork() calls sched_ext's ops.exit_task() after tasklist_lock is
dropped.  This patch missed that one, thanks for flagging.

> I am just trying to understand the problem. Perhaps we should change
> dup_task_struct() to nullify p->thread_pid to make pid_alive(p) false?

It looks like that isn't enough on its own.  BPF programs follow ->real_parent
without checking pid_alive().

-chris
