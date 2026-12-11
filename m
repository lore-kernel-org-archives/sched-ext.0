Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998306;
	b=x7sX7guDoFpkSIw+UgrUyt7uFkiZ9GqZb240Qmv5a0bdPHaEQENgBCWwlU/vj6DkZfZd
	 ryRcS7J2Rk+3w/Y2QYKH8u9f0iMB9W+R4DHL7dU7FN+uhJs12p8Zkwvun0gez7ji8n+X1
	 JT72IeeVaES8ypoGXMcKXg0pzHIC7TMLUWfIj2ElZMraguZfLuK0fQDQ9lRBG2881MyXD
	 nYMUk8FuvDHqADjsA9xcAHTVCHh9cIhRbNQSnmDBK9pMJGP88ImB6oqFl/vzYocnZBRAI
	 YEaGKbKyW0Fl0KEnpojR0fVpkUhCn+2rL1vD7lLtVwE+VSgseWKMpCcuF37kwnsspQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QKyo7jft1QAzn5anFDWnuP3ziifYp8/oXZSKwYKaTEM=;
	b=pZVL9f8HAbGdYOt6Vo7MH3BAf8z6Dl4P2LE8Ag4Jzob6iejzHV7pLaLU1T8dtCtKpZYD
	 Hw6TAp6OrAkL/aqjnR+uFiTZLZ7731zs2gGa1Mw7JXWLomuxi3M8d9CenxMdXNLSMXxeF
	 wRVcviavvPDsfyTDNdmBoltHIUGZnYlzIKQP1sJpLEbWxrAjjYW9CBM7s7ORJB25a4KJ6
	 nA8lj37XY4edtIRe0K2nzB/7KtlWrEmAWXwxNeHwu28GVyW11Ub6VkEn7S2wRf2I1mqZq
	 4ScWt4qyYROYibSk8Jm5d+ULwJ8oe5lsoLVClFNj2XH/pOmh6OrBoleKHLGZSBuKIig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Gu0YY9dt;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60105606A6BA
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60105606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Gu0YY9dt
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso689608f8f.1
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998305; x=1797603105; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QKyo7jft1QAzn5anFDWnuP3ziifYp8/oXZSKwYKaTEM=;
        b=Gu0YY9dtIJFthiC7ys5MN+sWIH+q/cnsbYIOrn5ENmJgFGnVjeXlkeMWwdHDE1Cv52
         YPWF6lQsbUDw1LAukeoy+DKh4nDe8qZtht8XjW2JF7d6OdK5wb+H3oL67w87odHlVB5P
         YgWpEjrEIPKg6IXkzhXFbceObklbYEzc/p75KD/+FhdlAvq3Ikwy022YveXw4lYKlbgr
         la5rNSm+UAHwX3gwn90iqMAzMy2969Nw1woYloy51ffEt+6rukTL0Rfo0W7UdqICCEZg
         XVWFHJit/Ob2RHPzecLHKtgWdIVN5jEzaF/Pguntn/6hDjVQFEBRvluPikTN+WFY9+y+
         sMQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998305; x=1797603105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QKyo7jft1QAzn5anFDWnuP3ziifYp8/oXZSKwYKaTEM=;
        b=1pVl8lZjolYMpjNDh5Dqr1YTc/NfqeVqQ0Tl/aaEToeVkO+6PdJGWOXkmx9m2TcswV
         GNrS6dw/Tpbm5AFdPUBu8bHjyMiDcbHgEgTW2tJ/TJNlHK4t0cQ8Y3qp+2r1eeQEhEMF
         TX2PArx6utdMnWXZRuk2+GR99v8BD3WrFA2FcHbHCOEd/oB+9hqq1iu922WS9wvkkd8L
         J+pPkR38n8aj8Z1CfqvavQJbGOKFc9Co/jACfDto3c8GriQcnR2q7XbP/wJ3JGWViZE1
         2PCyE4y+BY0qMtigIMFDrOz7Q7FZGERYUhUrHQbfgIIinoab1zmCRbNMhK6o3q8joybH
         T9Bw==
X-Forwarded-Encrypted: i=1; AL+hErEhCd0wsw13jbg9OH2AuP2Ze7493VEMmhkV054kaP4hRe/X7Wx8v8lViFqAQvDDJ3Dt96j/kQ69MZQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGdK2LVkJElUYkFoozzRr54KPaTptsJACXGO/vi18eeg5N+j+yB
	mUyWpVidXIR9X9CR137ItRV/35OBAn1EKk8Acl03DGR2ObXJPGMit3VYk+RecQZx/CM=
X-Gm-Gg: AZFdTZerXbDRv9B9slHUZC3AJCkEDy+DGzVH9RYJb81q6kobiUMhVVUhjs577y4amzv
	vA3YWr7Q6VAvJLWjj0Mo3WWatSMJ4HSv66DUbw5FQOCDSbVxbsiM3X2XIrV0nWd9viJLwV9+exw
	3DjPKgGUa4QxEvK7x3QaL3ROQc+YO5NBKG7/WsX0w/ZAoN3qwwHR1gOIhQq3OG5w6kjknTzYrBs
	FHUDvOum9SWfIKtI5hl/eJ+akGxoo1AN5Gv0rVZhUxsd0v99wX7gnCxJAr+9X+Glx1sNZmHRsZj
	y3nQkn3trtoBeAZuiyzb6/kBWsQAuwmiGvNAC6njSYeSt4hQTbrUPn5Owznd7KDabAAs8tCD78b
	rVIl+OrZmfLoVEC46Hr6esAZcdkB73jCt/KLrscpR/LxGDw90U0HAmec3BRWzMB1F0+Kbf5MzqR
	LjeQnDFZthnewnRFop94G+72j0hEWgiam37eogHPotq1V4wRqXp6pS9vpt9tUrA8KUBNbohRFem
	yaNQAxY6miE3oRCp01L98+5d+EI8mNeYhgRil8t0UjN2rTjinxfcvMACdqUwraBwEi/Yw3/eV9A
	lBLv8htCCuacuxoBdysyL3g52BuoABlz0f5yZpJp6kJbVxG5LypHQkgQoRn4XM8JDOU=
X-Received: by 2002:a5d:6507:0:b0:4bc:5a78:9d9 with SMTP id ffacd0b85a97d-4e33ff9d072mr3581048f8f.55.1796998304802;
        Fri, 11 Dec 2026 06:11:44 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:43 -0800 (PST)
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
Subject: [PATCH 13/20 v4] sched/eevdf: Try to push short slice task on a better CPU
Date: Fri, 11 Dec 2026 15:11:11 +0100
Message-ID: <20261211141119.1442608-14-vincent.guittot@linaro.org>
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

When a task is put back in the runnable list, we check if we should try to
push it on a better CPU, i.e. when fair is preempted by a higher class or
the task is preempted by another fair task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index cd29f0dc9be1..94f43faefee6 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10163,8 +10163,28 @@ static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct
 	return true;
 }
 
+static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *p)
+{
+	struct sched_entity *pse = &p->se;
+	struct cfs_rq *cfs_rq = &rq->cfs;
+
+	if (cfs_rq->h_nr_runnable <= 1)
+		return false;
+
+	if (!entity_eligible(cfs_rq, pse))
+		return false;
+
+	if (pse->slice < cfs_rq_max_slice(cfs_rq))
+		return true;
+
+	return false;
+}
+
 static bool fair_check_pushable_task(struct rq *rq, struct task_struct *p)
 {
+	if (check_pushable_short_task(rq, p))
+		return true;
+
 	return false;
 }
 
-- 
2.53.0

