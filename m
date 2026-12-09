Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855219;
	b=JeFjeEBUYhWYWo1nqiU+QI1Mj8fFXW5tKPH4Jz0y+omdOGjljqNpsvMUjGekpGIXlGsn
	 RvfODFp/rbklYKd7UHuT01Wspf/II7O7WJ3K3lXD011i/xKSObj3yh8y1Y9hm+a13FvvN
	 WnOTMfbW7Ju91Axg6pai6i9M8poSewJnpmDjQabLWD9TELVt1pYzdilEz74OOuMC1i8x5
	 CsUrVFtlZKFV8fX8mEcg4pqq6rO6frT6VxbfwUG/hJWfyW49OhMCAw35MsSu0Esjwh4l0
	 xkZqfIli8YAD7cKb61wgmVwHcz2GEcukdjdX79TIChmsdOsbbXBdFo3rkcjjpAuBH9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855219;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mtcTRws6hfgvl3cwA8MOO/X6D9r3hFSe5AeEL6A5dgE=;
	b=uOllFbVp3DH1SDTPovb5UrRsRNWLVnv0UJgcy0cgJwhTY6qRIuUfpr+9E+AJsmIYfFC8
	 037PBZeyt7/7Ztzj1mJ799PpPEaAEzGUO3P6jreQsio96u4TCuOexCHtc5Ai823E0ttB8
	 lUKbc5VFUM3qLtb0YoFx0gydJycBW7uMreuF+mg1fqsooZyCep2Bzfff+5xvaUK2ezXWr
	 p5OtcBbtKqHbSE2kPh6p6JpgNasaQffpPty2bijO66FbGpBCqGz08u3gco1itTI8AFMcO
	 6u8YaoJEzJkcvStYdZSOm4Yohzv4vcInY+CGQEAQjok7CAK/9pA+2sB+fZZFVih2vpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Pp1L2i/B";
	arc=none smtp.remote-ip=91.218.175.236
Received: from mta0.migadu.com (out-236.mta0.migadu.com [91.218.175.236])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA59606A31D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 22:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Pp1L2i/B
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=iR6ZCoou2fZJB71vSd9Tci2F2/XYwRFoxYeJ1Mqadd4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796855216; v=1; x=1797460016;
 b=Pp1L2i/Ba6QpLG/Uv7ssML6s/mJyTJX6ZS1bCLyJbMOdMfQrgsqvquQaWaemcqKDI6KbQHqA
 oBzHU/WeIevfiA37RxD9tzoAzyyzzgL7VKBsGVSg7NBVTxA/Zad33IJyhNv6wzl768NP2gBQ7tC
 mEU4ZESPKcwi28K5qEPs7hoM=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 6e5c057c672cfafa;
	Wed, 09 Dec 2026 22:26:56 +0000
X-Mizu-Trace-ID: 6e5c057c672cfafa
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	sched-ext@lists.linux.dev,
	"Jose E . Marchesi" <jose.marchesi@oracle.com>,
	David Faust <david.faust@oracle.com>
Subject: [PATCH bpf-next v2 0/3] bpf: Use GCC's __arena keyword for the BPF arena
Date: Wed,  9 Dec 2026 14:26:23 -0800
Message-ID: <20261209222629.36046-1-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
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

GCC as of 2026-11-30 supports BPF arena, with commit f5701b9ae408
("bpf: support the arena address space [PR124974]") for GCC 17.
It supports this via the keyword based named address spaces vs.
clang's __attribute__((address_space(1))). To distinguish between
the two it advertises __BPF_FEATURE_ARENA vs. clang's
__BPF_FEATURE_ADDR_SPACE_CAST.

This series adapts bpf to GCC:
 - 1/3 defines __arena as the keyword in various places (libarena,
   bpf_testmod.h, bpftool). libarena then also defines
   __BPF_FEATURE_ADDR_SPACE_CAST for GCC, so the arena tests need no
   change.
 - 2/3 does the same in sched_ext
 - 3/3 accepts GCC's __BPF_FEATURE_ARENA in the two places that do not
   include libarena: __skip_without_arena and verifier_loop_need.

Tested on bpf-next a1cee05b9e57. v2 builds the same code as v1 for every
selftest prog, under clang and GCC, so the v1 results below still hold.

 - No change for clang 24 runs (In BTF, an arena kfunc pointer from
   vmlinux.h now has the "arena" type tag.)

 - GCC, test_progs-bpf_gcc. A/B testing against a compiler lacking __arena
   support.

  before: Summary: 828/8077 PASSED, 842 SKIPPED, 69/282 FAILED
  after:  Summary: 825/8100 PASSED, 813 SKIPPED, 72/289 FAILED

