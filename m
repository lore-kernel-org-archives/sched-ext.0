Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619991;
	b=hG/gAQXWVLW8YajZJ+bKcFmSl0XOq/Kk6vYrQJazaJ16ZbjHv8TWTtw49vNQ/63Y8tn+
	 +f+uCK02NKYGN8yk75nq2O2uPjxgfTt3MB8oxFuy0y6UZByi36WR2r3tdka/p2XPhMn94
	 MMe/natDwEIjqogJfAA1NpShVcPTKSpWvqylWohSzeIpPy/MS9+QqNWZTNgxDgi+DCfpb
	 XEBvKXZOUEmuqparF+rNeiWzM+JF+8z49LYEf8RE0zQWGEc/3LAapumvQZ5PKK3euyNRj
	 ePTVVw+OSVL3tykxKqD0C5/mRwCXLYeDwRm5BLAwV0OUuqn+9usVRTbVDaoU3XMKOmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619991;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PDEBcBaHOuRFHhf6y3ygul96vvnV4j/5b1aSU5S69K8=;
	b=v3Pon8boXNL9D6VOwmkyw7OaHA/odOzJw6jlcUQviA0XJnv7UI5iBGAhbpCFGfa71w03
	 u+0hUWjXO0sPp4a3uFFIMvaOtpBDmKoV4vQY51RKb5o1S1AxgmzwRea0yzmWM3EaV40b2
	 BrY3b1Y3HdYOkiknKtUp+J2DLSJQ2tebJ753+55WrBj8o8Mky2rOdE+T+6wn6a8mon9fN
	 VPwAtFW5ictKlgwYrF5R/DFEAu7qM6SgLnE2CffQA/8UT2IuJXmwm1E8NKUlTV2hQEqNp
	 3KDVup7pC0GV2EQ9WpJky5riAOwllJFtxChhweWPcn4yDtPr5EPz3PCxdUBfKuSiIWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XxKQZeuF;
	arc=none smtp.remote-ip=95.215.58.190
Received: from mta1.migadu.com (out-190.mta1.migadu.com [95.215.58.190])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5762606A32D
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 18:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5762606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XxKQZeuF
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=hkkIbqvTdE7LlnMDdNzNP43jUBLHMo9djBiSsfrDqT8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797619988; v=1; x=1798224788;
 b=XxKQZeuFUvf5u+CLXtkQUG5fYLqSmZ50E55ljB0kJ59bgzMUhUQTJhGQYLyEzZTE67wpiM/Z
 3ihMltEE/KUX3jxJrxzA6fQNwEkX4IMBBSwXhX3luqxnQbf4vkt8UP2t+lMWzPtG1mCSx6fJoQ+
 o+TsxXRw/zCo5bEWk4xN2Wts=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d3c15314e68f2e1a;
	Fri, 18 Dec 2026 18:53:08 +0000
X-Mizu-Trace-ID: d3c15314e68f2e1a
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
Subject: [RFC PATCH sched_ext/for-7.5 0/2] selftests/sched_ext: Add skel and attach helpers
Date: Sat, 19 Dec 2026 02:52:28 +0800
Message-ID: <20261218185234.19850-1-cheng-yang.chou@linux.dev>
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

Most sched_ext selftests repeat the same setup(), attach and cleanup()
boilerplate, and every new test copies it. Add SCX_SKEL_SETUP(),
SCX_SKEL_CLEANUP() and SCX_ATTACH(), and convert the tests that match
them verbatim.

The only functional change is that six attach sites now report "Failed
to attach scheduler" instead of "Failed to attach struct_ops".

The main benefit I see is for new tests. A copied setup() can no longer
lose SCX_ENUM_INIT(), the attach error message is uniform, and a change
to the common flow needs one edit.

Send this as an RFC to check whether this is worth the churn.

Usage
=====

The runner calls setup(), run() and cleanup() in that order. cleanup()
also runs when run() fails or skips, but not when setup() fails.

