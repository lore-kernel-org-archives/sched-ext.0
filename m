Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839231;
	b=TFv1+JyC9omAoOVns2RoZL9ntngIB+1mO4W/hkTUkKlXuvzfNXJY83R8e9PHIyvsbrRm
	 OzOoCgobpGO6beJETS7Ie0BjxqNbqpEYkGT0SvejBYoIj2DvDWZBn69Qs0/MXqTgRmhlI
	 QsFdZ0QBThOGMF3JStOi1zCwus7rpXEKjOTdbx09PCusGHht0ucCtP3WGajUsGdhbAmga
	 mcoz9leqk34uxMva5scMmdJUeklP/zQtzMNqJwY3huic0AErlWubPZ8p07wgA4r4q9MlN
	 oSJuEONlpUSCODWHTL+LmqjECROh0b5DU0tWyZy4gs/4fPESjOQebKGXsANvYWW96gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839231;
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
	bh=dwi8hEzScVjr8fiIL1irowyIqnQIV/baxYUvK6m9wP4=;
	b=ykZDLPSazpeICKZh+4ZS/prysJjQjTn5r9xlbnQI9ovtKbVw6YNUfw07L0fofEpqVY9H
	 vuBwN8DipkTpYKhRF9a+VeK/3nRY+KRWK0YI9gPWfdwy1bKvroyPJIjJQ5aRlDKR4/X0Q
	 sNpsxzEpoWcnaxFYQTis1sl+D35lkeBFGZbE1KDTq7N/6vwqhIewSJ7MOADnR8pev+NuS
	 Vygz2u41KGLfIHk7YvaU7usGeodecoSZnEi6P0NiNE2WfkH6uFXdXkA9M3HqSqzpJWQVq
	 BgloPWqfAUwYolXg4hesiqXuNrX3GNYLR8B7v6NZ0VcZzOfSIPqltMbNlz1/FyoTv8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ece5p728;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.61
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010061.outbound.protection.outlook.com [52.101.56.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABD0606A31A
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 07:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ece5p728
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DutP10BozTCp1decq0UlMduHpPIPbtn693fMh7M8P5vNELrwb0d4eM0m77A2sez51zVsDZ//+2UNScJbAN3XJtqyT5jmVSwzmtGSKVv/FV8LpfHiRYgK2paNEimsh0kK0BwGQzWKzILegKMp1TFzOM/JARRpU8JeckC1dCR7IPmm2zAl4CDs6h3FocA1w2etjJl3VPUne/jmiLrCZt8VjjEz7dhPcNuzvt0N9bX4YdZG04ppVl6xFDLBa59xXfg2bYoKmdWklL9i5GWmHCZo+rG7GkByfgvgrgXQkMWLycTAgpdldDkkH5mLcoqoQaQBmi5emhYjRCE1tK5cgl1fdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dwi8hEzScVjr8fiIL1irowyIqnQIV/baxYUvK6m9wP4=;
 b=SwLiAJJpS1y6cHWmPyu7zzxmXkJyXpcbuLQnbK+HaNhZ4/FcoYhRKewMBpKkYMh4k0MgTTjIaXakKfofpOj0iYCYjIb6E6GQE8UiksseDmsynIdVmNGukDvUHFTSKoqTWvl6ACudp4QPM4xaRFFR0wsfLnOC4D1tt0RdFOWDrRNVxHdQZuTy3/r/diZGWXGCRsYL5Tj74KXL+MKXj7H5otBzLA5jIL/oyv/H2Zuwa0JuD9u4iku6V58KpxVIEh/NWvHV3txKilgnuY9scdywDU1S91sqdewbj1l1u4ZMhm/6M+J55M+i4qMfomys7aCK4lom6Ifnjld1NFyKX250zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dwi8hEzScVjr8fiIL1irowyIqnQIV/baxYUvK6m9wP4=;
 b=ece5p728jkRO19IhS5LJtuse4ykzxMNQ0+/F6fVf7im5S8AbcMlH6e4DaeJfgA2rlKpN3x1V/dWKYk+q9C2GxnXqwwwGTiEFABXOokVgND4THUIivnHEX9y5ktf4FEc0RIfokV09Y8lvsLZ9Z1dZPUo/z11fsfefVTXULCuKd/IAR9HVUjCuo7OviKBv780H300qN8BH8pIr5Gr8CDxklBg0jZGm0OONlmH95+6mb6b8Z/e3wWJJxtiGii79aRRZ2O44NsS6+o2Etikb+d11fFsMlFIh0eUAnwd6+jYABD+1eK0d1n8RSBrxdNmBHbtv8wf38xYo7KFWkfnlO7JAig==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DS5PPFBABE93B01.namprd12.prod.outlook.com (2603:10b6:f:fc00::65f) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 07:45:36 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 07:45:36 +0000
Date: Mon, 21 Dec 2026 08:45:25 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Changwoo Min <changwoo@igalia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/7] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
Message-ID: <ayjZFfwtdBSVc34h@gpd4>
References: <20261221052824.545151-1-changwoo@igalia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221052824.545151-1-changwoo@igalia.com>
X-ClientProxiedBy: MI1PEPF000015D3.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::619) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DS5PPFBABE93B01:EE_
X-MS-Office365-Filtering-Correlation-Id: 138aa05c-54c0-49da-739c-08df5f36665f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|5023799004|11062099010|18002099003|22082099003|7136999003|6133799003|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	cxmMhVEU+QKKlzpdKYSo5WttYiid9owWD+9IZfbdU96LrbKalkAtDFhM/rdYAaVHzNYnB6XF8xMrby3Gs1GpzoqNuwEcycYT4ELzqaXEZn5xhwh4kXzB64DMY1oOXAiNcsvxzZk69ax8yUq9nDGivQxUZNpEbdvuDqcLOi01EaAcAqzPkSp0ThBUYE1AQ2t8Bj08ZUR2qynnnzH0jlUQP41Kkh3rFkuJVmupxnJ4fJnLJRD/Hz1yU6Z2SO6irooRCVAUKtPeHT45ekd7xs3WvRe6ktNW+g7yiwd4EWdbxQJiFdNmd0RbUcnAiqlOF8PNv5R/Fa8C3nKd7LZTT9i+fC2j0OiJPeS0DL9FBQduo4SNQ+zQiiRmPVlmCwLlbWxkBnyDwWjzOEojHnUm/iEkQyNHAQgL9nQ52QcyrgTirJGa7JsSX9ePN6rFHuRm409j8JH7r6KZs/9fYegpLpdNwsKKJgEoIHiN3LPROg2aO4UOJoF8ZfqZE81gSry+kfNFzYMbcUnqHmFtX5CALRa6d4hyfE6FdYdPDYnDgHr+9NJUFL2I2C717g2aquIvuqa4cLqc2dk9Idzs9NFegj4nIAV64mdV8Liy/XAULMnc3C6fMziinFnz+PnF6PQW5CFF6BqW27u75A60msJy8Ee6YLi1BmHeF7tIByGNgE7weLw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(5023799004)(11062099010)(18002099003)(22082099003)(7136999003)(6133799003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0A46Aghrb0SXD0CqSZ4B7xeX9GBPq1MBzDYdBTOhhkAnhNWjGDjP7zgo+0wS?=
 =?us-ascii?Q?vuXboCEC4bSRaCKSGiYWc6O6H5k0OJmIwdA3+SarMAb7bXIHyS+z7QOEeh7K?=
 =?us-ascii?Q?1hhHwjZjmgVTmmufGTwebzCu7ZnBP7LpwCCMrbwXOmR3mYkbI5fG7Bcj52fH?=
 =?us-ascii?Q?443pysQ91BpWZ5AIGrON4WcPFE7KrM3o9Gw9CIrhelTIXBwGbLxUu2+EfnJ7?=
 =?us-ascii?Q?Yci0aXYQ6w+churzLn8u2B4QjMGkqoo4iQYYCltWNlFbYNwxZghQiovw4r/l?=
 =?us-ascii?Q?+Jo2zGxj43Gtyymw2TL6CT71c4T7Hj5cAiPdqd2RMrY/YOWYwqkIt8cIatYG?=
 =?us-ascii?Q?o4ZcJJYzrudqQpJ/iMcVVAQx7jlBABw+196y/cbV2ElOQiNQpVa+wPsnEqdm?=
 =?us-ascii?Q?9Ad8qtoPaiOnY2B7w2Zj1lkiQYevKZSakR6MQaJyw6Jy68Ol8Wh1ssOxLTre?=
 =?us-ascii?Q?MZuEPqFOUa3D3mf04BpYRNC8VE+kzOSybg6BcVryTs6pbPe8FM1bNz4fDMr8?=
 =?us-ascii?Q?jgYn/JXAsiWPoSjOohNY8ks4z3B3bDAdO9SpzMSjEcOhlHveZgeMaL8AQSSV?=
 =?us-ascii?Q?KVPoKXXP8xfq4+2gswa+Fpmxta/QLDY2dKgsuT2xUbWhCBuj08zRwRB/GF5I?=
 =?us-ascii?Q?OYCHO8Kutg5krXIRKj04KdhHnQSQF2A4UHU71JyXDkWL1GkHTwmy7ivjJ/Ym?=
 =?us-ascii?Q?cBjCry5/2QK6gLWQL0chF1H7ceeNo3jVbXDa/HboM3d64sHlQvUPa4dwmlzJ?=
 =?us-ascii?Q?9j7CsYUhTHakLJwT5bTDnwe3hKf5/j2mk/rpI26eHVE45Vgh5qnHk3zs5EoY?=
 =?us-ascii?Q?Ob4m0fHReVlzXo92+3m3KkFqsrK6l/5Ke9tvqHHHXeZ2gAe4RlCPef68v0kt?=
 =?us-ascii?Q?e27MI/GRiIqbfxqvp2FJGenRNeZuu1kPPcz+mv29Hr06aIeM/WfC5YmmmY8+?=
 =?us-ascii?Q?wBiwXn3JzM90ux4mEx8fHNti+hbAJ+PXbfjCDMJKS8iMxazPdVaK38H0lEPq?=
 =?us-ascii?Q?7NntGyD4Nq1mVsKpFMgfOAs4yOtoXHTxqDlY2sMgWmURQTUHZbf80GzhxW1R?=
 =?us-ascii?Q?F2bQ4YHUFFGx397XFbE2E/GCfs/IIyeMaQ3KAGC5BMsmTN+bOiXhbzKUbJKA?=
 =?us-ascii?Q?Qxa+fvFNV9ve58s9ncbClg75HL2zOsJC1SQFiRE+oUNCY25Z9kk3OPQR602V?=
 =?us-ascii?Q?SBOicilxZj2EZKPjEYrnqDvBPcnRBQm3/ZbR1MQMONuaMiYQtgGiNIF+wVPm?=
 =?us-ascii?Q?j3POY34XkFqQNiUenhEJuqbTcc+MMqw3U9vfYmDBDv9czEe6eTuSfdPIQ+t2?=
 =?us-ascii?Q?U478P69wufMleO8sVtxc4shM6kkJgdlm8yaEVtDP/mjJrXTnhRWURzSVmTNO?=
 =?us-ascii?Q?QtT4LTEO0gD8UHcLm0Hxv5NQm6u5TSBgcdan3Ze85u0Cw56Il5M8VXcHYGKJ?=
 =?us-ascii?Q?WEeOV29hL5IsX89K6LJxajfTZa5VRKfF6Nf+R8HssJDvP6xhG3N8KPYaeYnB?=
 =?us-ascii?Q?GxVfOeviPZL5dUz65hhOynM+tIkrosNJx4/z9wt6k9qTexZalgcSE+uDQ9NM?=
 =?us-ascii?Q?ciKcPLOUkLko7P13qlD0N5hvddAtsUUEUuXhxQhSJ2xxVzCQ5g5Do3tj0mdQ?=
 =?us-ascii?Q?T2vvbQVzd7T55ul17ZLNCJlqeWJ7E8r0iLcpgsV9XiAHHfX7F6Iq4EenKx6a?=
 =?us-ascii?Q?IOsBG3QLM69G5LCCJZnjOENtKOZdcNnkBy5mpdQKZQNv9ApF8UwtFwpqrPMN?=
 =?us-ascii?Q?41q8SC3SuA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 138aa05c-54c0-49da-739c-08df5f36665f
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 07:45:36.5438
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AaidglI4deJb+clu5OiASiHNpMuQBya2XUux5SWuhsxgA+Oq6AfjFD1r1eV5MnXin5c4XBPWMMeQTpKggDkFlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPFBABE93B01

Hi Changwoo,

On Mon, Dec 21, 2026 at 02:28:17PM +0900, Changwoo Min wrote:
> BPF schedulers keep their per-task context in task local storage, or in
> an arena allocation reached through it, and look it up in nearly every
> callback. Each lookup is a bpf_task_storage_get() call.
> 
> This series adds p->scx.bpf_priv, an opaque u64 of the scheduler that
> owns the task, typically an arena pointer to its task context. Any BPF
> program, tracing programs included, reads it with a plain load.
> 
> ops.init_task() sets the value in scx_init_task_args, and
> ops.exit_task() gets it back in scx_exit_task_args. The kernel installs
> the value when the task switches to the scheduler and clears it before
> ops.exit_task(). If the task never switches, ops.exit_task() still gets
> the value back. So each scheduler gets back exactly what it set, and
> p->scx.bpf_priv always holds the owner's value.
> 
> With sub-schedulers, a task that a scheduler reaches may belong to
> another scheduler. scx_bpf_sched_id() returns the calling scheduler's
> id, which is never reused, and scx_task_sched_id() in compat.bpf.h the
> id of the task's owner. A reader holding the task's locks compares the
> two, and a lockless one tags the value with its id.

I like this much better than the scx_bpf_task_set_priv() kfunc and the
series looks good to me. The issues reported by Sashiko seem to be all
minor nits.

I also tested this in virtme-ng with lockdep enabled: the new selftests
pass, scx_qmap works fine, and moving tasks between the root and a
sub-sched via cgroup migration, including a rejected migration, works as
expected.

For the whole series:

Reviewed-by: Andrea Righi <arighi@nvidia.com>

Thanks,
-Andrea

> 
> - Patch 1 adds scx_bpf_sched_id() and scx_task_sched_id().
> - Patch 2 moves common selftest helpers into util.c.
> - Patch 4 adds p->scx.bpf_priv.
> - Patch 5 converts scx_qmap as an example.
> - Patches 3, 6 and 7 add selftests.
> 
> The scx side uses the field in its shared task data library and in
> scx_lavd:
> 
>   https://github.com/multics69/scx/tree/changwoo/taskc-caching
> 
> scx_lavd without and with that branch was compared on a 2-socket AMD
> EPYC 9R45 machine with 192 CPUs (SMT off), running 7.4-rc6 with this
> series. Under sysbench OLTP against MariaDB, at a fixed request rate of
> 60% of the saturation throughput, bpf_stats shows ops.select_cpu() 12%
> and ops.running() 18% cheaper per call. The BPF programs of scx_lavd
> use 11% less of the total CPU time.
> 
> The other workloads were MariaDB at a fixed rate of 80% and with one
> closed-loop connection per CPU, memcached under memtier, schbench,
> stress-ng futex, fork and exec, and rt-app. None got worse.
> 
> The series is based on sched_ext/for-next (b9029d4fb8e6).
> 
> ChangeLog v5 -> v6:
>  - Drop scx_bpf_task_set_priv(). ops.init_task() sets the value in
>    scx_init_task_args, and ops.exit_task() gets it back in
>    scx_exit_task_args, also when the task never switched. A cancelled
>    init lost the value staged by the kfunc, and ops.exit_task() saw the
>    value of the scheduler the task was still on (Tejun).
>  - Clear p->scx.bpf_priv before ops.exit_task() instead of after it, as
>    no BPF code can set it anymore.
>  - With the kfunc gone, drop the task pinning helper and keep
>    rq->scx.in_select_cpu.
>  - Leave out p->scx.bpf_priv and its init/exit args on 32-bit kernels,
>    where BPF schedulers can't run, so the compat helpers fall back.
>  - compat.bpf.h: Replace scx_bpf_task_set_priv() with
>    scx_init_task_args_set_priv() and scx_exit_task_args_priv().
>  - scx_qmap: Set the value in qmap_init_task()'s args, and stop clearing
>    it in qmap_exit_task().
>  - Selftests: Check the values the kernel hands ops.init_task() and
>    ops.exit_task(). In sub_handoff, cancel an init with a sub-scheduler
>    whose ops.init_task() fails, and unload the root.
>  - Drop Andrea's Reviewed-by from patches 4 to 7, which changed with the
>    design.
> 
> ChangeLog v4 -> v5:
>  - scx_bpf_task_set_priv(): Stage only a call from the ops.init_task()
>    program itself, identified by its struct_ops member. An op that ran
>    while ops.init_task() slept or was preempted saw the same current and
>    could stage its value for the new scheduler (Tejun, Sashiko).
>  - Selftests: Take the runner off SCHED_EXT before task_bpf_priv loads
>    its scheduler (Tejun). Stop the sub_handoff target and wait for it
>    with waitpid() instead of reading /proc, which may belong to another
>    PID namespace (Tejun). Build util.o after libbpf installs its headers
>    (Sashiko). Skip task_bpf_priv on kernels without
>    scx_bpf_task_set_priv().
> 
> ChangeLog v3 -> v4:
>  - Maintain p->scx.sched also without CONFIG_EXT_SUB_SCHED, so that
>    scx_task_sched_id() is a single load under RCU. Drop the task state
>    check and the scx_set_task_state() change (Tejun, Andrea).
>  - Let ops.init_task() set the value. It's staged in
>    p->scx.bpf_priv_oob and installed when p->scx.sched switches, which
>    also clears the old scheduler's value (Tejun).
>  - scx_bpf_task_set_priv(): Check the ownership with p->scx.sched alone
>    and drop the fast path (Tejun). Pin the task with the op's lock or,
>    with no lock held, its pi_lock, and trigger an error elsewhere, with
>    a helper shared with select_cpu_from_kfunc() (Tejun). Publish the
>    value with smp_store_release() (Tejun). Provide the kfunc only on
>    64-bit kernels (Tejun, Andrea, Sashiko). Reject it from
>    ops.sub_caps_updated() (Tejun, Sashiko). Make scx_bpf_task_priv()
>    take a const pointer (Sashiko).
>  - Drop rq->scx.in_select_cpu, which nothing reads anymore.
>  - scx_qmap: Cache the value from qmap_init_task() and drop
>    qmap_enable(). Don't overstate what the tag guards against (Sashiko).
>  - Selftests: Don't match every child of the runner (Tejun) or
>    dereference p->real_parent in ops.exit_task() (Sashiko). Test staging
>    from ops.init_task() when the scheduler loads, on fork and in the
>    sub-scheduler handoffs. Share common helpers in util.c (new
>    patch 2, Sashiko), avoid SCX_EQ() evaluating calls twice (Sashiko),
>    report why a scheduler exited when a check fails, and open the
>    skeletons before creating the sub cgroup.
> 
> ChangeLog v2 -> v3:
>  - Address all the review comments from Tejun, Andrea and Sashiko.
>  - Drop "sched_ext: Reset task fields after ops.exit_task()", applied
>    as 82cd5232be43.
>  - Drop "sched_ext: Mark a task enabled before ops.enable()" (Tejun).
>  - The value belongs to the task's owner, from after ops.init_task()
>    until ops.exit_task(), and is cleared after ops.exit_task() (Tejun).
>  - scx_bpf_task_set_priv() checks the ownership under the task's locks,
>    like scx_bpf_cpuperf_set(), and tracing programs can't call it
>    (Tejun). Publish the value with smp_wmb() and WRITE_ONCE().
>  - Replace the scx_bpf_task_sched_id() kfunc with the CO-RE helper
>    scx_task_sched_id() (Andrea), which reports 0 for an unowned task
>    (Tejun). Set the task state in one store, as the helper reads it.
>  - Document how a reader checks the owner: compare the ids under the
>    task's locks, or tag the value.
>  - scx_qmap: Clear the value in qmap_exit_task(), use it in
>    qmap_dump_task() (Tejun), and read it with scx_bpf_task_priv().
>  - Selftests: Test the new lifetime, the locking rules and
>    ops.init_task() in sub-scheduler handoffs. Count only the test's own
>    tasks and work in a PID namespace (Tejun). Associate the syscall
>    programs with the scheduler, use SCHED_OTHER instead of SCHED_FIFO,
>    fix the skeleton leaks and SCX_EQ() double evaluations, check that
>    the ops and writes the tests depend on actually ran, and skip where
>    sub-schedulers aren't supported (Sashiko).
> 
> ChangeLog v1 -> v2:
>  - Rename p->scx.bpf_data to p->scx.bpf_priv, scx_bpf_task_set_data() to
>    scx_bpf_task_set_priv() and the compat reader scx_bpf_task_data() to
>    scx_bpf_task_priv() (Andrea).
>  - Reset the task fields after ops.exit_task() instead of before it
>    (new patch 1). ops.exit_task() could set a value that reached the
>    next scheduler in a sub-scheduler handoff (reported by Andrea).
>  - Mark a task enabled before ops.enable() (new patch 2, suggested by
>    Andrea). scx_bpf_task_set_priv() now accepts only enabled tasks,
>    which drops v1's exception for ops.enable().
>  - Add a selftest for the sub-scheduler handoffs (new patch 8).
> 
> v1: https://lore.kernel.org/r/20261201054850.780664-1-changwoo@igalia.com
> v2: https://lore.kernel.org/r/20261203045618.982539-1-changwoo@igalia.com
> v3: https://lore.kernel.org/r/20261206053728.2026272-1-changwoo@igalia.com
> v4: https://lore.kernel.org/r/20261209154450.1281432-1-changwoo@igalia.com
> v5: https://lore.kernel.org/r/20261212014406.2730744-1-changwoo@igalia.com
> 
> Changwoo Min (7):
>   sched_ext: Add scx_bpf_sched_id() and scx_task_sched_id()
>   selftests/sched_ext: Share common test helpers in util.c
>   selftests/sched_ext: Test scx_bpf_sched_id() and scx_task_sched_id()
>   sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
>   sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
>   selftests/sched_ext: Test p->scx.bpf_priv across class changes
>   selftests/sched_ext: Test task field reset across sub-scheduler
>     handoffs
> 
>  include/linux/sched/ext.h                     |  23 +-
>  kernel/sched/ext/ext.c                        |  59 ++-
>  kernel/sched/ext/internal.h                   |  11 +
>  kernel/sched/ext/sub.c                        |   5 -
>  kernel/sched/ext/sub.h                        |  21 +-
>  tools/sched_ext/include/scx/compat.bpf.h      |  93 +++++
>  tools/sched_ext/scx_qmap.bpf.c                |  58 ++-
>  tools/testing/selftests/sched_ext/Makefile    |   5 +-
>  .../selftests/sched_ext/cgroup_nr_cpus.c      |  26 +-
>  .../selftests/sched_ext/sched_id.bpf.c        |  43 ++
>  tools/testing/selftests/sched_ext/sched_id.c  | 119 ++++++
>  .../selftests/sched_ext/sub_core_caps.c       |  69 +---
>  .../selftests/sched_ext/sub_handoff.bpf.c     | 230 +++++++++++
>  .../testing/selftests/sched_ext/sub_handoff.c | 370 ++++++++++++++++++
>  .../selftests/sched_ext/task_bpf_priv.bpf.c   | 162 ++++++++
>  .../selftests/sched_ext/task_bpf_priv.c       | 180 +++++++++
>  .../selftests/sched_ext/task_bpf_priv.h       |  19 +
>  tools/testing/selftests/sched_ext/util.c      |  82 ++++
>  tools/testing/selftests/sched_ext/util.h      |   8 +
>  19 files changed, 1483 insertions(+), 100 deletions(-)
>  create mode 100644 tools/testing/selftests/sched_ext/sched_id.bpf.c
>  create mode 100644 tools/testing/selftests/sched_ext/sched_id.c
>  create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.bpf.c
>  create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.c
>  create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
>  create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.c
>  create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.h
> 
> 
> base-commit: b9029d4fb8e6c88085ed0cbc36c0db4bdaa43f1e
> -- 
> 2.56.1
> 
