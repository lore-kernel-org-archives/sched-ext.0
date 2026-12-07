Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647510;
	b=3XviWyXv6CNUXskMb8wa/ka/7+wC93p6Kf1Re2pVli5fz4T2C1AdbcCnSanFyeHuUpwm
	 +zEkAeE8quttLKx7HAFx4XngZ2va9yzEgN4s48fDgJEoi6osfTb9HxEq6qrMOJ7eMWBUR
	 apEgPvZzGn+6XClO2Tt6KtkZ4VbQcnFHWGshwpkOmiZeISmk8F8H64jtOJcANXIlTH47O
	 KFToNEsPpmo1XEGJM6NURDcP5qZBVN6KiXkjzfXD+7QV4NiplDN6k/fMx47LXiyL3/Ljs
	 dLyFlDYMumelO7/g8otTkGiRCKmNVu57lIsPCne03jJUSN7APFvsOJ8QCV+PyKAbaFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647510;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:From:
	 To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=Zx871GAdrKTqWfjQ9Qbk6iEDjJx/yZtzEDe9/oUwsHs=;
	b=i8TKVXwHalb7HqpIfPN4A5+143QdsfKsMMM8bKkwE6Cu1KPYrw2F5UFEU1ISIgB7xAjN
	 TeBFOq89IG6mc9eJU4G3W475TE5kHXG3yaG6XdBRM+Bx/EbTyn494E+DYL+GafzYM/wKS
	 WuQsGZVypSMjCruuuXno2ohOSEW/89tmI/jhBrkZnbl+En3AO9RplzS0vw15HQVHa8LPD
	 q6dywoRIAm4+1p4CNFbDDZGcU7uym0XKsHj5tOeY4NyRV/awPqRAFOkybmZNa1Ab096WJ
	 Uo07xLXK/XWaXRRh9/b9+gIOGykZiNJsdlLt9RlEHBu7f4p3xZ77fCBVdJ1nGjw9cxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=gS6MbBGp;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52E7606A330
	for <sched-ext@lists.linux.dev>; Mon,  7 Dec 2026 12:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E52E7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=gS6MbBGp
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id EEB5C80084;
	Mon, 07 Dec 2026 13:45:06 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nyPBQl1bQiy3; Mon,  7 Dec 2026 13:45:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1796647505; bh=P2+C6bAv38i0QY99V70EqM1oy4WPtw3Ewsjd5Ht1hME=;
	h=From:To:Cc:Subject:Date;
	b=gS6MbBGpYuMrvjobWQjsLsT6Z0+BKBXjAkFFcoZhiHcgaltyJIKDMI6rttbdOgpkC
	 ghOXJIJKLBcizeOSeQLZKs+ilUKkSp/yfSFBbyeh/0dG+YOLqgaYZbkaltsWoCsigN
	 2wvj9azsxmxRI+Pa8b7T1/X51rOI7HIsDKdgo5xBiLP3zOy8BUfi1bdrsgdTn7lXu3
	 VERSz6c42/F1qD2Ada8k0Zpszb6YKZBalj/E99IwvTSxHMITDkobuzJgKoUZqTBSos
	 gC9GusUogGgr3xMaR57xl71OF5bRmkHHLp2V3rUpZnFJm6ZQuqaW7RVjZLQqnsZdV/
	 fDPpF+3EcsdrA==
From: Masoud Aghasi <maghasi@disroot.org>
To: sched-ext@lists.linux.dev
Cc: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	linux-kernel@vger.kernel.org,
	Masoud Aghasi <maghasi@disroot.org>
Subject: [PATCH sched_ext/for-7.4-fixes] sched_ext: Fix watchdog not detecting all stalled sub-schedulers
Date: Mon,  7 Dec 2026 12:43:55 +0000
Message-ID: <20261207124356.3756630-1-maghasi@disroot.org>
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

The stall watchdog stops scanning after finding the first timed-out
runnable task. check_rq_for_timeouts() breaks out of the runnable-list
traversal, and scx_watchdog_workfn() then breaks out of
the online-CPU traversal.

This prevents a single watchdog pass from detecting multiple stalled
schedulers. In a sub-scheduler hierarchy, a stalled task belonging to
one scheduler can therefore delay detection and exit of other
independently stalled schedulers until subsequent watchdog passes.

Continue scanning the remaining runnable tasks and online CPUs after
requesting a scheduler exit. This allows independent stalled
schedulers to be detected during the same watchdog pass.

