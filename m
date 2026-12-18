Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615656;
	b=PTOvZx4vRp0krTnbRZNjMJyB6wqWQPFsTkIDRkN+L/Iph3P+TdGpVc2ly14rjW1JNQt6
	 Z5mNTY+Rz9+Dk2xKZXUk6n4jCiV9wSZZkvPmVeHy+IjeJ+9jh6McDTT6kU50tJGjUEsWj
	 F/NvsHJnmSWyrOc4+ej2cDeiXnp6KzXHD0mAWqSM9en4Js+TOEeIiKiCLMoEPsuVNp1Ip
	 2SDqJfVX3nZVxvB9csEFEQsKJpYHToV4MsVFWBWJ4HPB/ZPL+OiamLbfQ/pogl6cO6Jhx
	 71yEvQWe17mKvk5CQtsP3QDabn1AP9DWpG8DSrpXoQaQ+Up0av5BhmYUPfXhouRsPDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615656;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MFB6s5umM9v3saWICdYzmd5axH4wBQy7jZZYHopptp8=;
	b=mOTqOD0Ep1x3PYFes4XZbEknkhozEHp7z8tB28VCH13uGL82nf45lR9uB9ShdnftiBLS
	 Qu//q/EOFJvkvE45eLYZE+8GhqI+4+4j09GNgxkqN1cCWys17tE2o7ifPfJRUxd1vPESw
	 +IK/6fU0/i1RBT4Rbql3HLi1bFLILxQhX2rjUVaij+/SMmTR70nLBrxd587otZ9T6yvDD
	 eyvoWXl8+1rYdydbowe/t92W2bprh8E518945bqd0LBBoQnfo0WNyV0+mV+jyV9g0m7gN
	 iBYVDka9L7OtUtPFZnhfuk32uhoa5LKPOPTUVBeO4ukc3Hw9h0GsysCdHpeiKvOvC4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVooaAgq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43366606A32D;
	Fri, 18 Dec 2026 17:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVooaAgq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E769A1F000D9;
	Fri, 18 Dec 2026 17:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615656;
	bh=MFB6s5umM9v3saWICdYzmd5axH4wBQy7jZZYHopptp8=;
	h=From:To:Cc:Subject:Date;
	b=kVooaAgqU8AfyL6lI71phKv9B2Rfv6iYFUtkwLNbBJr8EB3Q+hDK2r79XpO3KXnQX
	 XLl/adxx75pepLxQ32BZ9mdOqSWP/3JgcPycpNG0e/66KGSV+HuFp5FnHqkpFxrbUE
	 IMdUvAuGl7418Zv0tp9CxuQutmCBqxfBc21V99TWEDixn8RFYZc+zHCGRoeCUiT7Az
	 MffJN0NH28t6FspVLPW7cKhY0HDcDFOJB15oSgXa5m3bH+1de0UbnU6MjZXUY3BHSP
	 tkwRNzkBPXB2WDQ+paph1Q4nKTAM4CkkC+c5NPCBQC8O5qYTKmsNresxKHqoZHi3pD
	 8Npl6avosR5Vw==
From: Tejun Heo <tj@kernel.org>
To: David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	David Dai <david.dai@linux.dev>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND sched_ext/for-7.5] sched_ext: Expose WF_CURRENT_CPU as SCX_WAKE_CURRENT_CPU
Date: Fri, 18 Dec 2026 07:40:55 -1000
Message-ID: <20261218174055.1964442-1-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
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

BPF schedulers that want to keep the wakee on the waking CPU for
WF_CURRENT_CPU wakeups test the raw bit in the wake flags that
ops.select_cpu() and ops.select_cid() receive, because enum scx_wake_flags
doesn't expose it. 5d3b64b97096 ("sched/core: Renumber WF_MIGRATED and
WF_RQ_SELECTED consecutively") moved the bit from 0x40 to 0x20, which
silently turns those tests off.

Add SCX_WAKE_CURRENT_CPU to enum scx_wake_flags so that schedulers can read
the value from BTF. On a kernel without the enumerator, the bit is 0x40.

Cc: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
---
 kernel/sched/ext/internal.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index 9dde434e4365..01967c0edebd 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -1875,6 +1875,7 @@ enum scx_wake_flags {
 	SCX_WAKE_FORK		= WF_FORK,
 	SCX_WAKE_TTWU		= WF_TTWU,
 	SCX_WAKE_SYNC		= WF_SYNC,
+	SCX_WAKE_CURRENT_CPU	= WF_CURRENT_CPU,
 };
 
 enum scx_enq_flags {
-- 
2.56.1

