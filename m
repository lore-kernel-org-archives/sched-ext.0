Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633847;
	b=x9BTLKV1hzFAZbtElCXsOInyfjz+08SxEtgT69uqNXFcSmLD00X9y28ySL8Hp48yfiNr
	 iw4V9SGXCEJI6g2u/dn3yZDLANljWYmIvZz5H0P+zSUqemiinRGFX47Vekc68E/l4+A7k
	 2s2bDT99vafDIoOQd3CncW/Di0n0Qi5YLupyjlwpHGPqyz0fyfYnfXZq7d3FPsTYZlA/P
	 2Jn3B1yL2Ue6nNhkdw5stvy7IucK/71EtQnHikquovxGZ/aETG2nD43WF2i8ehn6cMk0S
	 N4PMqLNRCcs/cBSLxv5lixPfH7UR0hOTJWJiBofl7qGUZoAPBeNIarJDPyn9on4xk0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SmL4krDcRUyHMVHtb6qCXBZyJyY+eX6C6BCw/44jH2o=;
	b=PKWvbu7yryX5W1/UU0mx+ORT0eLm07qNzB5VPUVZFz+g1tl51n0DAYCQ8CTIYLmerArT
	 o0t4+RUpeJEFawh5Re3KcQLqr6HHHaLAWxRJHNNXpD0oCRsdcJlXKld8DTXIZrW9jV4Vz
	 22TXgfCMGC9PVlZHdVaaAzlENgDFjDGuduwWlACaPhgAnLfJjWMY/XA1TbD8oY0gmrexx
	 +zogLbSHEgkTTzjFAmhjBKxclUeib0Ll1pwdVM7YWkAR1WLcLP/WUGbeoUCcch6Do4sZ4
	 hqEZBvCp53+AgGfxn+tLuCKoOEus+8wQYoJMJlqmqa8IG/sUTZOvH3ZsSwlNYuQL4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLOgP9ZB;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B758606A336
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 22:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B758606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLOgP9ZB
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eb52069387so151595f8f.2
        for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 14:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633846; x=1798238646; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SmL4krDcRUyHMVHtb6qCXBZyJyY+eX6C6BCw/44jH2o=;
        b=KLOgP9ZBFbYTaCAhIczmh79GT8opFB/EmzTOQ0fir5QaCwplsmwtp3Sz1w0gikvxmr
         6oVSMMm3OUu812mjI0+w1axUrQ/1BpxGX54NcAfe0/e45ODhzqgEddWy4Big7igA0hPR
         avy3ZHMwEdxh/v943MtuA/kBxyLaJ5kpVFcC20H5tHALRpVu61cVxiSRw5ssSt4mPWVn
         k2kDJwydDvSyS+EQ7vHuSZbqVJcjzrQdidlwU98608TQLQk5maRPoLwxrf5iWdBflvFe
         bO9uD2AZtI0QJazPUyTwV9UDZ3Awlt6SRMxLQqKJliGqwITD2lvSH/ZwAc0lArW7Jqob
         txyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633846; x=1798238646;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SmL4krDcRUyHMVHtb6qCXBZyJyY+eX6C6BCw/44jH2o=;
        b=xRHg08CtV7Jqoyd2a5ZxMIZqVX6neyyBN/azpW8Xu3vyXbEftRat++eFXmrBGYdsl3
         uRTq6/miHwkhmlfSERye9a5NVFpHBKqICe/oZdyd2ZDKed5Olk4gUrgVD0rQI+PUPyNy
         JiVgDOe8zy52d6qZxFUfREzoFqhoSs+UrRUT7nXXbxPvAYdy/1AR3hJiiwttY9X39pq4
         ouRRVUBrzXHzGCmuulR/i/mkNL4h+otpgybIXVpoIDrEuW7xiYq0K6FCfcIqpEEJsrY5
         9WGnYCGKHK2/JxsKAZFIyFyFqVCa8QrD1le7ZDOFgblA6UJoT/G0YZbBo93V5WL641MZ
         bASQ==
X-Forwarded-Encrypted: i=1; AL+hErEQfPRcb1EPhwrOZBA2KHYFeGVHP+kvHn756sPTjxxKIdg3J7bo94VfoPcEDfJlP6jRb/qbsIuuYRQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGY8HD6IgVXXIjT+aGkVwvT86nuzyCL55zgq1Pokn+LGM8oh3QP
	JKMAh9KfEmHigjaNuthHtmhNrRPdFYwVWjyVN6lxEf6hz5Vx8yxqXRV2
