Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VFpde-0007N6-MI
	for mharc-grub-devel@gnu.org; Sat, 31 Aug 2013 14:11:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60361)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VFpdU-0007Lt-Cx
	for grub-devel@gnu.org; Sat, 31 Aug 2013 14:11:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VFpdL-0003Hb-WD
	for grub-devel@gnu.org; Sat, 31 Aug 2013 14:11:00 -0400
Received: from smtp.volny.cz ([2001:4de8:71c:62::33]:44138)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VFpdL-0003HC-Q0
	for grub-devel@gnu.org; Sat, 31 Aug 2013 14:10:51 -0400
Received: from [192.168.6.11] (unknown [193.86.90.90])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: starous@volny.cz)
	by smtp.volny.cz (Postfix) with ESMTPSA id A3301260B15
	for <grub-devel@gnu.org>; Sat, 31 Aug 2013 20:10:49 +0200 (CEST)
Message-ID: <522231B0.8080106@volny.cz>
Date: Sat, 31 Aug 2013 20:10:56 +0200
From: =?windows-1252?Q?Ale=9A_Nesrsta?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130806 Thunderbird/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Missing USB devices.
References: <BBCDB0B9B472124D9EED8CB900AA04CA1420D64F@corpappl747.corp.saab.se>
	<20130807201137.08332daf@opensuse.site>
	<BBCDB0B9B472124D9EED8CB900AA04CA1420D68D@corpappl747.corp.saab.se>
	<520534A0.4030009@volny.cz> <52056C1F.5070003@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C30C@corpappl747.corp.saab.se>
	<521D0A45.5000407@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C35E@corpappl747.corp.saab.se>
In-Reply-To: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C35E@corpappl747.corp.saab.se>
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
X-List-Received-Date: Sat, 31 Aug 2013 18:11:08 -0000



28.8.2013 08:59, Melki Christian (consultant) wrote:
> I'm thinking of the EHCI hand-over. In the case of EHCI handover beeing successful within the timeout, you never clear the USBLEGCTLSTS register (SMI's). You do that in the other cases however. Why? I can not think of any case of a successful handover with SMI's still enabled. To what purpose? A buggy BIOS would maybe act upon such stuff? Maybe thats a case for lost devices etc?
Ok, I made a short look into Linux USB source code and I saw there is 
USBLEGCTLSTS register reset in any case.
(What is maybe more interesting, Linux driver DOES NOT handover on some 
(broken) devices, only reset SMI...)

So I prepared simple "SMI" patch (attached).

BR,
Ales

