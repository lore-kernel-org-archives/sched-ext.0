Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797834165;
	b=PsLLtLyv5Y4nR+d2zjWClH1rtzfrionlodWxTJA6BKs75JJz2lKx40qn2Y7LXoQGSErB
	 0MZLUHBybCPQFFDv5c920LQEEPDKHUBXnOPvpO2U268t2vALgaRarEddH7YfHcuIiZtgT
	 l9qFAcVmVg6G1LI5lzyzkyK35tZGLl4BAm4K8q9XtgJ9ar1hGE9tZl8dqziFVFC75CUfo
	 NrWESxHTSL+pz9cNUhu3vAcwhC2rFGum+yCOEr5KCbRzCVKFdD4rYPbJpsGGGkp+7Jl5A
	 /qV7zWn6NczoUBBpiXi1TG875tKLDZ1/NQxeXqHOpMMSVEYLqQzHFyE+1Lz39CpNtVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834165;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=buBkK5BsDubQHZ++fTq4xY+wjsZLdIZAFvfMP4h0DlI=;
	b=sR0Gza7Qg14fM/Uz+mJmjP/lXPRblcl1iS5XeN0rIe1otLdcwsxRR6R6Lxna95brSb5U
	 perVrEN9uwx9uhrx+Hq/ZcxbxhiOwXDKwm1gZOKX3QrC5n3gI2iUdGyMFGyu9IbaHL8uu
	 ysRvdml9envQp4jXbjDpvz1Co50smlo0VvWRz8ayFu9GPmjoph9MrAXrz7V/7DT/SjCCD
	 SgWcRXlhz8yOgpkWA4dKZaOpSzf3hosWndnnn7hmkOv2t315otrgroxdeJSP1Kia7Ej+w
	 FyW34NHqGRLyKwqxFlYgU5nOlDl3B4+WbglyjRKVtH/7Qyj9enLLlWqIHg4Bl4Yq9rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RYLeD1g8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.7
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011007.outbound.protection.outlook.com [52.101.62.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6AF606A333
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 06:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6AF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RYLeD1g8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vc8ujcM7VDnIUZ9oZ1baJFx2OJSdi0jY7fIP2h9fvqaMIrkXhjoriQJVo4ndrzUw911Kyl/5OLDKqNd4FVGxxXg5cIlS2ZpIZ7iD5Zbk4KdGctC8/DhFxbtgrumqW1WIC7LTCRieDtl16THQG0npruPY1Nf6tbIGM7KDRqRE6aPhXia5/92UnV+mg8fdDKc9AACYcDmp98tyu+6Jzs0PPxBSzNGnfHAG5MH6FUCf4NM7feCwNCAINmgcHqyZAp0oqnE7gEw0RZi6pIkVXJS2or/kk+652ny9aSkGD7/YCC+Cq1rls0LLQvmsR1PEdTN78TLr8HqwVfCBUAD8oh23PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=buBkK5BsDubQHZ++fTq4xY+wjsZLdIZAFvfMP4h0DlI=;
 b=EltGajrWcqWPzvr3RNYGpGVVnUqwqpc13CT4DRbR9h98Ht5XrYvKSl9sq/4eagBq6maV0Tpk//QqUg2MsNb88VvJF2SXqLJZrec/40qfb/fHgm8ICL9tG74KkWvjg5rG5Yd1+8LMOVRqAGpkncL/k8qSwGn/4voVMZaMDMUBxVfQNCrt3h8y2ovBnXWxWHWhvDeySKHPTnpWklk8+yueDAEOcOGxgINoe+DeCn1xb8ffUi55f4ePp274re9j47WHYdTjS4+lQislbDUHZ3e171whzMQd4+rjKmx+pq9HsOd6oWO4AwdOodtUgk9kOA1v9xCEBbeVICItmYP1E1SFTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=buBkK5BsDubQHZ++fTq4xY+wjsZLdIZAFvfMP4h0DlI=;
 b=RYLeD1g82MkU+dE5j9rdmh3ZgkEpXC35e1C+UfxP3e0YwYATuQPa99ZLZaAceZaOpjNVhUhGuAzWLwzBQIk+HqPZKSDL6+LADV2kdV+4qwQrmjvpbb9Ra4FTQJwrONBM/c2b333BK55umZsald8fMyvv/bWvFCAMve6PisxFghH23OPuqBgPILZODRgsVB/mvzqqdqA0FDZFGEhQVz2qLh25l6xfXn9zfAGusEwpJUhytIScw5bfiDQVwgQubdPphwuuSgqms7OV3RIVdIIjkLCrVY57g9taium6kqtRu7s6zK0FqEu6RszMe3UabDK6+GUIULI1/mcxvGSzB/p1sA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CY8PR12MB7633.namprd12.prod.outlook.com (2603:10b6:930:9c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 06:22:41 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:22:40 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 sched_ext/for-7.4-fixes] sched_ext: Keep the PM bypass balanced across root replacement
Date: Mon, 21 Dec 2026 07:22:29 +0100
Message-ID: <20261221062229.4022841-1-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1PEPF000008D3.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::433) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CY8PR12MB7633:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e7b25f1-0662-4c48-6847-08df5f2ad07c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|6133799003|3023799007|18002099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dUxG2r1NOshQ2h9R93vGerSR4H9fq5UCkFBRaXOnIG3g7l1dlx+UXQ6gmuV1QCk/LBH5lsCqn+0uwahV/eCMKuliTurFEt2QPbC4qlcn17bW5Tdo+yxkxRJ+88LTG/riFcJUxXge+yGy4sKXPo9PUGwALeAMsQg16KEDWRGldgjpI8/02bK4BJ6+8EIYgu+ZxzEQ0suQ2ieKMvSrvVAdeH1F8JWL79r8vlZFYMg/PXnWEgTNcR9wYggft4IDvQ0rqTUKuxn5WWSePmeq3vO+29z0FT6YhWqB/Lsk8qvDDU3XiNp2Slo3DvcecAHSFPXYNcxgBu+VAnT8B9anXVEYfuyn+eDVIyUtG0pRjrlVsznVpPyahpt6OjTEwj/ILQcJewYJAuMF9OflHnRBVau2bReUJ6FgRltOSHjRgPDd4UpBtjStsnx+/VDhxHjN+mycUyrrBW/cXEsvA1dO90Nqw2l3zbzY4lWdmbj2BkWfDUvLywUM2eCDHAHAtjF7jdg1195PJNxHOyWyad9OCdW17a0hPZrsn7Rez435u/xeBBillnpRoMltm7RUrl3+MdCY3IWbjchUYjz8eOZQcDLMwzJyxQrx5tJSJATa02AnWz+LFSDN6dddrpwNBfEAu8jKUdRxHTEZyxlkIbhRr3V/suSEdjWCFwIAmJIFfUGoSL0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xS8cRk7Uax4BkI6FJHvif/tcO9k0R49M36C6BzVOtYV0F/iQWtexap5yuL+p?=
 =?us-ascii?Q?6VOx2Mqpc1Zanxrfm6lCA9kTl3EaSf9RMMe16qAfhHuXCfVyfYCzHdVYlVcn?=
 =?us-ascii?Q?lu4TTSnrvidRRC+3VzVW5VBf3IxWmF2s1IZJ5ACr8M0oTrDKW8R217u+4XeA?=
 =?us-ascii?Q?OCAHqQ0B9pPLw9Ept+Ep/VsckMxR1JwVhiOGyOUiL33CNidvbz8Me8bPyAxf?=
 =?us-ascii?Q?WG3IncS19SCGzfSJ31Tgn9WIH5VkWKtYmRpoyUuX1QZFfFwc06Pc6aFlx0jU?=
 =?us-ascii?Q?L9UYBMEEkS9GBAIxc3ZnVVYOUPHctW4HoGNLTg+oJh9lPM9rOcZpMrGwOknC?=
 =?us-ascii?Q?Im8gSuHfbUPdQkbuGeZ6B0UZPWhmOBjprWOVX6X0QAySmDRiUhnmB2vAz0VC?=
 =?us-ascii?Q?1DUw69X2fEzRWl1DJnH2J/BACaw/WdfhJrW1RiQ70M1N+Zyt2LHiFOczl8g/?=
 =?us-ascii?Q?OQKmb1pnbMoq/G6442ZWq7XUO1W2eyjlm89ZswhLzN6St7IUjRe4VzY1Z+N1?=
 =?us-ascii?Q?jFcT16gpCGwfaUO5QGbMGgxQhnnakJyJDxrx9vlcfBtGhNFYFGZqZp4yjuhr?=
 =?us-ascii?Q?/q4/VqzTxVzLI4MldBAn3UsSI+7XhokYYVFtXvx6tyckZgsdRGY3fZlDjqOe?=
 =?us-ascii?Q?7dvfykYFDSdX8C5bVeU9fcxArRf/aSApNFbu0vqFuuaFdbvbdBc82+F27uD7?=
 =?us-ascii?Q?HAgFL7o5ehlB/ZugWQ1hQ7ERv6bFWD918azUCw7qrIR56cuDH/tTS4xov9di?=
 =?us-ascii?Q?gveT3PJnOMT7Z8/056fLVTbjlx2SVcIz8EJEgB0/NShhjEYdRDOsMZB+t2p+?=
 =?us-ascii?Q?weYjTOcAczFCUQ8RK0hGFjekPpt/zF9GmMpZngjaV6PBYYDEBjrY4aGMU87K?=
 =?us-ascii?Q?A1ISHnypfcIUQcQrnETUEvysQimuC2j8BiGNcIWTR/voARq9+cvY701CBebb?=
 =?us-ascii?Q?NTra/wIIsGMfmn4se8pO5iKAEVFcK1F0lEMrFrLbLtLKwQFAFkdmFRlJ2VQs?=
 =?us-ascii?Q?VMQt1/H5dLRxABIK+wrEkPDs0vCvE2EUWdkvbvHRsyPYxnbCynVcilL7+pSc?=
 =?us-ascii?Q?e7zNo8vpLCZB3zdvGZC1/reJVzShqeAd5Co7sI1wVBTOBM4HAKmDJBjThTVf?=
 =?us-ascii?Q?KtESxpHk3mF3vxQdVVPlADXGJFEXa6ktMMaoywoxyrBZYwODELO4S4fYj8Pt?=
 =?us-ascii?Q?DSoZBxg0kjJjsFxLJN/6IoYkeCKt/GtLVC0JaZ5LkTR8fuzy53I6Z6h8sd/X?=
 =?us-ascii?Q?VoMTGYGT9d2SDXb78fAoiWKl4a1WWNKcsW1iKxFuqvXLpIAaPlAP3FWPkmjC?=
 =?us-ascii?Q?IBmWrjG8+qNgMVGod+rcQf6dipmT0x5XpO5xQc2dS02RLfy/KAj5XJDjtaSI?=
 =?us-ascii?Q?4pWzvVzzSpW9tEF//esNYTJVyoHO6kP9QKJm/y7HcZEcREqGVNtTgklbIl/3?=
 =?us-ascii?Q?fvgjD2UgZ2An3530MfETH3FZmoBrVMktlH41ymsecw7evzGMQT7mOMZasV+6?=
 =?us-ascii?Q?f8raIdZ3/VCyzjA2mN68f0b2Qx9jhQYKoftJClMvZ9lKqGrjLMJ+QWm/a/EP?=
 =?us-ascii?Q?jRA4+59v/RBbtPVC3hxrEsG5M7J3f6M2rOzC6IJXByHCP5marsKMa+fYgIOX?=
 =?us-ascii?Q?jkF7cS6s3o8T4QoSQJpdSRT86nc6X7BQrfySP1HIFR/6HmflGFNq3LAC2yAT?=
 =?us-ascii?Q?ocXMBWM5Z6gE9qcQ3m4+UQ0RMx2xczoslVNLTsP05xJnAqJS8XWj5rmuSUvA?=
 =?us-ascii?Q?07HV/WkIxA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e7b25f1-0662-4c48-6847-08df5f2ad07c
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:22:40.6101
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gVmmc5tTH79dkEPytfc8XWquMbkp4xdZJqYSrnOZMGy69xglYm9/uKELFXfbDEHGvg2Mf+f/UQPeH8lPb+jmhg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7633

