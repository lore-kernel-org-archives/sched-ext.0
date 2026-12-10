Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914324;
	b=dvi8Cy6myk7N14tGJMVwqRcFsib7SqSt/HGeP7AbXzX4/ZpKY9LGQTF5/lWlYirNyC4G
	 M+TBARTAZLFtPvF1mJOvjOM89/SJQRDZfv8nD/ESu4CzqREgYa2uCSDzsMvPhjHnlTUyE
	 w1PHmltPxSAJeGxezSRVKOo9xqAyVUpHbB8AIROEO8905o83jXTqe29VRynOkh/QfRTBZ
	 rw/GQT0fbQXkvpsA9LSN5kZjM9ewlT0ujcBGhKe0elhy4FollxnMVtaaVbiA6M1mA8/+q
	 Lrkbnj79agiDpMtBQywY3VIqLFwlOZdcfMlZUt4v0BRNiym1J1B6QwFhs0o0GgdLnrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914324;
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
	bh=+rXG1mIZqOxaQi40YBJ8cPR2IuJ03WMIxossg1DbwHk=;
	b=3imRUJ6DVDnWIXDFVX4Mf+sBBt/xSKm/BQSS2Qypiz4ihaqhE1I1DzKfTVprTuq4QC0D
	 jXtj/nyTVE9YoAMyLBSiAPUkkV86M4BDP6abHDm6HExpX6xPfp0L1YDriV7o8uvNUW+Qa
	 niy88jkv1ryC6G1bM9iTrCC750Uw8vM8LMsr6JVzgOwRFqfFBuO7D3ENNM3RjKdPhUc5Q
	 dOMJ7fnIzlSV4B8p9ZztSjL0GLKlRZ/XwhYuqoE3Gc2To2/H27J0QNcDYTBEh4dR2oTEH
	 UIC/lw/B0TpvStNC09gC9VDzn5lL0uRcfyFR5s8+DcXDYjt4eIjJGzK2A3UA+DziqDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aYcpZWtW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.46
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010046.outbound.protection.outlook.com [52.101.46.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F57606A327
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 14:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F57606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aYcpZWtW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OOkYHwZ31vObdqmQ9PHCF2pNxeZJQWCccvathxCWXJ9fm3GUbDmNVMmhJWjWKrK5v20AJ/K9U2ZFftZ7gn/dc9Y2McTS4B7iVKkQfNImDSPm/SyU185BzV89CervfX8QS4jfS9ap1AE0ZnJ4rjm9WuuA4iYwL2vJJFh9YQlerRjKKdbActnbORFSKI9XFCPgHdjkitKcWahUMeaBWV0MZJhn1Qx3eY5xqEm2397Yjj/CxAChxx1DfK4jeA0K1rlkonHbpmiFr1CyiUKDvdFpa/FdmYqx8EoHHN72uwkFJei8dsPCIUnaNDdtuQ0cc2GHbc42FtgvpluaDxsVKW9hyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+rXG1mIZqOxaQi40YBJ8cPR2IuJ03WMIxossg1DbwHk=;
 b=hbbjjUftm3l63V6KUaFuu3b48JOPhLMGrjXVuTa9ElXEY9zJ2lCh163E3rirJh1HTxhRZ4G2Pys3A43fcxKVJozu5gfEHdDX7bTnSRqEFGIxODl2ZaREHxmJyXRKQ6RoGE21iQNalS3lOUjQk4x3JPD/yxRLDtcPiEmTh6zk0guYiUwj5G1idf3xB3twTshWk/vyZM5eFAUeQcuKQcf703YYwUhIyIPJpa4sEUuRy60hfyH+K8N7R52YVqSP9x7ydXZr8eLVQPCos8skDOr30OojrE7j+0gsNlTGGMs7sXcuv0opZfEIwzRhTtQMqtL5WQzVlOo4EsVAM1XfnOhApg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+rXG1mIZqOxaQi40YBJ8cPR2IuJ03WMIxossg1DbwHk=;
 b=aYcpZWtW2IMm0mvTXOXydLTBafrnziuLLg89KXnaKNBk7fJGZMGJRSpW+5LFxZPDF5KEtoRA0MuI8rAnncIxGNVkRaRZXtNPzL0KHnD9UrdX9Ci81CKf9TeEDcY9/L4EOnJXOqpdSQHLFWUi4QgHVVXTeBFLkqQ+rl+1+3s3B1+OBy1eBIL3/C6+BV52MED0VQdqhsPuYptkMzMG3J7ifQI1xJbGfgG4UDYwmjhy9VHvXOE8IL96tvGNJ0xHG4PaNIBZgfTD8q628TuoV/RWYOKdl1UeZc9rBoCaw1SDxyQe8mkwUwBwxYhY6B6Bh47DgKrwxVddoOASwiBeDqhBfg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CH4PR12MB577729.namprd12.prod.outlook.com (2603:10b6:610:520::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 14:52:00 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:52:00 +0000
Date: Thu, 10 Dec 2026 15:51:52 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Feng Zhimin <fengzhimin@bytedance.com>
Cc: sched-ext@lists.linux.dev, stable@vger.kernel.org,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>
Subject: Re: [PATCH] sched_ext: Don't kill scheduler on cpuset/affinity race
Message-ID: <axq8iCmAGcx8wKDc@gpd4>
References: <20261210125529.3102359-1-fengzhimin@bytedance.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210125529.3102359-1-fengzhimin@bytedance.com>
X-ClientProxiedBy: FR2P281CA0082.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9b::9) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CH4PR12MB577729:EE_
X-MS-Office365-Filtering-Correlation-Id: 89b55422-a44f-4ac2-7df3-08df56cd2503
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261026121527099003|261028144727099003|56012099006|261009223027099003|261022105027099003|261026140227099003|10067099003|261022075727099003|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	IDhXd+ugB0Wipd3WZU0nP+cIe4Ow7B0Ms48y9hJ5Q6q3dveFcwq55NIeoqvScM6tfB4dLxVNTmcIHzv9WEKSgKaqTOu5D6JXvkw4dnwcLgCQSruEMR+DgqKFEUZ2Axds9rvTtZM3jFk9zfuBR5TK2XUlqVXlI19ZRHL8NkDumnzV8kiFMLBjCytNtJmHRu/8f33ESaiaAOwEinjPiTiO2l6syezVivhkcSnXNotoSC5xbC69m3l+TG1ClNq6jqlQkgVbrUOOKLGXWILPHMBdHT3eLTDpeaDAHOAb+87SITuo+4W3ziygC5uCp/wzOk7krOcpGMZXeljkh/USht8cizhkHYkPY9DMBD4hst3VE/iQFiqVlZ3RTSqHeI4E1j7ZU5tfJbFrE2mgPouWC/WwRA0+nABi01y1A+LXTPKnlj0IjtjSCA0nt7Nbm5oR4IalQ7FrZ+XHwMxIpWc+auDu0Gb3d53w2TEYVWFteO+93mM5DEVHxpp40nX5NUnGWcjmCjQu+rUV9ZlEdE/l56oNS/5oFCT973+sVur3jE2d2NsQ0YRY1Sg23FOlkagN1fxraTU9Zk9hC7R8M1bmqfHjK6kAe1YB7zkH09qijs89+naGoYPnJDpyebc/6k7xo9gpoxldc0tdt+l+JuMH7Bmk0r0rICNo+ptO8s3gkg6l7U4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261026121527099003)(261028144727099003)(56012099006)(261009223027099003)(261022105027099003)(261026140227099003)(10067099003)(261022075727099003)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/xAPfX5qp+Pll8DnpEMbinb8DElEO+Ew8HV6rIMNtiwJnv6qrDhZY2z1uxlG?=
 =?us-ascii?Q?j46blMYh0kkj6RFXvs+4EKfcQe2VeklcNlaVCnxKfpqKy3DeG4yqsiP+acBM?=
 =?us-ascii?Q?aw8uzoPkUPvg5oKOZ/87niWMS+lBX0MMGVwV9crtm2/sz7gNhH8xZNW1Dedv?=
 =?us-ascii?Q?Tq99thSFEdfQIvWHoRKuT13a05xk9Z0wsJDX95MDM4Dt1jEDP3hcg36PBovs?=
 =?us-ascii?Q?cOANvs+PoU4C4pGmxF+GzqZbWZyxiaOMgb56jdEuIfUTSjckF7CDNgASQaao?=
 =?us-ascii?Q?rqUfTLr900SCwFR5qFAH9mgZ148kdU3RTxmutiLJeq5TZ6A4FqLdF71JSLzR?=
 =?us-ascii?Q?/1eDzM6Zv5endslYD6OkEyXoud29fMLZHBtSw09U71oosFH1dtNAzyPxBRlG?=
 =?us-ascii?Q?8aN2gZaKZy1LChFC20+FG1qjppQiofCT5OfWvtlgOnODnCvOBvOKuI1Q44HA?=
 =?us-ascii?Q?5mjTeEpStE2g2R5lT6PfgtwtfGIv5kxbPMw8RJRZpIGCCvM+WNjU89XhGuKV?=
 =?us-ascii?Q?3K9FvEVX7P0NriE8UrIi1kJOtEO0tue2l/UqxXUXwIAB3hrdEPmrhoL8CIY8?=
 =?us-ascii?Q?ueml3TBMRykGWGLb1eYqRzlttCwKiLMARgS2uaXHrfy/LlvqRr5DzT1GqsQJ?=
 =?us-ascii?Q?8HMRy7UMtok3i68H6h9v/8K1uel8jS6M1k4xqqXFnAIbWnMdZjDBEorszdOG?=
 =?us-ascii?Q?Ru3vH36yrpuUNPCQ1+FjPlgmVBhHdpCKNGZB1l8J3ffKU2hpBxg/bGRZi1vh?=
 =?us-ascii?Q?vhAxmlrKcENytlHr4+WBgh1is4STeRnxDXk1DoYUpJdtnrKCAfUVOvBrsJh3?=
 =?us-ascii?Q?prnGlMH/RTH1K6GGJk5Run1cEsj6zt/tI0vWRLN8Ul20M4Xu6F1YGgVqnci1?=
 =?us-ascii?Q?M5gEDSGe0xT3whz45xrh4sMzcC7Ul9D4Tq1atNhU0+fXh1C/taDyageWvaEO?=
 =?us-ascii?Q?1uK3/zbCiVhyXFspUgAumCq0IVBCV0kQiV9sscchY1n1qAXjgp18JNmSCS4D?=
 =?us-ascii?Q?A4RQSWvQ7yqJgvLLjcr+mAVATOxL0bt6DaUoYSBSMsYtw7r68QuyU5uCvqIz?=
 =?us-ascii?Q?3L8u316kAcom/g3lWLuNOePzqqtv4NJFZxnY5fgtfFjv0NJj+bL89WP5/yia?=
 =?us-ascii?Q?5row2Irxu9i6BCIZVNu8qyRRJ5VrcCl8nRgQ9+40RFY6EezloinFEj5rVH0m?=
 =?us-ascii?Q?90urRUWdOhcFmNaJD0o/hp+W/UIC50yobDrJoI1wf7wrbmdWF7q5BZ+Im6KD?=
 =?us-ascii?Q?A+Tv4ANvd51Lax0STBCV228kdyU8I/5dgQ8dMeDS1fZP7L4DU/mM0S8adPvp?=
 =?us-ascii?Q?Yy6BWoyznedB1Q7uLz5epo74X2ZD514t1xcfRyJUnl/cfje0+voF3uWGwjAo?=
 =?us-ascii?Q?8oGAiEaW/9kxv0jQa5cehvdvB86S+RwUtNpbTfoVFB27nMJBypRYOCWcr16L?=
 =?us-ascii?Q?y/2TZtjUwk7kPXf9eJC0nABNzk5oebI+KPUXmTTV39mU0/lH5x70IrC5rHUM?=
 =?us-ascii?Q?GzP7QcJZ/xFqx2gpOxlciR0widiBzeblnhUVk1AEsko5/UWhQ0hQDITCtgo3?=
 =?us-ascii?Q?8XQB+6njNMcxBXBrDMJ8vsvAjPDfFMUPhBfeqFMeAtZGk9a/nz97KnVgeZO8?=
 =?us-ascii?Q?M7sKExR41/23vqV0KlYToOV3qSCxWKHu+VOmWQTHD7ZSOf/SP+4migE9DKzR?=
 =?us-ascii?Q?eBsAzEO3CzoHHKbmi93Dm89HSH/P8YoOv7aTZbuEOG/9A4BcXGZGlmwNJ+t2?=
 =?us-ascii?Q?X2IBSeFddQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89b55422-a44f-4ac2-7df3-08df56cd2503
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:52:00.2767
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A3IV/VGjNDDyp6HbPyfAY2iT4UnkoAkyG8yJAgIpE4kqG1idxEhYrVepSZYK53pMEBbeJl6Z8captUfi6Z6NSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB577729

