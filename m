Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333441;
	b=CWZ+ZZWoAKUiWSde13LYnNZcClQufmMWLa6oE6j8w97vpki/doR1q1EMNodczBy2Z1q+
	 CE4MPX5zYKs7yeshlUHFObfFBEED7n5l13DyfP7sgjqLXiiP4NAfTX3+ikGmXFqXRvR9l
	 B07qlqc/0bcm/olXCyZbkSUwUX5FdE915QEzwyPJjab28YM80GOEM9D7LEOBGE+WMaaA9
	 VUtinF96kHjNyIl5uBuF+sC2crONyRofWkV22j+ghdOvkEahNkiFSDA+f5pc5cHX6iYD6
	 GZfztXWagxNtjkhijT7yrMFlz0BQdTTgdpVqccPe2JkauLuHXRWMfw5EafnneOoNYWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nZBRyKVccit2otvXapsLfFv5i6RnmRP3IrNstYkMKTo=;
	b=bs8haL0EWK8Z/Y8Xq/i3K5aZhJwKApol5+khTMyqok9p5KmOJFe2iCo/b+h2O+swVqbF
	 V6uGYfaOGY+RlgKcNMQPD2Q24iVXY1S3QAd3sT8x9LPMBpYY9ZmPM5MVebzxh/Y7J7Cwx
	 mDWhPOKX6a6IlxqJKMQTUkQYd19FlUExTS/J+NiejZQGFyz1eAVrV2MwQ55m0SXM69fCz
	 rl26bN0Wwsyh3chk5qFHUWv/weoA6icQu4kcgnwOBT21oUYZEkfHkua1mYLy0tJzZR/UW
	 VgcXhFH0nBD42Zj/1f4ham0py88eJME24CZuqAtAsyMDDrTh9yv/y4565SSyELod14A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eaifpH4L;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32ACF606A320
	for <sched-ext@lists.linux.dev>; Sun, 27 Dec 2026 01:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32ACF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eaifpH4L
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6108323c88.1
        for <sched-ext@lists.linux.dev>; Sat, 26 Dec 2026 17:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333440; x=1798938240; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nZBRyKVccit2otvXapsLfFv5i6RnmRP3IrNstYkMKTo=;
        b=eaifpH4LqhzgiM79tr5pS898xvJnlt1kqdG8C++Q3CDXd/9Hkfl60eUNC+59EWuDtp
         aZ9nEj+B4wd19v4VwgMCDtA9WPxoX41VS6BOflmttxAyTYawOSF+oson94qJivBBnDNp
         hSp0PcXPyvC1UMu557o3GzzJsir2H5hdloJMdxhTbe6DZ36Y1+v4COTKaR+JmCfqeH96
         VO7nhJ7VbVlgPkAYLCuGn0XblEanJSIPwT0e+go8ignuqBDb4rtzbEYqbuu/5Jy4+SLO
         nIJi4YWwcgwGgAnxxjxN9q8/PQ6a9ts48PlkFvHTw2U3U0RiXBgsZE/rQfT9m1rBY+9R
         1atw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333440; x=1798938240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nZBRyKVccit2otvXapsLfFv5i6RnmRP3IrNstYkMKTo=;
        b=NU/34BbU4wOFA8uuwlvoMzgi0nNsMtIjX5jni/lm5PdwUYZ6mn5QTD91bp3JgT8lGb
         sorozNZlCbr33eb2ur5WCyeboLwR3BBVMnK327D75zIQlkjRPxpvaAjmeHQEkgK2rOEE
         LC8sM8LHvAsgWO95YNQuEh7d2qPcExCsiBppTPoroUl3NTovc3Qa4CdddG/6Ov4wLin2
         PDcym44y/xbFT+gfVDSC6SWvPeaMeytMhhmb08e4yoym7aGgTYPdw9LBqHNCcmNqJDtP
         2zVyBpek67bHUqMEIKnPTbG7RpzH2E1eTbRyxzJq2lZynDh5VW+DbtiOGW4jAk/Rw/PT
         LJBw==
X-Forwarded-Encrypted: i=1; AL+hErEiLB1lre5m91Yr3lkOledG0TWZyBMQbpOdfeW8riKOZmqlwfUPi7RCcCrSZClKnyZ0DZma+xz28CY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFc8ChatOR0q++1HLs0PPSiHzBy+rJPWMsfL4KP2Je9VkVp1Gzx
	dcBzgMx7EeUgtuZEDP71ZO3oAZ82KugqZWtsT7z4sL1baWUbpEuCUKBW
