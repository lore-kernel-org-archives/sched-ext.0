Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045407;
	b=tNo6CDKuFr3IyTnY8JjW6T6vA7hYxtN359lICaIurXOA+xvG3Mc3nlmfNgKjZ0QRO/06
	 lRgrqVtmSjI+uquSnRQsV+YINBdfC2pMAumtChoX03NhCGxiZD6Cz+PVA6Mex1LOnetr3
	 tSx9Yc+1z21mPC7OkYILymz85wnIK/xzDK8s3tlnSFxt3yRoSMuaPT0YWZVDu2MeWisFv
	 RCjWlKpWYMmxu+ipEe8V9dbdncgp4BeJpL/DO9Ihg4cx5AhbiO1hGEeCBrEFCG7aXF5mn
	 /EXc7CEh9UpKtj5cyV222Q0Avz7ngi9pEW20JNNPVP+7sl1apyYYypYt+MvqbBuPUhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ti0XF0LOmIleTDqYozvubl3yBE8MDKzTJsyswWby+fc=;
	b=evAey7e7C238FEuphh4ibBKlRUWYXOoI+0z7+8vUuuVpng1LgFN9GQM5Mo5h3DDSJaDW
	 pZtFfX8St4a0KHQXPbNgikk98BVGNkzUIRd3c/UKkO2rVlVRtl4BhPxsfeQy7Y1yUkd97
	 AcgMs71T/0Zdc4WbMRj6xfqerWz+UD5SwVDBd6JhHB12ueyhyG2cFEYci8T8ZvOzhpUrM
	 kRJx2uxDBExAuRIUtwQ8ZL+lkFa5dWTDAspVpc28WOIKn7rb5uOiB1H6IBVB2pGbl8pT3
	 xDxd1csEMNPVvz5EIOpjTXCkIOJTkEh9SO2X8NVtvkcBCSdlRxD5z40Dwlz3RCqgkBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2lYLeAu;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B60A606A31F
	for <sched-ext@lists.linux.dev>; Wed, 23 Dec 2026 17:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B60A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2lYLeAu
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f743644693so13077445ad.3
        for <sched-ext@lists.linux.dev>; Wed, 23 Dec 2026 09:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045406; x=1798650206; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ti0XF0LOmIleTDqYozvubl3yBE8MDKzTJsyswWby+fc=;
        b=J2lYLeAuhJ/xHQkX5O5mwogLc1CGXXH6WIS5K+bUlN8VKkpPL3FotvqoqtQDFoiEeP
         rcwBoCu98hlK2onwyu5tZASa2hfjjd4AjtMTEirnM3+WhLV64nwnOd9vyl31Ht+vRpjQ
         2Z2aLIjQaexO4hAhNRD+ZJogvkJp9Dm/xbqNo1GcangOZ+OE8ozki1W2FrfK7TADXSQE
         7vSl2NHNK2V/x/BNUay+7+Oa9t4wLMkv0MzBrTV+XnlObXddwIrazC+6tqVwOd6Zj/Pn
         e6j3LBef/HfVVxmmCEfQFRj42+p4ejFyqscBvrSOmMFzoNC2aRPmgPOjnSb4lH+IBmsG
         tDQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045406; x=1798650206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ti0XF0LOmIleTDqYozvubl3yBE8MDKzTJsyswWby+fc=;
        b=f8egyoj5RexYpK3lD6bmJnawN/9smrj//OS5Icg36ueA12wtA0DhBq0oYyk7QQe0+V
         AfU9y/CsFcbHPFv+5ALfgeNHLeoNjwoQ6Mr/bepDvm/euaywfeuE+7XZAudFbBDiCvEB
         ExjlDe8fde/bptwJWEiJDeCfqTmflSVEVz1gPLI4T6ZeOcXuqKEkrPBsN6cRONgZ4MD9
         o3ECpH6J9k5fFYghB46PFrctyawaoaOa5yeOqMUo/QPUNVVeKcofuzRroZvgzrJmjkja
         c/InHoU/1bFnjLvzgJasi5TufCD78Crq2cIu7Xb5Vz5MUzWAePMzbgecm4empuH/AEqE
         5YNA==
