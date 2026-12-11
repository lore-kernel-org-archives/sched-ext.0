Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998301;
	b=i845sd1mEVJFZfM+0NNyY/a21HfeHeymjSq2CxksicJvfvlfZFlpcWTP8RtnQhBY1NUJ
	 YT2JuiKZjeh7guhxlFcau0miyn40uczzu+htDtQAilQ7VKpcwqLa70R8VCqMb4273/Mcv
	 jVee7mFAJwbde+PQ5V4AeSBQm3Vs0zIy1ZZ8VmhuJdxbfP0Aq/syftCBO2/lyr09KkxSr
	 SenFcT9DpyptpVOvkkvJ9dMSzpRyHhbyde6mELi5+E2x6HLZw/U8u4WCSAzHyBCnFBx/m
	 z+QsVHVhMbWS8rwWnQPDnGX6FtAFroR3njGVWGySBXVJDqTs3LHIpYfvv0XvT5rhBBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MNooAzm9gH8NXvF1tA0tN/qevivkbUvb2uObTf3zrnI=;
	b=ylLcVx/CvUwmv14MPon2QzMLFpl9BwT/wHBv7JI76Zm04bVCbhAhPsqewvcBC906Yhpx
	 XfpZ3Ad3HdeQHumHH2T0ANBrb6efbBwsb80s345sOPa6GWNRNIMFCjd8YzIA2Q40Gh4qQ
	 ATJuOTZQApB9Y8qnzSX3t4fVcpGqox9SpwL/00bBOQgohDBjhr8ssEBhEoeUtsUA14PHT
	 uRlMTQz1XNcFWE7VxBXxa9iRT5kyqo0G2u8br0A5RmdulF9jGs4uLLxf+w2fVjWCmdl/l
	 5c0/6F6BlD+B4CaeE6FxTchlZPutCmT4s9x3AP80c3t5cT1lwV4TthJtLRTgosZ18Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="FHfW0E/H";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB3460A382D
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB3460A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FHfW0E/H
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e47347279so568422f8f.1
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998299; x=1797603099; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNooAzm9gH8NXvF1tA0tN/qevivkbUvb2uObTf3zrnI=;
        b=FHfW0E/H50D48uKC2F81wI5xJtOF8WBJK/ggI6InANG8IFivJXIycglE4vVAM92sV1
         D2koG/fvCYSjpNCt2Xmhpy9SS75DT9hIqmNT8o/mQyDt7lewnLO7uoKOxxYszHq9ovUF
         rB0KZPXp/DTTzPEKi7Qo8plzdFpEF/RI8oAbboNMJT6ZIKEQMagBGVOQ70QZW3AOnSB/
         TDwwfS8URpR8QKJ1gZMthgFhNX1YvJ8p5vP54/5LEP1IxgrL9cymxQpWtHkUJa2UmR3b
         W9CKbBx8ZRL3z4zeGfEEEh67vFmW+bfEYaGn4qoPxVnvSB2ZvoCa8q5utKzJZpogFezF
         oWTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998299; x=1797603099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNooAzm9gH8NXvF1tA0tN/qevivkbUvb2uObTf3zrnI=;
        b=hAHNX7eBAffo1yfr55b1BmdmSRlVuoAV/jghxkPGSQlFlCYX0MDudbMafTAnCZqOj4
         l9ssYJT59vI4YjELT6sUm7MPtDcs+WTWRUsGWqpkpc/MKSt4Mdn8u2aqSUepDKmXWQ/H
         ooOUL0FBRJKp894EBlRPQEwL1z2rSE1yL4vWHkgAImsgPqYtCRdnIAW/ER2EAyPAvVsz
         5O20Ik76jqLIINYh7lLgbXDE3sdNi8mV4shD3ZiljmMQiJtS0tEkQ8WvwI/V2OMkJQVd
         i/x4ebmlP/Iwvsmk//+d4nuf4sGoRRBcO2AxYYF6+Ut8Ked1OtM1tuGelAGc462h+bjE
         0AaQ==
X-Forwarded-Encrypted: i=1; AL+hErF9JLl4f3nh2e8XKPD3b5zy3rfYNZXvOm6AmRW9HjyL4Y2j6/LZ6WG2k7VQITWjJBWEdtGYSr0Aks4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEVsEjGOYE1OnJB2mwQPrpGnUiIOCZKkguP3Agb4IvvuCP66OMb
	zO40GgKU+h9A+hnAnisfwhzLOW6+f3zBvDncqJFUtHLI659TM7J6jnftjrCO2CE98hY=
X-Gm-Gg: AZFdTZf+kq8HU58riGdRjafmiCmWhRfclRppdesC+fcAUGzcXQ0kBygvUim70/jFwmF
	jyYyUZR5F/MIl9ZlgzO/brf7+217C6yca7DcI+HVNPHKtPdAhZln6lRSidLs4CEJIa/MgQ4MXtB
	JvBGI6z1C8C+x3vDU/6FHQ92GEBPWvyV8/X36niOUhSvh9+VK/X9WCbnN5fQJz1fGavOMJhfJVY
	5cv9AJI7qSNUx/pYweQ50Gc74r6m5Tby+DP/VRrDVKNh2QB2TGJrTPrmC979aGs9W02mCG77gj1
	HHC0nkOOEFnTxE/DCi7qBFItGE+ojQFVGcxOWzwcbHLUOQW1FOgBbNdHlgxScvIDhHV+LtKU7OM
	OXe3w2fNL11f2I6Cg6tZIYlcp0SkkZmgtHxjM29T4bhfXk/xMI253uukk6/eLpAm6qJS7hseWrG
	Qu0t9mLqLQ8Gma2133PBfn+WtYIrvkh/R9JDPfjDEmmdn3Cb1dIq+78ElEkEHTOOBRRqB+juEU2
	4Q4U+klXHzjZWM3IxBFbgch9sR/AbnLSnSVDJJm3Di637uKTXIcABZ2KqSZhhZileZdjU2LX2e8
	8kHoFYXsLkMKaKnJNudsh+J/Qrtr54JRqhGO4TScNJsdug==
X-Received: by 2002:a5d:5958:0:b0:4e2:157d:9ec with SMTP id ffacd0b85a97d-4e3400963f0mr3359870f8f.43.1796998299132;
        Fri, 11 Dec 2026 06:11:39 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:37 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 10/20 v4] sched/fair: Support not wakeup case in feec()
Date: Fri, 11 Dec 2026 15:11:08 +0100
Message-ID: <20261211141119.1442608-11-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

With push callback mechanism, select_task_rq_fair() can be called for a
task that is already enqueued. Take into account this case when choosing
an energy efficient CPU.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 018e8103a157..00cc24580325 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -9633,9 +9633,9 @@ cpu_util(int cpu, struct task_struct *p, int dst_cpu, int boost)
 		 * The additional check "current == p" is required to further
 		 * reduce the race window.
 		 */
-		if (dst_cpu == cpu)
+		if (add_task || (dst_cpu == cpu && likely(!task_on_rq_queued(p))))
 			util_est += _task_util_est(p);
-		else if (p && unlikely(task_on_rq_queued(p) || current == p))
+		else if (sub_task && unlikely(task_on_rq_queued(p) || current == p))
 			lsub_positive(&util_est, _task_util_est(p));
 
 		util = max(util, util_est);
-- 
2.53.0