X-Gm-Gg: AZFdTZcQR6BkkqPHQ+I4zEhIk6R+ZnhSPVbyPVkwByd5SUYkM6RVy8dNlAN4wR3F6/S
	yURPgWOE4Ye1W/ICHMwtQ0dO/J0UAbR/c5Z8PgZXaYuvBiKeYpV/eHEvt11fZB1NllIDsyGiO0j
	RLxmO1csMrtwp3tynJ1l+XnSXILwbNcIL+YI/OZPcKyjvTnJOCcv2pOYKyU8XrV28Ee5xmNbUlx
	J+lVWn901mXpYVdh4Av3yVwoWlL7pTcEBA6AD5jNnjGnEq2rLITWYjipxumRFYa5BH4ntrx4+D6
	Gov1CjuDKUpo+9KDPXYCKsnyIsG5jW5Qc8Ib+MvhVQA4xAyWjVBFb5fIf36dJLeeRuGSx/mVQxH
	NxRToxRXV4gpPJwRP3n6bazLMXJzAmvifxSZ6HTlf7xkFFNeb5GGQSC9n0aScAiSN3nrAupKQqt
	ro1gZBgRQkWGmFImfhtmBVKSbm04RGtYC6kDBqesMJ5F46plTuIXQYDVU4ePmPr2TVGnQIhUTvY
	OiJ3Uw2fYfv7dEIVgvEMTKjjR9/HTjxjeQDd9rxF66TGX47mMxjEL3o8fLmfjk7t42EVS9f9+xG
	g3YJ16Ylt2TLjF7Yii7xFTTXOhSDC3l0Kk5wVsptJXLKX3pYonWJODbsOScsFDKn5+ciL6jcnM5
	x0JJfPEJ2ObdbUcjV4aEvieVqkedMB2zVy/CE
X-Received: by 2002:a05:7023:c9d4:20b0:1b7:fa6e:d8e8 with SMTP id a92af1059eb24-1c9ace2b73amr15066391c88.0.1798333440208;
        Sat, 26 Dec 2026 17:04:00 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm77334295c88.8.2026.12.26.17.03.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:03:59 -0800 (PST)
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
Subject: [PATCH v2 0/2] tools/sched_ext: scx_flatcg: Document the sync wakeup stall and fix a cgv_node stash error
Date: Sat, 26 Dec 2026 17:03:55 -0800
Message-ID: <20261227010357.231-1-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hello,

Patch 1 describes the sync wakeup stall in fcg_select_cpu() in a
comment instead of fixing it, following Tejun's reply to the same
change for scx_simple and scx_sdt [1]. Patch 2 frees the stashed
cgv_node on cgroup exit. Since commit a3a81d247651 ("bpf: Cancel
special fields on map value recycle"), flatcg otherwise stops with
"unexpected !NULL cgv_node stash" when a stash element is reused.

Changes in v2:
- 1/2: keep SCX_WAKE_SYNC and add a comment instead of clearing the
  flag. This also keeps the idle prev_cpu fast path of the sync branch
  in scx_select_cpu_dfl(), which v1 dropped without saying so, as the
  Sashiko review pointed out [3]. New subject; the Fixes tag and Tao's
  tags from v1 are dropped, since the patch no longer changes code.
- 2/2: no functional change. The commit message no longer says that the
  fcg_cgroup_init() change covers every reuse of a stash element, and it
  adds a faster reproducer: turning the cpu controller off and on, which
  Tao noted works while flatcg is loaded [2]. A comment in
  try_pick_next_cgroup() describes the race Tao pointed out there, which
  predates this patch. The number of mkdir/rmdir cycles until the error
  is corrected: it varies from run to run. Tao also confirmed that
  reproducer and the fix on v1.

v1: https://lore.kernel.org/r/20261216200145.99303-1-alizademhdi@gmail.com

[1] https://lore.kernel.org/r/623c31de3a0cb08bbb168a2a44009b9a@kernel.org
[2] https://lore.kernel.org/r/6385bf21-cc24-413a-86d5-217580ec8144@linux.dev
[3] https://lore.kernel.org/r/sashiko-outbox-273807@kernel.org

Mahdi Alizadeh (2):
  tools/sched_ext: scx_flatcg: Document the sync wakeup stall
  tools/sched_ext: scx_flatcg: Free the stashed cgv_node on cgroup exit

 tools/sched_ext/scx_flatcg.bpf.c | 44 +++++++++++++++++++++++++++-----
 1 file changed, 37 insertions(+), 7 deletions(-)

base-commit: 94ea9cc2f3c168e53e6eaceeccafd30232a9cb63
