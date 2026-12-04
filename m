Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364660;
	b=yPHId9/jshtqL2bzmKE1pWwC9B8V6IX3gs+2aMnOeoN/68uUaqPjC2+U4E6mgZwjhajq
	 X/DZXGVoqo6W1rbSu9vH1PJc+CHhk6p34dlfN+19UabACc8vQMu5qZq7+xR6LkZKpZ+5x
	 nfAbPhdHq/P7eE9qAk+0edRpw/EAL2jJgbsy3MGnf78+h9JkQmrYv1T3USqnoLcO/bAqm
	 39HqMjhRKgrWKYbU6jyQkro8lW9oiiIBfxaGX/o0ZUQgFDuxgeGMeWBC3bONqXsxHyrdL
	 /nHUfuT8nq/IClxEg3cp31QIKyHT0H+FSiZGSRkyaNw3lik1ejHdmy4+q4Z737aVghg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364660;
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
	bh=ullgTwLkfUY9yIxcYDAuGMLjH6SyRcQxqws4gePIZ+U=;
	b=k4XsBLMb0hIy25BzNdV3yBc48lep8SuFUoLmDtePR7hVwmMXv/GfsiUeqpAWA8WYGdng
	 zApv+jKySfXefpAD0aUNksk3pkMW2zD2B4b84RNUXKz8uQ6Emq7+o3MTQ6HTU076Qn8Jr
	 FQGcl9dzzFaTzxX/INx9HZGzw86f4OYXA1/iD6AudThJNshJoJ43y6X9MQLwUT6MT4jzF
	 am4hD2F2TW3LprPhAiTnQwqZxdf2tMv7iz4viDEOOb7sQDij03Pj5VcY3+xT5gBRDKSOl
	 5pxWdLdJ6ePcGjdwIQiGKUVW8MgENyizeoofA3xQp/6Bhbdp19irAYh0NRYb2O/swVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lBEKlfIp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.12
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011012.outbound.protection.outlook.com [52.101.57.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E6E606A330
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 06:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E6E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lBEKlfIp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R1cyitmkC8gfD2Fi+EizHsBY8vtIyxzYy2qnBX1n9yRMbCn4ST7M/UFJBwQl+7yRC0NMuZWwIPXdLHnMJmnbkKOLz4iIpLbvNeQN992dCVXMkjnx9GlDPHnZgwUuQrdtxlrCDLQLPfopOUI3iMrAHhUHWTAuHrVOBDYGLGrkfLMIMzdit1nrbBUgciycNnEJIRB3wZPP/sGrPHJx0eVxotX4t+8z+s8kSlJXr+MFs4MyuwPVt+4N4O2yrAzxIwgh6QDhgUbcvDUWos4F7vVfbw00y4e5SieVgx0o1D/6JtxNg7+9dIG2Eqe5vQi5/WBcR4eUp67Na/N0QxT7Rx47Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ullgTwLkfUY9yIxcYDAuGMLjH6SyRcQxqws4gePIZ+U=;
 b=x3YV+41X2Sh7Od5uCnlhj6cJhT+gLaB0CVu85a0/v2/wTxstVsveweHJqPQP0jley7+88b2An1tUL/jWYWr7VlHCIj9K7YVi9JfjRdkGIQo74GTSIcDxP9seWa/AEhCSGizU8s696JVoh2WTAhA8SAD98pkZTZjPtsAnKLVklJFllYXB3jDn35xdNAfjK3PocLQM/O3uwDVzVlWFglVDC3B81D7xHuNxcHAKxzZXz4251kxlb8zI/sb+ykj5xkL1iE//kt+nFx3B75eGAXaUggYq+vIjU5QII7b/CLwJ3mQa0iqACEF3CGnKY87pCiyaYV3sNsy4GBO9RV7PYxsCqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ullgTwLkfUY9yIxcYDAuGMLjH6SyRcQxqws4gePIZ+U=;
 b=lBEKlfIp2MgI0AShvtucqVQLred/ulzAJC21CuejVgiOZAbzzfiUnUbDfUZp77BHcEeYM6y1Y8J8vO2fAtMiIH5gpOzYIwfWyqZWAzucUgPc5vf7SkF53PWgKOJI2L9swFlGU1bxz11ftDDiHW6P7+bZfmDpzX3hZaepNRh4SvO9To9+S5u8lKg+YZR2I2mCwt2eX6lHNCtwjbfI9ydJuUF3WTkZbkVJz0m6N2PA6dPtsKTdk5jQSislBem0SgMnKgrGL3VXYSZUn5Brc9E5OJKRie3IXgc10WuO0gD0kKwWNd/lRkW9Y7mwBXisqCmFG8rNCGP6yw2nmIG2nr4mdw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by SJ2PR12MB7895.namprd12.prod.outlook.com (2603:10b6:a03:4c6::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 06:10:54 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 06:10:54 +0000
Date: Fri, 4 Dec 2026 07:10:45 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Changwoo Min <changwoo@igalia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/8] sched_ext: Mark a task enabled before ops.enable()
Message-ID: <axJZZUtd5tVYhpn8@gpd4>
References: <20261203045618.982539-1-changwoo@igalia.com>
 <20261203045618.982539-3-changwoo@igalia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203045618.982539-3-changwoo@igalia.com>
X-ClientProxiedBy: MI3PEPF00004EA2.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::452) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|SJ2PR12MB7895:EE_
X-MS-Office365-Filtering-Correlation-Id: ec106f93-cad0-4d3f-4dc7-08df51cd5ab6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|22082099003|18002099003|56012099006|11063799006|261022105027099003|10067099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	KrT8ct5b/cKs49QMM+ePpw4wKyIMWbcuxTdtL3qx0t/KU8v8bBhfH0mbwmZtdhF8/ijGXAp4v237az3BRl2DlhQgUr+LUL43l+/OaG9bA8jXmQrD1Cxz9261KSDvc8UtaR/juE1IeM+nBjg/Hm7LeEi/DIyIZnIhzjLMeMlWFtw5eDrpU5XV5Fom7NDHLwD+4XaAMU+Mr9ffpt3vPBqNrfDbrVFNuzd3P9xpJpdNz/UAEUcll6vByx1TUfFMzK80Ed9DKBEEIgaNTLOlE2DQTTvi1X647r1yy/Bu/n3JFpZgKsBNA6zG4mp1jggWSl+E1oHllFbN1mYpvb5VUMvguuZLwmfL7vFrXuCqRYrbV9Ornv3h2Veci3tAZc8N2BmTbMnJU4AyfiFq7rVAvZwKL7xUKTtZTXUnDl6T9ExZmMZH9BIlRmXFEPLkCDZcjMfziui+N5xQHojOxlHkmKHoV/f22Xu1loC0F9I9trPXc25RUhDUUbXxMJ1bk9Pd2FLtRndQQZFRVdTj0tLnMX1YCV4X2RkIZYTz9CM3K9CNGALAyS0CUhlxW7qQjsS0a1hY2dwXTwTaNVQK8g0uawRAT06jT5nPSaTcqlxjSnejckPa0BIvW2oPQkuGxZbUALRWTLAZcxDF2fNu82KATVPZaBsIX/1ZmgcjI9viddARzzU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(22082099003)(18002099003)(56012099006)(11063799006)(261022105027099003)(10067099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lBiZDAAVazm7+MZuArJJ7SOTW6IO9XevD9fKVqBb7dY0bOALPNvicQHmsLCF?=
 =?us-ascii?Q?GCX3mPoMhYOtfmtI0ezt/kgUQbNKjAHlhBWXwPsooE6EabKMj6APz3+sEbXN?=
 =?us-ascii?Q?X8jm6ALvChu53ZCeXIITpRfYVr9+SwdslpmnpZeWd3GljjiEN560bGJp8ibJ?=
 =?us-ascii?Q?EEwF1zIp9FiFh9eLk4oqBYFMtkUkT9/lDbmCJCusJjDTvxH+B2ge1RVuQYM0?=
 =?us-ascii?Q?xSjyjl31Uj4mH0ZX0uVvfVs4zdSWOODGjgXZo/8jgQX3WQ6FmexLGMu7h/y7?=
 =?us-ascii?Q?ARJdeUsjQ2k80SQwkMPXcMNlAQBneDfFFYgBoysaoYCNvvfntRwIrvtpFfbE?=
 =?us-ascii?Q?5/fbkEhu13lqvwWw92/tJKvhmkc75cT0K3ib9h5rV/rHaoGN9fdM6sckHHDr?=
 =?us-ascii?Q?EldHOpxNauT7sNMMlsNFT1+ZHFkOx9bqLPMguOAa/d6CnYaWT+DDR7f9z7v6?=
 =?us-ascii?Q?5JDnTdZqWbRHka9+LlYLg0L8a46+zpAEvCS+a1a/O8+4A4Rf3lPo8rv610ZZ?=
 =?us-ascii?Q?ymOUs4bQKWWQ9Vpy1+77eZ2vxS3bCjKGkuR628TsQaXFeUtrczZmLaZxNmO0?=
 =?us-ascii?Q?acIB4Q3/zq4HNUE39u5axK1oNJhFSsMVXRuyxn1KXsqxQrftk4tEsoQfzrfH?=
 =?us-ascii?Q?y87F5ZlXt35b1v6tIX4frDVS9W9nQKRX2sdF4nWvg52AVL5OhAXX3D00FT9l?=
 =?us-ascii?Q?ZzvRKBUFUOoTwHKfKHomZGWfkXN91sX5imgVUrcncFNvE6lDQ15SI2M7ufBQ?=
 =?us-ascii?Q?m+/Skxj0i39oTctwsuNZ4wG/Dx6X+XkdtgQKXCyOyRC3Dt1xJBX8St3ltQlQ?=
 =?us-ascii?Q?3ZL+NzRFD8xS+z2jtf3wacWV8FFNky2OkwIRtm6EpQn9j80/CMiCHpKcP12h?=
 =?us-ascii?Q?ULsRcDafWN6FzdBvVK0KjPpiRD5lehOkZ4CNih/iwnzMOM9HIfGvenZAsBvn?=
 =?us-ascii?Q?ncXg18h29N2w9ZErqO8NudjNZvSIAEQzz0iwMk7e8Qt6DzkusEXxnoq2QtJT?=
 =?us-ascii?Q?jVs9mKJ28JDkAE6o8+rd0uXdOWudq+S/3QUkDq7BKj+uYaAw64BOAT95BNDc?=
 =?us-ascii?Q?Nb70rguHqEztoLcjwatY9nPrnq98up1wwTMmaIeb7z5MfAp82FbPRUNHFcsq?=
 =?us-ascii?Q?f7yKx3bbV4Wwo2tvxeQ+rjxBdOsp+pCS/snbHEboyLq/nkX49XCVlbMliarJ?=
 =?us-ascii?Q?HQWaSR9dDMBQrLSfFMi0wAnzR3k3AQS43ZadDs5TAdukKq6+0vLqmkqWvd5z?=
 =?us-ascii?Q?yA4umHKDhfDhqe19K8qPhSgf9DN0+sLrnzDZgOuFqwaOQJFHKUjEUZiZRclj?=
 =?us-ascii?Q?pH56B+OXBJ6yiCL+VHKWw7ALo1ENmEFCPEWELu+loh49ER5axxUFjWgDl3pK?=
 =?us-ascii?Q?0eYDJ7EYEMarT5ffmAoWwt/kSqRFUVjcBLKPgLjZ3m7qDoF9mMRYFGrrqYtM?=
 =?us-ascii?Q?HwVkaRkr3m67xECnf1SC83l+JXChA7srz6GPBXXY6MMW+Kjm6+JgwMhY8z5z?=
 =?us-ascii?Q?PVYN5P66wcHVpkmoqGpMREK31KPo67EszOrtb7hNNhqZ+S4Yi0z2nzNxfoAq?=
 =?us-ascii?Q?tSN6b5kVgTiap0EpW6uaOIT/aUkY+0MeXIJTpd1XzVAJ0OQAfRwBkMMOKDsZ?=
 =?us-ascii?Q?NBvlVSO+0WuJVsUej0dCsStnLZ2uT6BUBSePzSD7zkxykoqkZoSGW+rB3Ezk?=
 =?us-ascii?Q?X9itWrCp6Jak0gStR+mj/1PJbZ6qRppCHga+WcmQlPtxKmUEeZHZsn0go67Y?=
 =?us-ascii?Q?zw48KofjLA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec106f93-cad0-4d3f-4dc7-08df51cd5ab6
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 06:10:54.2765
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PG0JD2Qy2i8BjvghethnXUw00mnwfBcvSeewwndpOqYdTuPG0IJaGGOOVjRa3RSR02Ba1v9d92acZDrrF93URQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7895

On Thu, Dec 03, 2026 at 01:56:12PM +0900, Changwoo Min wrote:
> scx_enable_task() sets SCX_TASK_ENABLED only after ops.enable() returns.
> A task kfunc that accepts only enabled tasks, as scx_bpf_task_set_priv()
> will, then refuses calls from ops.enable(). That is where a scheduler
> sets up what it keeps for @p while controlling it.
> 
> Set the state before ops.enable() instead. ops.enable() can't fail, so @p
> can't end up marked enabled without having been enabled. The other
> SCX_TASK_ENABLED checks, in set_cpus_allowed_scx() and
> reweight_task_scx(), run under the rq lock, which ops.enable() also
> holds, so they can't see the earlier transition.
> 
> Suggested-by: Andrea Righi <arighi@nvidia.com>
> Signed-off-by: Changwoo Min <changwoo@igalia.com>

Reviewed-by: Andrea Righi <arighi@nvidia.com>

Thanks,
-Andrea

> ---
>  kernel/sched/ext/ext.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index eaa68a1e9198..7e5f58f1d844 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c
> @@ -4740,8 +4740,12 @@ static void __scx_enable_task(struct scx_sched *sch, struct task_struct *p)
>  
>  void scx_enable_task(struct scx_sched *sch, struct task_struct *p)
>  {
> -	__scx_enable_task(sch, p);
> +	/*
> +	 * Task kfuncs must recognize @p as enabled from ops.enable() on. Setting
> +	 * the state before ops.enable() is safe because it can't fail.
> +	 */
>  	scx_set_task_state(p, SCX_TASK_ENABLED);
> +	__scx_enable_task(sch, p);
>  }
>  
>  /**
> -- 
> 2.56.1
> 