X-Gm-Message-State: AB4q+uGzPa9kcBtXNsFxc/TrNOEkGTEo/WtstAC+wOs+RO6nENYBQGjC
	l3zvUW1zKi2bMhGouNUINeSqiVAqh9FQwx8BzlnF1TP5e3X+oBo8l88X
X-Gm-Gg: AZFdTZcCXw53jASnUau4und0cUF4z+V9mFgYgPaWXrAombpWTjX5EOOqu3Zp++k+SJB
	fp7SQ7El1zUb30GAU0vCVhjlr1Ra/tts/sLVMjjVjgxxC2Ngr4eGrk2EdpzgwSHaD6okngNGImd
	JPOmP8bokjeIo4Y6u2bMsCLGA6NKKV3838RG6lqbCWXBN9Un8ioNfB/0BV9kry1qReog496SfmW
	FE20MCxg09UgdAGk6lX0tvZpZCul+erEXHR5nkjcXMXjJXhXAxDdk3V4FIex+dHTxvH4NJdEcjH
	frD88Cj2nNmS9LbayINc686QB3g7e97nMuQ4BqJbnLOXRNvQZQtRUbJMKOS+2JiIVsUh0T/2U21
	rU1H7jbxM8N1TYLfG2S5oe9Ni2oxCzKSMCQwkcl114WqrhF035cZQfr+zxi5kfDeAAt/lqVz8yg
	nYR0erjzZOLauMJLL1QI9MVgXQumzTPox59arn4TtjrpaeVUFRFYivugXKE2rmIkQIH2MRiyCJd
	JMCk02TsZ7EE8cCy24GuX2ENTNLaP9J2CwSDls3WQniumAnKzKCwZ+wu9POIui69Uoz7HgRT6+T
	83QOsOuRZ1SPK+sxYJSbg+mVlcktCB8m7ezWxdNXLwEuhNk/ZIrHgzf6NZQuYHlfG6PHG8vhbN9
	F62Znxl9zLotUSizhMOzFFAS03t7JLMBxbSdhKNxaQuGOeVftF6vjjP/hMxFP3iPo50v+IQgbUT
	7Sy4X3PMNzUgix1DDR5LZ9z1us689/gFyFBn/ht/GmKQ==
X-Received: by 2002:a17:902:f688:b0:2f4:34aa:c07d with SMTP id d9443c01a7336-2f7722e88c6mr56580155ad.16.1798045405837;
        Wed, 23 Dec 2026 09:03:25 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm98246365ad.2.2026.12.23.09.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:03:25 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: sched-ext@lists.linux.dev,
	tj@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	ihor.solodrai@linux.dev,
	jpiecuch@google.com
Subject: [PATCH] selftests/sched_ext: Fix unresolved kfunc in sub_caps_kfunc
Date: Wed, 23 Dec 2026 17:03:23 +0000
Message-ID: <20261223170323.1169784-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.1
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

From: Alexei Starovoitov <ast@kernel.org>

sub_caps_kfunc fails:

  kfunc 'scx_bpf_reenqueue_local___v2___compat' is referenced but wasn't resolved
  Expected -EACCES loading fail_reenq_local, got -22

libbpf now selects a kfunc variant by prototype and no longer resolves
foo___v2___compat to foo___v2. The wrappers in compat.bpf.h were updated
to try the ___v2 name first, but this test calls the kfunc directly.

Use the ___v2 name.

Fixes: 222a47a64742 ("libbpf: Resolve kfunc variants by prototype")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c b/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
index c33e030c62df..b091ce7e0289 100644
--- a/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
+++ b/tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
@@ -74,7 +74,7 @@ SCX_OPS_CID_DEFINE(fail_dsq_reenq_ops,
 void BPF_STRUCT_OPS(fail_reenq_local_cb, const struct scx_cmask *cmask, u64 caps)
 {
 	assoc_arena();
-	scx_bpf_reenqueue_local___v2___compat();
+	scx_bpf_reenqueue_local___v2();
 }
 
 SCX_OPS_CID_DEFINE(fail_reenq_local_ops,

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
