Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ODFd0-0003VN-Lx
	for mharc-grub-devel@gnu.org; Sat, 15 May 2010 07:33:58 -0400
Received: from [140.186.70.92] (port=40533 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ODFcx-0003To-A9
	for grub-devel@gnu.org; Sat, 15 May 2010 07:33:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jarno.ilari.suni@gmail.com>) id 1ODFcv-0003xm-PT
	for grub-devel@gnu.org; Sat, 15 May 2010 07:33:55 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:54775)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jarno.ilari.suni@gmail.com>) id 1ODFcv-0003xh-Kb
	for grub-devel@gnu.org; Sat, 15 May 2010 07:33:53 -0400
Received: by ewy8 with SMTP id 8so1052098ewy.8
	for <grub-devel@gnu.org>; Sat, 15 May 2010 04:33:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=fuWaW9Vf/rROodf3eXz5wOdi8pPYRxo023kgkCZYE1s=;
	b=EuFQ2U0xUgRi4F8LGh0gU4QrW1+mDLqDH++/3k/vAXzbvP+Lbc7cfVklOjhTJsRkaD
	wuPoU3dLTagwf1ZEaV9vO0n2hSbYsIprFUVufaLOaf5irvzZKpT6ZS6j8mJJhJ0KhuYU
	82EgrypCA8+u7a0GNij3w5VYA0s9PfGhtr9VE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=jh66lQLarSRg3W1gxawps67Ha0oTYy2LpG4UO4wNYS7enAp3npdft02mH3Zu06zdzS
	d93goA3FhQdx8sKUSUB555LUESQWv000VWu7TvehSFOzhGpcu82PLMPsZEO/Fu9oZn1L
	ziJZdsA5yU9rs/l5SjIhRy8nZGuN7bwHdDEKI=
MIME-Version: 1.0
Received: by 10.213.41.198 with SMTP id p6mr1016061ebe.43.1273923231873; Sat, 
	15 May 2010 04:33:51 -0700 (PDT)
Received: by 10.213.6.194 with HTTP; Sat, 15 May 2010 04:33:51 -0700 (PDT)
In-Reply-To: <4BE6D092.5020601@gmail.com>
References: <AANLkTina5mpGyO4qAFYYbWR6x2hGD8t8pa2PIxOquGOJ@mail.gmail.com>
	<4BE6C049.2000108@gmail.com>
	<AANLkTikr2cfSxHBZPJDLcWATH1t4zvfXSxhXPrGd6qGK@mail.gmail.com>
	<4BE6D092.5020601@gmail.com>
Date: Sat, 15 May 2010 14:33:51 +0300
Message-ID: <AANLkTilINHZ_PwYsULzzBlGdd6iX4x1065le-oZIgEn8@mail.gmail.com>
From: Jarno Suni <jarno.ilari.suni@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Adding support for top grub menu
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 15 May 2010 11:33:56 -0000

2010/5/9 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Jarno Suni wrote:
>> 2010/5/9 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>>
>>
>>> I don't understand what you're exactly saying but if you install
>>> os-prober grub will discover other OS in update-grub.
>>>
>>
>> But if you use os-prober, I suppose it finds all kernels installed in
>> all distributions and makes the grub menu too big. And the
>> distributions found by os-prober can not update the grub menu, when
>> they get new kernel.
>>
>>
>> I want to chainload grubs to make menus more tidy and modular, but
>> installing the top grub could be more elegant.
>>
>> The top menu grub partition is independent of the operating system
>> installed so the menu would continue to exist even if all partitions
>> of all distributions and other operating systems were reformated; on
>> the other hand any linux distribution that has grub 2 could be used to
>> maintain the top grub. My approach uses chainloading grubs, but if I
>> have understood correctly, installing to boot sector of a partition is
>> not recommended.
>>
>>
> For this case install tools to generate grub.cfg for each distro without
> installing actual grub and then in main grub.cfg:
>
> menuentry "OS 1" {
> =A0 search -s -l <label1>
> =A0 configfile /boot/grub/grub.cfg
> }
> ...

What would that do exactly? What is that <label1>?


--=20
http://www.iki.fi/8/