scx_pm_handler() bypasses scx_root on PM_*_PREPARE and unbypasses it on
PM_POST_*, looking up scx_root each time. Since bypass_depth became
per-scx_sched, the two calls are no longer guaranteed to hit the same
instance: userspace runs between PREPARE and the freeze and between the
thaw and POST, so a scheduler service can unload the root and load a new
one in the middle of a PM cycle.

The new root starts with bypass_depth == 0, so POST drives it to -1 and
triggers the WARN in dec_bypass_depth():

  WARNING: kernel/sched/ext/ext.c:7123 at dec_bypass_depth+0x8b/0xa0, CPU#2: bash/113
  CPU: 2 UID: 0 PID: 113 Comm: bash Not tainted 7.4.0-rc7-virtme #1 PREEMPT(full)
  Sched_ext: cosmos_1.1.8_x86_64_unknown_linux_gnu (enabled+all), task: runnable_at=-8ms
  RIP: 0010:dec_bypass_depth+0x8b/0xa0
  Call Trace:
   <TASK>
   scx_bypass+0x4d/0x740
   scx_pm_handler+0x114/0x180
   notifier_call_chain+0x7a/0x130
   blocking_notifier_call_chain+0x45/0x70
   snapshot_release+0x74/0x90
   __fput+0x10e/0x290
   __x64_sys_close+0x3d/0x80
   do_syscall_64+0x156/0x4e0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

