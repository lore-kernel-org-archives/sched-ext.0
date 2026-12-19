Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670018;
	b=xct4OSKFmAMDZ+bCH7EOupU1OKKGnW7qVCjCJQkoLkHHWJsT5DVjy0q0VjqT94pyoGiZ
	 poMc24c9WzekHPi/bxVysnyZIvGddAloHYtey+SWvx/1WChThryjjiSno/QJ1LD+IefPB
	 96L1YAkd82zcfz3aaIBYh0u9OsW3Eb8LNr/f1kYJCOuRUxL7P4Nd+i+CXk6fnGMdalywg
	 cNVlwaAfav1Pgr3QofKnsgSbmgZ5TxesSl39/JUUU4dVU00Ny0RWZ1Qw2P3h3ozUYySbZ
	 ZHsjaXVjeV0s+uCEZqfA8GKkMcADs3rKDmAnso4WghxyuQFIKymiP3e3mCgvI6ZAwPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670018;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6yFSvry5H/yX9MxyxvQPuH2oAGKyGMRpWOzANLn+gYc=;
	b=p0Q+A7mNIK/pm/XzKQk+k/YmzJX61keZXaDaGCvJLIaWQz8RrE4n20kDskdRjq4D8JFw
	 sgMq1UxCQOK97gDEFMytnu3WnYf68yOAEnB5BWRJcI+FHyo6SR5YuSV99HAj2pnVaUSND
	 WodT4FVZb0MUNpDnM1EtEh4iGKp5rtUAaTFVjo7wwYl/AsGPJ/uUQlvqdizQkMlldc9yu
	 lWyzXr/DVo11ixttHQEle3x5agh2xMNf7MzW7wIYObnM6VPxfUzRmN9cVGKr9oOpFWbyG
	 SSJ/JWzFBfvwnKMNjR3yVWtcDfWrslgAWBy14q0t2IHkmp7PQUPo2wMKn6VygyOGBpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kJB+Co7e;
	arc=none smtp.remote-ip=91.218.175.132
Received: from mta0.migadu.com (out-132.mta0.migadu.com [91.218.175.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367AD606A331
	for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 08:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367AD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kJB+Co7e
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=9worOXXqrB1dZ1wp6PUGlz0gdDn4cXkpDhauiLLfYos=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797670015; v=1; x=1798274815;
 b=kJB+Co7e+I0PlDBkySwIQkjK6Dpzft/6sNcE7AuwzeaUbATD03mGgCLgm1eeaGVnEus7S+Hf
 ShZMoinw7F/lGSgLTN0VmhkkgEWiwq3fR3EVn08aAZpeSqmslj84qF3En9Z5plP10LAkT5NWosg
 AG9THjRLW7YzP7v0bazBEqTk=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1a416a3e6e0c8cf0;
	Sat, 19 Dec 2026 08:46:55 +0000
X-Mizu-Trace-ID: 1a416a3e6e0c8cf0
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
Subject: [PATCH sched_ext/for-7.5 0/2] selftests/sched_ext: Two minor fixes
Date: Sat, 19 Dec 2026 16:46:06 +0800
Message-ID: <20261219084636.47800-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.48.1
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

Two minor fixes for the sched_ext selftests.

Patch 1: Remove select_cpu_dispatch_bad_dsq, which duplicates
         ddsp_bogus_dsq_fail.
Patch 2: Fix select_cpu_dfl, which never matched its own tasks
         and so never failed.

Tested in vng without failures.

Cheers,
Cheng-Yang

---
Cheng-Yang Chou (2):
  selftests/sched_ext: Remove duplicate bad DSQ test
  selftests/sched_ext: Fix select_cpu_dfl idle check

 tools/testing/selftests/sched_ext/Makefile    |  1 -
 .../selftests/sched_ext/select_cpu_dfl.bpf.c  | 36 +++++++----
 .../selftests/sched_ext/select_cpu_dfl.c      | 17 +++++-
 .../select_cpu_dispatch_bad_dsq.bpf.c         | 37 ------------
 .../sched_ext/select_cpu_dispatch_bad_dsq.c   | 59 -------------------
 5 files changed, 41 insertions(+), 109 deletions(-)
 delete mode 100644 tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.bpf.c
 delete mode 100644 tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.c


base-commit: 5d3b64b97096309f02a830a40d30f054d64cda29
-- 
2.56.0

