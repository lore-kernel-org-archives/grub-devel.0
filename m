Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cAWfk-0004n8-Ca
	for mharc-grub-devel@gnu.org; Sat, 26 Nov 2016 01:41:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46882)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cAWfi-0004mx-M5
	for grub-devel@gnu.org; Sat, 26 Nov 2016 01:41:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cAWff-0000nd-KV
	for grub-devel@gnu.org; Sat, 26 Nov 2016 01:41:14 -0500
Received: from mail-lf0-x22b.google.com ([2a00:1450:4010:c07::22b]:35373)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cAWff-0000ls-B1
	for grub-devel@gnu.org; Sat, 26 Nov 2016 01:41:11 -0500
Received: by mail-lf0-x22b.google.com with SMTP id b14so63147954lfg.2
	for <grub-devel@gnu.org>; Fri, 25 Nov 2016 22:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=kDZJpt1Ml5fLL1ogKLTLjXY0qRYu1cQIduLVnKnc8xM=;
	b=avScZSnXBE79u+/09kMCrtLJ9oCzNwE6snCrFGlyGSpT8hltzQVHFUBtHYCfhm6RfN
	jMpwYopQMRWJc219RHrPCFBdPsihU7dZjILjgiYciYt3DO6ksUxUoBZLL5VBlyQiX6QX
	AuNqSPWdsS/iABf8deXHu2eTkQ4f+xvAdtTyA4mneqY02hDliPfmHX0nQg6RL9mp+l8e
	Cnz/765a+p2/kTN/OavoIye44MOqO0E/jO6wAyu7ffu7lO2X8O+HhAeYeXjVkAERYfwQ
	8P2PJqJRjZZ9QoWziikw6kt/yKIF02DWq2TM3yZwdNPuayBNY1zEYHNMBaBQEYc1/D6y
	RK/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=kDZJpt1Ml5fLL1ogKLTLjXY0qRYu1cQIduLVnKnc8xM=;
	b=g0yahTiR8o1w0lD+kVAhAyy+3X3/gBFRCH5kcMJFgiQjDQAZSDGh6hAbdo5+M2Y+IS
	oKqKB9lnCYYbDN3Un1m8CQz/m+WAXnenukB5ELzHSAqbKGdK+ZYHWhQXzLmkV8NOL6RQ
	SATh6tMgH6vobvVWqcUpZuqSzdHTo1xgL+4qIuORn4UIVxco5U2W0eW/tba+B03Z/PMQ
	HQXRxEDVP34Ru6tuYIdDTHqbxhynza9zlnhueEO3KRgpNz12PpRIKuxtngMkQdXkiS8T
	CQSyFpg8QaDHykL2arnU7d6mSM6MOtbW0Xhk2+JpI+bJ4cfA/k7mlTi0hmR2h+U32bY2
	Yimw==
X-Gm-Message-State: AKaTC02D0V0ku+hZw4ZccpukZupx4N+JzZXa+311henINgJUM+AMlbpoLtL41/nDlAs2/A==
X-Received: by 10.46.9.194 with SMTP id 185mr5606314ljj.3.1480142469277;
	Fri, 25 Nov 2016 22:41:09 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-110.pppoe.spdop.ru.
	[109.252.90.110]) by smtp.gmail.com with ESMTPSA id
	31sm10043211lfv.21.2016.11.25.22.41.07
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 25 Nov 2016 22:41:08 -0800 (PST)
Subject: Re: Randomized TCP client ports
To: The development of GNU GRUB <grub-devel@gnu.org>, hufman@gmail.com
References: <CAFfisSzOga8_XBe2=9oDMq1tRQv=uPSELCqN6ncoCwD_JzD+jA@mail.gmail.com>
	<20161125214729.GB3237@router-fw-old.local.net-space.pl>
Cc: dkiper@net-space.pl
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <85435f49-f52a-6ee0-fd35-ed94f042dbe5@gmail.com>
Date: Sat, 26 Nov 2016 09:41:07 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <20161125214729.GB3237@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22b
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
X-List-Received-Date: Sat, 26 Nov 2016 06:41:15 -0000

26.11.2016 00:47, Daniel Kiper пишет:
> Hi Walter,
> 
> On Wed, Nov 23, 2016 at 01:04:20PM -0800, Walter Huf wrote:
>> In the course of developing netboot menus, and rebooting my virtual machine
>> often, I am running into a problem where Grub is reusing the same TCP
>> client ports across reboots, and my server (because of TCP TIME_WAIT)
>> objects to this.
>>
>> I have a small change to set the initial client port based on
>> grub_rtc_get_time_ms(), but I'm not sure if that functionality is available
>> on all supported platforms. I'd like to provide a general contribution that
>> works on all platforms.
>>

This function is not universally available; it is used as implementation
of grub_get_time_ms() which you probably should use instead, as it is
guaranteed to exist.

>> Is there a general way to get a pseudo-random integer that is different on
>> each boot?
> 
> I think that you should take a look, at least, at random module,
> grub-core/lib/random.c, etc.
> 

It relies on platform providing random value and so far it works for x86
with tsc and pmtimer only.