Fixes: 2c91169377f4 ("sched_ext: Blame the DSQ's owning scheduler for a runnable stall")
Signed-off-by: Masoud Aghasi <maghasi@disroot.org>
---

Reproducer:

The following AI-assisted selftest demonstrates the issue using
a CID-form root scheduler and three CID-form child schedulers.

The root delegates CPU 1 to the first child scheduler and CPU 2 to
the other two child schedulers. Each child has a userspace worker
task assigned to its cgroup and CPU. The workers are initially
blocked on pipes, allowing userspace to configure their cgroups and
switch them to SCHED_EXT before releasing them.

Each child's enqueue callback deliberately leaves its worker
undispatched, causing the child scheduler's runnable-task watchdog
to detect a stall. The test verifies that all three child schedulers
eventually exit with SCX_EXIT_ERROR_STALL while the root scheduler
remains enabled.

This test is not fully deterministic. Workers are released
sequentially, so their enqueue callbacks, and consequently their
runnable timestamps, do not necessarily occur at the same time.
The time available for the first worker to trigger its watchdog can
be shorter than the time available for the last worker. In addition,
watchdog execution and scheduler teardown are asynchronous, so
their timing can vary with system load.


sub_sched_stall_exit.c
```c
// SPDX-License-Identifier: GPL-2.0
/*
 * Verify that three CID-form child schedulers independently exit on runnable
 * task stalls while their root scheduler remains enabled.
 */
#define _GNU_SOURCE
#include <bpf/bpf.h>
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <sched.h>
#include <scx/common.h>
#include <signal.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/syscall.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#include "cgroup_util.h"
#include "scx_test.h"
#include "sub_sched_stall_exit_child.bpf.skel.h"
#include "sub_sched_stall_exit_root.bpf.skel.h"

#ifndef SCHED_EXT
#define SCHED_EXT 7
#endif

#define NR_CHILDREN 3
#define FIRST_CHILD_CPU 1
#define SECOND_CHILD_CPU 2
#define THIRD_CHILD_CPU 2
#define WAIT_TIMEOUT_MS 9000
#define SETUP_TIMEOUT_MS 5000
#define ENQUEUE_TIMEOUT_MS 5000

struct test_worker {
  pid_t pid;
  int start_fd;
};

struct sub_sched_stall_ctx {
  struct sub_sched_stall_exit_root *root_skel;
  struct sub_sched_stall_exit_child *child_skel[NR_CHILDREN];
  char child_cg[NR_CHILDREN][PATH_MAX];
  u64 child_cgid[NR_CHILDREN];
  bool cg_created[NR_CHILDREN];
  int child_cpu[NR_CHILDREN];
};

static u64 now_ns(void) {
  struct timespec ts;

  clock_gettime(CLOCK_MONOTONIC, &ts);
  return (u64)ts.tv_sec * 1000000000ULL + ts.tv_nsec;
}

static int pin_current(int cpu) {
  cpu_set_t set;

  CPU_ZERO(&set);
  CPU_SET(cpu, &set);
  return sched_setaffinity(0, sizeof(set), &set);
}

static int switch_pid_to_ext(pid_t pid) {
  struct sched_param sp = {.sched_priority = 0};

  return sched_setscheduler(pid, SCHED_EXT, &sp);
}

static u64 get_cgroup_id(const char *path) {
  union {
    u64 id;
    unsigned char bytes[8];
  } id = {};
  struct file_handle *handle;
  int mount_id, ret;

  handle = calloc(1, sizeof(*handle) + sizeof(id));
  if (!handle)
    return 0;

  handle->handle_bytes = sizeof(id);
  ret = name_to_handle_at(AT_FDCWD, path, handle, &mount_id, 0);
  if (!ret && handle->handle_bytes == sizeof(id))
    memcpy(id.bytes, handle->f_handle, sizeof(id));
  else if (!ret)
    ret = -EINVAL;

  free(handle);
  return ret ? 0 : id.id;
}

static bool wait_pid_sleeping(pid_t pid, u64 timeout_ms) {
  char path[64], buf[256];
  u64 deadline = now_ns() + timeout_ms * 1000000ULL;

  snprintf(path, sizeof(path), "/proc/%d/stat", pid);
  while (now_ns() < deadline) {
    int fd = open(path, O_RDONLY);

    if (fd >= 0) {
      ssize_t n = read(fd, buf, sizeof(buf) - 1);

      close(fd);
      if (n > 0) {
        char *rp;

        buf[n] = '\0';
        rp = strrchr(buf, ')');
        if (rp && rp[1] == ' ' && rp[2] == 'S')
          return true;
      }
    }
    usleep(1000);
  }
  return false;
}

/*
 * A forked worker must not retain the struct_ops link FDs inherited from the
 * test runner. close_range() is available on the kernels targeted by this
 * test; keep a fallback for older build/test environments.
 */
static void close_child_fds(void) {
#ifdef SYS_close_range
  if (!syscall(SYS_close_range, 3U, UINT_MAX, 0U))
    return;
#endif
  {
    long max_fd = sysconf(_SC_OPEN_MAX);
    int fd;

    if (max_fd < 0 || max_fd > 1048576)
      max_fd = 1048576;
    for (fd = 3; fd < max_fd; fd++)
      close(fd);
  }
}

/*
 * Start a worker blocked on a pipe. The parent first puts it in the target
 * cgroup and changes its policy to SCHED_EXT, then releases it to become
 * runnable. The worker's empty child enqueue callback leaves it stalled.
 */
static int spawn_blocked_worker(struct test_worker *worker, int cpu) {
  int gate[2];
  pid_t pid;

  worker->pid = -1;
  worker->start_fd = -1;

  if (pipe(gate))
    return -1;

  pid = fork();
  if (pid < 0) {
    close(gate[0]);
    close(gate[1]);
    return -1;
  }

  if (pid == 0) {
    char token;
    ssize_t n;

    close(gate[1]);
    if (dup2(gate[0], STDIN_FILENO) < 0)
      _exit(2);
    if (gate[0] != STDIN_FILENO)
      close(gate[0]);
    close_child_fds();

    if (pin_current(cpu))
      _exit(2);

    do {
      n = read(STDIN_FILENO, &token, 1);
    } while (n < 0 && errno == EINTR);
    close(STDIN_FILENO);
    if (n != 1)
      _exit(0);

    /*
     * If the child scheduler exits, the task returns to the root and
     * blocks here instead of burning a CPU while userspace cleans up.
     */
    for (;;)
      pause();
  }

  close(gate[0]);
  worker->pid = pid;
  worker->start_fd = gate[1];

  if (!wait_pid_sleeping(pid, SETUP_TIMEOUT_MS)) {
    errno = ECHILD;
    return -1;
  }

  return 0;
}

static int release_worker(struct test_worker *worker, const char *cg_path) {
  char token = 'x';

  if (cg_enter(cg_path, worker->pid))
    return -1;
  if (switch_pid_to_ext(worker->pid))
    return -1;
  if (write(worker->start_fd, &token, 1) != 1)
    return -1;

  close(worker->start_fd);
  worker->start_fd = -1;
  return 0;
}

static void stop_workers(struct test_worker workers[NR_CHILDREN]) {
  int i;

  for (i = 0; i < NR_CHILDREN; i++) {
    if (workers[i].start_fd >= 0) {
      close(workers[i].start_fd);
      workers[i].start_fd = -1;
    }
    if (workers[i].pid > 0)
      kill(workers[i].pid, SIGKILL);
  }
}

static void reap_workers(struct test_worker workers[NR_CHILDREN]) {
  int i;

  for (i = 0; i < NR_CHILDREN; i++) {
    if (workers[i].pid > 0) {
      while (waitpid(workers[i].pid, NULL, 0) < 0) {
        if (errno == EINTR)
          continue;
        if (errno != ECHILD)
          SCX_ERR("waitpid(%d) failed (%d)", workers[i].pid, errno);
        break;
      }
      workers[i].pid = -1;
    }
  }
}

static void report_child_exit(int cpu,
                              struct sub_sched_stall_exit_child *skel) {
  SCX_ERR("CPU%d child exited with kind=%llu code=%lld msg='%s'", cpu,
          (unsigned long long)skel->data->uei.kind,
          (long long)skel->data->uei.exit_code, skel->data->uei.msg);
}

static enum scx_test_status setup(void **ctx_ptr) {
  struct sub_sched_stall_ctx *ctx;
  char cgroup_root[PATH_MAX];
  cpu_set_t allowed;
  int i;

  if (!__COMPAT_struct_has_field("sched_ext_ops", "sub_cgroup_id")) {
    printf("SKIP: sub-schedulers are not supported\n");
    return SCX_TEST_SKIP;
  }

  if (cg_find_unified_root(cgroup_root, sizeof(cgroup_root), NULL)) {
    printf("SKIP: cgroup root not found\n");
    return SCX_TEST_SKIP;
  }

  if (sched_getaffinity(0, sizeof(allowed), &allowed))
    SCX_FAIL("Failed to get CPU affinity (%d)", errno);

  /* This scenario specifically assigns children to CPU IDs 1 and 2. */
  if (sysconf(_SC_NPROCESSORS_ONLN) < 3 || !CPU_ISSET(0, &allowed) ||
      !CPU_ISSET(1, &allowed) || !CPU_ISSET(2, &allowed)) {
    printf("SKIP: CPUs 0, 1 and 2 must be online and available\n");
    return SCX_TEST_SKIP;
  }

  ctx = calloc(1, sizeof(*ctx));
  SCX_FAIL_IF(!ctx, "Failed to allocate test context");

  ctx->child_cpu[0] = FIRST_CHILD_CPU;
  ctx->child_cpu[1] = SECOND_CHILD_CPU;
  ctx->child_cpu[2] = THIRD_CHILD_CPU;

  for (i = 0; i < NR_CHILDREN; i++) {
    if (snprintf(ctx->child_cg[i], sizeof(ctx->child_cg[i]),
                 "%s/scx_sub_sched_stall_%d_%d", cgroup_root, getpid(),
                 i) >= (int)sizeof(ctx->child_cg[i])) {
      SCX_ERR("Child cgroup path is too long");
      goto fail;
    }
    if (cg_create(ctx->child_cg[i])) {
      SCX_ERR("Failed to create child cgroup %s (%d)", ctx->child_cg[i], errno);
      goto fail;
    }
    ctx->cg_created[i] = true;
    ctx->child_cgid[i] = get_cgroup_id(ctx->child_cg[i]);
    if (!ctx->child_cgid[i]) {
      SCX_ERR("Failed to get cgroup ID for %s", ctx->child_cg[i]);
      goto fail;
    }
  }

  ctx->root_skel = sub_sched_stall_exit_root__open();
  if (!ctx->root_skel) {
    SCX_ERR("Failed to open root skeleton");
    goto fail;
  }
  SCX_ENUM_INIT(ctx->root_skel);
  if (sub_sched_stall_exit_root__load(ctx->root_skel)) {
    SCX_ERR("Failed to load root skeleton");
    goto fail;
  }

  ctx->root_skel->bss->child_cgids[0] = ctx->child_cgid[0];
  ctx->root_skel->bss->child_cgids[1] = ctx->child_cgid[1];
  ctx->root_skel->bss->child_cgids[2] = ctx->child_cgid[2];
  ctx->root_skel->bss->child_cpus[0] = ctx->child_cpu[0];
  ctx->root_skel->bss->child_cpus[1] = ctx->child_cpu[1];
  ctx->root_skel->bss->child_cpus[2] = ctx->child_cpu[2];

  for (i = 0; i < NR_CHILDREN; i++) {
    ctx->child_skel[i] = sub_sched_stall_exit_child__open();
    if (!ctx->child_skel[i]) {
      SCX_ERR("Failed to open child %d skeleton", i);
      goto fail;
    }
    SCX_ENUM_INIT(ctx->child_skel[i]);
    ctx->child_skel[i]->struct_ops.sub_sched_stall_exit_child_ops->sub_cgroup_id =
        ctx->child_cgid[i];
    if (sub_sched_stall_exit_child__load(ctx->child_skel[i])) {
      SCX_ERR("Failed to load child %d skeleton", i);
      goto fail;
    }
    ctx->child_skel[i]->bss->target_cpu = ctx->child_cpu[i];
    ctx->child_skel[i]->bss->enqueue_count = 0;
  }

  *ctx_ptr = ctx;
  return SCX_TEST_PASS;

fail:
  /* setup() owns all resources until it successfully publishes ctx_ptr. */
  for (i = 0; i < NR_CHILDREN; i++) {
    if (ctx->child_skel[i])
      sub_sched_stall_exit_child__destroy(ctx->child_skel[i]);
  }
  if (ctx->root_skel)
    sub_sched_stall_exit_root__destroy(ctx->root_skel);
  for (i = 0; i < NR_CHILDREN; i++) {
    if (ctx->cg_created[i])
      cg_destroy(ctx->child_cg[i]);
  }
  free(ctx);
  return SCX_TEST_FAIL;
}

static enum scx_test_status run(void *ctx_ptr) {
  struct sub_sched_stall_ctx *ctx = ctx_ptr;
  struct bpf_link *root_link = NULL;
  struct bpf_link *child_link[NR_CHILDREN] = {};
  struct test_worker workers[NR_CHILDREN] = {
      {.pid = -1, .start_fd = -1},
      {.pid = -1, .start_fd = -1},
      {.pid = -1, .start_fd = -1},
  };
  enum scx_test_status status = SCX_TEST_FAIL;
  u64 deadline;
  u64 stall_kind = EXIT_KIND(SCX_EXIT_ERROR_STALL);
  bool child_exited[NR_CHILDREN] = {};
  int i;

  memset(&ctx->root_skel->data->uei, 0, sizeof(ctx->root_skel->data->uei));
  for (i = 0; i < NR_CHILDREN; i++)
    memset(&ctx->child_skel[i]->data->uei, 0,
           sizeof(ctx->child_skel[i]->data->uei));

  root_link =
      bpf_map__attach_struct_ops(ctx->root_skel->maps.sub_sched_stall_exit_root_ops);
  if (!root_link) {
    if (errno == EOPNOTSUPP) {
      printf(
          "SKIP: CID-form sched_ext or sub-scheduler support is unavailable\n");
      status = SCX_TEST_SKIP;
    } else {
      SCX_ERR("Failed to attach root scheduler (%d)", errno);
    }
    goto out;
  }

  for (i = 0; i < NR_CHILDREN; i++) {
    child_link[i] = bpf_map__attach_struct_ops(
        ctx->child_skel[i]->maps.sub_sched_stall_exit_child_ops);
    if (!child_link[i]) {
      if (errno == EOPNOTSUPP) {
        printf("SKIP: CONFIG_EXT_SUB_SCHED is not enabled\n");
        status = SCX_TEST_SKIP;
      } else {
        SCX_ERR("Failed to attach child %d scheduler (%d)", i, errno);
      }
      goto out;
    }
  }

  /* Start all workers asleep, then assign cgroup and SCHED_EXT before wakeup.
   */
  for (i = 0; i < NR_CHILDREN; i++) {
    if (spawn_blocked_worker(&workers[i], ctx->child_cpu[i])) {
      SCX_ERR("Failed to start worker %d for CPU %d (%d)", i, ctx->child_cpu[i],
              errno);
      goto out;
    }
    if (release_worker(&workers[i], ctx->child_cg[i])) {
      SCX_ERR("Failed to release worker %d for CPU %d (%d)", i,
              ctx->child_cpu[i], errno);
      goto out;
    }
  }

  /* Confirm that each child actually received its test task. */
  deadline = now_ns() + ENQUEUE_TIMEOUT_MS * 1000000ULL;
  while (now_ns() < deadline) {
    bool all_enqueued = true;

    if (UEI_EXITED(ctx->root_skel, uei)) {
      SCX_ERR("Root scheduler exited unexpectedly before child stalls");
      goto out;
    }
    for (i = 0; i < NR_CHILDREN; i++) {
      if (!__atomic_load_n(&ctx->child_skel[i]->bss->enqueue_count,
                           __ATOMIC_ACQUIRE))
        all_enqueued = false;
    }
    if (all_enqueued)
      break;
    usleep(1000);
  }
  for (i = 0; i < NR_CHILDREN; i++) {
    if (!__atomic_load_n(&ctx->child_skel[i]->bss->enqueue_count,
                         __ATOMIC_ACQUIRE)) {
      SCX_ERR("Child scheduler %d for CPU %d did not enqueue its worker", i,
              ctx->child_cpu[i]);
      goto out;
    }
  }

  /* Wait for all children independently; either one may exit first. */
  deadline = now_ns() + WAIT_TIMEOUT_MS * 1000000ULL;
  while (now_ns() < deadline) {
    if (UEI_EXITED(ctx->root_skel, uei)) {
      SCX_ERR(
          "Root scheduler exited unexpectedly: kind=%llu code=%lld msg='%s'",
          (unsigned long long)ctx->root_skel->data->uei.kind,
          (long long)ctx->root_skel->data->uei.exit_code,
          ctx->root_skel->data->uei.msg);
      goto out;
    }

    for (i = 0; i < NR_CHILDREN; i++)
      child_exited[i] = UEI_EXITED(ctx->child_skel[i], uei);
    if (child_exited[0] && child_exited[1] && child_exited[2])
      break;

    usleep(1000);
  }

  for (i = 0; i < NR_CHILDREN; i++) {
    if (!UEI_EXITED(ctx->child_skel[i], uei)) {
      SCX_ERR("Timed out waiting for child scheduler %d on CPU %d to exit", i,
              ctx->child_cpu[i]);
      goto out;
    }
    if (ctx->child_skel[i]->data->uei.kind != stall_kind) {
      report_child_exit(ctx->child_cpu[i], ctx->child_skel[i]);
      SCX_ERR(
          "Child scheduler %d on CPU %d did not exit due to a watchdog stall",
          i, ctx->child_cpu[i]);
      goto out;
    }
  }

  if (UEI_EXITED(ctx->root_skel, uei)) {
    SCX_ERR("Root scheduler exited before test completion: kind=%llu code=%lld "
            "msg='%s'",
            (unsigned long long)ctx->root_skel->data->uei.kind,
            (long long)ctx->root_skel->data->uei.exit_code,
            ctx->root_skel->data->uei.msg);
    goto out;
  }

  status = SCX_TEST_PASS;

out:
  /*
   * Keep the root attached while child schedulers detach. Their tasks are
   * reparented to the root, whose sub_detach() callback enables root DSQ
   * draining on the newly reclaimed CID. Then disable the root so pending
   * SIGKILLs can be processed by the normal scheduler before waitpid().
   */
  stop_workers(workers);
  for (i = 0; i < NR_CHILDREN; i++) {
    if (child_link[i]) {
      bpf_link__destroy(child_link[i]);
      child_link[i] = NULL;
    }
  }
  if (root_link) {
    bpf_link__destroy(root_link);
    root_link = NULL;
  }
  reap_workers(workers);

  return status;
}

static void cleanup(void *ctx_ptr) {
  struct sub_sched_stall_ctx *ctx = ctx_ptr;
  int i;

  if (!ctx)
    return;

  for (i = 0; i < NR_CHILDREN; i++) {
    if (ctx->child_skel[i])
      sub_sched_stall_exit_child__destroy(ctx->child_skel[i]);
  }
  if (ctx->root_skel)
    sub_sched_stall_exit_root__destroy(ctx->root_skel);
  for (i = 0; i < NR_CHILDREN; i++) {
    if (ctx->cg_created[i])
      cg_destroy(ctx->child_cg[i]);
  }
  free(ctx);
}

static struct scx_test sub_sched_stall = {
    .name = "sub_sched_stall_exit",
    .description = "Verify independent child scheduler watchdog exits",
    .setup = setup,
    .run = run,
    .cleanup = cleanup,
};
REGISTER_SCX_TEST(&sub_sched_stall);
```

