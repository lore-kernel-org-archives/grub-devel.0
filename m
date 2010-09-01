Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqozI-00057w-AS
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2010 11:12:32 -0400
Received: from [140.186.70.92] (port=48444 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqozF-00057X-9K
	for grub-devel@gnu.org; Wed, 01 Sep 2010 11:12:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <johnlumby@hotmail.com>) id 1OqozE-0002ta-0n
	for grub-devel@gnu.org; Wed, 01 Sep 2010 11:12:29 -0400
Received: from col0-omc3-s10.col0.hotmail.com ([65.55.34.148]:32598)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <johnlumby@hotmail.com>) id 1OqozD-0002tU-TT
	for grub-devel@gnu.org; Wed, 01 Sep 2010 11:12:27 -0400
Received: from COL116-W30 ([65.55.34.135]) by col0-omc3-s10.col0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.4675); 
	Wed, 1 Sep 2010 08:12:26 -0700
Message-ID: <COL116-W30DAD064355ED8C98F70D1A38B0@phx.gbl>
X-Originating-IP: [70.31.50.200]
From: John Lumby <johnlumby@hotmail.com>
To: grub-devel maillist <grub-devel@gnu.org>
Date: Wed, 1 Sep 2010 11:12:26 -0400
Importance: Normal
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginalArrivalTime: 01 Sep 2010 15:12:26.0963 (UTC)
	FILETIME=[168ADA30:01CB49E8]
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
Subject: Re: status of grub netboot in GRUB2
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
X-List-Received-Date: Wed, 01 Sep 2010 15:12:30 -0000


Thanks for the numerous replies.=A0=A0=A0 Some comments interspersed and on=
e question at the end.

Lennart Sorensen wrote:

|=A0 What is the point of having a bootloader that needs to sit on a disk o=
n
|=A0 a box=2C when then network boots?=A0 With PXE and the like you don't n=
eed
|=A0 any disk and means you are really net booting.

There are various situations where PXE is not an answer.=A0=A0 Examples -
=A0=A0 no PXE in the NIC
=A0=A0 The system BIOS can't or won't communicate with my tftp network serv=
er -
=A0=A0=A0=A0=A0=A0=A0=A0 e.g. maybe this is an Apple IMac which refuses to =
tftp to my server
=A0=A0 and other posters mentioned other reasons.
Basically=2C=A0=A0 I am hoping for what GRUB1 offered -
fetch a linux kernel over the network using tftp under control of GRUB.

Ian Turner wrote:
|=A0 But I suspect you can boot GRUB from physical media
|=A0 and then still activate the PXE module afterwards.
=A0=A0=A0 ...
|=A0 Netboot works in grub2=2C but only using the PXE protocol.=20

Very interesting=A0 -=A0 but how?=A0=A0 see my question below.

Vladimir Serbinenko wrote:
|=A0 Manoelo Abranches is working on this feature:
|=A0 http://bzr.savannah.gnu.org/r/grub/people/mrabran/grub_net/

I looked and don't see any content anywhere under that page
or the neighbouring http://bzr.savannah.gnu.org/r/grub/people/phcoder/net/.=
bzr/

Lennart Sorensen wrote:

|=A0 Well a neat program for booting over the internet would be gPXE:
|=A0 http://boot.kernel.org/

Yes and no.=A0=A0 It can fetch a kernel over the network=2C=A0 but it's not=
 GRUB!
=A0=A0 -=A0 when run in boot program mode=2C can't be embedded on hard disk=
 (I think)=2C
=A0=A0=A0=A0=A0 has to reside on floppy or CDRom
=A0=A0 -=A0 I think this mode of use was never its primary intention -=A0 i=
t's designed to be
=A0=A0=A0=A0=A0 burned into a eeprom and operate automatically=A0 - hence .=
..
=A0=A0 -=A0 ... really ugly user interface as compared to GRUB
=A0 =A0 =A0 =A0 =A0 (no command recall=2C useless help=2C no completion=2C =
etc)
=A0=A0 -=A0 strange and apparently sometimes unsuccessful method for buildi=
ng a version with support
=A0=A0=A0=A0=A0 for my NIC=A0 -=A0 I have to go to some site and "order" it=
=2C=A0=A0 rather than configure / make etc.

Question:=A0=A0 is the current (1.98) netboot/PXE functionality documented =
somewhere?
I did try reading the 1.98 info but the node for "Network" is empty -
and it seems nothing there in the .texi.=A0=A0 Sorry if this is all covered=
 back in the archives
but I don't see it or it's out of date.

John
 		 	   		  =

