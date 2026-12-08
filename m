Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746756;
	b=FVj+xpx9Zd6+IS/fBDvBsArZidVmv6B8roN9sqOkhtG/uvH3k8tqBzLq/DRGpIxrmK78
	 X0eDeCwPUnD6QJs2IU8s0+hdmc+bF3n7Kf/3YYyUAex9lrpO9m+fQyeWhJHIubLfoIB4z
	 MbOkZHIP6xpjOzhpJyC4UuY0kg7LB3jwsiSrTNHVniFeT5OYySwHTBRYeUuK8SlfgmOIj
	 nzIP29JpizPi7Fu/sNdM0CD5J3CtVQteVl9ypEpSiqswNy3BNbJO0iZtkRDR9niLDHKqR
	 O86/zzLWHxBhSfeQXgOkTJyKg/jPfRe2kbn2gBMaypX+44te+/1/6KA3dGn5mlqKcVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7/OK4layRhz0Eum7qNG41ILlukNowa25TYjLkbtIxfk=;
	b=tTxv1G046BJ1dIDyBp714EREfoGCG/t90t4InoSbGxE2fNffgvCV8PWYBazoUvqrs6Cg
	 XAm943IkA68CkSkvY8Ag4iD8ivvj2K6SjDRV4Wn1+S/AlyjvToPi9dibxvTKKQLe0kl5A
	 AaQAV+VMFtEef3XniFif8OyHpbD6uxHq3lCDSDcjWYIo1WdiAwNdGcaFt93FrsgD8WHLW
	 KzrUtmnZNiVwGgg6RXoN7TAkVwpojnOhnCczbHImJUEJNgA9G1vQ7YnESX89v8CEwGcAq
	 shz48KmE4veL8FOlmlTtE91oigQVZ7Zysm+MTV5kJx74QC8vrUlA8gMxIMxrE7soH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pd+uACPG;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CA6606A32F
	for <sched-ext@lists.linux.dev>; Tue,  8 Dec 2026 16:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CA6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pd+uACPG
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f06ff94acfso200055ad.0
        for <sched-ext@lists.linux.dev>; Tue, 08 Dec 2026 08:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746754; x=1797351554; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7/OK4layRhz0Eum7qNG41ILlukNowa25TYjLkbtIxfk=;
        b=Pd+uACPGgbPUP6XVB/M5MkUs94iO7rXdLdmlnECZuZAamE9vkCpR3xMORIz6dUik/D
         fJnZu61MskRtqhD1ZhEvmq89foheJSHYXrhWwQprIQBPrAIMcaQUtk5uq0DtnC7HgMa2
         wpxnviaH7ryGBJxliD6VLBCHNiyj/p2UBQYPViXZOrqjzeDROPyQv+WEjiYIacjuHan1
         ZJ8/2aUaEUIlYDLoUkn7ivnY4phBybczA00OmvCTeyFnGtMKWYtSYztmW1p1J5u82/yl
         Go8SgI6Q39hJvlpfXJKiEhQY7Q335F40PQ/VfRZSBVdXS7G262BEwpAdBgOl77/SpHnf
         8gkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746754; x=1797351554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/OK4layRhz0Eum7qNG41ILlukNowa25TYjLkbtIxfk=;
        b=aMr6XJ7q1wekJ2S2nTjidvmoYvZ5L7Ac92b68AxZ56icMmR62E7thw/6C4ZNj5EidX
         GuqqNeSdVbfBIyICQZKvejukdJU+LF3B2/4IFf1kF8kxyrcW2RMQypvUsWXiwaalXNeN
         OHwvHmjG/tNyJ7yoGV7IwYahEtCNZnmRglpI9vZnXbtMPMKmAzP8loWH6W0LH0lJ+SVW
         63UdXxbnPuGgI8zIj+3xrONV4AfoM6lwxd25pLjBGkf7OctXoxfbwMTYn0YDi9MeUJM2
         yjQ2ZjvyRctIGwBV7v2yBqeol8TQ576ABd3EyNSp/f88Ap3RrSf0h9Kw3/3Iyk0rW7vS
         cAcw==