sub_sched_stall_exit_root.bpf.c
```c
// SPDX-License-Identifier: GPL-2.0
/*
 * CID-form root scheduler for the sub_sched_stall_exit selftest.
 *
 * CPU 1 and CPU 2 are delegated to separate child schedulers (one scheduler
 * for CPU 1 and two schedulers for CPU 2). The root dispatches on CPU 0 and
 * all other CIDs. Once a child detaches, its tasks have been returned to
 * the root and the root can drain its DSQ on that CID.
 */
#include <scx/common.bpf.h>

char _license[] SEC("license") = "GPL";

#define ROOT_DSQ 0
#define NR_CHILDREN 3

struct {
  __uint(type, BPF_MAP_TYPE_ARENA);
  __uint(map_flags, BPF_F_MMAPABLE);
  __uint(max_entries, 1 << 4);
} arena SEC(".maps");

/* One-cid scratch mask used when delegating CPU1 and CPU2 to the children. */
u64 __arena_global grant_cmask[4];

/* Configured by userspace before attaching the root scheduler. */
u64 child_cgids[NR_CHILDREN];
u32 child_cpus[NR_CHILDREN];
s32 child_cids[NR_CHILDREN];
s32 root_cpu0_cid;
u32 child_detached[NR_CHILDREN];
bool is_child1_dispatched = false;

UEI_DEFINE(uei);

s32 BPF_STRUCT_OPS(sub_sched_stall_exit_root_select_cid, struct task_struct *p,
                   s32 prev_cid, u64 wake_flags) {
  /* Reserve the child CIDs while their child schedulers are attached. */
  if (prev_cid < 0 ||
      (prev_cid == child_cids[0] && !READ_ONCE(child_detached[0])) ||
      (prev_cid == child_cids[1] && !READ_ONCE(child_detached[1])) ||
      (prev_cid == child_cids[2] && !READ_ONCE(child_detached[2])))
    return root_cpu0_cid;

  return prev_cid;
}

void BPF_STRUCT_OPS(sub_sched_stall_exit_root_enqueue, struct task_struct *p,
                    u64 enq_flags) {
  scx_bpf_dsq_insert(p, ROOT_DSQ, SCX_SLICE_DFL, enq_flags);
}

void BPF_STRUCT_OPS(sub_sched_stall_exit_root_dispatch, s32 cid,
                    struct task_struct *prev) {
  if (cid == child_cids[0]) {
    if (READ_ONCE(child_detached[0]))
      scx_bpf_dsq_move_to_local(ROOT_DSQ, 0);
    else
      /* The child can legitimately dispatch nothing while stalled. */
      (void)scx_bpf_sub_dispatch(child_cgids[0]);
    return;
  }

  if (cid == child_cids[1]) {
    if (READ_ONCE(child_detached[1]) && READ_ONCE(child_detached[2])) {
      scx_bpf_dsq_move_to_local(ROOT_DSQ, 0);
    } else if (READ_ONCE(child_detached[1])) {
      (void)scx_bpf_sub_dispatch(child_cgids[2]);
    } else {
      if (!is_child1_dispatched || READ_ONCE(child_detached[2])) {
        is_child1_dispatched = true;
        (void)scx_bpf_sub_dispatch(child_cgids[1]);
      } else {
        (void)scx_bpf_sub_dispatch(child_cgids[2]);
      }
    }
    return;
  }

  /* Root-owned CIDs: CPU 0 and every available CPU with ID greater than 2. */
  scx_bpf_dsq_move_to_local(ROOT_DSQ, 0);
}

s32 BPF_STRUCT_OPS_SLEEPABLE(sub_sched_stall_exit_root_sub_attach,
                             struct scx_sub_attach_args *args) {
  struct scx_cmask __arena *mask = (struct scx_cmask __arena *)grant_cmask;
  u64 cgid = args->ops->sub_cgroup_id;
  s32 cid = -1;
  s32 ret;

  if (cgid == child_cgids[0])
    cid = child_cids[0];
  else if (cgid == child_cgids[1])
    cid = child_cids[1];
  else if (cgid == child_cgids[2])
    cid = child_cids[2];

  if (cid < 0)
    return -EINVAL;

  cmask_init(mask, cid, 1);
  cmask_set(cid, mask);

  /* The child needs the baseline capability to use its assigned CID. */
  ret = scx_bpf_sub_grant(cgid, SCX_CAP_ENQ_IMMED, mask, NULL);
  if (ret)
    scx_bpf_error("failed to grant CID %d to child cgroup %llu: %d", cid, cgid,
                  ret);

  return ret;
}

void BPF_STRUCT_OPS(sub_sched_stall_exit_root_sub_detach,
                    struct scx_sub_detach_args *args) {
  u64 cgid = args->ops->sub_cgroup_id;

  /* Tasks have been returned to the root before this callback is invoked. */
  if (cgid == child_cgids[0])
    WRITE_ONCE(child_detached[0], 1);
  else if (cgid == child_cgids[1])
    WRITE_ONCE(child_detached[1], 1);
  else if (cgid == child_cgids[2])
    WRITE_ONCE(child_detached[2], 1);
}

s32 BPF_STRUCT_OPS_SLEEPABLE(sub_sched_stall_exit_root_init) {
  /* Force a reference to the arena-backed grant mask. */
  grant_cmask[0] = 0;

  root_cpu0_cid = scx_bpf_cpu_to_cid(0);
  child_cids[0] = scx_bpf_cpu_to_cid(child_cpus[0]);
  child_cids[1] = scx_bpf_cpu_to_cid(child_cpus[1]);
  child_cids[2] = scx_bpf_cpu_to_cid(child_cpus[2]);

  if (root_cpu0_cid < 0 || child_cids[0] < 0 || child_cids[1] < 0 ||
      child_cids[2] < 0 || child_cids[0] == child_cids[1] ||
      child_cids[1] != child_cids[2])
    return -EINVAL;

  return scx_bpf_create_dsq(ROOT_DSQ, -1);
}

void BPF_STRUCT_OPS(sub_sched_stall_exit_root_exit, struct scx_exit_info *ei) {
  UEI_RECORD(uei, ei);
}

SCX_OPS_CID_DEFINE(sub_sched_stall_exit_root_ops,
                   .select_cid = (void *)sub_sched_stall_exit_root_select_cid,
                   .enqueue = (void *)sub_sched_stall_exit_root_enqueue,
                   .dispatch = (void *)sub_sched_stall_exit_root_dispatch,
                   .sub_attach = (void *)sub_sched_stall_exit_root_sub_attach,
                   .sub_detach = (void *)sub_sched_stall_exit_root_sub_detach,
                   .init = (void *)sub_sched_stall_exit_root_init,
                   .exit = (void *)sub_sched_stall_exit_root_exit,
                   .flags = SCX_OPS_SWITCH_PARTIAL, .timeout_ms = 30000,
                   .name = "sub_stall_exit_root");

```

