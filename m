Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796403906;
	b=wpExcIS0SvQndmZbh0tEdSMsqSZ4k9X14rhk4cGw35tua6EYsavKVQnJOY3ZhjeGj0hG
	 hfNXlaagmFRZ9qSGWEw3pYIsf0bIfFFlW2q20B/Yk6oH4WsxYu1IFFN7TkVWQvIsIhlxm
	 VUSmw/eQ+wNPoMW5zG+rZEb44QnjjRoK7h4uO2UA7FZD0W3xV9WZ4YB/BFAJ4Kp+phheH
	 OqFM1MnInXxyQaN1cxs9B7u6Kw1yl25mp5slH8kWw3DqIHJfGh3JN8Au40hpC7ONG0x7N
	 UN4sOM4M8BrKl1PLeM9587yuWcdvaoEt8UK1SEYa9nSOHwpxLGvsTrK43rbEO2Qlfeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403906;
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
	bh=BOT26NXBiNVlZ2wuI1oG0ymOAKata3m7sqNo/XBN26M=;
	b=AmZGJQMeKWKey7MfMqg9Yl22o7k17JxksELQ5H1a1Ok7UccrlWWWxHyFJBl4Um05cZ8i
	 9soK8iVsDJwL+uif38eEC9CWG/VwaFKrtahvnmvIjO1UMDJUdGh7ddEbzZg5KD6wZInh2
	 3HJvDDJd//dctYPgswb5Up6AiwT8K2toFd6cpsarQDFRoftqNCzgSrkzJ95yAuekMTN0U
	 66bY/kwblYWF7lCkbw956GIkONrgofeUHxcYAFGT3xyOkHyqyT4cl3lid/2jO+pW0Nrnn
	 IJQnG9OLrMxBe8igs7otagUCPn4M7kEoMGq49HGR+aYQej3cMm262PJ4mrPhgXK0gEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=m+j0uPqR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.19
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010019.outbound.protection.outlook.com [52.101.193.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0210606A33A
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 17:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0210606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=m+j0uPqR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xaaZqTQHDEHiKjqU/jeym3pgM2FvRlGbRf977afoZ2XDFP5AaUpMk4BNRaBfCn91ffMJJNdlzk8i4dYh+gZ8JBYnb37CZiboENsadf+lSRR9whBywgzXBcysxP21aMRwALVMsmKmQ7JO94j7zy1TPjMx9kwxLJNzan9toq7P0CD1iBgKPUO1PbJja9Oy26nKiTqTT7m/0NLrNqUu07FYFl8Fy/A8Nspz6umQL0OEhkr1xWaDCb+V780z1il6gIJG4tIYA3kdPCQ2O3QUl+z1hqMNc2OA8+c9BEgq0uy5yXeRKHtNvfNpnGecMcp9IvFZrYsVZ/zF3dVBi8dJXZcyYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BOT26NXBiNVlZ2wuI1oG0ymOAKata3m7sqNo/XBN26M=;
 b=BC0+Yy1ENqqArRz2chAdY1/tItI7a6p7M+PKIFcEVXDjtcDPkI8QTfDlMqDhEwpJn8sSRHJebYm2R7Ezo86rhA558t/rhJCsH01H0a4+OqsfUTriERCkUYpWmpEgfzscKZVDj0u0tUDzrDOMIuL4b+4YtUrmaCThxyR8v9UE+suag2wcR9QtQHZpQKX6bI6OfuIOa2rPBeDuQuYHExcUBiWXFmcPi6NAtJ1kN0OUE2F2fwPKrj9aP5XkLgKxQgsLDdjos1iM0zrrz7ISBKZPf8xRGtT24vKWnagb/cBJzzUCm8CWtM+KesGl59ewh/r+ZeuTApERza4hSiiTnuUHiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BOT26NXBiNVlZ2wuI1oG0ymOAKata3m7sqNo/XBN26M=;
 b=m+j0uPqRP8yFxCf+aIpgzPXxGY4MJ0Kgbc99sx11jlsxHZJxIhLT7hCYbfqBPDIpxvENNwWLF+5kxOFBT8ZoCTwPFTsXwc9Zu8NG+XJUSXLLz4Ka6JW+FEovwjEg9rA8al+yznPp+93CnOA+GyvXKXUqww9DZllVb9WO8WFnVLl8kRBWuBbtcMQC9uLt+ZkoT4kiugOrH72YykjtPa+GA6MRW+B3WbFcX04kfCe1lArlleVsshGJyEdMhrF0+jijNvmJF/NQ4R3U53wpFB0we9lDBDmJVHGqrWr0lgumduBbuqUvBZSVsn12BkQh9GCmzKqc8+OPGXc1WzQ6i71Hew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by LV8PR12MB9419.namprd12.prod.outlook.com (2603:10b6:408:206::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 17:04:59 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 17:04:56 +0000
Date: Fri, 4 Dec 2026 18:04:46 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>, Zicheng Qu <quzicheng@huawei.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
Message-ID: <axLyrpPnFLGgBREH@gpd4>
References: <20261204093507.424049cf@gandalf.local.home>
 <axLe54vTUeRzDJdk@gpd4>
 <20261204105914.51a4c499@gandalf.local.home>
 <axLrTuS-7A1nfa3_@gpd4>
 <20261204115331.01dcd127@gandalf.local.home>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204115331.01dcd127@gandalf.local.home>
X-ClientProxiedBy: MI3PEPF00007537.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4c9) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|LV8PR12MB9419:EE_
X-MS-Office365-Filtering-Correlation-Id: b3154dcf-70b6-4f29-b022-08df5228b8f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|18002099003|22082099003|261021123027099003|56012099006|261028144727099003|261022115727099003|261102123227099003|261021121427099003|261021135927099003|261026140227099003|261022075727099003|10067099003|261021130227099003|261021133027099003|261026121527099003|261026130827099003|261026135527099003|261022105027099003|261022113327099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	HbO7kCg6u07fuuwYp6fex8QrehOmJbXKwW/36YtDZRr3iyWvwJmSsYEdZlGbo0XPamtP4k3umcb+XaDklY+flmea6npCztaf8svfpuoZOJ66ZkN7P+/cia5ML3XOdA4Ir6bNG9aMwajI4GJyeHkUSm5t2aVfg9C78G5MwafC/l0uSdnLKZAtL/kgyoQJ09Q8Lwm8MKnKPUNsnRaR2mz5PyWgZpJQquoM8P7Uil2a2TRWyGzRAnA793spjUFkfgbwjv24f/72lZ/A6/Tu9EHfRjPtcPw5yo8jTtqaseLNbVKlTzZKpARyg1oB8lvcMxqPhSz2VbVMX13XGu1ltlbcyipsc9GoY58a+QKLEoNgo1RBc5cn2y4hiJGx2qQB39rd8MNzMUPfXpWBWSw9yxJR4NrkjlApkpiVUN/5OlLNUHthPm3c3aqIATVLWEQfTgNhqxkNJ99qU1v5PxhUaE4BB2RRhsD1Ct+uKps1Wdh74Ciic9U7SXnTddRB+pxvXa5jUKh214U0ogdnPG6GgzYa6Az3xBDWQYgKHfbfdwosU3iRxNfsJAYv6O+ALQAVGqEq81cOaRzbYJY64az1BU0uPb8mcZgnHaSEWtuS+2vCrjbwXZqEr4Ngc+S/zZuOoGF7LvIHNm4o60AEo35J2UEQdQa0zaAORAeWoFhpnTm+4kM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(18002099003)(22082099003)(261021123027099003)(56012099006)(261028144727099003)(261022115727099003)(261102123227099003)(261021121427099003)(261021135927099003)(261026140227099003)(261022075727099003)(10067099003)(261021130227099003)(261021133027099003)(261026121527099003)(261026130827099003)(261026135527099003)(261022105027099003)(261022113327099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mq4R8p6cDxuz15oBiS+CTmRna9IIZRLghlUFmq2X+dBFfkbB8JzPtg+viXem?=
 =?us-ascii?Q?l6hLfvCirtRmHwYAJtF6nsMLGFuuSn3jw2h6MBQ3x6RcB0eCRpTiZQUn0YKi?=
 =?us-ascii?Q?iWalOZpaG+1MVSqG5NqMM0jy4B8fTAQ69aNQEi2Nnk7wOu3zprnA6QFuaCfx?=
 =?us-ascii?Q?oqQo0b/GXu1/AfZTnabm4fxo8R+Zb0S77ci8VfJqYHS1X+It65h8bXUgBgwI?=
 =?us-ascii?Q?h7h3IsMS4S2SZ9SWpx2g5D9yc2/IJK6RWjrLn/pjE0ALB4zY9jCWBYWmbzLF?=
 =?us-ascii?Q?EGyKz2g+vu/lSJEo+olBnuOn/yI+1wrxp9Fwx6UCue6I74WX+ULiZM8CeOaF?=
 =?us-ascii?Q?k/mqw6aOK95ycOXqHFU4OU8xSHi2eRoNQCH5llBtMxlZZdhjdrtqZe9xpwb3?=
 =?us-ascii?Q?2qlQnKse5RH7vax9m5O5RDBp0Qoykb63JRvKZxxtjBefYD4SLGMCT/93QaPb?=
 =?us-ascii?Q?qd2PiLTJGwX0rcxjibgiyBnkRhPrYuAT3tZzjtG4+tRdRQ5rg57jQTUtW6Aj?=
 =?us-ascii?Q?ljqG3CQ4KsAyxs7ojFIFYLvtJnMXFJn6Q2N7ryaEBUpL/nIPL9C+SXRuB34c?=
 =?us-ascii?Q?kdNELO7clFSk6FJHjfY8Ywky4bWdVbAAwMx9AUT+0V1DVvrMrR60V808uZw0?=
 =?us-ascii?Q?F4hDoQLeUkC1486wBwXdqpceLg8jtRt7wsEF30lBMgtl3iSYJYF7sHksOHHU?=
 =?us-ascii?Q?woUYl/UpVCmbDlO8eUNKUYmfx+H+WR2vC2fKRkvdMo7fMDYeNY47r0kSASmx?=
 =?us-ascii?Q?KnzXCPPWF6K1QxsbQe7NNVx4EEirg0E4S1vD4j8ktH4RKAW31tokuwcEoCFn?=
 =?us-ascii?Q?AjwE81GmSPoRi/SiQX6KNV1o1IhBuoFzKq4bqu/QIqZo6NRvDKnIOmltkm/8?=
 =?us-ascii?Q?esm2qd+i8f+TQv65sf0yj+N0S0RNwyY18LCvk7QaX9te/Yktx9qYyjpYO30i?=
 =?us-ascii?Q?jlHIF03Yea3Op9nwRpNSXj/kzBO7L9wEWYwyCg/4h3kj0DJG41TyIM45/8+j?=
 =?us-ascii?Q?Bq1ntmgC7eouqGmi3y8tl6oU3fmgWEc20t9DsJyeVbBHQGSidtc3mSgyGR2j?=
 =?us-ascii?Q?q6ZCPxWuEz7CGOrTWPxLybE2qnEQNgBsIHqNaP6uTc0qhLh+IbRTVC92DXOd?=
 =?us-ascii?Q?T6hKerO1o7kBtWviajuIcQDY1GSqHcTpMsVouSkGzyUcL01pQz7imTXSsnh4?=
 =?us-ascii?Q?3XF9nHghQ8KNhL74SifA8o5iR8KP2lSZGp/yFi9aC8OUqJAdAnFBYYvtUiUB?=
 =?us-ascii?Q?nINi+QDw1jFIpDLkJxv5IKb4377Tzl+WEYqphHSE6oRKv78g6w7WQsTiDbyu?=
 =?us-ascii?Q?dXghjNeC9RCZOnHpVJ6a1bLrRL+hdV8lLiFRA61wND41vHhW+uFS6BtG49GC?=
 =?us-ascii?Q?xakTeYgHVBrS1ZB+BqTiT/veWvTa98fCsDJ+6pl68SHp9RmpqneXHxwfC8ey?=
 =?us-ascii?Q?RowQrhTqup80P9V42PKH1KzcN9nWdEu77S2Cdr9dDhhM9WpHC4gL8tq9xvy6?=
 =?us-ascii?Q?VpB4w/y1L/gjW47bJ+QsNaMqn4FPUL8AC+N2NYuzaX1G4U7IWsmyq4vYETNL?=
 =?us-ascii?Q?1pO+0pYJZdxZPY5fL+sWhpPDjXMxNTXCcPTgpqMSAnxxMV/vceyPfO07qiDb?=
 =?us-ascii?Q?PGIBUr5XjLGPqbH8DK+wbAJR/lWc8o1AA59Bf4/zSWDqhARKdMicDDXdwpBv?=
 =?us-ascii?Q?Hu1dPplL8+JWQEiTCPCWySdBMU0Q6ofpNet2a5Rq0eK3Ww1ok2TCwAzS/U51?=
 =?us-ascii?Q?i81snpxFSA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b3154dcf-70b6-4f29-b022-08df5228b8f6
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:04:56.6949
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ml+3HLCTdjeZWTGe4Tpe9aHgpq6Kwugr/O9ZJTwqUVEnJdK/KXkKlbj8aA07SVuqD/52FN1LqtuEyf666/IK0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9419

On Fri, Dec 04, 2026 at 11:53:36AM -0500, Steven Rostedt wrote:
> On Fri, 4 Dec 2026 17:33:18 +0100
> Andrea Righi <arighi@nvidia.com> wrote:
> 
> > Hehe, tell your junior AI engineer to check on the list for similar
> > fixes. That should work. :)
> 
> It can't because lore blocks bots :-p

Try the following skill.

-Andrea

---
name: Use b4 for lore.kernel.org
description: WebFetch fails on lore.kernel.org due to Anubis anti-bot - use b4 mbox instead
type: feedback
---

Do not use WebFetch for lore.kernel.org URLs - they are blocked by Anubis anti-bot challenge.

**Why:** lore.kernel.org uses Anubis JS challenge that blocks non-browser fetches.

**How to apply:** Use `b4 mbox <message-id>` to download the mbox file, then analyze it locally.

When reviewing a patch series, consider `b4 mbox -a <message-id>` to fetch older
and newer revisions and save them in revision order. Comparing revisions and
their discussions provides context about how the series evolved.