On Thu, Dec 10, 2026 at 08:55:29PM +0800, Feng Zhimin wrote:
> BPF schedulers pick a target CPU for SCX_DSQ_LOCAL[_ON] in ops.enqueue()
> while holding p->pi_lock, so no cpuset or affinity change can interpose at
> that point.  When the chosen CPU lives on a remote rq, however,
> direct_dispatch() defers the enqueue via ddsp_deferred_locals and releases
> both src_rq lock and p->pi_lock before schedule_deferred_locked().
> 
> deferred_irq_workfn later dispatches the task through
> dispatch_to_local_dsq(), which calls release_dispatching_and_lock_task_rq().
> Between that helper clearing DISPATCHING and switching src_rq lock,
> __set_cpus_allowed_ptr() can race in, update p->cpus_ptr, and remove the
> CPU that the BPF scheduler committed to earlier.
> 
> task_can_run_on_remote_rq() then consults the fresh p->cpus_ptr and, when
> enforce is true, calls scx_error() and kills the scheduler with
> exit_kind=1024.  This is overly aggressive: the callers (dispatch_to_
> local_dsq() and move_task_between_dsqs()) already carry
> SCX_ENQ_GDSQ_FALLBACK paths for exactly this class of races, and the same
> helper already degrades to a plain false return for the offline-rq branch
> and the migration-disabled race branch (see f3f08c3acfb8).  Treat the
> cpuset/affinity change race the same way - let the caller fall back to the
> global DSQ instead of aborting.

Do you actually have a reproducer for this? As also reported by Sashiko,
the deferred dispatch holds the source rq lock through the affinity
check. If the affinity change gets there first, dequeue_task_scx()
cancels the pending dispatch before the mask changes.

So, I don't see how the race described here can happen. If you're seeing
this error, could you share the reproducer or a trace showing which path
hits it?

Thanks,
-Andrea
