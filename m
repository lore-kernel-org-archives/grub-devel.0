Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JjVjA-0007g8-K9
	for mharc-grub-devel@gnu.org; Wed, 09 Apr 2008 04:32:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JjVj8-0007ck-Kj
	for grub-devel@gnu.org; Wed, 09 Apr 2008 04:32:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JjVj3-0007QC-C6
	for grub-devel@gnu.org; Wed, 09 Apr 2008 04:32:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JjVj2-0007Pa-WB
	for grub-devel@gnu.org; Wed, 09 Apr 2008 04:32:13 -0400
Received: from mx1.rz.ruhr-uni-bochum.de ([134.147.32.86])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <greffrath@leat.rub.de>) id 1JjVj2-0005TO-J4
	for grub-devel@gnu.org; Wed, 09 Apr 2008 04:32:12 -0400
X-Queued: (qmail 14996 invoked by uid 281); 9 Apr 2008 08:32:10 -0000
X-Qmailscanner: from 134.147.252.214 by mx1.rz.ruhr-uni-bochum.de
	(envelope-from <greffrath@leat.rub.de>,
	uid 80) with qmail-scanner-2.01 (sophie: 3.05/2.71/4.27.  
	Clear:RC:1(134.147.252.214):. 
	Processed in 0.040945 secs); 09 Apr 2008 08:32:10 -0000
Received: from router.leat.ruhr-uni-bochum.de (134.147.252.214)
	by mx1.rz.ruhr-uni-bochum.de with SMTP; 9 Apr 2008 08:32:10 -0000
Received: from [134.147.55.45] (frodo.leat.ruhr-uni-bochum.de [134.147.55.45])
	by router.leat.ruhr-uni-bochum.de (8.12.2/8.12.2/SuSE Linux 0.6)
	with ESMTP id m398du1l028421; Wed, 9 Apr 2008 10:39:56 +0200
Message-ID: <47FC7F2F.8030206@leat.rub.de>
Date: Wed, 09 Apr 2008 10:32:47 +0200
From: Fabian Greffrath <greffrath@leat.rub.de>
User-Agent: Thunderbird 2.0.0.12 (Windows/20080213)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>,
	Robert Millan <rmh@aybabtu.com>
References: <20080228104156.GJ350@thorin>	<47C69F1D.9090405@leat.rub.de>	<20080228170738.GB26926@thorin>	<47C7C349.6040303@leat.rub.de>	<20080303210656.GD22431@thorin>	<47CE91CC.5010603@leat.rub.de>	<20080319143815.GA885@thorin>	<47E12ED2.2000302@leat.rub.de>	<20080319161025.GA4572@thorin>	<47E2363B.3020509@leat.rub.de>	<20080320103626.GA10347@thorin>
	<47E8A979.8080009@leat.rub.de> <47F9DDD2.8060101@leat.rub.de>
In-Reply-To: <47F9DDD2.8060101@leat.rub.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Cc: "Yoshinori K. Okuji" <okuji@enbug.org>
Subject: Re: [NEW PATCH] os-prober output parser
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Apr 2008 08:32:18 -0000

Hi Robert,

I am curious why this didn't make it into the last Debian upload?

Cheers,
Fabian

Fabian Greffrath schrieb:
> Fabian Greffrath schrieb:
>> Fine! However, should the script utilize the 'which' command or not?
> 
> Allright, since I haven't heard any further complaints regarding the 
> usage of the 'which' command, here's my proposed script. Please remove 
> the UTF-8 crap from the shebang line if it is still there.
> 
> 
> 2008-04-07  Fabian Greffrath  <fabian.greffrath@web.de>
> 
>     * util\grub.d\30_os-prober: New script. Use `os-prober' and
>     `linux-boot-prober' (if installed) to detect other operating
>     systems which are installed on the computer and add them to
>     the boot menu.
> 
> 
> 
> ------------------------------------------------------------------------
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Dipl.-Phys. Fabian Greffrath

Ruhr-Universität Bochum
Lehrstuhl für Energieanlagen und Energieprozesstechnik (LEAT)
Universitätsstr. 150, IB 3/134
D-44780 Bochum

Telefon: +49 (0)234 / 32-26334
Fax:     +49 (0)234 / 32-14227
E-Mail:  greffrath@leat.ruhr-uni-bochum.de