sub_sched_stall_exit_child.bpf.c:
```c
// SPDX-License-Identifier: GPL-2.0
/*
 * CID-form child scheduler for the sub_sched_stall_exit selftest.
 *
 * Each userspace-loaded instance is attached to one child cgroup and owns one
 * CID. Its enqueue callback deliberately leaves runnable tasks undispatched,
 * causing the child's own runnable-task watchdog to exit that scheduler.
 */
#include <scx/common.bpf.h>

char _license[] SEC("license") = "GPL";

struct {
  __uint(type, BPF_MAP_TYPE_ARENA);
  __uint(map_flags, BPF_F_MMAPABLE);
  __uint(max_entries, 1 << 4);
} arena SEC(".maps");

/* Reference to ensure this scheduler uses its arena. */
u64 __arena_global arena_anchor;

/* Configured by userspace before attaching this child instance. */
u32 target_cpu;
s32 target_cid = -1;
u64 enqueue_count;

UEI_DEFINE(uei);

s32 BPF_STRUCT_OPS(sub_sched_stall_exit_child_select_cid, struct task_struct *p,
                   s32 prev_cid, u64 wake_flags) {
  return target_cid;
}

void BPF_STRUCT_OPS(sub_sched_stall_exit_child_enqueue, struct task_struct *p,
                    u64 enq_flags) {
  /* Record that the worker reached this child scheduler. */
  __sync_fetch_and_add(&enqueue_count, 1);

  /* No DSQ insertion: leave the task runnable but undispatched. */
  if (target_cid >= 0)
    scx_bpf_kick_cid(target_cid, SCX_KICK_IDLE);
}

void BPF_STRUCT_OPS(sub_sched_stall_exit_child_dispatch, s32 cid,
                    struct task_struct *prev) {
  /* Intentionally dispatch nothing. */
}

s32 BPF_STRUCT_OPS_SLEEPABLE(sub_sched_stall_exit_child_init) {
  /* Make the arena part of this scheduler's BPF program. */
  arena_anchor = 1;

  target_cid = scx_bpf_cpu_to_cid(target_cpu);
  return target_cid < 0 ? -EINVAL : 0;
}

void BPF_STRUCT_OPS(sub_sched_stall_exit_child_exit, struct scx_exit_info *ei) {
  UEI_RECORD(uei, ei);
}

SCX_OPS_CID_DEFINE(sub_sched_stall_exit_child_ops,
                   .select_cid = (void *)sub_sched_stall_exit_child_select_cid,
                   .enqueue = (void *)sub_sched_stall_exit_child_enqueue,
                   .dispatch = (void *)sub_sched_stall_exit_child_dispatch,
                   .init = (void *)sub_sched_stall_exit_child_init,
                   .exit = (void *)sub_sched_stall_exit_child_exit,
                   .flags = SCX_OPS_SWITCH_PARTIAL, .timeout_ms = 5000,
                   .name = "sub_stall_exit_child");
```

 kernel/sched/ext/ext.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 2fed78e6928e..8ff0a801bc28 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4501,12 +4501,11 @@ void scx_rq_deactivate(struct rq *rq)
 	handle_hotplug(rq, false);
 }
 
