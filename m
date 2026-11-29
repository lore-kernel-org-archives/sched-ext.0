Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945048;
	b=JhSh+/ltyxTYd/PUBRNM8l3OgoCNQWVaYkwkX5EbHq0oPT7ESsmDu/cONMvmb2QZhC8s
	 T37hSaCgtRz81c6Lk6ovQMFfdGWOdfATYoduKH6QubfUQ7SroEVepn6/9n4l3OMi1T28L
	 Z35y6w8XkUYjQDWm4zd/hw3PGXeiZtyX32X3BkRqjmeVFDouAY0QknFtCRaF0tShRNoc7
	 R/Ys2oAU1VH6gCBW/umkZHKb+C9Di/VUb20wX0XqtZygcKmPokv0hoh5a9T2uJanml3t7
	 UgQJ05aMjY0l7pbu9naRgCjAUXUUWKyaPKsfsGV1tsjCKmzhzmscQshrhVERL9r5V0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945048;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:From:
	 To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=tzP3Yb4lZNhuNT9uMeo3qPvk9e6woz9MP+LCBJKriRo=;
	b=w3ZpAf0e0mOMD1ElOImynNAB4k2FetIlgU5IUPP8Zyg4brhIsZUyErnnd7EHY+BVVfZV
	 9jHtC6fbZxYjHQ3yEJOlXv9IHLWgpz0DTEp86nvn/J/94G8y8yltts40O3vM3DvgYeRIb
	 qOr2PEyQN2NaN+5zliXsUlQ+dMxEDO+Kcal+ahTmUc88I6nvWHEvNeTKPrB/fKtpXeWNm
	 SWn97qVlDyf7jJGNiFnCdASF2gzA0XLhrlrUbvIOlODHffb+gtGJHGxnFEZhxrUzY+uJi
	 x3pql1udOtQw0NjeA6JspBXDTFo4ufKKSshFZmaT/p4n9gh/XkpAJztHidiRbSrU1wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=AyE8XQJA;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96A6606A31C
	for <sched-ext@lists.linux.dev>; Sun, 29 Nov 2026 09:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96A6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=AyE8XQJA
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id C131182F65;
	Sun, 29 Nov 2026 10:37:18 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NbBTpi6TetFC; Sun, 29 Nov 2026 10:37:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1795945037; bh=L5TP1D7qxKIOju455kd+Ow50IhqyeYmiyVdvCIeRr1w=;
	h=From:To:Cc:Subject:Date;
	b=AyE8XQJAuuEHykUuBDkmhmYAvrJVqREgZ4ZqWb9FLoqC0ataMSLmtPXbLXZAdKERT
	 DZQyML4tYlW3nmsYMLn/7XeFIGxoV5XUuaAW8ekRIWqAupB749cnmHc+cLiEV54Uoi
	 yuhD04K0WAA/qudAUDiDMiKiSYIeJgeF/fR7p2xyk666pUld8+5N+9EqZmRckcpwhp
	 72A7qn9zauBCJOPzlUK6naMVRyTK2UkztnuiFIduWMRvQhy6H0pXsYvpAqNx7C96B0
	 hBlkDlu4mMDoCFkF/10UggwDD/74171AsnbbgVZhqipA7XNSympB6ARzLslMq5fmk8
	 Te5Z3d39fSc2A==
From: Masoud Aghasi <maghasi@disroot.org>
To: sched-ext@lists.linux.dev
Cc: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	linux-kernel@vger.kernel.org,
	Masoud Aghasi <maghasi@disroot.org>
Subject: [PATCH sched_ext/for-7.4-fixes] sched_ext: Fix kernel OOB memory read in scx_bpf_x_bstr kfuncs
Date: Sun, 29 Nov 2026 09:35:55 +0000
Message-ID: <20261129093555.3890002-1-maghasi@disroot.org>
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

For scx_bpf_exit_bstr(), scx_bpf_error_bstr(), scx_bpf_dump_bstr()
and scx_bpf_sub_kill_bstr() kfuncs, fmt parameter is defined as a
dynamic string pointer which could be of any length. This causes a
kernel out-of-bound memory read inside the bpf_bprintf_prepare()
for loop, when passing strings with lengths higher than INT_MAX.

This patch fixes the bug by adding the __str suffix to the fmt
parameter definition so the verifier could reject invalid strings.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Signed-off-by: Masoud Aghasi <maghasi@disroot.org>
---
 kernel/sched/ext/ext.c                   | 20 ++++++++++----------
 kernel/sched/ext/internal.h              |  2 +-
 kernel/sched/ext/sub.c                   |  6 +++---
 tools/sched_ext/include/scx/common.bpf.h |  8 ++++----
 4 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index a4a93ed97f7b..e1e0e73b6c1b 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -11357,7 +11357,7 @@ __bpf_kfunc_end_defs();
 
 __printf(5, 0)
 static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
