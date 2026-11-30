Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796023525;
	b=5IV+pJ2t/4lU537oNbw7CodTtyYh12cbzGmi/LHq5Y8r+/IBizo5cHgcDz9rYALynu1l
	 9EtqiNImui0BUJiwttsysPSxhSORhSRbBbXJ+eFKoSIDSovpSQ6jTdDMfRyNKD9T/w6hT
	 XJy1YDygbAwJ10I8blIS56cWw2UFb30nLu8D8lk/F9sqJrR0o9uxJktu82QVXrre7a4N5
	 9NymIBbQtkgfZ/zHZvKhtDnYMbTkZDqK4k8Bp1BU8rARi+rp3kditkwirNN5S2XjasdhJ
	 sYiePefoTlQ6UZNkIFexa9GJCc+C9EsmNzx8hQhYP5XQaOuL7i5bQ0MZ+ydWi3vejIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023525;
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
	bh=C9Qg1xAMK/i8ELJ3B5Hoj7CfUmuqxDtlycOWywJdHlE=;
	b=iPorSW6Ky3rjs2s2pVr7z6l4JDSz9wZBIrIyxj3OBpUfSnLCJZAQg62i81YGveGXbEXr
	 UhNFxepKUBINXBAAB+SiqF74bNNC171YF5YYHjNba1IJZiNICgGroJhUtKUHBLGYHBTyg
	 OHvX+Lf8ytmZglayzRVTXG7YBrLU7yP2Baf5/kvb3gZtaU+6HnYIKumBOvhJZE7N5mypH
	 6KoDO2AhshJTdwrXPkBIijsAeAbxW8R1xTNmKXDf2Fcb3i1g6iDcBZ+dzcXDtUo+nDluj
	 99g1CJlUF+COY+m1WRNbaj9+3jAve+WqwbESV+Jz/XZsRnkJyo/sUotJzG1m0BLtcqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=s6VGc7mG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.49
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011049.outbound.protection.outlook.com [52.101.52.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E6A606A320
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 07:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E6A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=s6VGc7mG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rc+RdM1oUauV2g6fa3zMpeHQeHUGIfOOhdxURQis/TMHBY4+ssbHp1FBvrRyN7ViYnNq3n5aARb+NQ8ewLfN83F7J3ZEdZlQDtVhC+M1lrWVF7/Xyw9vGX4WR+fNTIoVHCpQ18lviu/ofnCp5G6msbDZnSo1Z73ZiVhC1ZIiVQTlLFMgCsQflNGON9EcKbiGlf4zQ3hRYKYC7awkR2c7iRTra/DaL1oAxppvQ8S67HmZKvd4o2sTxFQpuH2xQkaVN+Uc5dWbLHYFQNYiPxiKX8qjLacE1S4xi38qqpqSkH6OwxS4vPJIxuw5EAMCp3D/e4b93k5lVswNii+nc122Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9Qg1xAMK/i8ELJ3B5Hoj7CfUmuqxDtlycOWywJdHlE=;
 b=xqzdj00R52AxYfyH0/nesQSQlZ4YEETZSO0MVo9tMhK6gAQDUkliKFlJmYWkFXmDQUx1jywROrgts69KvbfIXp2/dydxewXlIWvLg1uviojASd3+5rDi90yPs5xOvJSGGsj587U/vSpiOpjkKJQ8EcuKwfEeL4FZjp2mftothyBfJ3o7fbo8cWc9UQY5/z+WLNIu2/ymY43TqaTyE9Q9nqolYylKXt3jDEzfKhevUCUPBo+tTuWvtHrncrQ/KGvPIZZSH1B4WeytiMAGeIDMnkS75+G61TBDLHt041/OmF5AcX9hzulEfxdUNjps9z9BxHHXwo/1pyYXg7AqGP/maQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C9Qg1xAMK/i8ELJ3B5Hoj7CfUmuqxDtlycOWywJdHlE=;
 b=s6VGc7mG9XESv2eaTOXuO11VH4H41HmCSy8asGkLNE2iIcMDZn9vI9SNu7CI3EKiRhjyny+qI6L+F60tBgayxTRoG8LCICtrNROf+f4B3kQnd/b5I5LVO36/HJrf5vwTepODaldhvyN5Ns8X4qdtcNQ2AdQthmWfACfG5BV9kOzk7KqO/iVFSaLkUgrFKGN48l7mAkmYWbx5XLCh5oYk+br89A0I9EhfaS45dteeysBzZerd5dX+YaQAbPoKQjdc8LhUrx9IiAUyo1FBgdBEhm/D72PaQQ6xGF/18Qg4R5Wx864xs8ngQ0MCcMIAcxJah9Rq0Va2KPT6xaEgMCjIGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by LV8PR12MB9716.namprd12.prod.outlook.com (2603:10b6:408:2a1::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:25:21 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:25:21 +0000
Date: Mon, 30 Nov 2026 08:25:13 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Masoud Aghasi <maghasi@disroot.org>
Cc: sched-ext@lists.linux.dev, tj@kernel.org, void@manifault.com,
	changwoo@igalia.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.4-fixes v2] sched_ext: Fix kernel OOB
 memory read in scx_bpf_x_bstr kfuncs
Message-ID: <aw0k2SsiRs5NRtAv@gpd4>
References: <20261130054957.570822-1-maghasi@disroot.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130054957.570822-1-maghasi@disroot.org>
X-ClientProxiedBy: FRYP281CA0009.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::19)
 To BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|LV8PR12MB9716:EE_