A new test that loads one scheduler through its skeleton is laid out
like this:

  SCX_SKEL_SETUP(foo)

  static enum scx_test_status run(void *ctx)
  {
	struct foo *skel = ctx;
	struct bpf_link *link;

	SCX_ATTACH(skel, link, foo_ops);

	/* exercise scheduler */

	SCX_ASSERT_ALIVE(skel, uei);

	bpf_link__destroy(link);

	SCX_EQ(skel->data->uei.kind, EXIT_KIND(SCX_EXIT_UNREG));
	SCX_EQ(skel->bss->nr_foo, 1);

	return SCX_TEST_PASS;
  }

  SCX_SKEL_CLEANUP(foo)

  struct scx_test foo = {
	.name = "foo",
	.description = "...",
	.setup = setup,
	.run = run,
	.cleanup = cleanup,
  };
  REGISTER_SCX_TEST(&foo)

Limits
======

The macros cover the common case only. A test whose setup() or
cleanup() does anything else, for example a skip check, extra state in
@ctx or more than one skeleton, keeps writing it. So does a test that
must clean up or report a different message when the attach fails.

Testing
=======

The whole runner in a vng VM: 42 passed, 0 failed, 3 skipped for
environment reasons (nohz_tick, sub_core_caps, enq_blocked). None of
the skipped tests is converted here.

AI disclosure
=============

Patch 1: Wrote the implementation myself.
Patch 2: Used an AI tool to convert all the existing selftests.

Merry Xmas,
Cheng-Yang

---
Cheng-Yang Chou (2):
  selftests/sched_ext: Add skel and attach helpers
  selftests/sched_ext: Use the new helpers

 .../selftests/sched_ext/allowed_cpus.c        | 21 +---------
 .../selftests/sched_ext/class_switch_stall.c  |  7 +---
 .../testing/selftests/sched_ext/create_dsq.c  | 27 ++-----------
 .../selftests/sched_ext/cyclic_kick_wait.c    | 13 +-----
 .../selftests/sched_ext/ddsp_bogus_dsq_fail.c | 24 ++---------
 .../sched_ext/ddsp_vtimelocal_fail.c          | 24 ++---------
 tools/testing/selftests/sched_ext/dequeue.c   |  7 +---
 .../selftests/sched_ext/dequeue_iter.c        | 24 ++---------
 .../selftests/sched_ext/dequeue_remote.c      |  7 +---
 .../selftests/sched_ext/dsp_local_on.c        | 10 +----
 .../selftests/sched_ext/enable_cmask.c        |  3 +-
 .../selftests/sched_ext/enq_cpu_selected.c    | 10 +----
 .../sched_ext/enq_last_no_enq_fails.c         | 21 +---------
 .../selftests/sched_ext/enq_select_cpu.c      | 27 ++-----------
 .../selftests/sched_ext/init_enable_count.c   |  6 +--
 tools/testing/selftests/sched_ext/maximal.c   | 10 +----
 tools/testing/selftests/sched_ext/minimal.c   | 27 ++-----------
 tools/testing/selftests/sched_ext/numa.c      | 10 +----
 tools/testing/selftests/sched_ext/peek_dsq.c  | 14 +------
 tools/testing/selftests/sched_ext/prog_run.c  | 21 +---------
 tools/testing/selftests/sched_ext/scx_test.h  | 40 +++++++++++++++++++
 .../selftests/sched_ext/select_cpu_dfl.c      |  3 +-
 .../sched_ext/select_cpu_dfl_nodispatch.c     | 24 ++---------
 .../selftests/sched_ext/select_cpu_dispatch.c | 24 ++---------
 .../sched_ext/select_cpu_dispatch_bad_dsq.c   | 24 ++---------
 .../sched_ext/select_cpu_dispatch_dbl_dsp.c   | 24 ++---------
 .../selftests/sched_ext/select_cpu_vtime.c    | 24 ++---------
 tools/testing/selftests/sched_ext/total_bw.c  |  6 +--
 28 files changed, 98 insertions(+), 384 deletions(-)


base-commit: 8c5152f540fb3d9811aef1c94b8c3c959c62a2b3
-- 
2.56.0

