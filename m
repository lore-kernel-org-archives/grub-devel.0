Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKwMV-0002IS-F6
	for mharc-grub-devel@gnu.org; Thu, 08 Jan 2009 09:59:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKwMU-0002IB-Dv
	for grub-devel@gnu.org; Thu, 08 Jan 2009 09:59:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKwMR-0002Hm-Gt
	for grub-devel@gnu.org; Thu, 08 Jan 2009 09:59:53 -0500
Received: from [199.232.76.173] (port=46153 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKwMR-0002Hj-Bl
	for grub-devel@gnu.org; Thu, 08 Jan 2009 09:59:51 -0500
Received: from sd-green-bigip-177.dreamhost.com ([208.97.132.177]:58103
	helo=homiemail-a1.g.dreamhost.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <turkersezer@tsdesign.info>) id 1LKwMQ-0000SH-VS
	for grub-devel@gnu.org; Thu, 08 Jan 2009 09:59:51 -0500
Received: from [10.0.0.30] (unknown [193.255.128.97])
	by homiemail-a1.g.dreamhost.com (Postfix) with ESMTP id 1AAD0119DCA
	for <grub-devel@gnu.org>; Thu,  8 Jan 2009 06:59:42 -0800 (PST)
From: =?utf-8?q?T=C3=BCrker_SEZER?= <turkersezer@tsdesign.info>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 8 Jan 2009 16:59:34 +0200
User-Agent: KMail/1.9.10
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901071646m73fc04c3v6c0f6120373db204@mail.gmail.com>
	<200901080352.09829.turkersezer@tsdesign.info>
In-Reply-To: <200901080352.09829.turkersezer@tsdesign.info>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200901081659.34166.turkersezer@tsdesign.info>
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: EFI Boot on MacPro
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
X-List-Received-Date: Thu, 08 Jan 2009 14:59:54 -0000

On Thursday 08 January 2009 03:52:09 T=C3=BCrker SEZER wrote:
> On Thursday 08 January 2009 02:46:55 peter cros wrote:
> > If not using refit, but using 'bless' from macosx - then grub.efi needs
> > to be in an hfsplus partition on the usb stick.
>
> Hmm, thats insteresting point. I used bless but didnt create hfsplus
> partition. I will try it tomorrow.

I tried this now. Formatted usb with disk utility and then bless it again. =
It=20
shows "EFI Boot" at startup, but when i choose this option, it opens OS X.=
=20
There is no grub menu, different screen etc. It boots with normal way.

I added a grub.cfg for test. I add distro files to usb and create cfg file =
as=20
below[1].

note: There is 2 harddisk on machine (at slot1 and slot2). They are mirrore=
d=20
with soft-raid.

T=C3=BCrker

[1]: grub.cfg
=2D---------------
timeout=3D10
#menuentry "MacOSX" {
#  # Set the root device for Mac OS X's loader.
#  root=3D(hd0,0)
#  # Load the loader.
#  chainloader /usr/standalone/i386/boot.efi
#}
menuentry "GNU/Linux" {
  set root=3D(hd2,0)
  #search --set /boot/vmlinuz
  # Load the kernel and initrd.
  linux /boot/2.6.25.20-114 root=3D/dev/sdc1 gpt
  initrd /boot/initramfs-2.6.25.20-114
}
=2D-EOF--


