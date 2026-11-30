Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055582;
	b=aTfRtASPfDts73OuPo6tUWi3j15/HEnb2eeMgGTvCKJ5CqfZR20VQLHlgjO4Cg5MKKvs
	 IyD3ac73a/VNzsONLYG0b0RmWd4ijtkC6zRu6cVvXErIGAtyGD12F2EMFEhMC+4jQgd6V
	 3E0tsAF/nAMk0xe7PTE7Ztj0QL2xFISRIiW6zkOs5njoa/DytW7D7w0x9dXQvhf7HnREz
	 qBiRDtWwHatJ46G5I3EZJaFgVNIiqWU4o6mBRRpjrtHmhjINVZwJ3mMhbKdxCicI0To6D
	 CSYolnDFa/k+NccC2xZz5XPkuHexO9yIgwepD3IJN3J6YTgjwRvWypGch7ACCETpxtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055582;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8EVEl34/Ku0B9kbyNBdkVdTchJ4Z5ebdeyVfHRVsJdk=;
	b=Wj9pfNpvUC3mCeMgTUgDWx3feLBCZnsAMGyGGJkk24EQADyl49DH/r5hbwXKLJAhy4zu
	 CNhX2s3yNfb5AHTn4lOVu3BZ/h6aN8IBhKqumE0wOfrmCABmCN3R30hOrkVAOBuFaz7CK
	 YaAu6QuX6+HMaepKT/GaAeuimFnKwepcCiCtPGulHyN+jFItu3TVjjKWHmXwwLqhaqEVv
	 MlXHxpZt9Vqc87fkbtFWeQVfcXkSwvvTBV08FwVDP69tLMOpWq7ocrn1bwVex3VQ89EhC
	 urjtPQ63KmlLAcRIhz7fNmmztGA2cFgYXefHP/HcRkAFcfCI+X/+t8olchKlxx/9QPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="X/9yT4a+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.33
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012033.outbound.protection.outlook.com [52.101.48.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2CB606A31C
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 16:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C2CB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X/9yT4a+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f7gQaxsSJLemXp+ST8jpaVOy134nW/r58UajC4/x1Mw4eoYNS/HD5SuMlz3b/dm8DahdvmrnsiYpLJuBv3rUdgmx6Te6w2dQ1/WTaGyhN0+UArtg41U+N1DX2sl1DI41cNom2iJOG0HRVYAZSXlXvg9DsgIMR+ydgg8D96VcvIHofN451AANUKSGxywLnlGAqv1GD870jPCNkpoGLbrg8HHHDYEVwvrv/0UIHzIAB0Z/VYDPrn3zWt25ugPy7sBSIqab5JdDu2epy3Cvp+aEGSzYJ5NhoR+FP6Qpbjon1NvTPTpvxYs8nQGrjxBv4igTJl5MAykcPw5jd0g0OxaD3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8EVEl34/Ku0B9kbyNBdkVdTchJ4Z5ebdeyVfHRVsJdk=;
 b=aw7tysNq6gCzHUJZxRnm9LedieG4FmVCm2wl0udQsCabkwKY6FI1S6QKWOKAyBLyWNxHKcFm7URD8ojXb1g/CerQx5ulSLeFO1x8ec8CBlA0X318ncld9TeYEGslsVQKhsUmW/5202FPB950OzocG8nKVP6FJcSi/Nw337Jcpu0oeyBCmkInNi1JLZ9v/E7rnNBR3qd+3C93KXQwCyQobzBZmUmRPzRdVaYIXrrNjOiVCZ4lOe8aJT8zQhOWsQSdE+x7p4jpYOfBsp816FENGRvF3O9fwvkax7t9nk45Sdgg0eZ0MvMHHpeemcfIaY40qXIpl6LrNz+F1bsW7cQ1fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8EVEl34/Ku0B9kbyNBdkVdTchJ4Z5ebdeyVfHRVsJdk=;
 b=X/9yT4a+IhP+8PN5qoMHLJpE9PvVDKVeKCxv5m3p+QrcDPrWnuVObZviJ834+m6Q2Tt1NErUAsMDbQci0gF5CXAWqZ4kg4o/WRCixq7sU06226Q1s8BwXxO9keavlo/oUZ4WUCZB7LEEOZ+nMBhHnqDBFFm5Tr/BYHuG1CZjw5qOyGna4XEvwXAmcTALkfXcSXS8Nf1xhaQjLNL6mq6u+HHSbPbJVoa+kes8UqpDOXsdNjo3C/CLJ9Ia104kPmrkg64HUOoplI11AkvbMyMnqM9PT0A6yunLTyEEsY3GcrM/mDV82I4ApwKdDA4EvYruLV3K4iIeejuRuw9MIdnPJQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by PH8PR12MB6793.namprd12.prod.outlook.com (2603:10b6:510:1c4::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:19:38 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:19:31 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Masoud Aghasi <maghasi@disroot.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] sched_ext: Disallow scx_bpf_dump_bstr() from tracing programs
Date: Mon, 30 Nov 2026 17:18:27 +0100
Message-ID: <20261130161913.1379563-2-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130161913.1379563-1-arighi@nvidia.com>
References: <20261130161913.1379563-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SN7PR04CA0201.namprd04.prod.outlook.com
 (2603:10b6:806:126::26) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|PH8PR12MB6793:EE_
X-MS-Office365-Filtering-Correlation-Id: 0325e9d6-a22b-4aaa-982b-08df4efdb712
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|6133799003|18002099003|22082099003|3023799007|5023799004|11063799006|10067099003|56012099006|261021121427099003|261022075727099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	oZGSJhTHP1Al7Cy8PnKvCr0UPONuKzyM8oLRYdL+7Ij8YkK8mk0UGbDkK4Yjd62zLTSS1Qy9UrpJEhfe2GuP7prWtZmUnCmW/SvqT6I6T3nBsKJD2BrNsLbputyNvBYbwOkTxM/PMJxwqbV2KW6EJ8n9e0CTp5UbJ1mVDoOE74wg9FSeGTOH6RpeOcyhWwqbVEIfMspQQqBJINIeJsd8jqBpk6MFWyhdtgDPKTcNBGkxrnK8UXevzzesVcQUVUQSp6Qz6kNP5tCuO6FlOP/OTaVQuXS2gA7mt4A6v/Hp+quSpFEENncPslKzie6rAG5KPAUIKnP+PI6L6nAq412k7pcytvfqnfvVDkJwtJvYWL4z4lXv5WTX6h/uFJxmYlaj5JVunwQ0PE2CzPrL7yafMKxi3ErmEyRK1z4RVHeekbw0MQkQbFY4WO9iY2DVa9Fo0U/UDlsYV0930/8ubh7Da+3ACVRWgCkhDcaLQlz/22K3Kpx9aJ6Eg6DdVExiInZibcae1DVqkthOo23j/GiWLEJ+dVjc/GWdjU0XEU1sb8Yi5CkK24ojfSnocVa9jVzFwglFC+QtK1g5RjERjzZZUqFgB5VgWuFlAIMGWnOkjQAV+fYf+oYX6v4uU0MM49rI4j7dE/dfHV5F/w3GhNb3cLvqxSkBUGj3egIXuMKzbjs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(6133799003)(18002099003)(22082099003)(3023799007)(5023799004)(11063799006)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+i2VG2zI0L0QYZNaA3wQXjKBHdmYv/UJzOjl1T01dNzXTX8BTkhed9gFhinv?=
 =?us-ascii?Q?eBI1Tl0FwVpG7Gc7kk2g0kPPHv2atkKoNR+U+0uYeKonVSzfzKI5+OabJ6bg?=
 =?us-ascii?Q?LLHnejLqZQfhIEfznvpAgsdNMlj0ecuknDoP6F8/yRxXAhlV7ogK+vu+OhzN?=
 =?us-ascii?Q?PjgD07/Bg9Fi9+VSwLS4k3vvudnGcIst4WXYE9ba5IshYp2RzQa/zDnEJaUq?=
 =?us-ascii?Q?a3oTUVYOCT2m9juNbrMqF2LqICIQNBaonOYycoAcakq2QIFozSC2vROutgw6?=
 =?us-ascii?Q?DvnLhtMeE1mHEj4VIPNPNya304XWkVkv+ycoJYpwQzSEHxcMvWsv/rIpdL8O?=
 =?us-ascii?Q?wGF3TXXR80FWC+5yR5EoHH5T2YtdTr4cct/6ZNO1FhIjpsbO/PVEzoNKBBS+?=
 =?us-ascii?Q?M3xHXzgMCbhZ32oN0lR3GDOG9gH4qabeJIzzQZFdkumu3S1nv2H9BdqoGGuv?=
 =?us-ascii?Q?PgZDynk2JOJEvlEHuo/E0Bql+xgDSQHX2RkeOyck4s8ixM+Qj0SAxqQfM4o5?=
 =?us-ascii?Q?k7gSJHYeCMSjo9Fr5L5HnjDwi7zvxe8qVVKlf6FeKKV9AGm6nYEJW/5COZ2+?=
 =?us-ascii?Q?XdC19dWK7VwMb4BsCB9npDJFj9wejqn2z0TbSn4t3uEJAZ83tR4W1tGd94BS?=
 =?us-ascii?Q?CovHc5LQ0sbbHA303eNA0uNchP4Zf1j+8Z8voJgtSCHXdNwd8VQLeT7XJQ5B?=
 =?us-ascii?Q?jeIAY9she2Uus46iGJf5q99t2Y0a2JRu20bSUC7kvWB+xlBS7k8y5VwKECEW?=
 =?us-ascii?Q?fZmh0pgcgthcCz9NbbF07d5gufW7AJYPa9sAekQr4lTtSLiWHi0eo5JtiNjk?=
 =?us-ascii?Q?/MMWApGMkdxWaqBGu9Fp0+36dQvotigwnjm5y8cMc3bK1lujwd66eGZQK6EM?=
 =?us-ascii?Q?E9yAMJJkY7WtVbie3Lj0r1D+Mw29Fu0NS5O22vZ59XU+9ROHPyxtbTX5Dk/B?=
 =?us-ascii?Q?YBwbzKfe0uutFkGda4s9Ro9093/C8hqRWHTzXyt6Kwm6g+QW0ftu8N453zZ0?=
 =?us-ascii?Q?W0FnMWyU5WuTCj1rkdS+PXPsNBAI/pJCGC8326IT4teC6ueeJOzBijiOtJda?=
 =?us-ascii?Q?XZzAFz8CVhKjzA3sbFT8+P+VWiORSPXZNHdCC5F6Ywa9Sn/f3XqR1e+RBPTC?=
 =?us-ascii?Q?+2pmg9oqyP8VTRdWrmMNI4ukGjUe4wAOTV+LLdGBd28Tjd82Mn3hSXIG2rG5?=
 =?us-ascii?Q?uHOkcyz9eaUL6FXz868QRT+H9jXfoILal9YCWY8M9EmYRQoLyC6luz9glIbj?=
 =?us-ascii?Q?J3PcG36czfn+8sS+b2oqrUF3ajhpzkYY4ZUL68IrhJtbBUq56eAVQA7abV0d?=
 =?us-ascii?Q?sTmih867aRShVh+JgswkQmsrcX3IOpW7w1gFMt5JuTNkzTZ5Yedu3V93LPEK?=
 =?us-ascii?Q?V43tqGuA3G5p32cYMnlTwhbS4pcArpS2UyRg6qB0aWlNyM8CUFgNYYVHPB5y?=
 =?us-ascii?Q?Gflpa+Py8aBdDuzg7egoKZZakhKGe9+lHaANxF0dLjKEfXNK+e8YSMnEsdl5?=
 =?us-ascii?Q?93VeFah3xtBR7PwWNHwIuMwzjkPwJ4fzgIVBUceYU0B+OiHS4b0FlIRtPimY?=
 =?us-ascii?Q?zfcQlD0PeuAhUPmJ/z2WFkOergwBzSyavQXOI2AGNuTxVuF5uU9/Rw7MeFjo?=
 =?us-ascii?Q?T4z5XPNNvb6aIisSOdALzBKNhW1lqQXKGC7DnbCwH1xHHmP77GXGHQL3tbUA?=
 =?us-ascii?Q?aPouGDpqToL+dqmrmtAsBAbTUFmJZcprVA2FkK/VK/KxMyPA?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0325e9d6-a22b-4aaa-982b-08df4efdb712
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:19:31.8365
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hlMGd6Zvxq5W67Btf9G4J8YpMYSqpZTuzFXaIv+S7WfYalClaCurrrj3kZnjitAd2HmNOP1PLUQ6X1Pxl6AT7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6793

scx_bpf_dump_bstr() is in scx_kfunc_ids_any, so tracing programs can
call it too. However, it's only meaningful from ops.dump(),
ops.dump_cpu() and ops.dump_task(): called from any other CPU, it just
aborts the scheduler.

Moreover, a tracing program running on the dumping CPU in the middle of
another scx_bpf_dump_bstr() call (e.g., attached to a function invoked
while formatting) can clobber the shared buffers in scx_dump_data that
the outer call is still using, corrupting the dump output.

Add scx_bpf_dump_bstr() to scx_kfunc_ids_no_tracing, so that tracing
programs calling it are rejected at load time.

Fixes: 07814a9439a3 ("sched_ext: Print debug dump after an error exit")
Link: https://lore.kernel.org/r/sashiko-outbox-240675@kernel.org
Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 kernel/sched/ext/ext.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index a4a93ed97f7b6..928652dbeb1b4 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -12267,6 +12267,10 @@ static const struct btf_kfunc_id_set scx_kfunc_set_any = {
  * arbitrary tracing context. One that calls scx_bpf_cidperf_set() hits the
  * deadlock above.
  *
+ * scx_bpf_dump_bstr() is only meaningful from ops.dump*(). A tracing program
+ * can run on the dumping CPU in the middle of another scx_bpf_dump_bstr()
+ * call and clobber its shared format and line buffers.
+ *
  * Members must also stay in scx_kfunc_ids_any so that struct_ops and syscall
  * programs keep their access.
  */
@@ -12278,6 +12282,7 @@ BTF_ID_FLAGS(func, scx_bpf_sub_revoke, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_destroy_dsq, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, bpf_iter_scx_dsq_next, KF_ITER_NEXT | KF_RET_NULL)
 BTF_ID_FLAGS(func, bpf_iter_scx_dsq_destroy, KF_ITER_DESTROY)
+BTF_ID_FLAGS(func, scx_bpf_dump_bstr, KF_IMPLICIT_ARGS)
 BTF_KFUNCS_END(scx_kfunc_ids_no_tracing)
 
 /*
-- 
2.56.1

