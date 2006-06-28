Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FvUbQ-0002tA-MZ
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2006 03:36:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FvUbP-0002sp-68
	for grub-devel@gnu.org; Wed, 28 Jun 2006 03:36:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FvUbL-0002pP-1U
	for grub-devel@gnu.org; Wed, 28 Jun 2006 03:36:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FvUbK-0002p8-QM
	for grub-devel@gnu.org; Wed, 28 Jun 2006 03:36:42 -0400
Received: from [217.72.192.243] (helo=fmmailgate05.web.de)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FvUnb-0002Jx-M8
	for grub-devel@gnu.org; Wed, 28 Jun 2006 03:49:24 -0400
Reveived: from web.de by fmmailgate05.web.de (Postfix) with SMTP id A7C7324E6F
	for <grub-devel@gnu.org>; Wed, 28 Jun 2006 09:36:40 +0200 (CEST)
Received: from [195.212.29.163] by freemailng0603.web.de with HTTP;
	Wed, 28 Jun 2006 09:36:39 +0200
Date: Wed, 28 Jun 2006 09:36:39 +0200
Message-Id: <628180145@web.de>
MIME-Version: 1.0
From: Christian Demmer <cdemmer@web.de>
To: grub-devel@gnu.org
Precedence: fm-user
Organization: http://freemail.web.de/
Content-Type: text/plain; charset=iso-8859-15
Content-Transfer-Encoding: quoted-printable
Subject: Re: initrd in menu and command line
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Jun 2006 07:36:47 -0000

Hi,

after comparing your grub.cfg to mine, the main difference is the filename=
 of the kernel and the initrd ... so I copied my vmlinuz-2.6.15-25-686 to =
vmlinuz and my initrd-2.6.15-25-386 to initrd ....

Adding this entry to grub.cfg as default entry with

menuentry "Kubunutu" {
        linux /vmlinuz root=3D/dev/hda2 splash=3Dsilent quiet
        initrd /initrd
        boot
}

And that works!!!!

If I find the time, I will also try to install the newest CVS version.

Bye,

Christian

Am Dienstag, 27. Juni 2006 08:36 schrieb Yoshinori K. Okuji:
> On Sunday 25 June 2006 22:23, Christian Demmer wrote:
> > uups ... sorry, while copy&pasting my grub.cfg it seems, I have lost s=
ome
> > lines ....
>
> OK. Can you try the CVS version=3F I've already fixed some initrd issues.

Sorry, for jumping in this discussion so late.
I am using initrd heavily with grub 1.94 and here is my grub.cfg file:


set timeout=3D1

insmod font
insmod terminal
insmod vbe
insmod gfxterm

menuentry "Linux" {
        linux /bzImage root=3D/dev/ram splash=3Dsilent vga=3D791 quiet
        initrd /loader.img
        boot
}

menuentry "Reset to Factory defaults" {
        linux /bzImage root=3D/dev/ram splash=3Dsilent vga=3D791 quiet=20
custom=3Dreset-defaults
        initrd /loader.img
        boot
}

menuentry "Reset to Factory Video defaults" {
        linux /bzImage root=3D/dev/ram splash=3Dsilent vga=3D791 quiet=20
custom=3Dreset-video
        initrd /loader.img
        boot
}

menuentry "Complete Firmware upgrade ! ATTENTION ! ALL DATA WILL BE ERASED=
" {
        linux /bzImage root=3D/dev/ram splash=3Dsilent vga=3D791 quiet=20
custom=3Dfirmware
        initrd /loader.img
        boot
}


The initrd is about ~15MB big,so Kernel is setup to be able to handle this=
 big=20
initrd files.
Best regards
Anes


=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=5F=
=5F=5F=5F=5F
Mit WEB.DE iNews werden Sie =FCber die Ergebnisse der wichtigsten WM-Begegnu=
ngen
per SMS informiert: http://freemail.web.de/features/inews.htm/=3Fmc=3D021202



