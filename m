Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619997;
	b=Pqvm/p0B2NlslZwotFpQ7Xon/dM+oqT+KIg0FKsYa5y6FHLqaSGq2EpID4tz9fy0UZeD
	 LIdBsII5tj4EuC9XoXmIOZ2WCCvqiCw7UR05LDp5tZInRME1B4BsRoZrimHJatwDDZq6f
	 HWWTrLwaH8up1B8Pgjt8JURujcto3AAnKr5cNm/DLqeHbizht45ltl417pG9aIGL3esmr
	 kUj3srwepELcprk3o51n1W44IwLA0LC2z5Wd2HiM5m3df6yWITHY21eUhNUB9aHlFEJIb
	 IYp1Wr8x1MV3VML7brQhHMUShfMFCoV1T8gqBPoC1FQ1sGHxGCoQipkgjScAuHcg9nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619997;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ePWm3AGTuah0F7QnHu12aM26Y7CRgVDijuqHf4JPEdk=;
	b=RHBbH0M93VTijeREEZkv2OOL5VOV7ooTGDqQEL2wFExBK0jVAa/IJ+cUdkHrdIjXX2+t
	 uGQuZycJGzt80v0Sz8g6nntLccQUvtOdGzHGadK6c/hLSHCkSqNDmttvLfu9LCCKAGqGy
	 QjgqF1KfwWrxc+n35WdhvVPihppeTKlXLqC/9ppOAIVPadfVpIFxUrN6P9iMn5jEPbNt5
	 aKcyU3qrbIGWOBl2s9cDXFoYygsKZ11fuFvBasGNS1FlpDEZhinhLtu+Ex8twUSQa5G5M
	 mb0e9Y/G4TaQfauMU6VPfwJDuwx821lngloDf1bUYrO1FZBWlUgXMzmCcu2PkJA+lIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NwWehcJw;
	arc=none smtp.remote-ip=91.218.175.115
Received: from mta0.migadu.com (out-115.mta0.migadu.com [91.218.175.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47B1606A33D
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 18:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B47B1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NwWehcJw
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=DxkfZgg/v9Krc0RQwotU5+5sGS2/oQFTDrlVtOvsXs0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797619994; v=1; x=1798224794;
 b=NwWehcJwNH1nzaWZwt3BByaoqiQtYuNvxeXKJRmqj/qtqptVAxRuw6BJlp01ViVJUBtbZ/V1
 Hb2NG/PdwcZEA5afwUSEafBpW73wzfSMq7JoOM0TgjxxQ1OG23g15YC1Pu+vpkSWyK5QlIg/aLk
 54jB2P2tduijtI9Uz6jF1TW4=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id bccf62845d5d80c5;
	Fri, 18 Dec 2026 18:53:14 +0000
X-Mizu-Trace-ID: bccf62845d5d80c5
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
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [RFC PATCH 1/2] selftests/sched_ext: Add skel and attach helpers
Date: Sat, 19 Dec 2026 02:52:29 +0800
Message-ID: <20261218185234.19850-2-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261218185234.19850-1-cheng-yang.chou@linux.dev>
References: <20261218185234.19850-1-cheng-yang.chou@linux.dev>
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

Most sched_ext selftests load a scheduler through its BPF skeleton and
carry an identical setup() and cleanup() pair. The setup() opens the
skeleton, runs SCX_ENUM_INIT(), loads it and hands it to run() through
@ctx. The cleanup() destroys it. Every new test copies the pair and
renames the skeleton, and a copy that drops SCX_ENUM_INIT() fails only
on some kernels.

Attaching the scheduler is also open coded in every test. The error
check comes in two shapes, and the message is "Failed to attach
scheduler" in some tests and "Failed to attach struct_ops" in others.

Add SCX_SKEL_SETUP() and SCX_SKEL_CLEANUP() to define the two
callbacks for a given skeleton, and SCX_ATTACH() to attach a
struct_ops map and fail the test if that fails.

No functional change. The next patch converts the existing users.

Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 tools/testing/selftests/sched_ext/scx_test.h | 40 ++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/tools/testing/selftests/sched_ext/scx_test.h b/tools/testing/selftests/sched_ext/scx_test.h
index 8490b01fff74..74a16c9f91b4 100644
--- a/tools/testing/selftests/sched_ext/scx_test.h
+++ b/tools/testing/selftests/sched_ext/scx_test.h
@@ -108,6 +108,46 @@ void scx_test_register(struct scx_test *test);
 #define SCX_ASSERT(_x) SCX_FAIL_IF(!(_x), "Expected %s to be true (%lu)",		\
 				   #_x, (u64)(_x))
 
+/*
+ * SCX_SKEL_SETUP - Define the common setup() callback of a test whose
+ * scheduler skeleton is "struct @__name", from <@__name>.bpf.skel.h.
+ * It opens and loads the skeleton, runs SCX_ENUM_INIT() and passes
+ * the skeleton to run() and cleanup() through @ctx.
+ */
+#define SCX_SKEL_SETUP(__name)							\
+static enum scx_test_status setup(void **ctx)					\
+{										\
+	struct __name *skel;							\
+	skel = __name##__open();						\
+	SCX_FAIL_IF(!skel, "Failed to open");					\
+	SCX_ENUM_INIT(skel);							\
+	SCX_FAIL_IF(__name##__load(skel), "Failed to load skel");		\
+	*ctx = skel;								\
+	return SCX_TEST_PASS;							\
+}
+
+/*
+ * SCX_SKEL_CLEANUP - Define the cleanup() callback that destroys the
+ * skeleton passed in @ctx.
+ */
+#define SCX_SKEL_CLEANUP(__name)						\
+static void cleanup(void *ctx)							\
+{										\
+	struct __name *skel = ctx;						\
+	__name##__destroy(skel);						\
+}
+
+/*
+ * SCX_ATTACH - Attach the struct_ops map @__ops of skeleton @__skel and
+ * store the resulting link in @__link. Fail the test if it cannot be
+ * attached.
+ */
+#define SCX_ATTACH(__skel, __link, __ops)					\
+	do {									\
+		__link = bpf_map__attach_struct_ops((__skel)->maps.__ops);	\
+		SCX_FAIL_IF(!__link, "Failed to attach scheduler");		\
+	} while (0)
+
 /*
  * SCX_ASSERT_ALIVE - Fail the test if the scheduler under test exited
  * on its own between attach and this check, e.g. from a runtime error.

base-commit: 8c5152f540fb3d9811aef1c94b8c3c959c62a2b3
-- 
2.56.0

