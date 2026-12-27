Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394967;
	b=UXPvxyZST7i4dwew1NfLUhBziK6P5IqzKlOcye0URCeq8A0wwEU+oTXTor2WNNCtXOcb
	 5THtzLx8t6vxC6Fxtw48yKNiICfhecKcAbEammZvN/IheBzRwKpqm04P++ZqvssKDI1QQ
	 fYgAGW2VqS+XyleAuxfvazwuGxw/IZR2JYS8/sHZBMy3mRFfJ4b+cgWNZgrf45b1J7njA
	 l35wdzcq/DpiTbc9FTPylcTSKlwVw66xgZc8DH7VI3QkFAtPgKrykIrqJ0vsGhI+GMwn0
	 psi0PwD4obCSuL7DFZ4GkvSV2uwY0h+KZdpHwm0X3PEEKkcM87cqqNvI6oz+/VfhVjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394967;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9FKarud05+whMWNJisgfUYmlwPIt6lUazXOW6zAhTf8=;
	b=P6BHdLY9TA+W6NsJEE0IB3z/rjTbBnIZMCg+7eFVocCD0YcSZW4qij87gbRKYs0uEpgj
	 JwPyrRXR9xMuRssMjZibm8Omux6vdoSaaJElGGVVaFPKK0gWH2A7d7/TsAd0J7PlAaVW3
	 qanZpjUs8+lGdzLQgmSDjkolcEeYpCHvViiYLgicgs2ktdr6bPrapo1lRSi5jHiFi/d0/
	 HiCggZuAsSVV0ob5nV+avcfqaDzcxMIo7MnWonKtYPaB8t+4Y9/LPBtBzM6pAYIlz7K3C
	 qVvNx/J+1Ss1iTSUgPqlHz0Eeell/7OsQZ0gHgPcEH9I1EEe5kPpk1sJKdzwR0KU8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b1h69ppG;
	arc=none smtp.remote-ip=91.218.175.133
Received: from out-133.mta0.migadu.com (out-133.mta0.migadu.com [91.218.175.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155D6606A31F
	for <sched-ext@lists.linux.dev>; Sun, 27 Dec 2026 18:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 155D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b1h69ppG
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=pw4jgUy620GHbzRkhexGym2umMXT2S/rZ4JahFrFxI0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798394964; v=1; x=1798999764;
 b=b1h69ppGMTYI3IvW4ry0BSG9nwnp/q9nDZ99oUZK46CsdG/VRAW9nsYMBiFlYNrnLtTvoGK4
 HxmSW81Eg0pmTmGlfG7zsmY56EQu0S70wOx020jOGKt0teA3G9W7YKF32jNbYqxBG0lIJJr+6mj
 J4n4az4SxOiKUbSadbRWbg4c=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0082ed77ad25859b;
	Sun, 27 Dec 2026 18:09:23 +0000
X-Mizu-Trace-ID: 0082ed77ad25859b
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH sched_ext/for-7.5-fixes] sched_ext: Update stale rq clock after ecaps sync
Date: Mon, 28 Dec 2026 02:08:41 +0800
Message-ID: <20261227180901.5081-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ops.sub_ecaps_updated() and ops.sub_child_ecaps_updated() run at the
start of a dispatch and can drop the rq lock. If another CPU takes the
lock meanwhile, the rq clock is no longer marked as updated, and the
dispatch warns when it charges the running task:

  WARNING: kernel/sched/sched.h:1880 at update_se+0x325/0x4d0
  Call Trace:
   update_curr_scx+0x28/0xc0
   dispatch_one+0x4a3/0x870
   do_pick_task_scx+0x1bc/0x430
   __pick_next_task+0x142/0x240
   __schedule+0x145/0x18b0

For example, when CPU B kicks CPU A:

  CPU A                              CPU B
  dispatch_one(rq A)
    scx_flush_dispatch_buf()
      raw_spin_rq_unlock(rq A)
                                     kick_one_cpu(A)
                                       rq_lock_irqsave(rq A)
                                         clear RQCF_UPDATED
                                       rq_unlock_irqrestore(rq A)
      raw_spin_rq_lock(rq A)
    update_curr_scx(rq A)
      assert_clock_updated(rq A)

Update the clock after the ops if it is no longer marked as updated.
Otherwise it is still valid and a second update would be redundant.

Fixes: b81a6c018cde ("sched_ext: Add sub_ecaps_updated() effective-cap change notifier")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
Reproduced with a root scheduler that dispatches to other CPUs from
ops.sub_child_ecaps_updated() while other CPUs kick the CPU. It warns in
3 of 3 boots without this patch and in none of 3 with it.

This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

 kernel/sched/ext/sub.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 8850894ce9b2..863842a8342b 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -1314,6 +1314,10 @@ void __scx_process_sync_ecaps(struct rq *rq, struct task_struct *prev)
 		}
 	}
 
+	/* the ops may have dropped the rq lock, which can invalidate the clock */
+	if (!(rq->clock_update_flags & RQCF_UPDATED))
+		update_rq_clock(rq);
+
 	/*
 	 * Losing a cap can strand already-queued tasks. Schedule a reenq scan
 	 * to move the now-capless ones off the local DSQ. The scan tests
-- 
2.56.1