and the next PREPARE triggers the WARN in inc_bypass_depth():

  WARNING: kernel/sched/ext/ext.c:7108 at inc_bypass_depth+0x94/0xb0, CPU#0: bash/113
  CPU: 0 UID: 0 PID: 113 Comm: bash Tainted: G        W           7.4.0-rc7-virtme #1 PREEMPT(full)
  Sched_ext: cosmos_1.1.8_x86_64_unknown_linux_gnu (enabled+all), task: runnable_at=-10ms
  RIP: 0010:inc_bypass_depth+0x94/0xb0
  Call Trace:
   <TASK>
   scx_bypass+0x37/0x740
   scx_pm_handler+0x114/0x180
   notifier_call_chain+0x7a/0x130
   blocking_notifier_call_chain_robust+0x66/0xc0
   pm_notifier_call_chain_robust+0x20/0x40
   snapshot_open+0x10e/0x160
   misc_open+0x12f/0x160
   chrdev_open+0xc3/0x250
   do_dentry_open+0x13a/0x3f0
   vfs_open_consume+0x3b/0xf0
   path_openat+0x53e/0x680
   do_file_open+0xd7/0x190
   do_sys_openat2+0x7a/0xf0
   __x64_sys_openat+0x80/0xa0
   do_syscall_64+0x156/0x4e0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