X-Gm-Gg: AZFdTZcIVlODT2Go9JoqTwiUrMIjdzkIkilq3xNvACjnub5PjHRdJJGhdEqdHng6/Sy
	JLv/7XyXW/j9G2TEBwU/3YUwkkKTGrYvA5GiZkwOgHsC8tNvvYEOul4fy4JKHDhxlxUit9g5Z9r
	26qxJEv8ARveFx00EoBgn8n0Sz0224VnYTqtVwLPpo5Me+3MGX2K35yzcBlY2vnMzNHYWrT2PG3
	1pmA2Ovv+q4OOt2tNVctC+kV4denxAPAMqql/yCntCRXeJoombZP8wX7ASf3TLWDy1xAI+CxpYW
	Gi+Brzb0OnkaKt04X+iDmGw6l3X4/TNhE5n+oHqFTV39vv+B/U0FRqdm/mOWsEl0c0hl3V/AxEZ
	11NaTja1nAFdEHdknGzaJnXuwDz9uGFLn8i84YV/zFOMyFEVxavC8RdRNAHrdIoJ0UXQMROZjMa
	V6xyXPsR05JXO9KCYTHsrOztbIUOElDw+Bbtzs7fjXhzlXndYBWHijiCTPMl+pC+ji6/3mpRPgu
	599FEQalsOmDUMuDPTfA+Dkl9YmtTvL6P5WPBrr09INd9U343dhi1yk0xArl5LWqEKcVikKl7ps
	5YoOdQEiByFbYa9IR54evtU1tCZZjr+dub9jwYAJY0dNGSyGNY0h13HVynkF72CKvxZWymHN0Et
	v38A4xn3HUg0MOZsAXh+B1KE=
X-Received: by 2002:a05:6000:40c7:b0:4e8:dadb:3c27 with SMTP id ffacd0b85a97d-4ec1e611150mr12594922f8f.5.1797633845657;
        Fri, 18 Dec 2026 14:44:05 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm17400967f8f.3.2026.12.18.14.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:44:04 -0800 (PST)
Date: Sat, 19 Dec 2026 01:44:00 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, 
	Tim Chen <tim.c.chen@linux.intel.com>, Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayVhnDvtQ9_dt1LH@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <ayKY7iNsNdyvJZuC@vingu-cube>
 <ayKdfqM1CY_RKCeT@scheduler.schedules>
 <ayPjyQ4cCiAp3t5e@scheduler.schedules>
 <20261218034436.1221943-2-soolaugust@gmail.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218034436.1221943-2-soolaugust@gmail.com>


Re-adding the CC list. It was already going to sched-ext, so it wasn't
private anyways. Sorry if you did it knowingly!

I'm writing this while my left arm is broken. Also I'm sick.
So this mail could feel a bit weird. It's really hard to write
things with 1 hand...

On Fri, Dec 18, 2026 at 11:44:37AM +0800, zhidao su (Xiaomi) wrote:

> On Thu, Dec 17, 2026 at 03:21:44PM +0300, Kayra Cizmeci wrote:
> > I don't think so. If the original set is kept. And again, if I'm not
> > missing something.
> 
> I measured that this time: the throttle-time snapshot against the set
> after tg_unthrottle_up has re-enqueued the limbo list, same tasks, same
> run. In 25 cycles the final set is never the snapshot set up to a
> constant shift, and the relative order never survives - equal-weight
> 0/13, unequal 0/12, e.g. [-148899, -163351, 702750] ends up as
> [8411, -1870, -1870].

Thanks for testing!

I tested with 2 tasks on top of tip. I'll call the first one to get throttled
TA and the second one TB.

TA got throttled with lag of -1514812 and with a weight of 1/2 (Because
there are only 2 tasks, we'll count it as 1/2). Then TB gets throttled
with 0 lag (The lag before TA left was 1514812) and with the weight of 1.
So TB gets unthrottled with 0 lag, so it at first gets equal to V.
Then TA gets unthrottled. We do: -1514812 + (-1514812 * 1/2) / 1 and
that equals to -2272218. Then we do V + 2272218. So the new V is 
((2272218 x 1/2) + (0 x 1)) / 1.5 = 757406. So TB's lag is 757406 while
TA's lag is -1514812.

Well in this case there is no problem.

Because when we take the weighted average of 2 numbers,
the weighted difference between the average and one
of the numbers must be the opposite of the others.

Complicated math stuff apparently...

But with 3 tasks this changes and now there is nothing to save the
difference between the weights that changed while throttling. For
example with 3 tasks the first one gets 1/3, the second one gets 1/2 and
the third one gets 1. In that case nothing saves us because above
wouldn't happen.

So in any case, most of this is from the stale weight. And weights just
can't be equal just after tg_unthrottle_up()'s limbo loop. So your tests
were not on equal weight.

[snip..]


Cheers,

Kayra