-static bool check_rq_for_timeouts(struct rq *rq)
+static void check_rq_for_timeouts(struct rq *rq)
 {
 	struct scx_sched *sch;
 	struct task_struct *p;
 	struct rq_flags rf;
-	bool timed_out = false;
 
 	rq_lock_irqsave(rq, &rf);
 	sch = rcu_dereference_bh(scx_root);
@@ -4529,13 +4528,10 @@ static bool check_rq_for_timeouts(struct rq *rq)
 				   "%s[%d] failed to run for %u.%03us",
 				   p->comm, p->pid, dur_ms / 1000,
 				   dur_ms % 1000);
-			timed_out = true;
-			break;
 		}
 	}
 out_unlock:
 	rq_unlock_irqrestore(rq, &rf);
-	return timed_out;
 }
 
 static void scx_watchdog_workfn(struct work_struct *work)
@@ -4546,9 +4542,7 @@ static void scx_watchdog_workfn(struct work_struct *work)
 	WRITE_ONCE(scx_watchdog_timestamp, jiffies);
 
 	for_each_online_cpu(cpu) {
-		if (unlikely(check_rq_for_timeouts(cpu_rq(cpu))))
-			break;
-
+		check_rq_for_timeouts(cpu_rq(cpu));
 		cond_resched();
 	}
 
-- 
2.47.3