X-MS-Office365-Filtering-Correlation-Id: 70a28057-7321-4fdd-3810-08df4eb317bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|3023799007|56012099006|10067099003|261102125427099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	HGiPoq79Or/BSrGqGhxWY11jKpNPiW6UFgVnOgthaupJvl7AeG6giLFCogG0hg3mE9EJ/zVIYcifUf9DSe5Fzq5QpisbOdPYxwkW9nq+Q3NQHSThHiJfclKyvNYzKcigzB3/Z2CAIFfogMkt0pkvAiGnY76yqj0QLm2yc5g4JiwCfVJTLl7+j2nLQapve5SIM7+m51+WNtJe4WHJdrp8zKRvPYabgOvTQWeMqGsjdTE9XtAAiRhD9X+Z5i6jl+ouE8c0nhfwq347CxV2T9Grmd7fAC+HQOFtCCSqEhmwBLOP/n1dDApkP8frW2xv/DofGMbXo/P/LCWVETMEEG7saJJAVvWuMNeomV1xBs9zGLKlkTLgMBS+NKhHeAQ38Y/iOyMBF9CBQP913RDq3KaNs2NArmCriIjt9n16syhz8asc2LWzYaISmrvkvhXGEOK2Fxpsv4Us/P9CXxLT+nsPqEYMlxjDbtTtg45Letgm+NqHLa2O77c0gXSAqWDGez6/dEYFdlC4yNxlBQdug03a5gfAbm3TCx7umNU7+V6UmLNmZCRp0Phkkud9hSgOEj92yt247t/Hg8rLdo0ANcRjK/AoiwiTV5md325KgHf2gmendmzcLMI6ihWrRfyJ86p1A/R4seMQmcGP9ekwvYTktgZyiOvfvZ8Ogy3Hyo1sL+o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261102125427099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?z0SieCcN+cIlggiYvUHaVn9eYFdSDA7FSQgDsq7zYc1XjglIk4aNgm039udo?=
 =?us-ascii?Q?rwB/6XWjuhHstqqUa/ktcJ6zAhiRlQjvQEAvuSnwtFCtpzrIv+wvbUnc9TUD?=
 =?us-ascii?Q?YpZ1AqTEkzdy7o2XSZiEtuY2FSBC5LWJWiqofEZQos9HuTRoh5IPLTbLW4pm?=
 =?us-ascii?Q?AZW6PR5fl5wcTFwU+9Lixubj3lG65o1pRLf4v0UCmzuhyeD+vJ1xDKfiRgjQ?=
 =?us-ascii?Q?crQ0tQ7aXfYSEpu/kcgZLqGK5942n8E9Kswp8rQNiEyYsIWj3PS+zAV4Endp?=
 =?us-ascii?Q?9TVKWFD2/0PyGwHXS3peFfS4cmuuyGvx3bj/WCb2+/9ZHQaCrenMW6n4GaSB?=
 =?us-ascii?Q?xvQflcVcrqSnf79aMRugvUbZ7JyNxMtdiOY6Su+AAOWLb+NMnsO8bmqxEQxV?=
 =?us-ascii?Q?s1HDGwXA0uBqq8PVT/OcpbnZGsScaTnR5GPDJKe4XriPdH723XSNt/YAkIRB?=
 =?us-ascii?Q?ifzbxc7FqchU/dFcU69lVRw4zJ+7fu3YRn2WkSGZDI8JQW/P7kBZgf15pLKu?=
 =?us-ascii?Q?TcpzNvaG0mhY0WgRZ0tswkEnz2XKB7iB51LiwWOG2c+9PYFLhDaERRANHohc?=
 =?us-ascii?Q?uSMZPFhIYmQfwONwlyBVLc64NJXwaGvf+jT79eOpkg6toWPgLsuzAQgFSCxF?=
 =?us-ascii?Q?q5QJuYIUKvtV4Lys6sG7IXJfiQNr0tj9v06oVMW9je3gaNveBJFG8Yv2+bUz?=
 =?us-ascii?Q?KdYQEZF7JYubIF85EvReGxkzRII3pmIQGkjkVc16vofy9MzEpR7DLhXFAuFZ?=
 =?us-ascii?Q?ZCQouw8+2hO7RQq8q/rD6tkWfD/qXVMcqp9RdepAgWjjuwBq9OUuXu4/lNps?=
 =?us-ascii?Q?L0hzwxrn+oPuOvrr7vCDIxS6QJD07EQ53ZPPVnAL+9xKBqgq45mcru+26gk8?=
 =?us-ascii?Q?+ZvuI9n7A7uX0Dv/1O7vnakFZ7iE4t2xEkwcDAtTzjbcXIMcBzYGLeef1jFu?=
 =?us-ascii?Q?rm4pjwG0fNL14AMCjQlOEQULhsZltRRLnYYewQ4l+5knLkZhXsSd/UBDlLnO?=
 =?us-ascii?Q?smZAcY/cXa9X3XZVN8JDnzYI7wPKrIrMnS6ofnE2mvSBwq8I5I8DnaftuuLy?=
 =?us-ascii?Q?SveclS+EIRdGNlKWATBJ3lvx9LdQh+nSigkvgB99C/RGPIwtuh3ehm9rnS/Z?=
 =?us-ascii?Q?rje970zzgyRSl9kXwy7th/BKs00zY0bTsxuHYSAkO03KM3CMAz0PZvO/XnQw?=
 =?us-ascii?Q?ZAGVqQzGGaDzeE4rPf8hws0fqxcW9E4jqJbwhNt6yEIfymZASpEGxl4kkYX3?=
 =?us-ascii?Q?PN3usZmPY/x2+U1/NXbQMOkkzhKmFtcwYP2sHXENQVePy5BBgAcQpbsCReEr?=
 =?us-ascii?Q?c9BnV0o5XClLtxUMDx4kvEj4K0yqC0Donlba/KH1qpK3cI9eM6hyIfhXU9WI?=
 =?us-ascii?Q?spqHINctlcq4etdEslyajV1WGJCwZwQBzweJwgKzClEqc09mEU85aS615p4x?=
 =?us-ascii?Q?/roihDm9/8q+k0/rZrLAanq0i2pxSn8Un1ax9RjrSVqpHh8gdX3DEnaA+i1R?=
 =?us-ascii?Q?nSSnLKxP4xtE+rixA10/4UnydC4h9xsXTU5V/zBpFfNSksE+PzsUxbnAOFTy?=
 =?us-ascii?Q?KQm66qVfbtwIj5VsMixFQJVpM9w+n/r7XLet6v1wQfKZyUXFbhxKHLFHDtNy?=
 =?us-ascii?Q?WEL+0v8BJDVlbLn1UviJ5Y3aZrzX8y9NERQkw/ms8aC66SfTbO4YRcn4xe1L?=
 =?us-ascii?Q?Iw30tu/pCl302b5qP0ErCechhPgCeeaokXyklEJVrWHlkwNi?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70a28057-7321-4fdd-3810-08df4eb317bb
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:25:21.5643
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4fcU0Qm3W9S2C8VXXm26pvyb/BG/hwa97kyqLuRLwHFkqhagJy2Q2xbxV5gkLl/Hb1x7Ub5FyMT0zH+6Qy6imw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9716

