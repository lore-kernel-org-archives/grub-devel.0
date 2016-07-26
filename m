Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bS6C7-00086T-Aq
	for mharc-grub-devel@gnu.org; Tue, 26 Jul 2016 13:31:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57002)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bS6C4-00086N-UF
	for grub-devel@gnu.org; Tue, 26 Jul 2016 13:31:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bS6By-0001mR-VQ
	for grub-devel@gnu.org; Tue, 26 Jul 2016 13:30:59 -0400
Received: from mail-lf0-x242.google.com ([2a00:1450:4010:c07::242]:32839)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bS6By-0001mJ-Mu
	for grub-devel@gnu.org; Tue, 26 Jul 2016 13:30:54 -0400
Received: by mail-lf0-x242.google.com with SMTP id f93so759013lfi.0
	for <grub-devel@gnu.org>; Tue, 26 Jul 2016 10:30:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=RrINbB9SF+aJpW2rnc8F0cvEGLT/wG694t/qh4vnD6k=;
	b=HEYrwV8aOBbKo8mSbnPUz3h19wiTk0IfVT/1f23363hU9mc86o/23nvQb4w/VO46sZ
	YsZblD4hAS9lvAkcBFVsV+Fm48zZ4mt73++cJxH3vj7bPtxoIhmY4vGbce1v0zSeentj
	MRjCYqLgwtpBU6ziPGBkT51Lv6PPVYPzGjcUk9vpRiOp/LXEVrGM30eh6KAtr1AVmmov
	pv7Q87eB/qXUc8a3y6T1D1gTZfYMjipI3aEqQ/a7gah3VLZJghs10KkWSlmUTDJ0XYq6
	v3EDBiaHoSso8Pn7U9Z1tQUrWAwS17ZkCbp6vPFIaF6S/9VVAqWyClAJoe2DVZKwD94Q
	MVFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=RrINbB9SF+aJpW2rnc8F0cvEGLT/wG694t/qh4vnD6k=;
	b=jC0ol6ClKCUEMl6iTVEaoaJIPkEETD2MD/tGAIiVjbLz6Hja9mZmqsYTbAeGfnfJPX
	EGgkYp9T9xdqqB3lGEQohVn4Eh5L1AzCR69hX1tZe5rYo9ug72493D9ZlHainNYQjSnm
	ua8DNoaY+VtYChNEtX4GR0NMBusCPM/9jtsJc5iaEHTlMKCsNYR+StfRBSNhbx0tcIwg
	rkREcqT9d77Vm9EKyL6xrqsgQDRZmxZusUgm+NbzK7y7GrTFKMt1RMkCBcRAAv6/MuO3
	Gy+bKWRtnJ9NF/VjpoJiyI2o9NIncNLASsi0y7rXSkQN/ATL2siN7OXhMrz1TAxw0jFh
	+6xw==
X-Gm-Message-State: AEkoouuv3WnOU6Dm0m0hLZCktPCBXR6BeihVmp2P0wFx+eB60gD5q0jmX5nungeFgedq3w==
X-Received: by 10.25.79.132 with SMTP id d126mr8422365lfb.68.1469554253642;
	Tue, 26 Jul 2016 10:30:53 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231])
	by smtp.gmail.com with ESMTPSA id 205sm283650ljj.47.2016.07.26.10.30.51
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 26 Jul 2016 10:30:52 -0700 (PDT)
Subject: Re: GRUB does not work when sb_meta_uuid is set on XFSv5
To: Jan Kara <jack@suse.cz>
References: <BY2PR19MB0165BAFD20FAC56A4A0A04C9A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>
	<578009E2.3040606@gmail.com> <57821983.1070907@gmail.com>
	<20160711120424.GL12410@quack2.suse.cz>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, marcosfrm@outlook.com
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <474a324d-69d2-703f-40aa-97fa179420ad@gmail.com>
Date: Tue, 26 Jul 2016 20:30:51 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <20160711120424.GL12410@quack2.suse.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::242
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
X-List-Received-Date: Tue, 26 Jul 2016 17:31:02 -0000

11.07.2016 15:04, Jan Kara пишет:
> On Sun 10-07-16 12:46:43, Andrei Borzenkov wrote:
>> 08.07.2016 23:15, Andrei Borzenkov пишет:
>>> 06.07.2016 14:36, Marcos Mello пишет:
>>>> Background:
>>>>
>>>> Kernel 4.3
>>>> http://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/?id=ce748eaa65f2e9392ba82726503c8d994ffd6393
>>>>
>>>> xfsprogs 4.2.0
>>>> http://oss.sgi.com/cgi-bin/gitweb.cgi?p=xfs/cmds/xfsprogs.git;a=commit;h=9c4e12fb60c15dc9c5e54041c9679454b42cb23e
>>>>
>>>> I am using Xubuntu 16.04, which has 2.02-beta2 plus XFSv5 patches (1570140,
>>>> a139188, d3ffeb9, b6e80c7, ff3c200, 049dcfa) backported.
>>>>
>>>> grub-install verbose output before "xfs_admin -U generate <dev>":
>>>>
>>>
>>> This is due to XFS_SB_FEAT_INCOMPAT_META_UUID bit set. Jan, is it enough
>>> to add this bit to XFS_SB_FEAT_INCOMPAT_SUPPORTED or we need extra code
>>> to support it?
>>>
>>>
>>
>> As far as I can tell we do not need any extra support (until we start
>> actually check metadata UUID).
> 
> Correct. The patch looks good to me.
> 
> 								Honza
> 
Applied. Thank you for review!

