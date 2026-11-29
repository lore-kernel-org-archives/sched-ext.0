Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795961508;
	b=YMIlvpfVsdYHHWSlvfRQSnqe+99wMKvi7uAf7Ykl6oRVVprn58rOcYmcKOYEZCDywXtg
	 Pxw9sAxOIyBam6Y8LFLxTAU0sOZtSiWUzTodjmsgYgj0Fe6WSzBdki2tQnkYh4HJAzUau
	 1yGk6FqFNLvYNHUcVVfI9CuxuoiV2oKvft8TOB+ILI+GrHj+xq7PAt5ukS1YrJBII8lgp
	 +wHvcYVP+rh5oGl8mNY73AzzheXETl/IreOkYcdpA4GDG08CEH/SVL51G2G4a+0hywwqq
	 KYATbRfETgMndZlWB9cKHaYGmUMgyhMVawmOlXyA3eOmJHtDtZBsgU8torPktGnPVcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961508;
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
	bh=AQzJdO9O1pXWC//v4zrFA9qFgOJgL8w7bi/RKzb88Vc=;
	b=Oqqui2EasBy+6SM8Yrw+WXie5NvRgq58tkOAFcIySqhfn+KTFwxrREMNU1naqRJquJj0
	 MWa9HEjJ0EZE/S7SVNT8CMD6QuIAqCORooOMNpAMGPHdCWgqqkHJ5R1Q3tMPmPx9zuYXh
	 0MDQ8zoxlWks9/WuLBTkgTzo+gfXjdmwq087loHISdsBZxXQinSaCndlYAj/4sC/pz0G4
	 qc49fzz+EAesq70CIG46DDe7lSnd8SRw4441w8RM5r6ODb2lrgrO9fttmdQ3g78Ws1vwn
	 qnVaWINTFnpLbapRp0Oabz7CQ8OtnEWBSI6Fo4DxIGvTDvtShWes5yEnDsaVXWXHFuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="N5E8OHD/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.13
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012013.outbound.protection.outlook.com [52.101.53.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC78606A330
	for <sched-ext@lists.linux.dev>; Sun, 29 Nov 2026 14:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC78606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N5E8OHD/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wwSNMQKIJisaRuAXzyj/W5Txzdq/6TjJdCtrHipHRltAl36nexjaj0bIlL81KhnF2yF3a3wfSdRMRDJk79w4gu1exSBLoRl5b8QPARL7IVNoAPxsNRxxNOD0FS4diyouGTGbCy1nxxlvRTHDRTMi5gcG5Cd+kcbRxPZmljJV1SQekk0lOvJf73NgvSF1JReVxwWDMplzOqRETvr6YjS/8qFua0ZU4qOrlff4gFvNlMMYGmIacd9RyONM9kYoTZMl283ippwcQr8MpTKv/Zq3oPemDCFGSBbIPXioMpikPGqRb5CVhWvYwn6FKpOPGtlaV3mMjdqgGo17XrN14oSXTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AQzJdO9O1pXWC//v4zrFA9qFgOJgL8w7bi/RKzb88Vc=;
 b=XnivRiovUMQXnECAu3uH8G+hHYzu8E4y76BhXetKOvkGVWffUPZhRNTMaPMoo84h6f0QUyFn2ozwXd7kYpb+6OfFpbG09+YT6aGs3EZy0pAOduqcHnMT511IhEFpFDh0P9V0pIDdrMa4ZV5I5t4fXEPzUy15KhxikExadOxYu1b+LoqWMWSHWEtTqjZJxdmX6Wh+/YQaDw6TORxRPWhk2jDaSi6seHZeeltNYJ+YNzHelLyoFYmVCHEcgmAAMP8E792JqHbefRa8yC0rtOiLFiM1QDrp7mdP2/fSCAWYT+F0AwfGMi8r6qVCuahkz8LS7LXjZp0Sp/qPDZSHdlHGYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AQzJdO9O1pXWC//v4zrFA9qFgOJgL8w7bi/RKzb88Vc=;
 b=N5E8OHD/J2rHuqzkETiiVOBz6rVN9uiJBW6eqiFmp9NA/h63xaG6mjV3iLJIvWZX7kO9jq2is9T16kXxv1otmJO6EW8joUIxyFbUmQ94eJyz+bPS8VLQYTR+/wTsA9LD6+8b/WmRE5v2RkHpAC51LvbiqFf+Cpp49wIZI2msZ8DwKiWpWPXKHDT4UzRVKZQJjBj2lO7wBLCDSR1EGMxOBD7E5Nb226W2LbXb1UbHdtuj2ACopDtCkD8emw5cpIE6eygk/HgPMXFNlcZOfKjeA3fLDo5NgNDPYzhUcHyCfJDVIbPEt+HrNaEJvE2RpagiIxjNPTHQZu2jaz2S1fxoiw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by SN7PR12MB7299.namprd12.prod.outlook.com (2603:10b6:806:2af::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 14:11:43 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 14:11:43 +0000
Date: Sun, 29 Nov 2026 15:11:36 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Masoud Aghasi <maghasi@disroot.org>
Cc: sched-ext@lists.linux.dev, tj@kernel.org, void@manifault.com,
	changwoo@igalia.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.4-fixes] sched_ext: Fix kernel OOB memory
 read in scx_bpf_x_bstr kfuncs
Message-ID: <awwymLdpQ105Xw5O@gpd4>
References: <20261129093555.3890002-1-maghasi@disroot.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129093555.3890002-1-maghasi@disroot.org>
X-ClientProxiedBy: MI1P293CA0005.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:2::12) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|SN7PR12MB7299:EE_
X-MS-Office365-Filtering-Correlation-Id: f0b62b0a-8d74-4f87-9a38-08df4e22b1ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261022115727099003|261022113327099003|261021123027099003|261021121427099003|261102125427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	GlElQU0k9pdhVRsZNXchIJXenKFicWvn0nK/KEQn50+qdNH02dIvT28QviQ+bmHg6zc3RHO9Qc1okREXgaxaIOyR5kqVR/VOQuztp5NvpFAYsHtIawhw+UAlEBQIGM5m/ZNSbm0SOUdQo97yUMEu4rawys30e5/0CtRnI3pOISckY6BdCyJx5FS+GXa2OumJX/Xq3a0ZTSo0380HAhG9SvvPL0oh1YZQIOAdcffVaDqOQVLrNl7WMiWTawrDPAO4p5X8dIH0wS/rM3pZQ82EAQ0EpAoBu6Cw/5HYtmfYAcby+3wlTpFW4ZhL7aAKlbkLeVAmkBJ3XSt7dgTECEQSPVqu3/2pWEcazhnbjbIiGYnGDb8zPQVW2qRJfPYPBXVEzdFIje7wGr4MMsfsb8wAlwvMBFz28fyHNCsZjprhuv1gTCyn3hyvX48X2sapl1ztekDAbtfNImCwMlOQJOCGiHKeljyxd1BpyxJDpJIEjkNP14WDY59b4r9s2GbzoXUZxqAiznqEvCOsXCTkkPUzCMTSBYAL0nfl45e7QdIiRkD63g/PFNmv7O5zIp5CfbdpRy3qy43AXwzjg55ImNBUgCHBDhxgLPw+RmSG2KV8C2/BSk/bGVre5Bx5rlrIIs0GEti9UMuQwnBkgvUXZ8g3F/oTfj/+g0KWWSQ8ejgVTnk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022115727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102125427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?W/kcwAkz7yxpq1EGiWf/nlHKmPjaa0RldrpPwiD1H8UW5ZNQFpKF0FLmir3h?=
 =?us-ascii?Q?u3gophKU+QYpaxQA9IkyIre8kWbXzbj8NmbaIjJbBtIUJMYnlWby5EBD9+cA?=
 =?us-ascii?Q?vS26l29Emis4PPy8M0L9P9fNisIfZwQJY5iBjs+TjnShX7m2GJcBh7dWgDg9?=
 =?us-ascii?Q?L1hHaSgD4QojrJz+2Ye/pr9FiI75bATIcuSDBHpSrek/3dUX9CAGgcpDY72o?=
 =?us-ascii?Q?rM/e+Fnb/lL0MXYB8T7o4OdeF1L803+PuIyQqFwN4ETsAMFXBvy/s4RI2UIp?=
 =?us-ascii?Q?1qDc4zm86gfGpJEvdtFcs46gh978FzBV2ASuKbN1+tRNrmK0/3b3dCwShxdS?=
 =?us-ascii?Q?+SZUNV/q69UBNFEEaeILbBYp6+QqllzzNSpjZDDUc0FU6oDukh/ojQT+1Xxv?=
 =?us-ascii?Q?Mzw7eFti7B1ssYhHmv9zCRpErskfv46REr5rnU6TA7MeqWzZEeAbAK9GWfWe?=
 =?us-ascii?Q?+39Y8PZlyU617FBFn2x+MHcirh7y/cbYdtdSZYZpYQs32pwKhB98rXshmE3Q?=
 =?us-ascii?Q?mk15eHx1KcASAuiZRha6KsTtIn2MqTitAEjiYvBbTqWBIz7L7Xv2YrXZlzjE?=
 =?us-ascii?Q?CEIBEisgIhZDvYwJUqttzt/OO3SGnTuNqen4XqYHddfsTNyZrLnSegFIuzvs?=
 =?us-ascii?Q?EMtdJoN754eN7Wbh7xg3OaC5AIH0CHh58OrDEaJoHuiMkovr/KsLu7lh+vFk?=
 =?us-ascii?Q?g1mVDwajBOCml+O+PLf6K78lbAcdC0Dzo0CzaYTolRlbqcBOz6LyhBWcc5Pf?=
 =?us-ascii?Q?nPQqpN/Z5M+oh8+HAtcFYq4dfg32/2ykrQFAzsLOo/0SJq4+nfRhKMwrINWM?=
 =?us-ascii?Q?HBqh0aJZi9ONuFkZ7xl0zdmiZQUKRYhAZzJTTdMZ7UJKtI4WvyUaf3WDeZj8?=
 =?us-ascii?Q?qL2qUOzY7Tm517yAu89HZtoie5IIkcbYY/kHkGcN3OPlAMwKwYeGPdPSp8PD?=
 =?us-ascii?Q?iovmqJZl9g+QKTHLiB+GZqZaomrsRcdVpcc8I+xXu5IWXsW2kxiv2fPEoXD/?=
 =?us-ascii?Q?sAm7TeNC1nNMir4FaZFP22GKnhtjD66N5UN3ZRbCWoGL2vl3NCMqh93vmNQX?=
 =?us-ascii?Q?pl4Wrga2D8k1oBE3V8ln7j3ZS7QebXUTOXwBIQB9m0Ims71y/XXQkzT+sqRF?=
 =?us-ascii?Q?9FLFrHY9HfcpOdkOxbx6dVi1XDgBkCdpJCXztxLDeNKCM1/+hKEuVozTpiKQ?=
 =?us-ascii?Q?q4XNf8PQLtD9BP+lKoh2BHGMVR6OM2+7lzSbleH6lKn3D0o2Y7rqkDT2UUOr?=
 =?us-ascii?Q?kiNnk0dbr45ic9sKxgJBHwfwj+OwuLtNxlPGymZONH5TA9Fhg/wcnSg/E/uq?=
 =?us-ascii?Q?HmSjBAi2/PyCBGqdh9amlob3+gbeVh/ewKmurXTZZes5ivSQuScvwB6nwsQZ?=
 =?us-ascii?Q?iWKWQTOBwzqcE4IJ8wTUunpb87UuaalqQ6iAb2J9gSVnJe0Fgy3s1P06lzQA?=
 =?us-ascii?Q?23e2FfgDzihPsCQb7BTHs5sYEOpAq42C7OsHuR7oMcrnISxENc6B9aQ0mLPz?=
 =?us-ascii?Q?ApX5F1JMQEx/z+Qvw/zfzwxxkkJwhpKzHTwBze5BwpOiASEoMWnlw+b2lUfX?=
 =?us-ascii?Q?VwWJF9IO1pK25Ydv1rPuirNgfDeASsBonywtLKC9/OUUCeYgIt3OymKMPQvr?=
 =?us-ascii?Q?pdt5MHWA7b1niq85EKNoEaw+rkq/sWg71M28T2mbTMkcOcP6TuR0U/iiyHaP?=
 =?us-ascii?Q?q9oiVl95VCQA/XGbQXDMoS6dV9Jk8Yg2HxVOU4WoHj029HTV?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0b62b0a-8d74-4f87-9a38-08df4e22b1ec
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 14:11:43.2168
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xbQrwpP0LYzESjr9G1CPU0Oevvvw0AjQaitP8zQEFRyhIKgN37e1ER2TleAK82CBvjYuPEyDxpx8WKtlNZP0sA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7299

