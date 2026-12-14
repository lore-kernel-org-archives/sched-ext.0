Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240866;
	b=5NyOC3VB1JhRuMNVGTwpiIv2x2J3cF50KVg4sGRg57rzIWryPw3xdWQR/Uh5JsUqolaw
	 CqkrTcEvjjYlp4BP+tI1f8v0GsFgWPTlzvLT5MMIHyBeg/BTcXPo88aA9ApYSjflcts1g
	 1s8QTULqQQScoIsa/1RgAUFz0Q5S4InPPtdLWKXLbJ/6ok2UtPBbvo0RB/+CGhiqTvYti
	 bmVYKs81pJySKEIUfFbhj/JTHTz+K2uQ6VE2EpGMSX4VHS8SpURZB4qx/sxw2BepW/BNC
	 Ek9gPKDMwNKT45DroTJ70nrDAHUJ4C9s1WmuN12pxlbPR0XfqfGxxhQpL33+j0hjBNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240866;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MWyA/QGSusU12X0AwlULNrH1NFVF2aubituUDeektTA=;
	b=Ce7yqD360fDvT6xdmaR3CDPG8loAeMZQKX2Tp/vG/xTRB32ro1l8XXVF37a9m4RHz26r
	 4IQpCmahWIlGMpcQJLNWSoPW8t2Kin3WnfFEON7+IBj68HNf2XEub9IR5K7KPMLeEwlB0
	 YvOz14IJ/hyX3LSLAvhJf8GXLmBKal/XgFRmJi8cit2wog1XH//d24QnuA71nFcn7QOAT
	 ln+eqpdfM8I1k6PYdn5Np0P0X30mipAOljQq4eugjTVPQH82v4hRoxIdLvmmNWbp9zWMo
	 +fhe5oo71yb3JDsgQhPyHGxq7F44qqXdFMB/X3gPsrBHZ0dTzqJ7aZlIcj8y//EzgMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=s7+oJFX3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.69
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011069.outbound.protection.outlook.com [52.101.57.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC0E606A327
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 09:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC0E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=s7+oJFX3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f6LQQ4U7gjI0zsJ97AXHeIaOhnEt+oJwxGFOPexVDetwozmFpu7Z01AbVJdW3MOetuKxhv/eeLRJEqQKkyWMkw9zBbD43Fpl7w2QhCtLmvZHaq7epXxp142+eAzVqfgyUxWnUe5N+u4kSZ/aD0aPmmH7Q7HVIdJgZ+yh2R8loZpcn69vEQtLGFNe5EEIjRs3JCI+bjctpKCL39eM/qPLmbr8jOpaNamsAMz5gcVL9yj9ZFI2H76NKm2Eo3q+9YkaojloCrGS4akwy+pIyCf7jkNwtRmKYuAatpJLYjDUerJU+KJ00ZCF1eje3AImYo5DAvoGrCOA2IBJIhYOslg+pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MWyA/QGSusU12X0AwlULNrH1NFVF2aubituUDeektTA=;
 b=YMeeC8EF6BQxyfKZMcGRcm6zL7DSQ16lb8BWVWFGFdZ9gbV+qtLUGPqX6EELvjm9lm6alGl2e5lNmOBI11kZKnjb1ax3qy2sAj7bDQdXNeffZXnK1cYdZgwZN2XRDyaUAencRVUBJLEoWsozFkgusboPo8GxRfnL7dkLlbJ14w6wx+nUSM0niD6kgV8+mRI59W91oAMIaPU7v9ATDabGhcDfeVp1HMElUSMIvPj9glV5cqZO0eJFCTUO2q3l9OALK7XHRERUEZkyaKP4brYLXXV5AgMN3uBk29gsL0VBJDNFd048I/rgCIsyfuQHhabF0QhMKOEtxs+hJJBjUP/y9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MWyA/QGSusU12X0AwlULNrH1NFVF2aubituUDeektTA=;
 b=s7+oJFX3Z6C55NQs8W3A878uS+OOM3EPMthWupm9P/M9J9BKHEKAr+do0bnc/kbtFILzn8Mhh11iGvC7RzlvdtiP+yDX9k4ziPYqAta8ESHnzsmgIiG8vawJj1EufNhJerGPFrdv9ujbicElWMCawOvh5EZps7h003St+IA9EZ0=
Received: from BN1PR12CA0026.namprd12.prod.outlook.com (2603:10b6:408:e1::31)
 by IA1PR12MB6305.namprd12.prod.outlook.com (2603:10b6:208:3e7::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Mon, 14 Dec
 2026 09:34:17 +0000
Received: from BN3PEPF00022BBE.namprd04.prod.outlook.com
 (2603:10b6:408:e1:cafe::4b) by BN1PR12CA0026.outlook.office365.com
 (2603:10b6:408:e1::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 09:34:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BBE.mail.protection.outlook.com (10.167.248.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:34:17 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 03:34:17 -0600
Received: from [10.85.42.255] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 03:34:11 -0600
Message-ID: <77d48803-c571-40b9-a3b1-b6ba89356400@amd.com>
Date: Mon, 14 Dec 2026 15:04:04 +0530
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: Vincent Guittot <vincent.guittot@linaro.org>, <mingo@redhat.com>,
	<peterz@infradead.org>, <juri.lelli@redhat.com>, <dietmar.eggemann@arm.com>,
	<rostedt@goodmis.org>, <bsegall@google.com>, <mgorman@suse.de>,
	<vschneid@redhat.com>, <linux-kernel@vger.kernel.org>, <lukasz.luba@arm.com>,
	<rafael@kernel.org>, <linux-pm@vger.kernel.org>, <tj@kernel.org>,
	<void@manifault.com>, <arighi@nvidia.com>, <changwoo@igalia.com>,
	<sched-ext@lists.linux.dev>
CC: <qyousef@layalina.io>, <christian.loehle@arm.com>,
	<pierre.gondois@arm.com>, <sshegde@linux.ibm.com>, <kayracizmeci@gmail.com>,
	<tim.c.chen@linux.intel.com>, <elif.topuz@arm.com>, <qiliang.yuan@linux.dev>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20261211141119.1442608-4-vincent.guittot@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBE:EE_|IA1PR12MB6305:EE_
X-MS-Office365-Filtering-Correlation-Id: 9cb29fb8-2931-4457-a4c6-08df59c56cc8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|7416014|4143699003|11063799006|261022105027099003|261022075727099003|261026140227099003|921020|18002099003|22082099003|56012099006|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Mkp1AcbM6ZqrU1i7dhDOuwbQZ5u8ujdqdhmOQlBqTtKdamNGoGusMira8NLbR5AiyAl4+b0GfNuexvGSJKUgV5E9ebON+j5ktdeFiAtOZeuUXpywkmf4HoOVYcgbwxDRJ0tpjZou0c0C1n2+fIXmkcEkJWePMujUmy7h9uhDs60BDaR/c6b1DNjQBaHCMjfall4VJ2LIlmhMYeXAeN8/FsK0ADUOi75QTn61m4Z+pk83++C9rubiiWy6vmKXnfAlmsUTQqxxykQC8wthvwrupnb7pK9i6xmSR9ZangZkfl6qPiBWH1Py5GT81XOGHPTeGCWZpPZ7WGjoY4N5203Wa1/l8Mz2TfGFTfXyjebCZ6iiMjh3LABBTSQmypzEuTmSbGoEEEGmTWBd4cYga+ynZEi7RJn+lkMvBDxsmXNzafSVmzyJWiCEK/6KWWlxRdkdfjLpEPabR5KwKXLFXtxrowTGmi4OOjs3m1qPVWuRSIV+Rcvyt2QRwFIL/piL63AykQg5hWxj/UQnzjSb8OiFeSwT/TDfeXbk1LNf/1T2CSmr+r8L51RjmFMwOFE/Gj6wd8f5y1T8Ya3UOFHJaDteowtNbYBkDMubiZ6hBanwPb5ayqy5H86A06cjPZSzff1yVsh3jSOvvXOY/vFSfQQRZGeOthr/4j3Jtm8hfbL6tnqEWR7WeNgqi3ZRMG9KZbwuutoFs0wUBPu25UAq2Zm5BLTY0FtqI2fX62Ux0cAYuBXMQYpnP2sqXmjmEko+KOfM
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(7416014)(4143699003)(11063799006)(261022105027099003)(261022075727099003)(261026140227099003)(921020)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PVL26HnMCHNJHVqcVN0Uo70I1+d+dQjG6tAYfiYVQpHL0THVoDGmxSN3+3TpnI38BTxXSTEaEUcJBP+HnqtkDEcw/ZRDkXo5DSo2juolIm6uJD/h/NUCPkM8yQx5TIq4JdsEeeMscxBjscjdHhrHJXOKJmeG1CkwBJjxA+oVG4HTbdIxZB5QxEdpxna19OtWRIKQRAI8vynivE4vXQJak6iMWjbvvoRClTVYODyovYrwmDxOoa35kpI0h+qSb4Dv+9Vx5HOCVrF81gZ1czZr9/x1lr0OaoyYKW9bpywz8cr9d0IxrflQbFkuZzaxR8hcq3BSAAKP0mcEd7reN0RvdNJOvvlYKFEp8YPOT5UREtdkZLJDyCmo7sqTa/X+nafB9ZMXXs0O5doc0GhwNLh3DpGCz5QJnYaouZCuJIZQcxOwoKgrmY2cALyS58KM14ii
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:34:17.8122
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cb29fb8-2931-4457-a4c6-08df59c56cc8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BBE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6305

Hello Vincent,

On 12/11/2026 7:41 PM, Vincent Guittot wrote:
> +static __always_inline
> +void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> +{
> +	struct sched_entity *se = &p->se;
> +
> +	WARN_ON_ONCE(se->on_rq);
> +
> +	if (unlikely(se->vlag == 0))
> +		return;
> +
> +	/* Lag of migrating task is handled during migration */
> +	if (flags & ENQUEUE_MIGRATED)
> +		return;

I'm wondering if we should preserve lag for enqueue from
tg_unthrottle_up() too since otherwise, a throttle event that leaves
cfs_rq idle will always favor the same set of tasks - the ones with
shorter deadline - after wakeup if we reset the lag everytime.

This can lead to tasks with longer deadline never running since the
cfs_rq is throttled before it can run, and on returning, the ones
with shorter deadlines will be preferred again unless I'm missing
something.

> +	/* CPU has been idle in between so the lag has been removed */
> +	if (se->vlag_seq != cfs_rq->idle_seq) {
> +		se->vlag = 0;
> +		return;
> +	}
> +}

-- 
Thanks and Regards,
Prateek