X-Gm-Message-State: AB4q+uEKF96a36Uaz1mJySON1Z/CUMom3Zih5P/kt7gIr9PZZLZ9avVa
	KI3aFqSEaHj9gWFXsPjWWOANikvacDtQkawpnfbjaWfGhnsXFvvPBiKGuHfci1XO
X-Gm-Gg: AZFdTZeXGVbHPRWjk//RpKfuoopYIn0+7OWNJHctH9d7lecJwZBofA7cAQR6nd5Hkuc
	wwrvvZ+P34LOryz2ubWsq4/HoFBlvuM6zlBOxD7DCj7lHqjyJArxGfeGs9/6/41vWFVer/G+xop
	K1lBGZd/sl7j5eCBzmNNqrAzi/QcWUCxvLVHFD9rPNcHduyqnxGBKmSHv+H4yHdMu0SgGPGTP77
	YqIMilPC94Vu1uYIluWc7hlKyr0Zzd/9fOIaejarlR4YYzNda62YOmsNuoMQ+Pejyl7UV25FTVq
	48FxS+wEeA8X2EAnl3i0RStrgt2wJ82uZPRADbZaOdxPeWVmWoYOT8IvHM2CWfqBEqZ30Nhl+As
	qu3uvDMnLj2yqkQX6+P8rCwWvECRFk4d2QU9q2GzxwSGqtvvvX4uH+LB7ledX5XdK+MJo1EWExW
	HLM1HWXwbr2ybd6IUc7ILCLKwrSCtxEoEUtf10Z0Znf0iXkF0D+4TLz6lAYq7YBeWTHoaTAnLxp
	CvRJR7J7W5gi8Xz3sQdFKux4MZVci29GbFDIDBYCO8jwT9blDpofFRqMwZpnE3+L9j9xQx2g2NN
	PjaQ7kZK8huab7e6izaqFN5g0QVi5qcTT2QgFs8ayDBCQHp2aGADIR3TgYDx9nCxnejsDIrDiiA
	w+0yY73wMJFyfs8eYY/J07STUwOM8QMzrrg==
X-Received: by 2002:a17:903:1847:b0:2ed:ff4a:6d21 with SMTP id d9443c01a7336-2f1ba2810d0mr125828555ad.73.1796746754174;
        Tue, 08 Dec 2026 08:19:14 -0800 (PST)
Received: from cchengyang.duckdns.org (1-164-64-96.dynamic-ip.hinet.net. [1.164.64.96])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm72510165ad.29.2026.12.08.08.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:19:13 -0800 (PST)
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	chengyang.chou@mediatek.com,
	Cheng-Yang Chou <yphbchou0911@gmail.com>
Subject: [PATCH sched_ext/for-7.5] tools/sched_ext: scx_pair: Pair SMT siblings
Date: Wed,  9 Dec 2026 00:18:27 +0800
Message-ID: <20261208161845.17154-1-yphbchou0911@gmail.com>
X-Mailer: git-send-email 2.43.0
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

scx_pair is meant to make SMT sibling CPUs execute from the same cgroup,
but by default it pairs CPU i with CPU i + nr_cpu_ids / 2. That matches
the common x86 enumeration, but not others.

QEMU numbers a core's threads consecutively, so in an SMT2 guest with 8
vCPUs, CPU 0 is paired with CPU 4 instead of its sibling CPU 1. A
two-socket ThunderX2 numbers a core's 4 threads 28 apart (0, 28, 56,
84), and CPU 0 is paired with CPU 112 on the other socket. The siblings
then may run tasks from different cgroups, which is what scx_pair is
supposed to prevent.

Pair each CPU with one of its SMT siblings as listed in sysfs. Pair
CPUs left without one, e.g. offline ones, in CPU order. Without SMT,
keep the old stride, so nothing changes there. -S still selects the
stride.

With more than two threads per core, a pair can't cover a whole core.
Pairing siblings still keeps most pairs within a core, so do that, but
print a warning. A core with an odd number of online threads leaves
one thread to be paired in CPU order.

Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
---
 tools/sched_ext/scx_pair.bpf.c |  16 ++---
 tools/sched_ext/scx_pair.c     | 111 ++++++++++++++++++++++++++++++++-
 2 files changed, 117 insertions(+), 10 deletions(-)

