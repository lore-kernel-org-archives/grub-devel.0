Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NxKn5-0004k6-73
	for mharc-grub-devel@gnu.org; Thu, 01 Apr 2010 09:50:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NxKn2-0004j4-Ux
	for grub-devel@gnu.org; Thu, 01 Apr 2010 09:50:33 -0400
Received: from [140.186.70.92] (port=47390 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NxKn1-0004i0-F2
	for grub-devel@gnu.org; Thu, 01 Apr 2010 09:50:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <scdbackup@gmx.net>) id 1NxKmz-0001Yi-Me
	for grub-devel@gnu.org; Thu, 01 Apr 2010 09:50:30 -0400
Received: from mail.gmx.net ([213.165.64.20]:60260)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <scdbackup@gmx.net>) id 1NxKmz-0001YO-99
	for grub-devel@gnu.org; Thu, 01 Apr 2010 09:50:29 -0400
Received: (qmail invoked by alias); 01 Apr 2010 13:50:24 -0000
Received: from 165.126.46.212.adsl.ncore.de (HELO 192.168.2.69)
	[212.46.126.165]
	by mail.gmx.net (mp069) with SMTP; 01 Apr 2010 15:50:24 +0200
X-Authenticated: #2145628
X-Provags-ID: V01U2FsdGVkX1/C7DQd/wzCOK41HoTgK4umkYukWUzhi6n9IXT/rZ
	+solqjWv1GeinJ
Date: Thu, 01 Apr 2010 15:49:37 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Message-Id: <105811540531718@192.168.2.69>
X-Y-GMX-Trusted: 0
X-FuHaFi: 0.56999999999999995
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: How to prepare an ISO 9660 CD for booting via GRUB ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 01 Apr 2010 13:50:33 -0000

Hi,

i would like to learn how GNU xorriso can make
use of GRUB.

Are there any specs available, or an example
of a GRUB enhanced ISO 9660 image that boots
from CD on PC BIOSes ?

I know about ECMA-119 (ISO 9660) and El Torito
CD booting specs, but few about GRUB.


In january 2010 Robert Millan announced
GNU isofsmk. In the course of the following
discussions he wrote:
> So if you'd like to create a GRUB bootable disk, you'd do something
> like:
>   cat boot.img core.img > tmp
>   mkisofs --embedded-boot tmp -o grub.iso -r somedir

I did this with isofsmk-1.13 and a dummy file
"tmp" (not boot.img+core.img) in the hope to
learn what kind of El Torito record gets
produced. But i cannot spot any.
mkisofs just copied "tmp" to the System Area in
block 0 to 15 of the ISO image.


So i would need a more realistic test setup
or some explanations.
Any help with a quick start is appreciated.


Have a nice day :)

Thomas



