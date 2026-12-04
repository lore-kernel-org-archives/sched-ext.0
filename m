Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364620;
	b=TZnPkNCzfX8tzbD7HLBEeW9Mo8V6WobJZPWOuCa0Sxg2q1G71uXDL9WfETfAGJD2hINf
	 dUhxTx/8bgyaE9dhuFaQ0g1m+kIqB0qV/uNiVxbs5OaNSYWalXz8ZMODDLm3aNlPHx6GD
	 o0Fjby742q52mHM/PR1Kf+mYvpgDxwSrMWACvWwekDqr8bfth6ya6GH+bZ2AeYPs1YspL
	 TkItbRCCQoGBGEFVCcfIhayqgMd7nHQhZYgceejJ7Pus0+QF0RxC8LdhJzl4Xr7MyDdt+
	 NYDX6AayF58IQe5tsyH3szWax/RM3AeqMB9FoMod7aPsZ4v9rNr9ItJ4I3pfeVMlvCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364620;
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
	bh=6OapOLbYyABJqXDl2Qh2Lmgq/lt2In6KmcRjSLeWZw4=;
	b=Nak7n7zstxPvNRyY3T5T/OhdQ+Azo7E8YzgZxa4VYgY+Eh9uiAKbPYmIscC67/xwPrmK
	 3NeesrzFwQxHnHkGp6IT8btJJRzB7z08ZRVP4bdVQuK2c81M82qd65Wd3eP24krpOl9l2
	 9lTKJRZKognKRvje1mT7Fei4ni5MSsgROJvpNybKVznomyZS4yt7Z+0pDyY5/bBA6oqpX
	 4OOmXXUAUHxUmXsWWN0YP0yORWu54zJe2KWd6t7EhPxsT+CXF00/mqa7dOpk71JTs9+vh
	 gj1aEJRsk3U5qR/rSimAq0NszOZ2gUGb0MX/m1gVeTa45t5SZt8L6OjnblTaJ0Qui7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sllQTKxE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.41
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012041.outbound.protection.outlook.com [40.107.200.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBC1606A32C
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 06:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBC1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sllQTKxE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ota6BpXKpfy3QxJJ1ytnZ5W7N7wzuxXmYsU3AMJWnCwBouZRwwPXBkWc92r08yTh234ayGaa0YRQh3X8v2l0A8sW8JDBYo6RkYt3WRTiytygUi/iKbvWq0MqBIDPxYUvY+n2Dx5kq6MlM8jGjY71o8TAD4BR9l1kE0cBIuEvXDNPnUIRt2vm4oPGbDm9VbvrkZBw6Kydn3/Sc5d6xt+CoDeUjYLWsKbhNv/bJY/C0SwQHBunZZomNTJSLi8gMUi7icTug11SwPYMAiObCVmhzeLDzhZ50K9ShFU335o959vaZrkU181IQloCDwvFQg6uaXuwDWR2eRIv79gGnIieiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6OapOLbYyABJqXDl2Qh2Lmgq/lt2In6KmcRjSLeWZw4=;
 b=e+BHmdGS5qg1vQyqjdItjd/BfkFxp82L+3EWRNR8+dfkxD+xJZArh4V7FdoKwnKEU2dSqBMw51ZNzSqJwS4yovEW7uGE5lfloHJKNu95QXl/moo9GtZ667gsPvqKt6i2EW41vST+0AqkZf0XebcFTtyQNLmDRw6TmC8q8HM8he8e24djrwANN2fxfo8E6l0DfYumuZTELSVLVpYFMoKd1nDMXf2FpOzuvi8e+5itP+zlUSIXlUzgFfFDcVUn139My9fNbJAU8KgGBh3sdrrcqbnUp5xw9aPHKkm1YlBjnHjByeWw4Qyw0C0DOVYVT86iJH1Q62/YX6iPAs+rMwxNLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6OapOLbYyABJqXDl2Qh2Lmgq/lt2In6KmcRjSLeWZw4=;
 b=sllQTKxE/STj/0eLlPnyav2OffDNLcCTS1DEkhDQ/k5MzCU1imUiIR+n2ZptSGIga1E2ouYCMKrEMC2XqlQqJJbUuzDVU3cl7lEcpwY6re3+pE/guwkeNf8QXmOak3Pj0ntWxwiXukKPHR7anNpcI7g7eR+QGk7YrtxUYFfL3ioM3uGAip+MlBk1jZpYk48nY9HlK6zVdpflF/Wzec/a0n8g9Txzt8d9R+9KC9GKsBoaz34BiTLJ1oDLi8JoSySRCJQMjqCvOiyjjbWRypa+NBu49E19vP5yAPWno6TZDiYSIZWjPWkT8X6y3hGBP9KaK4++BGy6WmshFTUeMNTmSw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by SJ2PR12MB7895.namprd12.prod.outlook.com (2603:10b6:a03:4c6::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 06:10:15 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 06:10:15 +0000
Date: Fri, 4 Dec 2026 07:10:04 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Changwoo Min <changwoo@igalia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/8] sched_ext: Reset task fields after ops.exit_task()
Message-ID: <axJZPM1_l-dJRqId@gpd4>
References: <20261203045618.982539-1-changwoo@igalia.com>
 <20261203045618.982539-2-changwoo@igalia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203045618.982539-2-changwoo@igalia.com>
X-ClientProxiedBy: MI2PEPF00001698.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4e6) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f4ed543c-cb52-40e9-c838-08df51cd4370
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|22082099003|18002099003|261009223027099003|56012099006|11063799006|10067099003|261021121427099003|261102123227099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	cbxEk4TW5YK3oq0x8Vk1OnTgmRcNVf5ZuckV0H9qDHwBfALYBSCqKe/kCRDPyKvWq5tB54c0e8QoKoJ213LBUbZ4WhQAckpBN/FtR3xRFg1WWzmdAEXF/wTq25seQryYJaNvxb9IGpBNRQnYzOvNmNAgeETltHrTJEpvzDx1aDpWihSFfPm9k9WTsYBkia8j05iuLt+wgPfDdwk11Z+hKsezQjgCPMmgtEYnglE8myhkh6XLXlUdBgI3K5FtjidzN16uogSlafzqQ2nafFtlV/5grSaAQaWGFAEAKl9LbEeL3Dx/NGAjFab+z+xCKakMgKe1iu3WR2mCNcbTHNZ1MY8Ohut4Jn721t0JLOL6PwP07IzhsJ/GMohHRyOBNrmlg3qwTAeuUhK/WPli6XmrFESG+ZbIUSswUteCs71HBKZ5LuoJyV7+fMoFc+874TDgnPiikFQqbczK/au59m8t2FeaiS728s1+eehArN2w1ymdt2cTWUlK2rDSTIWHG3n5EOEGvg1hgtdnOr22agHBdpyVSVX+RNnEzh00c+/LZ38Yx3OZz4acA3gfLqJBTBkx5rstvsMu5/NlIkb+X59WXJm9hLLE4CLlBbWLoiYGgzAebCQ/pToPWJU0RLTSbXWq/fd6WGuyDGuFplIlaNQP5yvXlwOq2yL8kQQ1o43JmmQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(22082099003)(18002099003)(261009223027099003)(56012099006)(11063799006)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mv80t2Tjgeu0fBRS98gZcEmx4C5vaBxdX/MC83eYrqUa7SFmbbf+o+DPhKOf?=
 =?us-ascii?Q?YrHDNAXDNdprG/VGB0IDTR8q8orJf+KHhBVguLilpn5mwTQivPG20VoRPH5I?=
 =?us-ascii?Q?9K22ESYyFbV7mlY8e47TK/O84xPXqti+ULQ1iLoT1MJ6rfn3TMbCEmdx82o5?=
 =?us-ascii?Q?yp4+y1ucXzVE2IFhfFz098r3ih8Qq+iQMl5SEfCbbLXe4uBg2XlCzdU2CZkH?=
 =?us-ascii?Q?sHD0Q+UgyoDMt5jwHIcAKX8vcW6A1yJ0dzn1ROZoCSyVVWnGksGy1x9Iyep2?=
 =?us-ascii?Q?tD0dlLTkVaSrI/6GBzCMze6GgNUIQ9lrC19flHGe491dpSslVHviAvScIuPb?=
 =?us-ascii?Q?1vsT7Pg/9PUgGMMJlQffqwmKUrSAULG3Fly06DI1PKdtJvhp+L5AUReyXMas?=
 =?us-ascii?Q?V9Ox+IQ/yPmec9Jdv9a9Ju422Un4Tt4sYSqSCZMQdRVqJLD+JDXAmJO3eNcQ?=
 =?us-ascii?Q?vcXvRffGBNHXpWbvxk64gePoTGIJmUGo4pzQ1tK3Bp6h7X7cyQgL0nz/Ymhz?=
 =?us-ascii?Q?6maJI2yY+ublZ585fL/DlyVOhc2st0+LZpy/G4fILjuADaA4eJx9kUfUlz88?=
 =?us-ascii?Q?aPtFArQq5Ki30YLhF8ktG7UsVz2kg3blTdiFkLsuiOIHT2oTQoMrxlaUTC2W?=
 =?us-ascii?Q?goz58PxP9vEjgMLE6ORztpsh2937zLXBadtHofWZPy85C9aCf5d5NUqNvET7?=
 =?us-ascii?Q?xu7oSOn0kbwf0SDwZ9QmNjjyRqiUKJpfBjK4o/mMnA3/5tyOtt4BI9YxXv2r?=
 =?us-ascii?Q?FKYxcIasLQ8y3BJOYyBhd9iw1RcQvp2yNce0eTNwQ/RWqOibFaHJQoYeNWtg?=
 =?us-ascii?Q?/KwIEXZsTNu4vNcjLrxQ9lddMWvNDsuXpaGDdMKOn8+M+CvrovuOvZupBnBG?=
 =?us-ascii?Q?fCdIuiFp80hWY1nPJSXjzgkGResHSHG7WIVneEpWl9cr14PihoyWT6Tx8WsL?=
 =?us-ascii?Q?GSAQbnGFdAGsDTHeJMf8d5Tc5Zk/AFAKUQFh2JkB9jMCd3Rk7Bw2FOJ7aZps?=
 =?us-ascii?Q?JPK7bFTpQVR3+vLOujVoTihit8mDo13hQSIOv5pO6qdvSbaklNJmrlFJDQZv?=
 =?us-ascii?Q?5fC+lPWqKeDKx1hD9tXGDm/0zMfD7KMIgJwxyTIoaExaCCOq+wDuQzPEoJTB?=
 =?us-ascii?Q?UQO3J1ex2UOmQplIK1iEd1ymsXyaERRtvrE/I/50wMvUM0ysVgQlI6LLGLeG?=
 =?us-ascii?Q?NN4snu02Zmb7kPbMPeJhh6tzpRy1oxRCkt1SRrYONIU9WzQ9bMCKJUgH2GgO?=
 =?us-ascii?Q?Bry800/R8xt6yi6rxQ1NaceBZ/yYdIcZMfw5roURWte7RUI/Pxoyuc0CHcdT?=
 =?us-ascii?Q?MlWbjrco2E83FAwJ2qSMt+Sl9+j6MYblMWNzWS/0Kmnw31gEKZBYsxF3AAGd?=
 =?us-ascii?Q?WnqOuj0w6G4iAoHiwj4aD6Nq5YrK3/3l4LRbcCWhFGK9OxZnxOdI/Rs7FZfY?=
 =?us-ascii?Q?7ByghDNwvDHCxcIs06+ewWlWJj+748EII4rHxkqZ6OB/gW+bh/tC3/mtcwE8?=
 =?us-ascii?Q?kjOZRCiL1JYmW8jyZeVd9g44B8/ZXKJi4KBL6Wl9lljUhEkHr+26gHnjvZ7G?=
 =?us-ascii?Q?HcVflGJpnWMhusZhDRSMBqXKWlC6gIu2IEW6bLaD4/FJuuNlwMUhwJfMr5DT?=
 =?us-ascii?Q?X3bURB04O3FxlPtfANcynXHj1rfCSzZ2uH96zIt+EYTdMmqHOBgOqBFgApT5?=
 =?us-ascii?Q?++ZB86+MMPdu8ukDTqPMrQcWxhy//S2uqrFrxJAc1+2OubYvsgSaZliZFSgn?=
 =?us-ascii?Q?vmCQyRuT+w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4ed543c-cb52-40e9-c838-08df51cd4370
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 06:10:15.3665
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WhwaRGzpZPNRKDISzZRZOmSwJWNI3rVqQPES4iO4Srm7H2RX+7spjMTReIem7Wn6mCZf8OeopcAqjP1T26Xt/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7895

