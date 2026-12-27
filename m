Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333443;
	b=tO82rGycG609wK5D/LYloW7i3+d8iXKLW6CUBs01GkzCFaVfY8tISSQeIIWkDgdkwrdR
	 rXPwzFi1Cqh5Pdd5i5ZrDJwCOBwO1pSZLfVZPc0i3ybbRF8J/Qoc8Y3u741tvvTQKhryE
	 UAtGF/KE9Zg2RGQ4awTUjAwCTMxBHQbpB+nNb1Gukmy3TGxa02FbNmCJCcGLUkZHOCWst
	 EjKgatHlCgTlx7e19IPaM+Tj8kQ+9nrIEsLtAJI0nhauBrPDfL8Bxx5HQ+yktdQUJDrs8
	 oiP+/GwRu0iVrs11Vkc0QLXp6EEMAkAOKoYAp7YEXJX2bgBEtWzkdB19v6aPMh+/X+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nI1mkiwTC2qOKP6mfbatW/Nuw8vTTeQUDiDaJb36gF4=;
	b=kib1T3sdprBAZH8/JvkxJtrrGL4HMLiICHgkdt44xXcqTUQKCUMC89gHNnIdFh2u0tSC
	 AbJ2lEMEBWugAWABgHRbAYwJiftXIvcIWSxXXY+6wU7o1hshlruPZOFh2hpG8NHjE7AsF
	 ulx4vK1b8I0mvBGfXJ6NVBOq5ahiB3p00cyBIHqFCcYMcZMgRIQ8Cc4WlHUl01xPeafH5
	 mAW1/ilvFbSKKB/gYCX4CxQOs2jUkLvmxjR9TdDeP+vl6V18FVAgNtCH3IA+Elj3V0pfs
	 eGHBIvtt/mUAPLVdmDj0MRVVI3zWjPMuNXqK2IS1oXWGPOmgUwsyqLppl78O+j/DM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuOBfVCO;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADF4606A339
	for <sched-ext@lists.linux.dev>; Sun, 27 Dec 2026 01:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADF4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuOBfVCO
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1aefd1bf74aso4144565c88.1
        for <sched-ext@lists.linux.dev>; Sat, 26 Dec 2026 17:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333442; x=1798938242; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nI1mkiwTC2qOKP6mfbatW/Nuw8vTTeQUDiDaJb36gF4=;
        b=KuOBfVCOjMqoB2dqgEqUkBy934wTYoYes0dD8hVDWlEsI18+keX/jAwM32sL6111zO
         785r8hrLLns4H82UxwUgDT7J5ky84ThrcTKmuwNxd/rj8BYCIcMVvaxB/XZ6IAp4KJ/m
         Uo/JkqdvvvcZiR8Z1YTGrLxzuqGEMSfGG6WfOawnaj8/7XzmJCK3l4AH9JC+hpR9UcTV
         PYJitUXhtqFLYqw+9JIMe6OhNZS2uDl5CiEoQJ+MZ+jcdOLQh/yhOYpWs1teWfDb8iFd
         sS6Azd2jaxWEHTzkMCRTJHTJF9vAirFFrZ2jOX9S+m2SdIGtrmo3/6e4pe0E64t7SqU1
         OnXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333442; x=1798938242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nI1mkiwTC2qOKP6mfbatW/Nuw8vTTeQUDiDaJb36gF4=;
        b=add32PhN3ax4nOSPa4MjjEUyB9o9VEsuVK6ApJ4egmz419XW3HDyXfMZZgpiqtMV7f
         JDB9KZXlPdmV04IhYZ+4mqUSkj6ivtKN3j+TTLISAiPhnfFIxWHbYUOgzJHbj+OAYOVX
         Yz5IskhD63YY7vVfOn44n1MmVQAiZHDgUkP3aCzbfnqjeubJANtF83svRMfXGSbEOLeB
         CWAmsiQPkV1p3SZSDu/GNBBQc1jli4F5OnLNABOvLi3Am4alPahal3clOTjDBNuqgLAF
         DzaNQ0EDvENX301ClmPNqgdJKqVK86SnyAHLEpSvL1oIhI3J7aO/GNK+RdwyrYso7J5F
         NiSQ==