diff --git a/tools/sched_ext/scx_pair.bpf.c b/tools/sched_ext/scx_pair.bpf.c
index 0d61b7b812db..9be5ddf8ab81 100644
--- a/tools/sched_ext/scx_pair.bpf.c
+++ b/tools/sched_ext/scx_pair.bpf.c
@@ -7,10 +7,10 @@
  * priority handling both inside each cgroup and across the cgroups to be
  * practically useful.
  *
- * Each CPU in the system is paired with exactly one other CPU, according to a
- * "stride" value that can be specified when the BPF scheduler program is first
- * loaded. Throughout the runtime of the scheduler, these CPU pairs guarantee
- * that they will only ever schedule tasks that belong to the same CPU cgroup.
+ * Each CPU in the system is paired with exactly one other CPU, by default one of
+ * its SMT siblings. Throughout the runtime of the scheduler, these CPU pairs
+ * guarantee that they will only ever schedule tasks that belong to the same CPU
+ * cgroup.
  *
  * Scheduler Initialization
  * ------------------------
@@ -32,9 +32,11 @@
  *		       This index specifies which entry in the bitmap corresponds
  *		       to each CPU in the pair.
  *
- * During this initialization, the CPUs are paired according to a "stride" that
- * may be specified when invoking the user space program that initializes and
- * loads the scheduler. By default, the stride is 1/2 the total number of CPUs.
+ * During this initialization, each CPU is paired with one of its SMT siblings.
+ * Without SMT, or if a "stride" is specified when invoking the user space
+ * program that initializes and loads the scheduler, CPUs that are "stride"
+ * apart are paired instead. By default, the stride is 1/2 the total number of
+ * CPUs.
  *
  * Tasks and cgroups
  * -----------------
diff --git a/tools/sched_ext/scx_pair.c b/tools/sched_ext/scx_pair.c
index edb20e256815..3cff24b946da 100644
--- a/tools/sched_ext/scx_pair.c
+++ b/tools/sched_ext/scx_pair.c
@@ -5,6 +5,7 @@
  * Copyright (c) 2022 David Vernet <dvernet@meta.com>
  */
 #include <stdio.h>
+#include <string.h>
 #include <unistd.h>
 #include <inttypes.h>
 #include <signal.h>
@@ -23,7 +24,8 @@ const char help_fmt[] =
 "\n"
 "Usage: %s [-S STRIDE] [-v]\n"
 "\n"
-"  -S STRIDE     Override CPU pair stride (default: nr_cpus_ids / 2)\n"
+"  -S STRIDE     Pair CPUs STRIDE apart instead of SMT siblings\n"
+"                (default without SMT: nr_cpu_ids / 2)\n"
 "  -v            Print libbpf debug messages\n"
 "  -h            Display this help and exit\n";
 
@@ -42,6 +44,99 @@ static void sigint_handler(int dummy)
 	exit_req = 1;
 }
 
