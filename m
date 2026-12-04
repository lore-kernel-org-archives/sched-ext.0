Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399681;
	b=BsaSUU1n7MDbtSnOQckqYYO9X2ZFHrB4K3sYAvI0XBzIX9SGQd/rlXj0LyvdmXeypCxX
	 wSZ3l1FOwzHJCJ4P6laPDWtjLgMwanvKoNI2bZ19SNjf3CvGJ4jh32Tci3n0E0f6dxpJG
	 pngjdkRwUCOOg4xhtLnM1LXZgX67qdMOyKYxob6+INanwHh9WPKy01c20ijvDn40nDwEp
	 3CFB78KvMM0Vr5vnCjQonShEhfwKkeZAhRqAJMo7OiV3Sx93lWtLenP/n0HILDenVwJTf
	 kinGUI0yMFWwG8HSNGlq+TR3d33Q6qp7uRW1Xv8oOy4SvvymX7u3sVyCgvyDpanbQ0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399681;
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
	bh=I2J9OBan+PEr3zQl1yIwHSlM8XUJNfn9FmuPoh02tOo=;
	b=Rt4wn9HnlAlsracOQn1hs254DqSo2u+XRNIbxryLPkigvCudEBl0pr9vj9WIi43Jb7ic
	 1x8pV3dHepKHdQgH0hX0VLp73Sx/z1GorTFQMC+WT8m2gl6mzwJgGAQaycJn8w9QGA172
	 v6cIt9VDTCZ6DnpJvi7A/pAvBJ4Ox3DPvnq7DuIR3nTTKyDXib79jbwQkrpW/hxxN6B3X
	 AB/eIRYIBnhFvSJU9UIQ6E5HZ6nurqzLJNjUFSlRxq6ooTsYy0RmuAlHH6U/rzaTayGyP
	 QfG2HrL4pEKOKigmhz/5MYC2UW9xLIqPYl3dwZzwnO2K826ke3ZRiDX8Ln2aD3WXFGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Wu/KK35K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.46
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010046.outbound.protection.outlook.com [52.101.56.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFB8606A6B4
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 15:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FFB8606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Wu/KK35K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WXhj6IErjVGg4AgN2/e2yL2a8EEeCP+IajQferMU1WH206CZ858xFDLZ51lAqxoq2IalRvNINhLIvHzOfRe+BPYWch1LSEtsaDS8gOsKgc0nRRIgOoni/YAufUWH5fQrgfkakLnJXyAfvidAWAxwgMEG7vNtXo5XGrHCGighinJnVhjTFuarT9WX9T4M4PENpNteEHuXJ9iQ4pXXoYYNMA6MKaGCPwdjZbKbG13Zw4vIm/fKeLQnwj6cXz0ki+rDS4wif0fj/SbaaArnNoLcFphccLEU6plZQr1SpiNQcgw31knVmvMO1p5oL5Kls8vQ5wKOPMPDnps+dkbvEGxqOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I2J9OBan+PEr3zQl1yIwHSlM8XUJNfn9FmuPoh02tOo=;
 b=RDOCxpZ3I2tifi7K8KgTXC80wRFO+Rs9vomKD21GzYGldqWsaMrgVabU0MpdvVtMVrPhTss813VeYd8mfBn8/M2ghdX9RqPTSDXcG2EwPdHuflMP0MnSbokpRpV3mX45y0fRslxnJ30nqx5q9pgSLNFEmXhtz/a14s/M/8JmL9wilOL5PgyaC+9qy53KfHgfB1BeJRDhoSkwHTSi4DiElE82vmwuMxXAitBZETPAZQKGE3ZYsf7DabkjM+eQIweJMWXPNrhh2tjeUMIUimNPOnI0lnUhyQ8v2a+9lKprLop5qK/QhodJOnY++9l4ecxxpAG8C0PovUC9hXynl/xGbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I2J9OBan+PEr3zQl1yIwHSlM8XUJNfn9FmuPoh02tOo=;
 b=Wu/KK35KWuk9VouMII0veQ8jvx1i91SudF5R5py4zb5AqhFU7SbpAuYbXKQlQoqZN2Ty1S31BW01nUiavSJL/ktfjJ1PHQykZdNVIVrR5bzyKrI0KC3BICiMzQbOuS8tuPcYd4Zk4yIjky0bR1qH3SpN73XTWpdflbIHGp8/Crh09frsPrcb8oDdP5X0B2+GF2G6o+SPxt4gKhFNECHznpDsNfSvgAPGbIWCmdTI12i4t2x1aFkM/RJgayZj2Da4hTWLFQd9ea/Y3mef5gOQhrUhKhY0tgvxiOtSl2yr9WAjATo2zunCN1V359mfx5mBaQ9fLE83cOLuqozsGMeJrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DS7PR12MB5741.namprd12.prod.outlook.com (2603:10b6:8:70::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Fri, 4 Dec 2026 15:54:30 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 15:54:29 +0000
Date: Fri, 4 Dec 2026 16:54:22 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Shuah Khan <shuah@kernel.org>, Kuba Piecuch <jpiecuch@google.com>,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Hui Su <sh_def@163.com>, sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 1/2] sched_ext: idle: Don't stack a
 sync wakee behind a higher-class task
Message-ID: <axLiLhjAB9KwpVjp@gpd4>
References: <axJk5TQEcU73dz8O@gpd4>
 <20261204122324.579433-1-hang.zhengyang1010@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204122324.579433-1-hang.zhengyang1010@gmail.com>
X-ClientProxiedBy: MI3PEPF00004E9F.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::451) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DS7PR12MB5741:EE_
X-MS-Office365-Filtering-Correlation-Id: 53418ce3-0425-4e52-e366-08df521ee15c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	88v6w97uwY82fj2GUVeeF+9TVI+/Pmvi8iRj8kvCdsNQzP8fJHG91WDJa3+lrwc1j4ZSTWzqV5utAhsNt7ocOEHB9C8vMJhNIsxbRJ75ohfHbM45Ww3HefeUNGWGiXEQ9ZW+6M48hW6BwPKQxWcbBwsfvtVJQmcmptU/gbI86GwrxP4sPH1U0kzzdstDCUOO+C8H/ugBXNn7Nh8bn8nLE2quqebr8WFgD7Q1625E9QSeqkh3n9HSMF2rWXqHpMHPkgcPCgpLwDKDJT67OiuHZXV6lebOwBoMA2jzemV0qLzUi18OgSYUgaqfpfup1DjNF2ovVQFIfMEcGtBqUnBX9eC1jriZFcn9OTsC55NeURySpEI5UpZ/PzW4Tfo/2q/z2XUoxFxJ+a6SPIciIZ6DbI2zxKCHqehdsW+cQ4HggrfP/z9VUNnAjCWAVSNObeqgY68epVJiNjBI3+NFvyoTkS5dKbg3N0HMIOc2eTTKkat1emj+0+SE4nHCumM//gVLkPL73/08Jd0ulqmiA8nHY9vr8AIiYYGChw5YJOAn/d2UmUUpnBI/Kb6Ae9ynpsT71uYdmgA7CftGvF/VODYiqtH37FsDR4mL6dIbo0BYISpSxMF6KiFc9lSN6A0UaDOFz2cFEVcsVsFcAHVc8Z0RZvWWEVSBY/A7V8Tu13HA5vY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?96w4TiOl+l7IuvGXF9oUBRswL9tnYoNukbtZQfqEEQyJCK2fqDr2UE4QOsWA?=
 =?us-ascii?Q?HyJFVomNxuSX/S4sE18UuWhm+Qm2fm9X8i6IyqnfqzQeANUU9VmypfliyfSf?=
 =?us-ascii?Q?97s6HRj+mmMOEHtkYGIoTo098Ub4S+B+FQi17wp+5AZ9ipBhZ1lszTqE7U+k?=
 =?us-ascii?Q?HQw0NqCzOdYPF9UY8BOm0oZqQQB6qIX5r5DBOWOjuH1cCJLmGhzSCViX1KLK?=
 =?us-ascii?Q?uG+cPwfq9AU66M2L1tRclfYDMUqsOD0FiPMx9+uoS8bb0Yss0LItSZcOrpvo?=
 =?us-ascii?Q?Dp6MSVIiAoK3gUkzfSfWv1X35qjNAAU5M+U5+70MAp0qt88YlKDblgqLb2d7?=
 =?us-ascii?Q?+hztDKrzUEmiKiRII+1ECthMKkaEzvo0j+XjyNGYtTV8P/B7fULrbN2thEBM?=
 =?us-ascii?Q?tSFBO+u5TVyS/mhFOY54rH6BYOvNY0p7GSaNIz0XxYc5L0bAT5hW43pXdjH6?=
 =?us-ascii?Q?Wj4gQkF3A8RBXceGM/UssYvMTQozLeSGkFsnEVtk+816MciUqqAjg5qUhAYY?=
 =?us-ascii?Q?JHtA27qFw0AyMb6JMdtPdT7TACyF3ynYphZf7b1kytVSQ3nxj4dHtFF123SD?=
 =?us-ascii?Q?GvRSjHrZ4UeRbH0G+SxvKCkyM5iYygaXTcaT/F/X/XYKcOCOlBqQXjFuRy+g?=
 =?us-ascii?Q?dsjYL2iH44Y2d1g606UyEVA8GPQN5Pp/u65ze7Nu23TD9jJNKsjyt7nPBJly?=
 =?us-ascii?Q?agsLpUR6P/NjHYnnyMuS40Cfd9mpgQX50REwlU/ja+ohC3dcv/WgHQ+iS+Xr?=
 =?us-ascii?Q?l1aoJTPnXrUXFY+YQEVQKjLgUP4VaeJ0sYFRMQTkp9vsXxMQqTyZh1Nus+6C?=
 =?us-ascii?Q?M8NBodkCbwJxcgkKH19wAHCnWeuRaaI+MFyOi1QYLLYTLYg6Ff4lFFn/jiKV?=
 =?us-ascii?Q?TbqmYQASHawbJnDVx5hIbktdzyYKF2/W/dBW2wN4hmclklB7fvJJwB0h06SA?=
 =?us-ascii?Q?Fu5FXFXJNWxAkqonaNjVkfW3ZW8QEuP4dlZ+jBITdIjWV91oq4OC9SAxANFI?=
 =?us-ascii?Q?iEpTH2STvF29v5epI5zEbGKlCtW0jOTjPkjWqpHse+3MsIlHd27HWSaBaoQf?=
 =?us-ascii?Q?tw6lReQ7pM8mnAEsjIlivMP+sCTlAi/rWvc8X/aP8/T4o+a/9F5Fy1LoBhtX?=
 =?us-ascii?Q?fYSM6LDobTA4r+enhOFiECzHzRJisN8jbxwOvlcYe3aH6nSwmr7T6NbUgxaP?=
 =?us-ascii?Q?y2gMX72FM05bw0iw+0rTEUXUf4Nn1iCG7+8uqIA7ViR2KtMZdQuUF3cO1HUQ?=
 =?us-ascii?Q?fF9Ric9jmx+YuwsdwWgxqpnh8Y1oezxni12urQawXStuh7/O9BZzYGdI4Pxs?=
 =?us-ascii?Q?G/7eHlLULhf/5fXge0jgLhlSBDS7GbRqCHurL7+jMGjBWyvcEs38kTY/8JXY?=
 =?us-ascii?Q?JrAvvIckh6Ta+SNvvTKXffixDGBTZEbRUOFVHXzsb6U7yT7EgY8sJpuNXSVg?=
 =?us-ascii?Q?du+F2a6QK4m8g2TjaZIdv8loY0HLkuY2UUQNsw5djgDSGR/Gmew0IXI6cYkk?=
 =?us-ascii?Q?WW1IEVYUZrjoE4C+1Pj0i6ohnRnMtm9kfOxg4IhZO9Y7FdnM9QRfjtdD11tv?=
 =?us-ascii?Q?q0LUThcCT65W0tyCq7jrYZn5G+sKAbgOna0fX/FK9Dpr8Vu5K+TEAIRnZYXI?=
 =?us-ascii?Q?XYwTWmzLHi2mXY7CvpIGeHdMc7r5ausklvwLVnDpJMswcCKlzrFZQR3m/Z9f?=
 =?us-ascii?Q?V9rWSWRbO3XMwdMs4Iot/u4QEuBB71BME5KMuWD1VcoI4Y1EFF/KL99wmwQJ?=
 =?us-ascii?Q?P2lKynf+KA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53418ce3-0425-4e52-e366-08df521ee15c
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:54:29.8504
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5FfuakplbJUdT6cifkkWD7wL/BSmRQ+hxoUAlU7qACcNyFF+q2Ous2AmyRrIqdh6reNDr/HZgxR8t7RWdd51oA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5741