From then on the root is off by one. The next PREPARE only brings it
back to 0, so that PM cycle runs without bypass, and when the root is
eventually disabled, scx_root_disable() runs without the forward progress
guarantee it relies on.

This was first hit on a laptop doing suspend/resume cycles with
scx_cosmos run by a systemd service that restarted it during the
suspend. It can be reproduced deterministically in virtme-ng with
CONFIG_HIBERNATION_SNAPSHOT_DEV=y: opening /dev/snapshot read-only sends
PM_HIBERNATION_PREPARE and closing it sends PM_POST_HIBERNATION, while
userspace keeps running in between. Inside the guest, as root:

  scx_cosmos 3<&- &                    # root A
  exec 3</dev/snapshot                 # PREPARE: bypass A
  kill -INT %1; wait                   # unload A
  scx_cosmos 3<&- &                    # root B, not bypassed
  exec 3<&-                            # POST: unbypass B, WARN
  exec 3</dev/snapshot                 # PREPARE: B -1 -> 0, WARN

The scheduler must not inherit the snapshot fd, or closing it in the
shell won't release the file and send POST.

Count the open PM cycles with scx_pm_depth, protected by scx_pm_mutex. The
cycles can nest, as a suspend can run while /dev/snapshot holds a
hibernation cycle open, so scx_pm_handler() bypasses the root on the first
PREPARE and unbypasses it on the last POST.

Publish scx_root under scx_pm_mutex and take the PM bypass there if a cycle
is open, so that the published root holds the PM bypass iff scx_pm_depth is
non-zero. A root loaded mid-cycle thus stays bypassed until the last POST,
as intended by PREPARE.

A root disabled mid-cycle is no longer visible to POST and stays bypassed
until it is freed. This is harmless and already happens when enable fails
after turning on bypass.