X-Forwarded-Encrypted: i=1; AL+hErHGdMGW6iN5LkqfuqDo6mUjp+uqVbiPKowMpssDFPGty9QNptuSlulDdeq3fMkym1eKRBECtZoBH7c=@lists.linux.dev
X-Gm-Message-State: AB4q+uEfDCDCwqkA13sx4+J/9lDbNBR8zzxYlWqr44gpkZNafaceJVIr
	gc3bYflUVc6qC1dEmd7awJXxgumFsFBn0OmeHvYflvR6J+dka0B9eYS8
X-Gm-Gg: AZFdTZcUpc1WdSWwUDvXNl64YWLjt0D+jsmASX/WgGPF9uhzAJzjskbpib7poAoI8in
	UqcnKfVqx5dF2kz332BrMmpqxPa9rHej6CxfuCz6xt4u8KlqZUD7nF+dXvEwqRlOD+MUa2a5AZt
	UEjbBGq+ysSWpWIuQiHmpITd5ZiS8wgxaQlcWDOi37Ebe4HSVRQRDfkhvjyJDO4O7OAXovkjLGH
	7awBIKnvFDQusOMOwcQdWbm0Jj3FAMvE3c4Z6gV3VpHKJnt0c3/T7gvP/RfIeVqDkrSdP8RRmGX
	KFtgMSDu8eHRMvesd62haHcbi18M+U/XgbBmePdwA5pMLfgEoaq+NNAngy1uqxKjvRX3rdhaT/Z
	cNvt88FgJ3JjiTQTfHUIZMUiRPca1b7gnMjBQKxCockoh9olkXCsfrxaIZmi8Wab3+bJAlIg8pB
	pPlMBkM8oQodCYJT9dvFeJJI6z11SPuSH5xNmJQZTo5pGt4sLumXbwsES0Pu/1WhDoGZblgxvdF
	v3dlIS671gDOnzcVw9NBlzOjbXccSAN0tFw1oyVlZwYrboyrV2FDdn4go0LMBcVl76fKMELzo8W
	Rep9GSW7HWiKUO1MPs2NEWKF71bseq7SbD05iEGqryecVpdbg+DCzkGcAftzqGREjcETc0ns9xW
	2aV8fExZ4q1N9ibwrBN9lKv/hucWb3BeiB9ee
X-Received: by 2002:a05:7022:296:10b0:1b7:ab79:3321 with SMTP id a92af1059eb24-1c8b6996b99mr16722011c88.9.1798333442329;
        Sat, 26 Dec 2026 17:04:02 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm77334295c88.8.2026.12.26.17.04.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:04:02 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] tools/sched_ext: scx_flatcg: Document the sync wakeup stall
Date: Sat, 26 Dec 2026 17:03:56 -0800
Message-ID: <20261227010357.231-2-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227010357.231-1-alizademhdi@gmail.com>
References: <20261227010357.231-1-alizademhdi@gmail.com>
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

On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
waker's CPU with @is_idle set while the waker is still running there,
and fcg_select_cpu() then inserts the wakee into that CPU's local DSQ.
Two tasks that wake each other through a pipe can keep the local DSQ
occupied, so the CPU doesn't call ops.dispatch(), and a task in
FALLBACK_DSQ or a cgroup's DSQ that may only run on that CPU waits. On
Linux 7.3, a thread pinned to such a CPU and sleeping 1 ms in a loop was
up to 0.57 s late.

flatcg is an example scheduler and is meant to show sync wakeups, so
keep the behavior, as for scx_simple and scx_sdt, and describe the
limitation next to the local insert.

Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index 1d168d4..9849306 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -327,6 +327,13 @@ s32 BPF_STRUCT_OPS(fcg_select_cpu, struct task_struct *p, s32 prev_cpu, u64 wake
 	 * If select_cpu_dfl() is recommending local enqueue, the target CPU is
 	 * idle. Follow it and charge the cgroup later in fcg_stopping() after
 	 * the fact.
+	 *
+	 * On an SCX_WAKE_SYNC wakeup, the target can also be the waker's CPU
+	 * while the waker is still running there. Two tasks waking each other
+	 * can then keep that CPU's local DSQ occupied, so that the CPU doesn't
+	 * call ops.dispatch(), and a task in FALLBACK_DSQ or a cgroup's DSQ
+	 * that may only run on that CPU can wait for a long time. A real
+	 * scheduler that does sync wakeups needs to keep track of such tasks.
 	 */
 	if (is_idle) {
 		set_bypassed_at(p, taskc);
