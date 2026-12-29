Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798522414;
	b=V74aO6FkKaR3h/vkVUJF2+qAUvOC8434k/ZuBFlKKochxacmQt5v/Vhph7wKq7CANIL2
	 pXSSsVma1A+w+PMVKyuJPLI8LC8SwB37Z4m60ibcFwuYdbB0rLHd8/ZwReEmwycR1/Jus
	 gGXyyyZYJ7+KTHlRNTXb8j94HTo+qb0rrxuzDeloptO35BzsA+0AxiPDuDxJ37Th6aAlZ
	 nO6IUmZdw4C9PkJiUGC4RMtg8igAPJESabDMzyrAw5TOWkTQ/9T00L+pbDGuNN0g4HrIQ
	 h8qmTxUyke3kajfNEsP9icVmmfun3SZAFMPcXOp806CjZKu79dxRJurzahBY3KErZug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522414;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:Feedback-ID:
	 X-Zoho-CM-AccountID:X-ZohoMailClient;
	bh=JT9QViNuRFc6MPMfxLjfW8FAZX5K20/i+lTkHKLa82I=;
	b=WwCV/tnvMZd2IknDasFBG5a1iFtBNr2wTtxcdf7oUsjrxXEauZta1ZGjuJ9BKjf3nsw+
	 g5SE9WmSnAji4b6wbsfOMbPSrHQdXBGDLuEkGAbO5eSvmGIDnwyvkUHWTpnZRK6BkGUzu
	 lmwwzC1onCf/uItc6YKuxZ2dsKwaUnX8tHae3WB/cUDlRt3biAdOCs5fmV1i8jTMv16VQ
	 cg4UIfN+CJeaCHu99usx9CJQEYTH4VdPlHJLzzNJzeGpoD2DJYWRumlNwOiSezQ1CS/w3
	 /eC9oqLKqx6abglmKq69ypK7UIkUjmwXZRzArrkJxyYzIgk3WR/X4DqJ9qau+q0R/CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=O3atAEIN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.92