Fixes: 5c8d98a1b4de ("sched_ext: Move bypass state into scx_sched")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
Changes in v3:
 - Take the PM bypass where scx_root is published, in the same scx_pm_mutex
   section, and only act on the first PREPARE and the last POST in
   scx_pm_handler(), dropping sch->pm_bypassed (Tejun Heo)
 - Don't release the PM bypass in scx_root_disable(), a disabled root staying
   bypassed until it's freed is harmless (Tejun Heo)
 - Link to v2: https://lore.kernel.org/r/20261216232109.2625703-1-arighi@nvidia.com

Changes in v2:
 - Count the open PM cycles with scx_pm_depth instead of a bool, so that a
   suspend nested in a hibernation cycle held open by /dev/snapshot
   doesn't drop the PM bypass early (Sashiko)
 - Release the PM bypass in scx_root_disable(), so that a root disabled
   during a PM cycle doesn't stay bypassed with its bypass load balancing
   timer running until it's freed
 - Link to v1: https://lore.kernel.org/r/20261216223259.2578255-1-arighi@nvidia.com

 kernel/sched/ext/ext.c | 43 +++++++++++++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 2fed78e6928ed..304fd11dd70f1 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -133,6 +133,17 @@ DEFINE_STATIC_KEY_FALSE(__scx_enabled);
 DEFINE_PERCPU_RWSEM(scx_fork_rwsem);
 static atomic_t scx_enable_state_var = ATOMIC_INIT(SCX_DISABLED);
 static DEFINE_RAW_SPINLOCK(scx_bypass_lock);
+
+/*
+ * PM bypass state. scx_pm_depth counts the PM cycles in progress, from their
+ * PREPARE to their POST notification. Use a counter because PM cycles can nest.
+ * scx_root is published under scx_pm_mutex, so that the published root holds
+ * the PM bypass iff scx_pm_depth is non-zero, even if the root is replaced
+ * during a PM cycle.
+ */
+static DEFINE_MUTEX(scx_pm_mutex);
+static int scx_pm_depth;
+
 static bool scx_init_task_enabled;
 static bool scx_task_switch_enabled;
 static bool scx_switching_all;
@@ -8834,8 +8845,16 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	/*
 	 * Make the scheduler instance visible. Must be inside cpus_read_lock().
 	 * See handle_hotplug().
+	 *
+	 * If a PM cycle is in progress, the PREPARE bypass was taken on the
+	 * previous root, if any. Take it on @sch while publishing it under
+	 * scx_pm_mutex, so that the last POST finds it held.
 	 */
-	rcu_assign_pointer(scx_root, sch);
+	scoped_guard (mutex, &scx_pm_mutex) {
+		rcu_assign_pointer(scx_root, sch);
+		if (scx_pm_depth)
+			scx_bypass(sch, true);
+	}
 
 	ret = scx_link_sched(sch);
 	if (ret) {
@@ -9956,28 +9975,34 @@ static int scx_pm_handler(struct notifier_block *nb, unsigned long event, void *
 		break;
 	}
 
-	guard(rcu)();
-
-	sch = rcu_dereference(scx_root);
-	if (!sch)
-		return NOTIFY_OK;
-
 	/*
 	 * SCX schedulers often have userspace components which are sometimes
 	 * involved in critial scheduling paths. PM operations involve freezing
 	 * userspace which can lead to scheduling misbehaviors including stalls.
 	 * Let's bypass while PM operations are in progress.
+	 *
+	 * PM cycles can nest, and the root can be replaced during a PM cycle. A
+	 * root published while scx_pm_depth is non-zero takes the PM bypass in
+	 * scx_root_enable_workfn(), so only the first PREPARE and the last POST
+	 * need to act on the root.
 	 */
+	guard(mutex)(&scx_pm_mutex);
+	guard(rcu)();
+
+	sch = rcu_dereference(scx_root);
+
 	switch (event) {
 	case PM_HIBERNATION_PREPARE:
 	case PM_SUSPEND_PREPARE:
 	case PM_RESTORE_PREPARE:
-		scx_bypass(sch, true);
+		if (!scx_pm_depth++ && sch)
+			scx_bypass(sch, true);
 		break;
 	case PM_POST_HIBERNATION:
 	case PM_POST_SUSPEND:
 	case PM_POST_RESTORE:
-		scx_bypass(sch, false);
+		if (!--scx_pm_depth && sch)
+			scx_bypass(sch, false);
 		break;
 	}
 
-- 
2.56.1