+/*
+ * Return the first of @cpu's SMT siblings that isn't paired yet, or -1 if there
+ * is none. @nr is set to the number of siblings, @cpu included, or 0 if they
+ * can't be read, e.g. because @cpu is offline.
+ */
+static __s32 unpaired_sibling(__s32 cpu, const __s32 *partner, __s32 nr_cpus,
+			      int *nr)
+{
+	char path[128], buf[256], *tok, *pos;
+	int first, last, n;
+	__s32 sib = -1;
+	FILE *fp;
+
+	*nr = 0;
+	snprintf(path, sizeof(path),
+		 "/sys/devices/system/cpu/cpu%d/topology/core_cpus_list", cpu);
+	fp = fopen(path, "r");
+	if (!fp)
+		return -1;
+	tok = fgets(buf, sizeof(buf), fp);
+	fclose(fp);
+	if (!tok)
+		return -1;
+
+	for (tok = strtok_r(buf, ",\n", &pos); tok; tok = strtok_r(NULL, ",\n", &pos)) {
+		n = sscanf(tok, "%d-%d", &first, &last);
+		if (n < 1)
+			break;
+		if (n == 1)
+			last = first;
+		for (; first <= last; first++) {
+			(*nr)++;
+			if (sib < 0 && first != cpu && first >= 0 &&
+			    first < nr_cpus && partner[first] < 0)
+				sib = first;
+		}
+	}
+
+	return sib;
+}
+
+/*
+ * Map each CPU to one of its SMT siblings. CPUs left without one, e.g. because
+ * they're offline, are mapped to each other in CPU order. @smt is set to the
+ * largest number of SMT siblings per core seen. Returns NULL if no CPU has an
+ * SMT sibling.
+ */
+static __s32 *smt_partners(__s32 nr_cpus, int *smt)
+{
+	__s32 *partner, i, j, unpaired = -1;
+	int nr;
+
+	partner = calloc(nr_cpus, sizeof(*partner));
+	SCX_BUG_ON(!partner, "Failed to allocate partner array");
+
+	for (i = 0; i < nr_cpus; i++)
+		partner[i] = -1;
+
+	*smt = 0;
+	for (i = 0; i < nr_cpus; i++) {
+		if (partner[i] >= 0)
+			continue;
+
+		j = unpaired_sibling(i, partner, nr_cpus, &nr);
+		if (nr > *smt)
+			*smt = nr;
+		if (j >= 0) {
+			partner[i] = j;
+			partner[j] = i;
+		}
+	}
+
+	if (*smt < 2) {
+		free(partner);
+		return NULL;
+	}
+
+	/* nr_cpus is even, so these pair up evenly too */
+	for (i = 0; i < nr_cpus; i++) {
+		if (partner[i] >= 0)
+			continue;
+		if (unpaired < 0) {
+			unpaired = i;
+		} else {
+			partner[i] = unpaired;
+			partner[unpaired] = i;
+			unpaired = -1;
+		}
+	}
+
+	return partner;
+}
+
 int main(int argc, char **argv)
 {
 	struct scx_pair *skel;
@@ -49,6 +144,9 @@ int main(int argc, char **argv)
 	__u64 seq = 0, ecode;
 	__s32 stride, i, opt, outer_fd;
 	__u32 pair_id;
+	__s32 *partner;
+	bool use_stride = false;
+	int smt = 0;
 
 	libbpf_set_print(libbpf_print_fn);
 	signal(SIGINT, sigint_handler);
@@ -61,13 +159,14 @@ int main(int argc, char **argv)
 	skel->rodata->nr_cpu_ids = libbpf_num_possible_cpus();
 	skel->rodata->pair_batch_dur_ns = __COMPAT_ENUM_OR_ZERO("scx_public_consts", "SCX_SLICE_DFL");
 
-	/* pair up the earlier half to the latter by default, override with -s */
+	/* without SMT, pair up the earlier half to the latter by default */
 	stride = skel->rodata->nr_cpu_ids / 2;
 
 	while ((opt = getopt(argc, argv, "S:vh")) != -1) {
 		switch (opt) {
 		case 'S':
 			stride = strtoul(optarg, NULL, 0);
+			use_stride = true;
 			break;
 		case 'v':
 			verbose = true;
@@ -103,8 +202,10 @@ int main(int argc, char **argv)
 		skel->rodata_pair_cpu->pair_cpu[i] = -1;
 
 	printf("Pairs: ");
+	partner = use_stride ? NULL : smt_partners(skel->rodata->nr_cpu_ids, &smt);
 	for (i = 0; i < skel->rodata->nr_cpu_ids; i++) {
-		int j = (i + stride) % skel->rodata->nr_cpu_ids;
+		int j = partner ? partner[i] :
+				  (i + stride) % skel->rodata->nr_cpu_ids;
 
 		if (skel->rodata_pair_cpu->pair_cpu[i] >= 0)
 			continue;
@@ -128,6 +229,10 @@ int main(int argc, char **argv)
 		printf("[%d, %d] ", i, j);
 	}
 	printf("\n");
+	free(partner);
+
+	if (smt > 2)
+		printf("WARNING: %d-way SMT, CPU pairs don't cover whole cores\n", smt);
 
 	SCX_OPS_LOAD(skel, pair_ops, scx_pair, uei);
 

base-commit: 56e710e6a221654f36ca06e7ca7b2bd3747a2892
-- 
2.56.0

