Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041493;
	b=NF7QGqHk7XeOQNBIxafdDi1WD4WanVDsUlsoGs29/Mkh9jkBFAqGzDG4mS9DmuO2u+Nl
	 brXxuNs6RbrEZhXBqzJu2H9zYjlsGQfWPfyEwYQptgjQ8MmWhZ9y6UB6eSizN1RVMZNrQ
	 F2PuX8Vd5KPvTr9thLqR4iyOiWhMhanS5vk6242rGf+w/uxD2ONllf/wHg6tbPWp915bp
	 wf2hmuzz8/Z9tfRi+RtYsHv0sYSvss+wLkXojD7V1hmnM8i6iQj/DunZ1NJjn2MCPRZOC
	 LDNQxlr3ICvLYtVcRR822A2CDGOVMUBi8zlxdJCmmDikNN07OJ2zYCVflqNTHHngsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041493;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HXMIhVkNcvd9oson15XdcXL8xb6y3UeKl2rXrppLXGk=;
	b=5oZLyzzly1C1FEipPH3uFHWvtnXSF/OK0qqgVx1vnZVwk3h1lmS7aDJ5sy8+O2ywMvys
	 JF7LPPHeCgC0CsX6HpE84hERyjbW0eaVwFX6UvtN0LHkaSFevz4uG470O6Fu2oGf3c6zQ
	 LY+4hEOUWdizMyDGoeuhOn5XJxRIZGe0Yeo373iUpHkxE1nUNLW9V938bl+vRGFtnNfKv
	 DM73RVWq0u7bxxoJBl+KTCweewoqlaOgNnF7542rQD+6IpjgwUzEeSpaVhyWbcCz6ZSwr
	 VwVFPQYi8pXFRIAS1rBxC/3gDOYv5E7Hd2yeWAlL6u8hDgC5dC0DxuWdh4+JwQ1ZLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XmzRAK2G;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E4A606A329;
	Sat, 12 Dec 2026 02:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E4A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XmzRAK2G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797041492; x=1828577492;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=HXMIhVkNcvd9oson15XdcXL8xb6y3UeKl2rXrppLXGk=;
  b=XmzRAK2GvWjuvtWv6ujh4ThHT6NJSEkCxpQMvuFROGN8ekoIEcTtOron
   4RpKylH4jY5JKYCr4kxEVv0R9zkaIl4+zBGUh5Gsy7WRO1Ci3/zsxFUPc
   IU5YWyCBlzR9x6qhEU6CXfWBtglJh5gXFpF89z8YfWBNJpm4QiHhM6k1A
   zxu454ghiFx49CaquSf9uBmmMdGhItSu4bqKDPBEG6DpQ5OjhOi8ykba7
   LK+Z3bjLA7y1KawK0egdLG7JAa0kcOdGw9m1MrhO4IIado6KXvYhc5jSx
   F6yzyn7kBAtvFI2pTidQoi9v7AHw48xgRr205uQXAwGNCylWtiLFoeZVE
   Q==;
X-CSE-ConnectionGUID: fC/g/4DuQ+OYVuPNs9PZmg==
X-CSE-MsgGUID: rowkU+6NQvSsooQJdwLl2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5987441"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5987441"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 18:11:31 -0800
X-CSE-ConnectionGUID: lVEienZ6RsahCEB3OKFLag==
X-CSE-MsgGUID: t5swMWIWQe2W8DyZ0Anuhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="17732314"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 11 Dec 2026 18:11:26 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcCa2-00000000Bfz-1D95;
	Sat, 12 Dec 2026 02:11:22 +0000
Date: Sat, 12 Dec 2026 10:10:09 +0800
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
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for
 fair
Message-ID: <20261212095506.AgbhNDEB-lkp@intel.com>
References: <20261211141119.1442608-16-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-16-vincent.guittot@linaro.org>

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
patch link:    https://lore.kernel.org/r/20261211141119.1442608-16-vincent.guittot%40linaro.org
patch subject: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for fair
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261212/20261212095506.AgbhNDEB-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212095506.AgbhNDEB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212095506.AgbhNDEB-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/sched/fair.c:10273:3: warning: calling function 'fair_push_task' requires holding raw_spinlock 'rq_lockp(rq)' exclusively [-Wthread-safety-analysis]
    10273 |                 fair_push_task(rq, p);
          |                 ^
>> kernel/sched/fair.c:15838:7: warning: calling function 'tick_push_task' requires holding raw_spinlock 'rq_lockp(rq)' exclusively [-Wthread-safety-analysis]
    15838 |         if (!tick_push_task(curr, rq, rf)) {
          |              ^
   2 warnings generated.


vim +15838 kernel/sched/fair.c

 15795	
 15796	/*
 15797	 * scheduler tick hitting a task of our scheduling class.
 15798	 *
 15799	 * NOTE: This function can be called remotely by the tick offload that
 15800	 * goes along full dynticks. Therefore no local assumption can be made
 15801	 * and everything must be accessed through the @rq and @curr passed in
 15802	 * parameters.
 15803	 */
 15804	static void task_tick_fair(struct rq *rq, struct task_struct *curr, struct rq_flags *rf, int hrtick)
 15805	{
 15806		struct sched_entity *se = &curr->se;
 15807	
 15808		if (se->on_rq) {
 15809			unsigned long weight = NICE_0_LOAD;
 15810			struct cfs_rq *cfs_rq;
 15811	
 15812			for_each_sched_entity(se, cfs_rq) {
 15813				entity_tick(cfs_rq, se, hrtick);
 15814				weight = __calc_prop_weight(cfs_rq, se, weight);
 15815			}
 15816	
 15817			se = &curr->se;
 15818			reweight_eevdf(cfs_rq, se, weight, se->on_rq);
 15819	
 15820			if (!hrtick) {
 15821				for_each_sched_entity_bl(se, cfs_rq)
 15822					update_cfs_rq_h_load(group_cfs_rq(se), se, cfs_rq);
 15823			}
 15824		}
 15825	
 15826		if (hrtick)
 15827			return;
 15828	
 15829		task_tick_core(rq, curr);
 15830	
 15831		 /* If there is no SD; there is no balancing, and none of this matters */
 15832		if (!rcu_dereference_sched_domain(rq->sd))
 15833			return;
 15834	
 15835		task_tick_numa(rq, curr);
 15836		task_tick_cache(rq, curr);
 15837	
 15838		if (!tick_push_task(curr, rq, rf)) {
 15839			update_misfit_status(curr, rq);
 15840			check_update_overutilized_status(task_rq(curr));
 15841		}
 15842	}
 15843	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
