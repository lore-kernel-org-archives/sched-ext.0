Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574663;
	b=n7z7OJT+f8MXr8pY23JcaXcspIrmMJG5w5Tww6Cc0geKOXGDgypDSXwTYLnnyW6giHCx
	 e2gHJogP4Q8Gmsubf8pqHUDy6K6XRbFvuwH5nUzkrmKT4Imyk0WdVPbdO04Udci0JX9xX
	 iaZ4gAnrwptUVxGwGIEMqq4f+tx/K+ukp1NLqrBSEq2Qtk++slun7WZvYA8zdj6oy+l3E
	 wWFqT0Rht7slYqHiXjXQXgUfb6Z5LnDzs8Apq+iJaHYeKFgSHOZnljvlOVAyWVYd/70I/
	 nIl9bVfP4ibKjMJNPXdxwaNgEL53oF2Tj9Iwx83uJML7XM6+TJXTr0HIrvpnDka/vTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Comparison:X-Evidence-File:X-Candidate:X-Verification:
	 Content-Transfer-Encoding;
	bh=YaiZfj72uEMumFANvKMe/M0LU6VsJEsb87BF5JdeZ2g=;
	b=v2gCTkATWhbd34vFnF5Vu3tFmoZVskLNagWNB8LjzuDJuCCDy+YrDCyzpllgAa6Vo636
	 Yn4PbjQAMPkV7TbUyJw1MsPEf61V4siBBHd+IpSJEHKBrRvSM/VqmdIQJDCVFJG1RBSyG
	 uImCR+76JSuqDK6ikw/TpaHUbMDfgq0+NYVCiWDzUlQoeLvQdSYckoDSAoBcKMrGBuV6U
	 4476ou5Ej25ZdqPVH3AKorRk11xw+JEQRQ2pRzvEWSlZeElmBlQetFEsgSnANBHlSbdEd
	 3OAx9GA94KHrOr8/zRfZb4CoT+Ywulr1NC4qyZf2YhoqNIV64sRYflcQC8vC9QwbT7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSOC8NNy;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF03606A31D
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 06:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSOC8NNy
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f533bc59c2so10453805ad.0
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 22:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574662; x=1798179462; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YaiZfj72uEMumFANvKMe/M0LU6VsJEsb87BF5JdeZ2g=;
        b=eSOC8NNyHO9scpJwR4Wcn7vmo36ffYyFKhsaJYHrdViqXq92bVDQalXpby8FOFKzSN
         SpPNGYDNCsbER7s6HmKBTqXMzTDmP/jNc5ltB59l7oQNvFqBCovH50hCGTRmJ+zQ7SiP
         gJlZ22LQW0JM5KEm1sKtvSGzvWBgOOKpJp1ZJjhMMq03ptDinoOssDnI0WA91tX2/G22
         T5TGS3TIqhrbCDNA8hmNu+ix1s5mea4TciiwBe6IsNkFk3Ojm4SS1lzPtelyfpEg2CPT
         YV56EdUCHkjhV+mc5x5e+HjHaGVPdlGdW7UHcJZBzwRec9cEUfA7kC5UfHXRqQpVxUF5
         lj7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574662; x=1798179462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YaiZfj72uEMumFANvKMe/M0LU6VsJEsb87BF5JdeZ2g=;
        b=UXTK1L5FvwYD48UmheQwz24wWFqGWIwi6tkgiiJ3CdYDSOWyMWNO+mNfgXin52Vkb2
         FrJ2+kgTqzOPpuBZM+T1WssddiZ7SpGIQrWZiIsFqPmN6ZzTTJXQ6DL0KKyXGKzsqo0Z
         jVWwlKUzQ3b6iIwi9CYbMMgWCLLF1yn0W2d6V/PAqQ5xitTK/5uxP2TIiMy6PBCoD/gV
         CaXYXQU33aawULqI4nnQdogbwRNsSRjcc7dCyuEy7g3bOSESv1ea/XzqB+ovL09DmK2r
         8bii9WawRtVZKDMUdYPN0fvk77BG063HFsV/X7XUTKmQvfgiOlfwuyuuyOIjSNB990zO
         iYOg==
X-Forwarded-Encrypted: i=1; AL+hErFbbQ3skPl+6PXiWWUelp2YZQskC+zqPk+ehH62WKxeqJBAOCNTe3Jn5EjmS4pS+8mgYAds36N4OR4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEHKDzH2gp8FQzA7QelDdi0mLPYj/GAiftA26ft8uKgo2Ujc6w4
	H2L7CAwfO9lP2BU0s+2+jbPQLqLmT4rGv0N68II4aizhdXSqW3rma9R/
