Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dwUxd-0007xT-4B
	for mharc-grub-devel@gnu.org; Mon, 25 Sep 2017 11:06:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57840)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dwUxa-0007vQ-Rr
	for grub-devel@gnu.org; Mon, 25 Sep 2017 11:06:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dwUxV-0008Te-2Y
	for grub-devel@gnu.org; Mon, 25 Sep 2017 11:06:14 -0400
Received: from mout.web.de ([217.72.192.78]:50410)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <frank.scheiner@web.de>)
	id 1dwUxU-0008R5-Pq
	for grub-devel@gnu.org; Mon, 25 Sep 2017 11:06:09 -0400
Received: from [192.168.178.250] ([82.83.186.178]) by smtp.web.de (mrweb101
	[213.165.67.124]) with ESMTPSA (Nemesis) id 0MGAG3-1eB5gV0Mad-00F8iw;
	Mon, 25 Sep 2017 17:05:52 +0200
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Cc: Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org, matorola@gmail.com
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
	<20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
	<75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
	<20170921170224.2zzguz5o2ktcz4u5@csclub.uwaterloo.ca>
	<462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
	<d83c7c80-8936-f512-eaed-aed9f74fbb2b@web.de>
	<20170925144848.5m727j5wbtqymafi@csclub.uwaterloo.ca>
	<6888c490-8d24-ccd7-9357-553077cc7ad5@physik.fu-berlin.de>
From: Frank Scheiner <frank.scheiner@web.de>
Message-ID: <69c0e413-8a5a-b863-e433-84a5b3020fc6@web.de>
Date: Mon, 25 Sep 2017 17:05:49 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <6888c490-8d24-ccd7-9357-553077cc7ad5@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K0:t9ifi/R7Sig7u3AaQuqcE29drCbaRj50282wAn5KTlQrQUFQ7H5
	jywP4ze0QUbRt5Hydpcn/9vztyeUmLTc2NdYL6UV7XAj8YjA9TlbQgyZEI8t9VyKvxhhVX2
	0B1FfcNqZrAPHUfFqSlNdUPW/aosLGksM83iXGvCN14LaSQkZwdiBUwIcodFedfKhW3xrzN
	cdEiV/fu5blvM/tTqWeIQ==
X-UI-Out-Filterresults: notjunk:1;V01:K0:dT+X7pjndNk=:IQiFFq2jLJE2qA101W9Le3
	PVN9hbH8C1b/48Fuu+3TuK3eNL4u5UiITAWY3TY3YEvtBANRET/8qe9Sxw+3TvHScZXX/UPnl
	Aqy9mAFSUH0OYTrMNxa1rq+W4Oi/757Q3JXtX10nyTIJuQTrrTluQAhDqibeAmL8t9OeSjuYj
	dy6XhvE0252D7LwYUh0Y8eWwZVnty9cok/nlEtSUe2wP3IlFaCaXNWARQMdyNUhaFLMMt/EI4
	4wUhfm6arY37+4ihl8lFGzT46+bzcyQZhxJN0UGPYMcWpVs9THSQFItM0sajYG2AtQXvBOjYi
	UYFclPzaIPscyyP7+I9YSzCunQp0nSKcTVWMS+OqRqMD5ZTHpv9z/dzO7XMveZP2MY6PILY0V
	uAGI4KSwu3wW77OAy2MvigT5qchCS5WItlu2jOJKCd3+zzs4ie3hahojIsfMfdmpIZU6OMkX8
	GQfobUR9Qihqi3irSiia7joLBiK+mBpIkDWHqzcoXOtNWvLmyGlqbfV5RkV3IMtx3+B7mudYw
	AnqOGse4kizLdH1zyQox4KoGG8FWkbUulNdxazpViAdTZb+3ET4p6fHPhndN/lhwRjWlos8gc
	NnCFKR4dcuoP4BRoZRHmDCqMogH3ozUyG4xh6Vl8fkEL397MD5/pJY52ZNJGrcIIkAficErGd
	DF3UAB9QTH/OBjBj0PvoMlpWcLLbidoL4wktXSE2nI8B+C3i2OFY+XJzgKbAb/XwCbGumAcFU
	UjRKEQ9z20HdUCu3Zyp6BfMAcDDkjVg+MubGZbD2ZAUAfBueo1WDz+OATLy01kjO36TdqkiJY
	tBYMEpHf7hFdfYBUK7FS0j+fPay7JFgVSkgfC6+8nEtSrdeta0=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 217.72.192.78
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
X-List-Received-Date: Mon, 25 Sep 2017 15:06:16 -0000

On 09/25/2017 04:50 PM, John Paul Adrian Glaubitz wrote:
> On 09/25/2017 04:48 PM, Lennart Sorensen wrote:
>> Well I think at this point it seems the only option is:
>>
>> powerpc/ppc64:
>> On IBM use DOS partition table with a prep boot partition for grub.
>> On Apple use Apple partition table (I don't know where grub is installed
>> on those).
> 
> I thought we already agreed on this?

Me too. I'd say what partiton tables are needed for IBM or Apple 
machines is agreed already.

But I thought about where Grub (modules) is/are installed (i.e. own 
partition, `/boot/grub[...]/`, etc.) on ppc64el. And what is used as 
boot loader, a Grub image with all needed modules included, or a small 
Grub image that loads its modules from somewhere else. And e.g. two Grub 
config files, an embedded one for the Grub image and an additional one 
in `/boot/[...]` or something different.

I assume it would be beneficial to use the same scheme that Debian uses 
for Grub on ppc64el (apart from the partition tables of course). That's 
why I asked for information about POWER8 and ppc64el.

Or was this planned anyhow and I just overlooked or misunderstood things?

> 
>> ppc64el:
>> On IBM use GPT and install grub there as is already the case.
> 
> I don't know why you keep mentioning ppc64el. ppc64el is completely
> out of the question for any efforts made within Debian Ports.

Not totally, because it could be used as example, as mentioned above.

Cheers,
Frank

