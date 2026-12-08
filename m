Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765310;
	b=wviXcwJOH4b/hopqegRmBnFz9/IYnpIE4IWVnI+FW4eTYlA/d8XuaNZeH6dTX0fnOnUM
	 eA51N0tMDd5sifg4glHSKpf2nDggdIOVkPmL50w47n/Tj83mRBYZftK0MGnmG0eBLCcPo
	 0gUjkgpMBIcjlTfBpedXcN+kcM6jveVLsN64YX5KAek1/92C5va4DWiXamo9fpUEBEupO
	 fynhNzdH+e5vtIbBV8slcEUXQOkk14cS/Bo3NYhiOT0O2YIs390whlN59yC/0iHhdeCes
	 3JwMSZuS5bYgOcoX04OAv74y6y/E6AqVnzL+8/AlUqFLS/RBIOUspSBxGtiLrJ7RfTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765310;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=tnIa20wDSuzO5C6ExBReFixA+xnq4C0j6BJvYY3Oflk=;
	b=rTDqSROhvi6oyOmHdF/NkIms0EQKNrOoO98u4NEWjEO1i1SKm9dh2S5c3qOPG8AZO0qS
	 h4UQzre/ErhixGXtJCG7cs1IOdGRHc0hSbPGHBlUCSYX0XLwcPOPaE2SanccY3hGH7Scb
	 9B/7qihqhmf3s7v6/qRbTlw+vLlzxZsL6jHGJjwWotEeB13A6/n3DWQBnk25RX3Zcptdp
	 6pfnLC2szKqwQxRhuQiTa3FPyRqfgphL2wchjxJA4cC57ioJJ/7jJBDmhyB5acTXRAyGf
	 7k1V3wR1OPbgLf1MhRJSQfKAIkxccFlXAEqnbIYNFySRPQK5OcTPYrLQJ+KV00ux8rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mprVmFPK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F54A606A32D
	for <sched-ext@lists.linux.dev>; Tue,  8 Dec 2026 21:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mprVmFPK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C951F00A12;
	Tue,  8 Dec 2026 21:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765310;
	bh=tnIa20wDSuzO5C6ExBReFixA+xnq4C0j6BJvYY3Oflk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=mprVmFPKaFr9oi2awaLkK8+g2JleUV8hMcceeQfg4RJI6ep0qboc01w6spVIIHamY
	 j/c2D50OadXnEt9g/u2WmeOcWHU7KJoq9+vUlSsTBpuZtU+Ui5KN64Xv2EuX3DzjfK
	 urq7Rnj4gltgKZlZDI6wofG22cvlb4Ou5fG7r4F0ouEiYWVeF6DpTUCU/P0ev1++yM
	 shwtuFez4h3kEsotit8N9W4ZkkLrEn5kAQ3ZFwVAkZp5zENBMjFzX4gIDBDpWsrmpv
	 mGCR58og14z0kBOeZdIAceWo28Q9+sq/xv2FuKYX8u/hmh1qwExzkzpqhm4mdAkoGT
	 1o6NfCmWEPLDg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 28E12780043;
	Tue,  8 Dec 2026 16:28:29 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:29 -0500
X-ME-Sender: <xms:fHYYa_3UPs08Fbq4W7W-KjbcN3j8lrOu6qAdNVxBxq7h0s_WLEV4Mg>
    <xme:fHYYa47R5nHcqv81k6rbzjqMTZe86mEwLzGm_lY0DOgZCeR9DP4FCHfiRRn7Gb_ax
    wjgTup7ej-PoY-K21rKkYf4NnPqGmtdjXh96CCwQlKS63ofR5Uyelc>
X-ME-Proxy-Cause: dmFkZTF9VP4PPz/tYZOpnSRrn1RPwwCeklsJ8zUq1c7LxnEiliLM40EPxT4RUXpUaqSGQz
    4adNt0PFEipy5bTyR5HtzX3xY+SLNIy17pKYedO13tEeDo5nwTyxfS/eDm/8dx74ez6tGq
    5lHkVKG1r5eS3sEkh3XoVaFjYUNO2bbOytdiYx+/C3+QrF4kk0fLXKfcrPBHjD7KZq4ntW
    HMsPQgrdGcenfoVsh85xXhbHYaUx7XRxbEcM78g2RtoN0F8+t2CTwufKX+FU/TcQNLAmXJ
    lvRNIS8A2DJZ52QWWuT5iFjHEOUuR/QKYJSXIXBeTYG15AqnOou1Ou57uIh6iMNSW0yOll
    RvVNvDHp+fXY86RdtjE6Mepuy8YWqIRXZ7LZ7OHFyG1n5kdUIgRICWHq/J6SvMmhiAe6Yn
    bPaZIbodp1qjB9k+vCule52rcDL0c5AbhSryksgY4T7xdNrb6kqxv/V6ReGPgR5clNyx+y
    c+xAj9CuMUt6sjqsiZB+3nzQfB6AoiQURvVjV75i3+P9HWPBiLnecC4dLGBMHnRU7EvLUh
    TY3YyMaPUueILslUhujWgWJIyLcucfGZU1a0gv7+F7rtuUsiGpM9klfmB5HyHL0Pd+0knO
    Z+clsGPmOD540NGZXrsT/+ZDe2Q6dUZQNgr8bfq8QgdNXM20cs0OcbFXOX7w
X-ME-Proxy: <xmx:fXYYa2AdcNTlbNGvLzli5_pZDepi2Bo7Qpg0tDHwhgfKrST3z32mVA>
    <xmx:fXYYaxTLE8SEQzkICAVPlD7bWii5Ab5jgcSGtC8tqVYlSwZ-11X6Zw>
    <xmx:fXYYayefFgHJknB5pUcgVReyNSjiJNsXHJJ60z2mgmW2OtP8BOvB0w>
    <xmx:fXYYa8pjMZnqkh0Hpr_aws6gH50ZO0KBinh82I5N_qaB_QYu8jzO0A>
    <xmx:fXYYa6Y7uZ5YFgHFz0ayyj7pIg-sHZXLM0bDHDmn_qbfj1Iogeqe-kwD>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id CA22FF60088; Tue,  8 Dec 2026 16:28:28 -0500 (EST)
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
X-ThreadId: A62GmMU3vmcs
Date: Tue, 08 Dec 2026 16:28:07 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <20261208195337.14861-4-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 3/7] tsacct: don't read the leader of a reaped thread
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

taskstats causes a use-after-free if a process exits while the stats of
one of its threads are being read.

bacct_add_tsk() reads the start time of the thread's group leader. But
taskstats only holds a reference on the thread itself, so the leader can
be reaped and freed in the meantime.

The fix used here is to read the leader under RCU, and only if the
thread hasn't been reaped. A race with exec can still give the wrong
time, as before, but it can't read freed memory.

Fixes: 0e0af57e0e91 ("taskstats: version 12 with thread group and exe info")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/tsacct.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 48320684c7c01..d8e941674fb13 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
 
 	/* calculate task elapsed time in nsec */
 	now_ns = ktime_get_ns();
-	/* store whole group time first */
-	delta = now_ns - tsk->group_leader->start_time;
+	/* store whole group time first, or tsk's own if it's been released */
+	rcu_read_lock();
+	delta = now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_time;
+	rcu_read_unlock();
 	/* Convert to micro seconds */
 	do_div(delta, NSEC_PER_USEC);
 	stats->ac_tgetime = delta;