Hi Masoud,

On Sun, Nov 29, 2026 at 09:35:55AM +0000, Masoud Aghasi wrote:
> For scx_bpf_exit_bstr(), scx_bpf_error_bstr(), scx_bpf_dump_bstr()
> and scx_bpf_sub_kill_bstr() kfuncs, fmt parameter is defined as a
> dynamic string pointer which could be of any length. This causes a
> kernel out-of-bound memory read inside the bpf_bprintf_prepare()
> for loop, when passing strings with lengths higher than INT_MAX.

Actually I think the OOB doesn't require a string longer than INT_MAX,
the verifier only checks one byte of fmt, so an unterminated buffer can
also overrun in the initial strnchr(), before reaching the loop. We
should probably clarify this in the description.

And, as reported by Sashiko, ___fmt needs to be const, otherwise the
existing wrappers fail verification. Please also fix the kernel-doc
parameter names.

Thanks,
-Andrea

> 
> This patch fixes the bug by adding the __str suffix to the fmt
> parameter definition so the verifier could reject invalid strings.
> 
> Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
> Signed-off-by: Masoud Aghasi <maghasi@disroot.org>
> ---
>  kernel/sched/ext/ext.c                   | 20 ++++++++++----------
>  kernel/sched/ext/internal.h              |  2 +-
>  kernel/sched/ext/sub.c                   |  6 +++---
>  tools/sched_ext/include/scx/common.bpf.h |  8 ++++----
>  4 files changed, 18 insertions(+), 18 deletions(-)
> 
> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index a4a93ed97f7b..e1e0e73b6c1b 100644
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
> @@ -11441,7 +11441,7 @@ __bpf_kfunc_start_defs();
>   * disabling.
>   */
>  __printf(2, 0)
> -__bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, char *fmt,
> +__bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, const char *fmt__str,
>  				   unsigned long long *data, u32 data__sz,
>  				   const struct bpf_prog_aux *aux)
>  {
> @@ -11451,7 +11451,7 @@ __bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, char *fmt,
>  
>  	sch = scx_prog_sched(aux);
>  	if (likely(sch))
> -		scx_exit_bstr(sch, SCX_EXIT_UNREG_BPF, exit_code, sch, fmt,
> +		scx_exit_bstr(sch, SCX_EXIT_UNREG_BPF, exit_code, sch, fmt__str,
>  			      data, data__sz);
>  }
>  
> @@ -11466,7 +11466,7 @@ __bpf_kfunc void scx_bpf_exit_bstr(s64 exit_code, char *fmt,
>   * disabling.
>   */
>  __printf(1, 0)
> -__bpf_kfunc void scx_bpf_error_bstr(char *fmt, unsigned long long *data,
> +__bpf_kfunc void scx_bpf_error_bstr(const char *fmt__str, unsigned long long *data,
>  				    u32 data__sz, const struct bpf_prog_aux *aux)
>  {
>  	struct scx_sched *sch;
> @@ -11475,7 +11475,7 @@ __bpf_kfunc void scx_bpf_error_bstr(char *fmt, unsigned long long *data,
>  
>  	sch = scx_prog_sched(aux);
>  	if (likely(sch))
> -		scx_exit_bstr(sch, SCX_EXIT_ERROR_BPF, 0, sch, fmt, data,
> +		scx_exit_bstr(sch, SCX_EXIT_ERROR_BPF, 0, sch, fmt__str, data,
>  			      data__sz);
>  }
>  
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
> index 7c069a289766..0deef348c176 100644
> --- a/kernel/sched/ext/sub.c
> +++ b/kernel/sched/ext/sub.c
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
> index 6194484d4d9a..648188ce6606 100644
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
> -- 
> 2.47.3
> 
