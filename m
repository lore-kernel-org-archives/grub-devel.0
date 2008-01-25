Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JIL1i-0000gL-CC
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2008 04:39:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JIL1f-0000dk-Ud
	for grub-devel@gnu.org; Fri, 25 Jan 2008 04:39:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JIL1a-0000VW-93
	for grub-devel@gnu.org; Fri, 25 Jan 2008 04:39:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JIL1Z-0000UU-Id
	for grub-devel@gnu.org; Fri, 25 Jan 2008 04:39:01 -0500
Received: from mx1.rz.ruhr-uni-bochum.de ([134.147.32.86])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <greffrath@leat.rub.de>) id 1JIL1Z-0003mG-7D
	for grub-devel@gnu.org; Fri, 25 Jan 2008 04:39:01 -0500
X-Queued: (qmail 2469 invoked by uid 281); 25 Jan 2008 09:38:59 -0000
X-Qmailscanner: from 134.147.252.214 by mx1.rz.ruhr-uni-bochum.de
	(envelope-from <greffrath@leat.rub.de>,
	uid 80) with qmail-scanner-2.01 (sophie: 3.05/2.52/4.24.  
	Clear:RC:1(134.147.252.214):. 
	Processed in 0.041973 secs); 25 Jan 2008 09:38:59 -0000
Received: from router.leat.ruhr-uni-bochum.de (134.147.252.214)
	by mx1.rz.ruhr-uni-bochum.de with SMTP; 25 Jan 2008 09:38:59 -0000
Received: from [134.147.55.45] (frodo.leat.ruhr-uni-bochum.de [134.147.55.45])
	by router.leat.ruhr-uni-bochum.de (8.12.2/8.12.2/SuSE Linux 0.6)
	with ESMTP id m0P9hC1l021557; Fri, 25 Jan 2008 10:43:13 +0100
Message-ID: <4799AE42.8010603@leat.rub.de>
Date: Fri, 25 Jan 2008 10:39:14 +0100
From: Fabian Greffrath <greffrath@leat.rub.de>
User-Agent: Thunderbird 2.0.0.9 (Windows/20071031)
MIME-Version: 1.0
To: Otavio Salvador <otavio@debian.org>
References: <479883AD.6060005@leat.rub.de> <87myqvz0n5.fsf@ossystems.com.br>
In-Reply-To: <87myqvz0n5.fsf@ossystems.com.br>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Cc: grub-devel@gnu.org, Robert Millan <rmh@aybabtu.com>, 461442@bugs.debian.org
Subject: Re: Bug#461442: please add support for os-prober to detect other
 OSes in update-grub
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
X-List-Received-Date: Fri, 25 Jan 2008 09:39:08 -0000

Otavio Salvador schrieb:
> os-prober is developed inside Debian Installer team.
>
> I think it's two different but reports and then it would be nice to
> report a specific bug (maybe with a proposed patch) for os-prober to
> provide what you'd need and then we can push it.

I believe the issue is even easier to solve. I simply need to run 
'linux-boot-prober' (in the same package as os-prober, it seems I am 
blinded) on the partition for which the 'linux' boot keyword is reported 
and interpret it's output. Expect more work on this next week. I am 
sorry I cannot test my script drafts, because I have no other *nix 
besides Debian on my machine (the first of The Ten Commandments). ;)

Cheers,

-- 
Dipl.-Phys. Fabian Greffrath

Ruhr-Universität Bochum
Lehrstuhl für Energieanlagen und Energieprozesstechnik (LEAT)
Universitätsstr. 150, IB 3/134
D-44780 Bochum

Telefon: +49 (0)234 / 32-26334
Fax:     +49 (0)234 / 32-14227
E-Mail:  greffrath@leat.ruhr-uni-bochum.de