On Thu, Dec 03, 2026 at 01:56:11PM +0900, Changwoo Min wrote:
> __scx_disable_and_exit_task() resets the task fields before
> ops.exit_task(). ops.exit_task() runs while @p is still on the scheduler,
> so scx_bpf_task_set_dsq_vtime() accepts its writes, and they outlive the
> reset. When @p moves between a parent scheduler and a sub-scheduler, the
> next scheduler's ops.enable() then finds the vtime the previous one left.
> 
> Reset after ops.exit_task() instead. ops.disable() and ops.exit_task()
> still see the final values, and a cancelled init now gets the reset too.
> 
> Fixes: 5771e79e461e ("sched_ext: Reset dsq_vtime and slice when a task leaves SCX")
> Reported-by: Andrea Righi <arighi@nvidia.com>
> Link: https://lore.kernel.org/r/aw57uMvkiKrLBBBI@gpd4
> Signed-off-by: Changwoo Min <changwoo@igalia.com>

Reviewed-by: Andrea Righi <arighi@nvidia.com>

Thanks,
-Andrea

> ---
>  kernel/sched/ext/ext.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index a3cf580b0333..eaa68a1e9198 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c
> @@ -4814,12 +4814,9 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
>  		args.cancelled = true;
>  		break;
>  	case SCX_TASK_READY:
> -		scx_reset_task_fields(task_rq(p), p);
>  		break;
>  	case SCX_TASK_ENABLED:
>  		scx_disable_task(sch, p);
> -		/* after ops.disable() has seen the final values */
> -		scx_reset_task_fields(task_rq(p), p);
>  		break;
>  	default:
>  		WARN_ON_ONCE(true);
> @@ -4828,6 +4825,12 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
>  
>  	if (SCX_HAS_OP(sch, exit_task))
>  		SCX_CALL_OP_TASK(sch, exit_task, task_rq(p), p, &args);
> +
> +	/*
> +	 * After ops.disable() and ops.exit_task() have seen the final values.
> +	 * ops.exit_task() can still write them while @p is on @sch.
> +	 */
> +	scx_reset_task_fields(task_rq(p), p);
>  }
>  
>  /*
> -- 
> 2.56.1
> 