X-Gm-Gg: AZFdTZdvI8m3LdMEKDjhr0rBL7ybX1sT5Wt3rhU9omJToCd07qUsvfZsp6/6OYxEiC0
	Or1n3gU5K4U0cRgVZ/ksC4ax5MaGCwdxUYoQ0cMBrUIwF4lw9LBubUHTitSNGj7TrCHyI2om/U9
	sLHiokDWmkQ6n8anYk73Bhip0VOZc+vwQw0WSJNnkyBDAxAKwTu/8RwpFgGGcY6JiSse8Jm6PN+
	1LfEGOakr6YpSUZpWMfHJLyBniMOK8sNrbru6NTa0obF5VdeO0teJqS8Do0bdaJ4BqQsTbUnOF8
	2ci9euOnQIYvCeZd1X4qldZBlP1x/+WgB27+KdG3E15VbctzSEBe0sCxoL9cVnRQvxvMtOS2B6+
	dC8pa8wrJFqZherPqFrK9VkGL5OgR/On52OSAPBZdKOvxDKtCrG8xfW5vprh2FPPMoQAXW/FJli
	iPVh0PxcFCTjH6EMvTKWVcXPNIJXNMt0t2bZHnFAij/nqVCe0EUwjFGSDJzFUuSYdI+G9Wqpj61
	sXmKHDRjyWiTW5RWqEv08u9maOZb++45hZFQ2cUUx7Y0AOv5pJEICRypm0DiZA/G9HVqmZpGlzo
	FhIB+v8OvurGO9DKRDzgEZgMTqV7AzSQ2DSvfuwCEdrNFddk1cYsgI8XEe3r0EOqVADjHakTExf
	fQYpz5nkUAQL+q85BZTnbOfgE+vnv
X-Received: by 2002:a17:903:3bcb:b0:2f0:3c38:914f with SMTP id d9443c01a7336-2f56b684349mr10253125ad.45.1797574661853;
        Thu, 17 Dec 2026 22:17:41 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a58521sm87388385ad.36.2026.12.17.22.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:17:41 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: zhidao su <soolaugust@gmail.com>,
	peterz@infradead.org,
	tj@kernel.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	sched-ext@lists.linux.dev
Subject: Re: [PATCH v4] sched_ext, sched/fair: Flush removed fair load on scx_switched_all
Date: Fri, 18 Dec 2026 14:17:35 +0800
Message-ID: <20261218061734.1513299-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184536.3185441-1-penghuang@google.com>
References: <20261209033523.680024-1-penghuang@google.com> <20261217074640.4124384-2-soolaugust@gmail.com> <20261217184536.3185441-1-penghuang@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Comparison: v4 baseline (822f7ebbc) vs v4+unthrottle flush
X-Evidence-File: /home/mi/ssd/codes/claude-workspace/analysis/unthrottle-flush-verdict-20261218.md
X-Candidate: yes
X-Verification: runtime
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 10:45:36AM -0800, Peng Huang wrote:
> calling __sched_balance_update_blocked_averages(rq) at the end of
> unthrottle_cfs_rq() behind if (unlikely(scx_switched_all())) (after

Agreed; the follow-up below applies on top of sched_ext/for-7.5 (822f7ebbc)
and builds and runs. I dropped the redundant unlikely(): scx_switched_all()
is already a static branch. In a two-CPU vng guest (cpu.max 100ms/1s, a task that
exhausts the quota and exits, sched_ext attached), the unthrottled cgroup
cfs_rq kept .load_avg=8/.util_avg=9 on the v4 baseline and 0/0 with this
flush. I may be missing the fully-decayed cfs_rq case, which still returns
early.

 kernel/sched/fair.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 796ba5688..cd6c781ec 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -7322,6 +7322,14 @@ void unthrottle_cfs_rq(struct cfs_rq *cfs_rq)

 	assert_list_leaf_cfs_rq(rq);

+	/*
+	 * After scx_switched_all, fair updates stop: flush the pending
+	 * cfs_rq->removed entries so they reach rq->cfs.avg instead of
+	 * staying on an unthrottled empty cfs_rq that left the leaf list.
+	 */
+	if (scx_switched_all())
+		__sched_balance_update_blocked_averages(rq);
+
 	/* Determine whether we need to wake up potentially idle CPU: */
 	if (rq->curr == rq->idle && rq->cfs.h_nr_queued)
 		resched_curr(rq);