Hi Masoud,

On Mon, Nov 30, 2026 at 05:49:57AM +0000, Masoud Aghasi wrote:
> The format string arguments of the sched_ext BPF kfuncs ending in
> _bstr() are passed to bpf_bprintf_prepare(), which searches for
> a terminating NUL using strnchr().
> 
> Previously, the verifier only checked that these pointers were
> accessible for a single byte. It did not guarantee that the format
> strings were NUL-terminated. Consequently, an unterminated format
> string could cause an out-of-bounds read during the initial
> strnchr() call.
> 
> Additionally, format strings larger than INT_MAX could cause
> signed integer overflow in the subsequent formatting loop, which
> uses an int index. This could result in out-of-bounds accesses
> regardless of whether the format string was NUL-terminated.
> 
> Annotate the format string arguments with __str so the verifier
> validates that they point to valid NUL-terminated strings.
> 
> Also, limit the maximum format string length to INT_MAX to
> prevent signed integer overflow in the formatting loop.
> 
> Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
> Signed-off-by: Masoud Aghasi <maghasi@disroot.org>

There's one issue I didn't consider in my previous review, this breaks
compatibility with existing BPF schedulers in both directions (see
below).

> ---
> v2:
> - Make the format string declaration in
>   scx_bpf_bstr_preamble() const-qualified to satisfy the
>   verifier's read-only string requirement.
> 
> - Update kernel-doc parameter names to reflect the fmt__str
>   annotations.
> 
> - Clarify the description of the out-of-bounds read bug.
> 
> v1: https://lore.kernel.org/sched-ext/20261129093555.3890002-1-maghasi@disroot.org/
> 
>  kernel/sched/ext/ext.c                   | 26 ++++++++++++------------
>  kernel/sched/ext/internal.h              |  2 +-
>  kernel/sched/ext/sub.c                   |  8 ++++----
>  tools/sched_ext/include/scx/common.bpf.h | 10 ++++-----
>  4 files changed, 23 insertions(+), 23 deletions(-)
> 
> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index a4a93ed97f7b..adf2ed869827 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c
> @@ -11357,7 +11357,7 @@ __bpf_kfunc_end_defs();
>  
>  __printf(5, 0)
>  static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
> -			 size_t line_size, char *fmt, unsigned long long *data,
> +			 size_t line_size, const char *fmt, unsigned long long *data,
>  			 u32 data__sz)
>  {
>  	struct bpf_bprintf_data bprintf_data = { .get_bin_args = true };
> @@ -11375,7 +11375,7 @@ static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
>  		return ret;
>  	}
>  
> -	ret = bpf_bprintf_prepare(fmt, UINT_MAX, data_buf, data__sz / 8,
> +	ret = bpf_bprintf_prepare(fmt, INT_MAX, data_buf, data__sz / 8,
>  				  &bprintf_data);
>  	if (ret < 0) {
>  		scx_error(sch, "format preparation failed (%d)", ret);
> @@ -11405,7 +11405,7 @@ static s32 __bstr_format(struct scx_sched *sch, u64 *data_buf, char *line_buf,
>   */
>  __printf(5, 0)
>  bool scx_exit_bstr(struct scx_sched *sch, enum scx_exit_kind kind,
> -		   s64 exit_code, struct scx_sched *fmt_blame, char *fmt,
> +		   s64 exit_code, struct scx_sched *fmt_blame, const char *fmt,
>  		   unsigned long long *data, u32 data__sz)
>  {
>  	struct scx_exit_info *ei = sch->exit_info;
> @@ -11432,7 +11432,7 @@ __bpf_kfunc_start_defs();
>  /**
>   * scx_bpf_exit_bstr - Gracefully exit the BPF scheduler.
>   * @exit_code: Exit value to pass to user space via struct scx_exit_info.
> - * @fmt: error message format string
> + * @fmt__str: exit message format string
>   * @data: format string parameters packaged using ___bpf_fill() macro
>   * @data__sz: @data len, must end in '__sz' for the verifier
>   * @aux: implicit BPF argument to access bpf_prog_aux hidden from BPF progs
> @@ -11441,7 +11441,7 @@ __bpf_kfunc_start_defs();
>   * disabling.
>   */
>  __printf(2, 0)
> -__bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, char *fmt,
> +__bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, const char *fmt__str,
>  				   unsigned long long *data, u32 data__sz,
>  				   const struct bpf_prog_aux *aux)

__str requires the format to be a NUL-terminated string in a read-only
map. Existing schedulers built with the current common.bpf.h define the
format as static char ___fmt[], which ends up in writable .data, so they
would all fail to load on a kernel with this patch applied.

>  {
> @@ -11451,13 +11451,13 @@ __bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, char *fmt,
>  
>  	sch = scx_prog_sched(aux);
>  	if (likely(sch))
> -		scx_exit_bstr(sch, SCX_EXIT_UNREG_BPF, exit_code, sch, fmt,
> +		scx_exit_bstr(sch, SCX_EXIT_UNREG_BPF, exit_code, sch, fmt__str,
>  			      data, data__sz);
>  }
>  
>  /**
>   * scx_bpf_error_bstr - Indicate fatal error
> - * @fmt: error message format string
> + * @fmt__str: error message format string
>   * @data: format string parameters packaged using ___bpf_fill() macro
>   * @data__sz: @data len, must end in '__sz' for the verifier
>   * @aux: implicit BPF argument to access bpf_prog_aux hidden from BPF progs
> @@ -11466,7 +11466,7 @@ __bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, char *fmt,
>   * disabling.
>   */
>  __printf(1, 0)
> -__bpf_kfunc void scx_bpf_error_bstr(char *fmt, unsigned long long *data,
> +__bpf_kfunc void scx_bpf_error_bstr(const char *fmt__str, unsigned long long *data,
>  				    u32 data__sz, const struct bpf_prog_aux *aux)
>  {
>  	struct scx_sched *sch;
> @@ -11475,13 +11475,13 @@ __bpf_kfunc void scx_bpf_error_bstr(char *fmt, unsigned long long *data,
>  
>  	sch = scx_prog_sched(aux);
>  	if (likely(sch))
> -		scx_exit_bstr(sch, SCX_EXIT_ERROR_BPF, 0, sch, fmt, data,
> +		scx_exit_bstr(sch, SCX_EXIT_ERROR_BPF, 0, sch, fmt__str, data,
>  			      data__sz);
>  }
>  
>  /**
>   * scx_bpf_dump_bstr - Generate extra debug dump specific to the BPF scheduler
> - * @fmt: format string
> + * @fmt__str: format string
>   * @data: format string parameters packaged using ___bpf_fill() macro
>   * @data__sz: @data len, must end in '__sz' for the verifier
>   * @aux: implicit BPF argument to access bpf_prog_aux hidden from BPF progs
> @@ -11493,7 +11493,7 @@ __bpf_kfunc void scx_bpf_error_bstr(char *fmt, unsigned long long *data,
>   * multiple calls. The last line is automatically terminated.
>   */
>  __printf(1, 0)
> -__bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
> +__bpf_kfunc void scx_bpf_dump_bstr(const char *fmt__str, unsigned long long *data,
>  				   u32 data__sz, const struct bpf_prog_aux *aux)
>  {
>  	struct scx_sched *sch;
> @@ -11514,10 +11514,10 @@ __bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
>  
>  	/* append the formatted string to the line buf */
>  	ret = __bstr_format(sch, buf->data, buf->line + dd->cursor,
> -			    sizeof(buf->line) - dd->cursor, fmt, data, data__sz);
> +			    sizeof(buf->line) - dd->cursor, fmt__str, data, data__sz);
>  	if (ret < 0) {
>  		scx_dump_line(dd->s, "%s[!] (\"%s\", %p, %u) failed to format (%d)",
> -			      dd->prefix, fmt, data, data__sz, ret);
> +			      dd->prefix, fmt__str, data, data__sz, ret);
>  		return;
>  	}
>  
> diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
> index c77f62cd7bc9..bdc968b71f1d 100644
> --- a/kernel/sched/ext/internal.h
> +++ b/kernel/sched/ext/internal.h
> @@ -2349,7 +2349,7 @@ int scx_sched_sysfs_add(struct scx_sched *sch);
>  bool scx_is_descendant(struct scx_sched *sch, struct scx_sched *ancestor);
>  __printf(5, 0) bool scx_exit_bstr(struct scx_sched *sch, enum scx_exit_kind kind,
>  				  s64 exit_code, struct scx_sched *fmt_blame,
> -				  char *fmt, unsigned long long *data, u32 data__sz);
> +				  const char *fmt, unsigned long long *data, u32 data__sz);
>  
>  extern raw_spinlock_t scx_sched_lock;
>  extern struct mutex scx_enable_mutex;
> diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
> index 7c069a289766..d10f85a31789 100644
> --- a/kernel/sched/ext/sub.c
> +++ b/kernel/sched/ext/sub.c
> @@ -3162,7 +3162,7 @@ __bpf_kfunc s32 scx_bpf_sub_caps(u64 cgroup_id, u64 caps, struct scx_cmask *out_
>  /**
>   * scx_bpf_sub_kill_bstr - Kill a direct child sub-scheduler
>   * @cgroup_id: cgroup id of the direct child to kill
> - * @fmt: reason message format string
> + * @fmt__str: reason message format string
>   * @data: format string parameters packaged using ___bpf_fill() macro
>   * @data__sz: @data len, must end in '__sz' for the verifier
>   * @aux: implicit BPF argument to access bpf_prog_aux hidden from BPF progs
> @@ -3180,7 +3180,7 @@ __bpf_kfunc s32 scx_bpf_sub_caps(u64 cgroup_id, u64 caps, struct scx_cmask *out_
>   * Naming a sched that exists but is not a direct child aborts the parent.
>   */
>  __printf(2, 0)
> -__bpf_kfunc s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, char *fmt,
> +__bpf_kfunc s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, const char *fmt__str,
>  				      unsigned long long *data, u32 data__sz,
>  				      const struct bpf_prog_aux *aux)
>  {
> @@ -3207,7 +3207,7 @@ __bpf_kfunc s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, char *fmt,
>  		return -EINVAL;
>  	}
>  
> -	scx_exit_bstr(child, SCX_EXIT_PARENT_KILL, 0, parent, fmt, data, data__sz);
> +	scx_exit_bstr(child, SCX_EXIT_PARENT_KILL, 0, parent, fmt__str, data, data__sz);
>  	return 0;
>  }
>  
> @@ -3237,7 +3237,7 @@ __bpf_kfunc s32 scx_bpf_sub_caps(u64 cgroup_id, u64 caps, struct scx_cmask *out_
>  	return -EOPNOTSUPP;
>  }
>  
> -__bpf_kfunc s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, char *fmt,
> +__bpf_kfunc s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, const char *fmt__str,
>  				      unsigned long long *data, u32 data__sz,
>  				      const struct bpf_prog_aux *aux)
>  {
> diff --git a/tools/sched_ext/include/scx/common.bpf.h b/tools/sched_ext/include/scx/common.bpf.h
> index 6194484d4d9a..dbddcc833174 100644
> --- a/tools/sched_ext/include/scx/common.bpf.h
> +++ b/tools/sched_ext/include/scx/common.bpf.h
> @@ -74,9 +74,9 @@ int bpf_iter_scx_dsq_new(struct bpf_iter_scx_dsq *it, u64 dsq_id, u64 flags) __k
>  struct task_struct *bpf_iter_scx_dsq_next(struct bpf_iter_scx_dsq *it) __ksym __weak;
>  void bpf_iter_scx_dsq_destroy(struct bpf_iter_scx_dsq *it) __ksym __weak;
>  bool scx_bpf_dsq_reenq_task(struct bpf_iter_scx_dsq *it, struct task_struct *p) __ksym __weak;
> -void scx_bpf_exit_bstr(s64 exit_code, char *fmt, unsigned long long *data, u32 data__sz) __ksym __weak;
> -void scx_bpf_error_bstr(char *fmt, unsigned long long *data, u32 data_len) __ksym;
> -void scx_bpf_dump_bstr(char *fmt, unsigned long long *data, u32 data_len) __ksym __weak;
> +void scx_bpf_exit_bstr(s64 exit_code, const char *fmt__str, unsigned long long *data, u32 data__sz) __ksym __weak;
> +void scx_bpf_error_bstr(const char *fmt__str, unsigned long long *data, u32 data_len) __ksym;
> +void scx_bpf_dump_bstr(const char *fmt__str, unsigned long long *data, u32 data_len) __ksym __weak;
>  u32 scx_bpf_cpuperf_cap(s32 cpu) __ksym __weak;
>  u32 scx_bpf_cpuperf_cur(s32 cpu) __ksym __weak;
>  void scx_bpf_cpuperf_set(s32 cpu, u32 perf) __ksym __weak;
> @@ -123,7 +123,7 @@ u32 scx_bpf_cidperf_cur(s32 cid) __ksym __weak;
>  s32 scx_bpf_sub_grant(u64 cgroup_id, u64 caps, const struct scx_cmask __arena *cmask__arena, struct scx_cmask __arena *denied_out__arena__nullable) __ksym __weak;
>  void scx_bpf_sub_revoke(u64 cgroup_id, u64 caps, const struct scx_cmask __arena *cmask__arena) __ksym __weak;
>  s32 scx_bpf_sub_caps(u64 cgroup_id, u64 caps, struct scx_cmask __arena *out__arena) __ksym __weak;
> -s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, char *fmt, unsigned long long *data, u32 data__sz) __ksym __weak;
> +s32 scx_bpf_sub_kill_bstr(u64 cgroup_id, const char *fmt__str, unsigned long long *data, u32 data__sz) __ksym __weak;
>  
>  /*
>   * Use the following as @it__iter when calling scx_bpf_dsq_move[_vtime]() from
> @@ -146,7 +146,7 @@ void ___scx_bpf_bstr_format_checker(const char *fmt, ...) {}
>   * refer to the initialized list of inputs to the bstr kfunc.
>   */
>  #define scx_bpf_bstr_preamble(fmt, args...)					\
> -	static char ___fmt[] = fmt;						\
> +	static const char ___fmt[] = fmt;						\

And this breaks the other direction: schedulers rebuilt with the new
header place the format in .rodata, while older kernels expect a
writable char *fmt, so they would fail to load on kernels without this
patch.

>  	/*									\
>  	 * Note that __param[] must have at least one				\
>  	 * element to keep the verifier happy.					\
> -- 
> 2.47.3
> 
> 

I think there may be a simpler way to fix this that keeps the kfunc
prototypes and the headers unchanged, so we don't break the existent BPF
schedulers. Let me run a few tests...

Thanks,
-Andrea
