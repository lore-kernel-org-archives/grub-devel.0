Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1buWcA-0006xU-AK
	for mharc-grub-devel@gnu.org; Wed, 12 Oct 2016 23:23:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46236)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1buWc8-0006xO-NZ
	for grub-devel@gnu.org; Wed, 12 Oct 2016 23:23:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1buWc4-0007HI-G7
	for grub-devel@gnu.org; Wed, 12 Oct 2016 23:23:23 -0400
Received: from mail-lf0-x243.google.com ([2a00:1450:4010:c07::243]:33355)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1buWc4-0007Fj-8E
	for grub-devel@gnu.org; Wed, 12 Oct 2016 23:23:20 -0400
Received: by mail-lf0-x243.google.com with SMTP id l131so7422582lfl.0
	for <grub-devel@gnu.org>; Wed, 12 Oct 2016 20:23:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=rcrDVUnPspoxsKpN6OzKIPPeVpVUjhO4x+4BUMHLr/8=;
	b=eqeFxRRqlpu37LvFpSgsxBdZuYLM/ag2IoCyCR+SCISMionk+Y3mlO/qIVONyuJNsZ
	fR5QOC/zeos2AnJIm62Kur13/GU0UTp/uOOB4Dn7+XcOraOCnnYqXkXgcf3UNEM12BX7
	WCtxiijVM7EMTNdzkWnHJxfzfOJnyKufkGlrHwdvWE1JLVqy87BFEUvID93VPCjJkJL1
	eN167zCv78DRMCt6DUjVRwVf7XcVJu4itDfzD2A18u2okjokQmaWh24JTPOB3KyVGG9L
	HFf6Lhun5Pbc6vq63YKzUlWfuZlqIayd18fUWzeU9nPThhjm3UqvHn2d0byB+DjIlm5q
	DY8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=rcrDVUnPspoxsKpN6OzKIPPeVpVUjhO4x+4BUMHLr/8=;
	b=g1zr7ib8U/y14hPUaQtMrAwVXeibSoyQm162W8vz+lxdSs9PpgX8w1KxPJBmLBF/Le
	VbSNA1xdhZXrOr79dZe8+KENLCCpLFPMNogg/lFwEYrD4sv2BbAC+F4QggsJ4rHOQBrm
	PsMBoDnrZknxv/BtG9NKpJupOg03rnqFQC9ANuWoIJ5qhV8SJyi7pf877JYWZQcowDpd
	Z7zMi/DZB+0ONkV5Rt6oNBjP1+eK2BjhHLHwmFC6qHmNnlRMwCsCzIhy/LSbxxo9fEWJ
	g3tRf3aYW+yDYHbU8dt1FTN2/joBUzGDp4p4St32l+pL9Cr/zyTQ9LgatcSSZi37IpBx
	UQmg==
X-Gm-Message-State: AA6/9RnCdb3WuVn9x6GPd8ykOxBmUK/t1CuYA3+0kV0PMzGhiwSUXPCJ+HXL3pUc3pf4og==
X-Received: by 10.25.155.211 with SMTP id d202mr5479673lfe.129.1476328996930; 
	Wed, 12 Oct 2016 20:23:16 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-90-102.pppoe.spdop.ru.
	[109.252.90.102]) by smtp.gmail.com with ESMTPSA id
	h73sm2970487lji.28.2016.10.12.20.23.15
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 12 Oct 2016 20:23:16 -0700 (PDT)
Subject: Re: [PATCH] net/ip: Fix limit_time calculation in freeing old
	fragments
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1474989937-25559-1-git-send-email-sakar.arora@nxp.com>
	<AM4PR0401MB22898304E7CCE355C3D7B51D88DD0@AM4PR0401MB2289.eurprd04.prod.outlook.com>
Cc: Sakar Arora <sakar.arora@nxp.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <3c66dda6-e9b1-993f-95b5-f7aac995a075@gmail.com>
Date: Thu, 13 Oct 2016 06:23:15 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.3.0
MIME-Version: 1.0
In-Reply-To: <AM4PR0401MB22898304E7CCE355C3D7B51D88DD0@AM4PR0401MB2289.eurprd04.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::243
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 13 Oct 2016 03:23:25 -0000

12.10.2016 14:25, Bhupesh Sharma пишет:
> Hi Grub maintainers,
> 
> Ping.
> 
>> -----Original Message-----
>> From: Sakar Arora [mailto:sakar.arora@nxp.com]
>> Sent: Tuesday, September 27, 2016 8:56 PM
>> To: grub-devel@gnu.org
>> Cc: Bhupesh Sharma <bhupesh.sharma@nxp.com>; Sakar Arora
>> <sakar.arora@nxp.com>
>> Subject: [PATCH] net/ip: Fix limit_time calculation in freeing old
>> fragments
>>

This message apparently was never delivered to list. Could you please
resend patch so it can be applied (e.g. as attachment)? Thank you.

>> From: Sakar Arora <Sakar.Arora@nxp.com>
>>
>> limit_time underflows when current time is less than 90000ms.
>> This causes packet fragments received during this time, i.e., till
>> 90000ms pass since timer init, to be rejected.
>>
>> Hence, set it to 0 if its less than 90000.
>>
>> Signed-off-by: Sakar Arora <Sakar.Arora@nxp.com>
>> ---
>>  grub-core/net/ip.c | 4 +++-
>>  1 file changed, 3 insertions(+), 1 deletion(-)
>>
>> diff --git a/grub-core/net/ip.c b/grub-core/net/ip.c index
>> 8c56baa..4dae207 100644
>> --- a/grub-core/net/ip.c
>> +++ b/grub-core/net/ip.c
>> @@ -363,7 +363,9 @@ static void
>>  free_old_fragments (void)
>>  {
>>    struct reassemble *rsm, **prev;
>> -  grub_uint64_t limit_time = grub_get_time_ms () - 90000;
>> +  grub_uint64_t limit_time = grub_get_time_ms ();
>> +
>> +  limit_time = (limit_time > 90000)?limit_time - 90000:0;
>>
>>    for (prev = &reassembles, rsm = *prev; rsm; rsm = *prev)
>>      if (rsm->last_time < limit_time)
>> --
>> 1.9.1
> 
> Regards,
> Bhupesh
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


