Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VGZjI-0002Xa-3w
	for mharc-grub-devel@gnu.org; Mon, 02 Sep 2013 15:24:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48370)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VGZjA-0002XP-RU
	for grub-devel@gnu.org; Mon, 02 Sep 2013 15:24:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VGZj2-0004iv-BI
	for grub-devel@gnu.org; Mon, 02 Sep 2013 15:23:56 -0400
Received: from smtp.volny.cz ([2001:4de8:71c:62::33]:52157)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VGZj2-0004iL-5P
	for grub-devel@gnu.org; Mon, 02 Sep 2013 15:23:48 -0400
Received: from [192.168.6.11] (unknown [193.86.90.90])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: starous@volny.cz)
	by smtp.volny.cz (Postfix) with ESMTPSA id 8FD6E260C04
	for <grub-devel@gnu.org>; Mon,  2 Sep 2013 21:23:44 +0200 (CEST)
Message-ID: <5224E5C6.9070603@volny.cz>
Date: Mon, 02 Sep 2013 21:23:50 +0200
From: =?windows-1252?Q?Ale=9A_Nesrsta?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130806 Thunderbird/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Missing USB devices.
References: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C60A@corpappl747.corp.saab.se>
In-Reply-To: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C60A@corpappl747.corp.saab.se>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:4de8:71c:62::33
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Sep 2013 19:24:02 -0000

Vladimir:

Please, when you will very important review/commit Christian patch, 
consider also my two previous latest USB patches - please review them (I 
can commit them myself, no problem) or commit.

I mean these two patches:

- simple patch related to reset SMI (sent in ML in thread [PATCH] Re: 
Missing USB devices. at 31.8.2013 23:12)

- patch related to bug in EHCI QH handling (sent in ML thread named 
"[PATCH] Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image 
generation." at 18.7.2013 18:10 CET)

BR,
Ales

2.9.2013 14:32, Melki Christian (consultant) wrote:
> Found the bug after a couple of hours digging. Quite serious. Patch provided.
> Trivial but extremely irritating none the less.
>
> Vladimir: Please apply.
>
> Regards,
> Christian
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