Hi Hang,

On Fri, Dec 04, 2026 at 12:23:24PM +0000, Hang Zhengyang wrote:
> Hi Andrea,
> 
> Thanks for the review. I agree that this doesn't fix the root cause,
> but I looked at the callers and couldn't find a better fix that would
> work upstream. pipe_write() and sock_def_readable() use a sync wakeup on
> purpose, so that the reader runs soon, and at that point they can't
> know whether the writer keeps running. fair copes with this:
> select_idle_sibling() moves the wakee to an idle CPU when the waker's
> CPU is busy. The ext shortcut picks the waker's CPU even while other
> CPUs are idle, so behind an RT or DL waker, the wakee can wait for the
> dl_server for up to about a second.
> 
> If you have a solution in mind, or can share the direction, I'm happy
> to implement it. Or I can drop the patch if you prefer to keep it as it
> is.

I think it makes sense to drop the patch for now. A possible direction
to address the issue would require auditing the sync wakeup users in the
kernel and ensuring that they honor the contract. Which is probably
doable, but on the scx side, I think we should leave the default
behavior as it is.

BPF schedulers that need custom sync wakeup handling can clear
SCX_WAKE_SYNC in ops.select_cpu() before calling scx_select_cpu_dfl(),
then apply their own policy. Or they can ignore the helper entirely and
implement their own idle CPU selection. Ultimately, scx_select_cpu_dfl()
is just a built-in default and BPF schedulers are free to replace it
with their own logic.

Thanks,
-Andrea
