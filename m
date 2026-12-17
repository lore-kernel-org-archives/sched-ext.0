Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797493725;
	b=pOLC74KoUjGboVPq58WVcnZbYih8iXksPq8wLdRBivIR1k5sZthJ9zdZlNnOIplbyXiB
	 v0p/j7m2IEbucUgM/dMGYz6E1jT7fSPz1SEXmuW2ePAiM3xd5bkENPQiq7EueNvBPFW26
	 BMLKWcdGhu1h65Tnhh4JrNiNzEndh7mxlvm3RvlK1UOAdUPGKITi/2Fjtkw4IieTJATGp
	 2abBYAScol/+C34yitWQ8PuqHLaXhT83BnXAGHcUxFLxx1EFccRE6LIdxpXlimBJJcdpW
	 YtbZPCpF8fI2OfIF7tmx9lEVtyXa5lYLassA8w09iHf2sJtNfesVnHMepR41RRT7Q9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493725;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7IGfiZ8vkyhapkeg7Ay8EGmJnpKFX/wQlmNo8pnkgU8=;
	b=jUO4wjJnNHBdU+3rvb2+w7nFLy1a2ii9kZ+HjDmuEBSn5qMlCnCLeoJ05TreGQa5cEg/
	 6oNBYdjmrdtcGMrRUuTV6D4/WmI1rZhhtfwLwCCsY9j5nBIIgGLR3LHatWkM9MgC+USor
	 M8YM+uptECb1gy4O5mTBfREBRuHBVeEAJAmU8Z31a0jaafkCSKSNtSBvuiWlSqIrD3l1L
	 XwCcm25quRSydcGWOdevPTS5jIul6pmBQXs7u8T/nZoB8rCRo4Oki638Tjyyty1ja06ND
	 yhVDShye6trp4KKRSATKmRFqZkT110Hxs1f4WKvUQ7tQXjA6gu+J2oilbGDCK+ejz8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LXQXmxQq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.66
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010066.outbound.protection.outlook.com [52.101.201.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BAE606A32D
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 07:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BAE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LXQXmxQq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HuL16NUcQaprn8zJLTNGCv1OfXoSIXSPUvoI6lA+PhnG1J8FMPWyblZDKi+lL4ZrTZU/tP9NlkiSd03KXXRRGkueAC0vc7wZSYyQwrZlhFE9TPmR8N6b3tOILJiw0tHt2ArV/7L025KPgEZ/0TpzgvC6OKI28DOKze/ei5PRwkZqca4Bbp12FQG8D9rcnzzXg7IHMBiOdDdNqUF4UVugNwGMYvk1V9PZeUnt57dGVCtruuiWpTaXrjcXk1GfzPJGi9+RgI094Z/o0HAHwwTCaPldzhfHz31NOuu9aICcfDLnJlE/esJz1VtQsk1OS+7pL6xhdX74uaskqKdwvuydYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7IGfiZ8vkyhapkeg7Ay8EGmJnpKFX/wQlmNo8pnkgU8=;
 b=itPAbNPIzwj8Pb28yXxi32WgOdWBo7Zoq2fAlqLv347vttD93setpf41g2sR6vK3NSaWLhkbTDYF8+9xqQmukvRuvL9tQUmW5PeX8JAjWYSVaUiYxqzbhTXUvt2uhPBhjiOe5ZGz1G9nq0xmBDz56pBrrvJCzjdoxFO1/5z8nz2c1g+e8rlTqodQbzGOLpOl7u+zbL/oxzjZyxwZbKwu1QI28862dhEyuGhq6P8pzJjBe5qQUqfNLuN4ybuwgWuir2zm5RJORk+ecpRiNbjHEJ+Mxvnf+RiSUlGOU4OlAeQCT4A+IIGn5aKOcw/dS98JvjO7fl4tEopJq3B87f4oqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7IGfiZ8vkyhapkeg7Ay8EGmJnpKFX/wQlmNo8pnkgU8=;
 b=LXQXmxQq/pnO1bCEIv483bPb15C56aMkocozYxUej8gjQR4tmTOnD8+liQtkHYco2aaUn3DNRHVZXMR+/gWfaefZ88E3ToKXJn/qPKN/VJgzHoNHrv0OMmWQN28kLquvcN0Vcn26byIluouk+yh2vCm7vcLVl4NmYxMruD5xOI0kSDyC3LaEUTy46NWAWATsGZbifgM+lPmEflEzHxR2A+dVjS9QAOY9bThUEtz8wNqBhjVH1+ellafcTGTySxrjMAeohhyEAxVlV5LbmlYwzVtCDzUfwyUlRB8cit42QezIGFIlMQ3Ncy8MUZeGa7Ay5CaYMtfCMej5rxEVFSS5Ug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CH3PR12MB8880.namprd12.prod.outlook.com (2603:10b6:610:17b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 07:48:38 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 07:48:36 +0000
Date: Thu, 17 Dec 2026 08:48:25 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Peng Huang <penghuang@google.com>
Cc: Tejun Heo <tj@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>,
	sched-ext@lists.linux.dev, David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	John Stultz <jstultz@google.com>, Tao Cui <cui.tao@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] sched_ext: Fix proxy donor blocking on class
 switches
Message-ID: <ayOTyR-jZ0G1RyCP@gpd4>
References: <cover.1797477291.git.penghuang@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797477291.git.penghuang@google.com>
X-ClientProxiedBy: MI3PEPF00004E9D.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::454) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CH3PR12MB8880:EE_
X-MS-Office365-Filtering-Correlation-Id: 424f40df-7c10-4bb4-adec-08df5c122846
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|10067099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261022113327099003|261022075727099003|261022105027099003|261026121527099003|6133799003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	sVggJYsrpsK3n637CmY0mhmS3WZSdnTu/l3UaajlJqb9jWdFKzHIX0V+zBG0A4VDoStWcBP4NzglyhfRlqlIlabNiwYwjfwxUfLWAwbGb3GG0qP3eStdklea4jNQ54GM9aEqM90KY5IzQuSMVx1ACrzjxFHjYNy5fyVOGzZjbGLgwjPFJoZ8Lea9ShBOdqDt8v0VRPn2bNt1OvzbKcWMC4h6b9F6NRRXvG5tQGushkYxmM/6LQlTBFII7sC+KqL7OTGI0mcfjV2DzMh+Hvsk+Ry13+gD24571YqutXtOyvbKKGCFH13Bo1ZGTfk0MYXhy06RiHF0j2ULk7tJ0GNiF4rG3UP6Vl+aSVmiUt8SFtsv3p13r7dj9q22tUIzOyNL2ILUlmEjHupq+RUSn8XzRqXpOEf1NJeBR082MvpTj9BOGw5zCJo9ziZD4HB3TSHcfSTEh9/bHalefmyRUgOu/KbKhmo6arbcQG4uyujl3gPCC3ZlV/Uy3KUh+s0mxtQKBKOm+eIu65PxRGQcqpcHEUE8yyLnzRXJXciRuP5pO8vhQASut0bRb8rfhjvI86iqc4hYR3Lm4FB9f0Q3xcp6ZS0vq5Jrx3cYd+xfgXYJIdXvMRr4STPC8PYqrtkGj5tte0mbGrwTS3PFcekigRIkxdbozv+zD0zr6kSDIj/0XhA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022113327099003)(261022075727099003)(261022105027099003)(261026121527099003)(6133799003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5RvhHRgodVFMNZaMblQW9EGaMDr0RQgJ/jOXZIfHdgsbJTRr3pu+MY2bdx9D?=
 =?us-ascii?Q?CSqMPSMfL3XOL4DRvrQE8wuN3rYKwNFJHCqP7dlcCvteZuGgDyRs7pJL1wed?=
 =?us-ascii?Q?sT6QVioeQdAvfjcTf5rmLJWJyzPDv7c8l9gXbrmDcLiOkdKtwbuNqMkzZEON?=
 =?us-ascii?Q?+/FbLvA0cB1t2aJ/Sn7PEUOSl4nePaHIg1QPSnGZX3vwzPJfIHy+693ApKB4?=
 =?us-ascii?Q?VjZ3SvYaHF5pZ/R/ooApHEyBqNC6s4VnipHXXR4i4nYJhF0Gd+i82zqo6kFB?=
 =?us-ascii?Q?tNrFX9EGYA+ZVBTRmQ/zOMNU1W15odMn+LR+nXl/IdvFtWQniS/iPI2v16nI?=
 =?us-ascii?Q?KwvkTY4EFqVt8A37zTiXEHWou8FEIXrae0BddARIG7d8UJ5fEJA/djULt87E?=
 =?us-ascii?Q?HoAM++UWHzTJNNO0tjhR6EXE6W3+yFhdPY5v4Cc2EmiOqVfC4XIFzeUxIZ9d?=
 =?us-ascii?Q?5va+KbxS5wSYOzuCenzuKI01JtmBlYuzYzhBEVjA51h/OnBwkMjlZ27CR5uM?=
 =?us-ascii?Q?EDhnY4bBxPpvk1D/2D4sSgYFDky48KhHTKXYdnHHggt8OVrbH8HEOVedFxcQ?=
 =?us-ascii?Q?AXlggbeFSMc60AssjvFJLH37BIe4YSaksU1PoPYuExK/h2TAu1Zo6k61pu+6?=
 =?us-ascii?Q?amuZ37eGE4OMjKh/SF6SdiKKtlfAOYe2rYoTZBZMTusiGRPzhWXI7OmdTHrB?=
 =?us-ascii?Q?r4ubJ8QGvtLHBSyVEMMPNMUpfq6gbF9CvVkYV/oLdmGwtpOV789/b8iP9Qkc?=
 =?us-ascii?Q?GbKNhvjxasSqGl30k305ai43ZpTsh5kjIHRPX6+MkOlvzKChI6I65BffVrlS?=
 =?us-ascii?Q?LBsZMV5hN40JFnfJIA8Rf8zE6Giyl+BtTbLdqKBarmibtwFKzYCH55R7gSzB?=
 =?us-ascii?Q?0RRJGPy+CWWXVWHQUy54GnzYTcz6vIWo8HvZarTxwj3i82kK9/bINIxzkKZ6?=
 =?us-ascii?Q?7C71t5OOpMYK/xLa8i+dhRSUU7PuHHpSjKc5uR8buy8WnBlCZj5POzh3TCSC?=
 =?us-ascii?Q?vIbolGOvoWTKy16XS9JIiaoW9N9N1LdQFPEpe7NN1uypSq0F7zHn3S06c307?=
 =?us-ascii?Q?36KLjH0xPh/Nbhq34kWASfaPIj/fycqb2GNqqj8qN/uVq9zR0A5kdo3MDdRQ?=
 =?us-ascii?Q?1O5kbt6tII1WSpxFJnmHRhRycP9X4BKuK6TFoMZhURluwBqyWwiEx9o3uONa?=
 =?us-ascii?Q?lfKWY26/bHecuEIVBmvB+0D3XuhfG1nF6SlEDnvo1vFgXPAGEAfAsOD3Kcsu?=
 =?us-ascii?Q?MzwWF235qxqqb5mX6Ki14iodqheD3+Tig5GWMTJEHIe3WQAqMsbEYUgaJJHd?=
 =?us-ascii?Q?/6J0Yt2MzdQDKoF0+QCisYrpwOTkI6H25+o8F7j4CndFf3M10FamY5ZAT7ZQ?=
 =?us-ascii?Q?bOp74rI3vC54rDV/sJ89NDgvGHzyYKwK3dDq7a1zeNH1WxEEsPhGfgW5HBjB?=
 =?us-ascii?Q?OsUSR5SgjVNlD0MUCMnZ/I0fbbp59MlPhmSClUPNSiC3pErgntWOMXrFkYDE?=
 =?us-ascii?Q?wjMlC6CzgeMr0QhcuMQXRHx2mTS/OV1lx9amp5T8SrShwTAMeDMylVK/hgQV?=
 =?us-ascii?Q?NoAXjIYaLQlqtmZSNi4LW/X2eArajMYNDkaEMyxtq5KySFf71kyOBIWcUv7P?=
 =?us-ascii?Q?ydZZnc+Aa/6ls/YdExZD6wZXcOKriHHAOHSDncuh7POQFBQPVW9C1sEZMiDS?=
 =?us-ascii?Q?qilkpXHV1p/h8JCNMjz7QWGKr3LuXM7DeFGZXzLcKoV8j8ss/IPu1YyY7wdJ?=
 =?us-ascii?Q?FsGToxT2Nw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 424f40df-7c10-4bb4-adec-08df5c122846
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 07:48:36.6237
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VSapT81sEtkHnIjCcQWHgNa2IRIcqh+vcrL1cq6SLmcbUQX45hN+cymlUMH7Q+Gb1mv8U2zUwjOISf/HDeV+5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8880

Hi Peng,

On Wed, Dec 16, 2026 at 07:41:56PM -0800, Peng Huang wrote:
> Commit be8be8acb268 ("sched_ext: Block proxy donors before taking
> control") blocks retained proxy donors before entering sched_ext so a
> blocked task is not carried across scheduling classes without sched_ext
> admission.
> 
> This series closes the remaining class-switch gaps into ext_sched_class
> and fixes two latent issues exposed when blocking proxy donors across
> all class-switch paths:

Thanks for working on this, and sorry I didn't reply to your v1.

This overlaps with a discussion that started from Tao's report:

 https://lore.kernel.org/r/20261112144935.583937-3-cui.tao@linux.dev

Tao's patch also added a hook in rt_mutex_setprio(), and Peter was
pretty clear that he doesn't want more class-entry hooks in the core
code:

 https://lore.kernel.org/r/20261112160136.GF1922751@noisy.programming.kicks-ass.net

Instead, he suggested letting the incoming class decide through
switching_to(). I took that on and posted it here:

 https://lore.kernel.org/r/20261126111649.208476-1-arighi@nvidia.com

With that series, switching_to() returns whether the class accepts a
retained donor, and sched_change_end() blocks the task when it doesn't.

That covers every way into sched_ext (setscheduler, PI deboost,
scx_switched_all(), root enable) without any scx-specific code in core.c
or syscalls.c, and sched_proxy_block_task() goes away entirely.

Going through your patches against that design:

 1/3: the curr == donor case is real, thanks for catching it. In my
      series it's handled in sched_change_block_task(): if @p is
      rq->curr (rq lock dropped mid-__schedule()), it's blocked like
      any prev that blocks in __schedule(), and the donor is only
      handed back when rq->curr != p. Also, sched_proxy_block_task()
      is removed, so this patch wouldn't apply anymore.

 2/3: with the block done in sched_change_end(), the donor is dequeued
      from DL with the regular DEQUEUE_SAVE | DEQUEUE_CLASS path, so
      switched_from_dl() still sees it queued and releases the
      bandwidth via task_non_contending(p, false). No DEQUEUE_SLEEP
      special case is needed in sched_change_begin() and
      dequeue_dl_entity() stays unchanged. If you have a reproducer
      for the total_bw leak, it'd be great if you could run it also on
      my series to confirm.

 3/3: replaced by the switching_to() approach.

The one thing my series doesn't touch is the SCHED_FLAG_KEEP_PARAMS case
in __sched_setscheduler(): DEQUEUE_CLASS is set even though the class
never changes, so we run spurious switching_from() / switched_from() /
switched_to() callbacks. That's a separate core issue, not specific to
sched_ext. Would you mind sending it as a standalone fix to the sched
folks?

I have a v2 addressing Peter's and Tejun's feedback and I'll post it
shortly.

Thanks,
-Andrea