Verdict changes, before -> after:

  arena_data_ptrs/ptrs_and_bss               SKIP -> OK
  arena_kfunc/arena_arg_forms                SKIP -> OK
  arena_kfunc/arena_arg_mixed                SKIP -> OK
  arena_kfunc/arena_arg_subprog              SKIP -> OK
  arena_kfunc/arena_args5                    SKIP -> OK
  arena_kfunc_jit/arena_arg_jit_args5        SKIP -> OK
  arena_list                                 SKIP -> FAIL
  arena_list/arena_list_1                    SKIP -> FAIL
  arena_list/arena_list_1000                 SKIP -> FAIL
  arena_list/arena_list_1000_nonsleepable    SKIP -> FAIL
  arena_list/arena_list_1_nonsleepable       SKIP -> FAIL
  arena_race                                 SKIP -> OK
  arena_race/fault_free_realloc              SKIP -> OK
  arena_race/realloc_during_deferred_free    SKIP -> OK
  arena_race/realloc_during_free             SKIP -> OK
  arena_strsearch                            FAIL -> OK
  arena_strsearch/arena_strsearch            FAIL -> OK
  linked_externs/skel_arena                  SKIP -> OK
  plain_c_arena_htab                         OK -> FAIL
  plain_c_arena_htab/arena_htab_llvm         OK -> FAIL
  plain_c_arena_list                         OK -> FAIL
  plain_c_arena_list/arena_list_add          OK -> FAIL
  plain_c_arena_list/run                     SKIP -> FAIL
  plain_c_arena_strsearch                    SKIP -> OK
  plain_c_arena_strsearch/arena_strsearch    SKIP -> OK
  plain_c_verifier_arena_large               SKIP -> OK
  plain_c_verifier_arena_large/big_alloc2    SKIP -> OK
  verifier_arena                             OK -> FAIL
  verifier_arena/basic_alloc1                SKIP -> OK
  verifier_arena/basic_alloc1_nosleep        SKIP -> OK
  verifier_arena/basic_alloc2                SKIP -> OK
  verifier_arena/basic_alloc2_nosleep        SKIP -> OK
  verifier_arena/check_arena_arg_ret         SKIP -> FAIL
  verifier_arena_globals1                    SKIP -> OK
  verifier_arena_globals1/check_relocation   SKIP -> OK
  verifier_arena_globals1/check_reserve1     SKIP -> OK
  verifier_arena_globals2                    SKIP -> OK
  verifier_arena_globals2/check_reserve2     SKIP -> OK
  verifier_arena_large/big_alloc1            SKIP -> OK
  verifier_arena_large/big_alloc2            SKIP -> OK
  verifier_arena_large/big_alloc3            SKIP -> OK
  verifier_arena_large/big_alloc4            SKIP -> OK

verifier_loop_need/"need: an address in arena is not followed" is
compiled out before, and passes after.

24 arena subtests now pass. 23 of them were SKIP. arena_strsearch was
FAIL, because its string was a generic pointer. 8 subtests now fail.
Two of them, plain_c_arena_htab/arena_htab_llvm and
plain_c_arena_list/arena_list_add, passed before only because their
bodies are compiled out without an arena feature macro. All 8 failures
are GCC bugs:

- arena_list (4), plain_c_arena_list (2) and plain_c_arena_htab (1):
  GCC converts a null pointer to the arena without addr_space_cast, so
  the NULL path stores through a scalar:

    53: (7b) *(u64 *)(r5 +16) = r9
    R5 invalid mem access 'scalar'

- verifier_arena/check_arena_arg_ret (1): GCC drops the type tag on the
  return type of a function:

    Global function check_arena_arg_global() has unsupported return type. Only void, scalar, arena pointer, or a struct/union of scalars and arena pointers up to 16 bytes is supported.

The fixes for both go to GCC.

arena_htab, run on its own, passes before and after under clang. Under
GCC, arena_htab/arena_htab_llvm goes from SKIP to FAIL with the same
null pointer bug, and arena_htab/arena_htab_asm fails before and after.

Changes in v2:
 - Handle GCC in the libarena header instead of in each test: define
   __BPF_FEATURE_ADDR_SPACE_CAST once __arena is defined (Alexei).
   This drops the edits to the arena tests, libarena/common.h and
   bpf_arena_spin_lock.h, including the dead ENABLE_ATOMICS_TESTS ones
   (Sashiko).
 - verifier_loop_need keeps its check, now also accepting
   __BPF_FEATURE_ARENA: it does not include libarena, and no released
   binutils has addr_space_cast. Spell its address spaces in decimal
   (Sashiko).
 - sched_ext: test for GCC's macro first, as libarena now defines
   clang's for GCC too. Define __arena only if it is not defined yet,
   the same way libarena and bpf_testmod.h do, so the headers can come
   in any order (CI bot).

v1: https://lore.kernel.org/bpf/20261209184915.3323180-1-vineet.gupta@linux.dev/

Vineet Gupta (3):
  bpftool, selftests/bpf: Use GCC's __arena keyword for the BPF arena
  sched_ext: Use GCC's __arena keyword for the BPF arena
  selftests/bpf: Run the arena tests with GCC's __arena keyword

 .../bpf/bpftool/Documentation/bpftool-btf.rst  | 11 ++++++++---
 tools/bpf/bpftool/btf.c                        | 18 +++++++++++++++---
 .../include/scx/bpf_arena_common.bpf.h         | 16 +++++++++++++++-
 .../bpf/bpftool_btf_dump_sorted.expected       |  5 +++++
 .../bpf/bpftool_btf_dump_unsorted.expected     |  5 +++++
 .../bpf/libarena/include/bpf_arena_common.h    | 17 +++++++++++++++++
 .../bpf/prog_tests/bpftool_btf_dump.c          |  6 +++---
 tools/testing/selftests/bpf/progs/bpf_misc.h   |  2 +-
 .../selftests/bpf/progs/verifier_loop_need.c   |  4 ++--
 .../selftests/bpf/test_kmods/bpf_testmod.h     |  2 ++
 10 files changed, 73 insertions(+), 13 deletions(-)

-- 
2.53.1-Meta

