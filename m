Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029659;
	b=pGWPEUY18ZXbCpyGHyZuZz8wX+z0Lg4uNKvx/mS03spoWjmtDZfTvYXAl14jA24yQ7zB
	 z33UpGK1R/RQsGUJTcDBp6rGSfveQsyUL3jJD20HfmIkpxjBY91m5icxt9SBKBa/L5AHH
	 P7NUb+PUkuRiLNyOVCTyBAONmI+D28uiB4zXVtwiovvFOPqKeC1JHYy4GWkzzg9Nn1il0
	 FcvF2kdlAb35P1JWrGZgiGy22V0EdPPKbmkk04rgUoGnOxbZ5SYit6wgp/DUhc4JrCckI
	 22GuSwM3CGi8v8RLfZGnZZicvc/MRpnhEbCGUglOad7YnNCdYcXDOCQsDGV1MZk8cPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029659;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uiA4+yeH5ClRgZTylgaM7kpLH1Ya1o5wA5TEqzgwxHw=;
	b=BPuPYUlOMtn/42zNiVHngd3OQZjH3zVjzPec4H1A9hVbYZu9RNG9xC8Unwj1+WCxmtYb
	 ZNn/pL6d9wxi7gRPM9+18MYm5kFsd1+C49zQnYFoH0uiVHqDsYo2xq9dtv+zO7QwJ8sEJ
	 xb+t0ueXQW9gNti9UDQgT4fKupO2NKqxhSmxl0TZ/1YU4MmXBzDA0sOA/Y5PCk1gcHhSJ
	 su6qXrarucdkgwxlIf279nK/dwZPYP+MU+M2/hPHUJHa5MvKgD3BP3w439nRDHIznXdF2
	 A5agMkBwA+rKsOgvUA36hRHGEotERHxzlqPGQAdY7gsrbZTedcmmuWpVnUppjnVq+NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kn3kxEMB;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A347606A31A;
	Fri, 11 Dec 2026 22:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A347606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kn3kxEMB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797029658; x=1828565658;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uiA4+yeH5ClRgZTylgaM7kpLH1Ya1o5wA5TEqzgwxHw=;
  b=Kn3kxEMBDZkfozdKcgy2GzZDX28mYd0w9L9Tyam1emJ/6KNHzQ3U8BDo
   BODYFn/Q/T8EhqqYt67RJxkndz9u4gDEO/FlKa31+TaqNqYtN5xfp4plo
   /DeLsh/HC68WnfvC7Tl59URoc/7aiFi/xSTA9k/gQA2ef7jA4n/crbJhg
   ffuVeJacaO85dt04unP8BHYvoYdNKKJ2dCQdMBAx7NZVpz8d3oH0W419s
   teBacCp9i8ST71QyR2ve/XXRaiJY7vwCLeJiINFGpu1VIkN+xB6JV9rxA
   /2EdymVTLRsDyffU/wRL9oTpB+Le5UFD3IXDsOkWw5r1ugB8EQPvu10x+
   g==;
X-CSE-ConnectionGUID: fGrUfryGTk61fazMycy7NQ==
X-CSE-MsgGUID: 3NjRaFj6TwmmWnT1Qg4pQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6065283"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6065283"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:54:18 -0800
X-CSE-ConnectionGUID: sXvXZvn0RR60Qb1HGLIPuA==
X-CSE-MsgGUID: awkax7xERdKI64GmwfFgsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16182345"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 14:54:11 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc9VA-00000000BNP-0tNH;
	Fri, 11 Dec 2026 22:54:08 +0000
Date: Sat, 12 Dec 2026 06:53:31 +0800
From: kernel test robot <lkp@intel.com>
To: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com,
	peterz@infradead.org, juri.lelli@redhat.com,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com,
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org,
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	qyousef@layalina.io, christian.loehle@arm.com,
	pierre.gondois@arm.com, sshegde@linux.ibm.com,
	kayracizmeci@gmail.com, tim.c.chen@linux.intel.com,
	elif.topuz@arm.com, qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <20261212064727.32WYNaOO-lkp@intel.com>
References: <20261211141119.1442608-12-vincent.guittot@linaro.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211141119.1442608-12-vincent.guittot@linaro.org>

Hi Vincent,

kernel test robot noticed the following build warnings:

[auto build test WARNING on tip/sched/core]
[also build test WARNING on peterz-queue/sched/core next-20261211]
[cannot apply to amd-pstate/linux-next amd-pstate/bleeding-edge linus/master v7.4-rc6]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Vincent-Guittot/sched-fair-Always-clear-se-exec_start-when-migrated/20261211-151059
base:   tip/sched/core
patch link:    https://lore.kernel.org/r/20261211141119.1442608-12-vincent.guittot%40linaro.org
patch subject: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261212/20261212064727.32WYNaOO-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212064727.32WYNaOO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212064727.32WYNaOO-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/sched/fair.c:10219:2: warning: releasing raw_spinlock 'rq_lockp(cur_rq)' that was not held [-Wthread-safety-analysis]
    10219 |         task_rq_unlock(cur_rq, next_task, &rf);
          |         ^
   kernel/sched/fair.c:10224:1: warning: raw_spinlock 'rq_lockp(_task_rq_lock(next_task, rf))' is still held at the end of function [-Wthread-safety-analysis]
    10224 | }
          | ^
   kernel/sched/fair.c:10203:11: note: raw_spinlock acquired here
    10203 |         cur_rq = task_rq_lock(next_task, &rf);
          |                  ^
   kernel/sched/sched.h:2044:27: note: expanded from macro 'task_rq_lock'
    2044 | #define task_rq_lock(...) __acquire_ret(_task_rq_lock(__VA_ARGS__), __rq_lockp(__ret))
         |                           ^
   include/linux/compiler-context-analysis.h:451:3: note: expanded from macro '__acquire_ret'
     451 |                 __acquire(ret_expr);            \
         |                 ^
   include/linux/compiler-context-analysis.h:375:23: note: expanded from macro '__acquire'
     375 | #define __acquire(x)            __acquire_ctx_lock(x)
         |                                 ^
>> kernel/sched/fair.c:10250:3: warning: calling function 'fair_push_task' requires holding raw_spinlock 'rq_lockp(rq)' exclusively [-Wthread-safety-analysis]
    10250 |                 fair_push_task(rq, p);
          |                 ^
   3 warnings generated.


vim +10250 kernel/sched/fair.c

 10227	
 10228	static void fair_push_tasks(struct rq *rq)
 10229	{
 10230		struct list_head *tasks = &rq->cfs_tasks;
 10231		struct sched_entity *se;
 10232		struct task_struct *p;
 10233		int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);
 10234	
 10235		while (!list_empty(tasks)) {
 10236			if (--max_loop <= 0)
 10237				return;
 10238	
 10239			p = list_first_entry(tasks, struct task_struct, se.group_node);
 10240	
 10241			se = &p->se;
 10242			list_move_tail(&se->group_node, tasks);
 10243	
 10244			if (!__check_pushable_fair_task(rq, p))
 10245				continue;
 10246	
 10247			if (!fair_check_pushable_task(rq, p))
 10248				continue;
 10249	
 10250			fair_push_task(rq, p);
 10251		}
 10252	}
 10253	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
