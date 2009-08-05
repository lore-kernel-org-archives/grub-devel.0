Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYeES-0003tn-0I
	for mharc-grub-devel@gnu.org; Wed, 05 Aug 2009 07:00:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYeEQ-0003rI-Ue
	for grub-devel@gnu.org; Wed, 05 Aug 2009 07:00:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYeEM-0003cj-AN
	for grub-devel@gnu.org; Wed, 05 Aug 2009 07:00:30 -0400
Received: from [199.232.76.173] (port=38090 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYeEM-0003cM-2u
	for grub-devel@gnu.org; Wed, 05 Aug 2009 07:00:26 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:53911)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MYeEL-0000UO-ET
	for grub-devel@gnu.org; Wed, 05 Aug 2009 07:00:25 -0400
Received: from [85.180.5.133] (e180005133.adsl.alicedsl.de [85.180.5.133])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MKv5w-1MYeEJ07qP-000bhP; Wed, 05 Aug 2009 13:00:23 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0908050350t6bb44689n570fe6a883e7829c@mail.gmail.com>
References: <1248617131.25072.13.camel@fz.local>
	<20090728181234.GI32726@thorin> <1248857003.3729.0.camel@fz.local>
	<20090731160546.GF14675@thorin> <1249057611.3635.11.camel@fz.local>
	<20090804211955.GA16346@thorin> <1249453109.3549.6.camel@fz.local>
	<d7ead6de0908050350t6bb44689n570fe6a883e7829c@mail.gmail.com>
Content-Type: text/plain
Date: Wed, 05 Aug 2009 13:01:20 +0200
Message-Id: <1249470080.3549.15.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/owPw4IRABFGMAynuOVzZ39lag17El4JVv+ty
	EUppRPYD6wbbeo+x9L+yGXQ3pLpkViQ3XMmYjcWvgWdlN/yLCm
	bp9MzEm3JVqK0xAowLf6g==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] use UUID to map system devices to grub devices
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
X-List-Received-Date: Wed, 05 Aug 2009 11:00:31 -0000

Am Mittwoch, den 05.08.2009, 12:50 +0200 schrieb Vladimir 'phcoder'
Serbinenko:
> > Vladimir said FreeBSD doestn't support multipath.
> Unless I mistyped I said exactly the opposite:
> http://www.freebsd.org/cgi/man.cgi?query=geom_fox&apropos=0&sektion=0&manpath=FreeBSD+7.0-RELEASE&format=html

Oh sorry.

But then I really don't know what we can do else then my already sent
patch.
As long as we want to have `grub-probe -t drive' to show the right
partition even with BSD ones, we have to map the linux numbers to grub
partitions.
I still think I don't need to bother to write to LKML to fix HDIO_GETGEO
for device-mapper. It's a low level interface, which is also used for
LVM where HDIO_GETGEO just doestn't make any sense.
So I think UUIDs are the only other choice to map linux partition
numberts to GRUB partitions.

-- 
Felix Zielcke
Proud Debian Maintainer