-			 size_t line_size, char *fmt, unsigned long long *data,
+			 size_t line_size, const char *fmt, unsigned long long *data,
 			 u32 data__sz)
 {
 	struct bpf_bprintf_data bprintf_data = { .get_bin_args = true };
@@ -11375,7 +11375,7 @@ static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
 		return ret;
 	}
 
-	ret = bpf_bprintf_prepare(fmt, UINT_MAX, data_buf, data__sz / 8,
+	ret = bpf_bprintf_prepare(fmt, INT_MAX, data_buf, data__sz / 8,
 				  &bprintf_data);
 	if (ret < 0) {
 		scx_error(sch, "format preparation failed (%d)", ret);
@@ -11405,7 +11405,7 @@ static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
  */
 __printf(5, 0)
 bool scx_exit_bstr(struct scx_sched *sch, enum scx_exit_kind kind,
-		   s64 exit_code, struct scx_sched *fmt_blame, char *fmt,
+		   s64 exit_code, struct scx_sched *fmt_blame, const char *fmt,
 		   unsigned long long *data, u32 data__sz)
 {
 	struct scx_exit_info *ei = sch->exit_info;
@@ -11441,7 +11441,7 @@ __bpf_kfunc_start_defs();
  * disabling.
  */
 __printf(2, 0)
-__bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, char *fmt,
+__bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, const char *fmt__str,
 				   unsigned long long *data, u32 data__sz,
 				   const struct bpf_prog_aux *aux)
 {
@@ -11451,7 +11451,7 @@ __bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, char *fmt,
 
 	sch = scx_prog_sched(aux);
 	if (likely(sch))
-		scx_exit_bstr(sch, SCX_EXIT_UNREG_BPF, exit_code, sch, fmt,
+		scx_exit_bstr(sch, SCX_EXIT_UNREG_BPF, exit_code, sch, fmt__str,
 			      data, data__sz);
 }
 
@@ -11466,7 +11466,7 @@ __bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, char *fmt,
  * disabling.
  */
 __printf(1, 0)
-__bpf_kfunc void scx_bpf_error_bstr(char *fmt, unsigned long long *data,
+__bpf_kfunc void scx_bpf_error_bstr(const char *fmt__str, unsigned long long *data,
 				    u32 data__sz, const struct bpf_prog_aux *aux)
 {
 	struct scx_sched *sch;
@@ -11475,7 +11475,7 @@ __bpf_kfunc void scx_bpf_error_bstr(char *fmt, unsigned long long *data,
 
 	sch = scx_prog_sched(aux);
 	if (likely(sch))
-		scx_exit_bstr(sch, SCX_EXIT_ERROR_BPF, 0, sch, fmt, data,
+		scx_exit_bstr(sch, SCX_EXIT_ERROR_BPF, 0, sch, fmt__str, data,
 			      data__sz);
 }
 
@@ -11493,7 +11493,7 @@ __bpf_kfunc void scx_bpf_error_bstr(char *fmt, unsigned long long *data,
  * multiple calls. The last line is automatically terminated.
  */
 __printf(1, 0)
-__bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
+__bpf_kfunc void scx_bpf_dump_bstr(const char *fmt__str, unsigned long long *data,
 				   u32 data__sz, const struct bpf_prog_aux *aux)
 {
 	struct scx_sched *sch;
@@ -11514,10 +11514,10 @@ __bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
 
 	/* append the formatted string to the line buf */
 	ret = __bstr_format(sch, buf->data, buf->line + dd->cursor,
-			    sizeof(buf->line) - dd->cursor, fmt, data, data__sz);
+			    sizeof(buf->line) - dd->cursor, fmt__str, data, data__sz);
 	if (ret < 0) {
 		scx_dump_line(dd->s, "%s[!] (\"%s\", %p, %u) failed to format (%d)",
-			      dd->prefix, fmt, data, data__sz, ret);
+			      dd->prefix, fmt__str, data, data__sz, ret);
 		return;
 	}
 
diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index c77f62cd7bc9..bdc968b71f1d 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -2349,7 +2349,7 @@ int scx_sched_sysfs_add(struct scx_sched *sch);
 bool scx_is_descendant(struct scx_sched *sch, struct scx_sched *ancestor);
 __printf(5, 0) bool scx_exit_bstr(struct scx_sched *sch, enum scx_exit_kind kind,
 				  s64 exit_code, struct scx_sched *fmt_blame,
-				  char *fmt, unsigned long long *data, u32 data__sz);
+				  const char *fmt, unsigned long long *data, u32 data__sz);
 
 extern raw_spinlock_t scx_sched_lock;
 extern struct mutex scx_enable_mutex;
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 7c069a289766..0deef348c176 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -3180,7 +3180,7 @@ __bpf_kfunc s32 scx_bpf_sub_caps(u64 cgroup_id, u64 caps, struct scx_cmask *out_
  * Naming a sched that exists but is not a direct child aborts the parent.
  */
 __printf(2, 0)
-__bpf_kfunc s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, char *fmt,
+__bpf_kfunc s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, const char *fmt__str,
 				      unsigned long long *data, u32 data__sz,
 				      const struct bpf_prog_aux *aux)
 {
@@ -3207,7 +3207,7 @@ __bpf_kfunc s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, char *fmt,
 		return -EINVAL;
 	}
 
-	scx_exit_bstr(child, SCX_EXIT_PARENT_KILL, 0, parent, fmt, data, data__sz);
+	scx_exit_bstr(child, SCX_EXIT_PARENT_KILL, 0, parent, fmt__str, data, data__sz);
 	return 0;
 }
 
@@ -3237,7 +3237,7 @@ __bpf_kfunc s32 scx_bpf_sub_caps(u64 cgroup_id, u64 caps, struct scx_cmask *out_
 	return -EOPNOTSUPP;
 }
 
-__bpf_kfunc s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, char *fmt,
+__bpf_kfunc s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, const char *fmt__str,
 				      unsigned long long *data, u32 data__sz,
 				      const struct bpf_prog_aux *aux)
 {
diff --git a/tools/sched_ext/include/scx/common.bpf.h b/tools/sched_ext/include/scx/common.bpf.h
index 6194484d4d9a..648188ce6606 100644
--- a/tools/sched_ext/include/scx/common.bpf.h
+++ b/tools/sched_ext/include/scx/common.bpf.h
@@ -74,9 +74,9 @@ int bpf_iter_scx_dsq_new(struct bpf_iter_scx_dsq *it, u64 dsq_id, u64 flags) __k
 struct task_struct *bpf_iter_scx_dsq_next(struct bpf_iter_scx_dsq *it) __ksym __weak;
 void bpf_iter_scx_dsq_destroy(struct bpf_iter_scx_dsq *it) __ksym __weak;
 bool scx_bpf_dsq_reenq_task(struct bpf_iter_scx_dsq *it, struct task_struct *p) __ksym __weak;
-void scx_bpf_exit_bstr(s64 exit_code, char *fmt, unsigned long long *data, u32 data__sz) __ksym __weak;
-void scx_bpf_error_bstr(char *fmt, unsigned long long *data, u32 data_len) __ksym;
-void scx_bpf_dump_bstr(char *fmt, unsigned long long *data, u32 data_len) __ksym __weak;
+void scx_bpf_exit_bstr(s64 exit_code, const char *fmt__str, unsigned long long *data, u32 data__sz) __ksym __weak;
+void scx_bpf_error_bstr(const char *fmt__str, unsigned long long *data, u32 data_len) __ksym;
+void scx_bpf_dump_bstr(const char *fmt__str, unsigned long long *data, u32 data_len) __ksym __weak;
 u32 scx_bpf_cpuperf_cap(s32 cpu) __ksym __weak;
 u32 scx_bpf_cpuperf_cur(s32 cpu) __ksym __weak;
 void scx_bpf_cpuperf_set(s32 cpu, u32 perf) __ksym __weak;
@@ -123,7 +123,7 @@ u32 scx_bpf_cidperf_cur(s32 cid) __ksym __weak;
 s32 scx_bpf_sub_grant(u64 cgroup_id, u64 caps, const struct scx_cmask __arena *cmask__arena, struct scx_cmask __arena *denied_out__arena__nullable) __ksym __weak;
 void scx_bpf_sub_revoke(u64 cgroup_id, u64 caps, const struct scx_cmask __arena *cmask__arena) __ksym __weak;
 s32 scx_bpf_sub_caps(u64 cgroup_id, u64 caps, struct scx_cmask __arena *out__arena) __ksym __weak;
-s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, char *fmt, unsigned long long *data, u32 data__sz) __ksym __weak;
+s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, const char *fmt__str, unsigned long long *data, u32 data__sz) __ksym __weak;
 
 /*
  * Use the following as @it__iter when calling scx_bpf_dsq_move[_vtime]() from
-- 
2.47.3