Received: from sender5-pp-o92.zoho.com (sender5-pp-o92.zoho.com [165.173.182.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3702606A330
	for <sched-ext@lists.linux.dev>; Tue, 29 Dec 2026 05:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3702606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=O3atAEIN
ARC-Seal: i=1; a=rsa-sha256; t=1798522392; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UGbOrgwvUy4Me8AGWLaG/Jtxj/pM/xfqKwbnXwOH0K4OI6xkqprDYf6am0MEXxKtG4Li4s9YqnLJQSk05S92YVbowcOekJ4teCTZOUaE6pr3OjDFfvQ2OLY6dArt9x5NBvirSmkvjHMAHgQ62qK/7BVVsaKb0tU+XL+FoeHKduo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798522392; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=JT9QViNuRFc6MPMfxLjfW8FAZX5K20/i+lTkHKLa82I=; 
	b=Nr4TDK/PQagBwoejZMenMhdEf7bkQG215jDSm7Lb/xb19v8LQevesfbQS6FteTcJEzSvr4x4OL7dsrr87aCCWPwSH8hWG5YO9ENRdwLFY3hrS1IxSZNbjgYKVurAPf44IWt/C0SG9w2x8Y3V+LqnlFdtwY3Vg5gnVn8Urr0LfrU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=kingxukai@zohomail.com;
	dmarc=pass header.from=<kingxukai@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=O3atAEIN2nvRdebuoB0mrIESu8TxmWq+IGx2154g20wa+QEYIN+cJZuOj9NLKuDNKDEJnrAseSI1U0Ycewc6ClWIiJkfZeH+onyAcsQOE3+tf3liSJG25BK7uaP6fxuQIe63R+7wxIChbQlBIU+v5/KQlPE5xIXmUAPljLG0d2s=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=JT9QViNuRFc6MPMfxLjfW8FAZX5K20/i+lTkHKLa82I=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798522388597194.3419634597517;
	Mon, 28 Dec 2026 21:33:08 -0800 (PST)
Message-ID: <e2826dcb-ef0b-4553-849e-90856939b6c8@zohomail.com>
Date: Tue, 29 Dec 2026 13:32:59 +0800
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
Subject: Re: [PATCH RFC v4] sched/core: Separate task selection from donor
 commit
To: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>, John Stultz <jstultz@google.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org,
 Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
 Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>,
 sched-ext@lists.linux.dev
References: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
 <20261229031240.2368545-2-soolaugust@gmail.com>
From: Xukai Wang <kingxukai@zohomail.com>
Content-Language: en-US
In-Reply-To: <20261229031240.2368545-2-soolaugust@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Feedback-ID: zu08011227caa84ad2113c9bfb3ff02b2d000000da4a0bd4d5e4a9332e00b9616e532eaa2248f1aff035b2c1:ZohoMail
X-Zoho-CM-AccountID: 2ee5dd3c83366259b2ba1e9826250ffebed1ef2dd213857d649ad25aba73b429
X-ZohoMailClient: External

Hi zhidao,

Thanks for the detailed review and for testing this.

On 2026/12/29 11:12, zhidao su (Xiaomi) wrote:
> On Sun, 27 Dec 2026, Xukai Wang wrote:
>
>> +	scx_set_proxy_idle(rq, prev_donor, donor);
>> +	put_prev_set_next_task(rq, prev_donor, rq->idle);
>> +	scx_clear_proxy_idle(rq);
> This drops ops.cpu_release() when the picked donor is a blocked RT/DL task.
>
> Before this series, pick_next_task() called put_prev_set_next_task(prev_donor,
> donor) before find_proxy_task(); with prev_donor on ext and a blocked RT/DL
> donor, put_prev_task_scx() -> switch_class() invoked ops.cpu_release().
>
> Now proxy_resched_idle() puts prev_donor with next == rq->idle. switch_class()
> returns early for idle, so ops.cpu_release() is skipped and cpu_released stays
> false. The retry starts from rq->donor == idle, so
> put_prev_set_next_task(idle, donor) runs put_prev_task_idle(), not
> put_prev_task_scx(); the cpu_acquire check in dispatch_one() is skipped too.
>
> A non-IMMED ext prev_donor with slice left gets proxy_put false
> (prev_donor != donor clears SCX_RQ_PROXY_IDLE_SAME_DONOR), is reinserted on the
> local DSQ, and scx_proxy_reenqueue_retry() only reenqueues on nr_immed.
>
> I might be missing a path that re-issues it; please keep the class transition
> visible to switch_class()/cpu_release in proxy_resched_idle() for a
> higher-class donor.

You're right. If a higher-priority donor takes over on the retry,
we miss the cpu_release() notification. I'll address this in the
next revision.

> Checked against tip/sched/core 1cbf1dad77b3 and ran 7.4-rc6 + this series +
> scx_simple: 12/240 iterations hit this proxy_resched_idle() case with prev
> ext / donor RT, and all 12 skipped ops.cpu_release() on that CPU.

Do your traces show what happened after the temporary switch to
idle in those 12 cases? Did the RT donor always take over, or
did some of the retries end up back in SCX?

I ask because proxy_migrate_task() also calls proxy_resched_idle()
before migrating the blocked donor to the mutex owner's CPU.
The source CPU may then end up picking the original SCX task
again.

If we pass the selected donor to switch_class() in
proxy_resched_idle(), we may have already triggered
ops.cpu_release() in this case. Any re-enqueues performed by
scx_bpf_reenqueue_local() cannot be undone by a subsequent
ops.cpu_acquire().

The same concern applies to the pre-patch ordering, where
cpu_release() can be invoked before proxy resolution even starts.

So I'm wondering, should a temporary switch to idle during proxy
resolution be transparent to the cpu_release()/cpu_acquire() pair?

I'd lean towards skipping both callbacks if SCX resumes, and
reporting a single release with the final donor as args->task
if a higher-priority class takes over.

What do you think?

-- 
Thanks,
Xukai

