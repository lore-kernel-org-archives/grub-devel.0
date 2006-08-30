Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GIKFG-0004xB-Uh
	for mharc-grub-devel@gnu.org; Wed, 30 Aug 2006 03:12:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GIKFF-0004wt-59
	for grub-devel@gnu.org; Wed, 30 Aug 2006 03:12:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GIKFD-0004vx-Ix
	for grub-devel@gnu.org; Wed, 30 Aug 2006 03:12:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GIKFD-0004vu-Fe
	for grub-devel@gnu.org; Wed, 30 Aug 2006 03:12:15 -0400
Received: from [130.233.228.93] (helo=smtp-3.hut.fi)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GIKOY-0001OM-Qf
	for grub-devel@gnu.org; Wed, 30 Aug 2006 03:21:55 -0400
Received: from localhost (katosiko.hut.fi [130.233.228.115])
	by smtp-3.hut.fi (8.13.6/8.12.10) with ESMTP id k7U7Aguw029666
	for <grub-devel@gnu.org>; Wed, 30 Aug 2006 10:10:42 +0300
Received: from smtp-3.hut.fi ([130.233.228.93])
	by localhost (katosiko.hut.fi [130.233.228.115]) (amavisd-new,
	port 10024) with LMTP id 21089-02-3 for <grub-devel@gnu.org>;
	Wed, 30 Aug 2006 10:10:41 +0300 (EEST)
Received: from kurp.hut.fi (kurp.hut.fi [130.233.157.234])
	by smtp-3.hut.fi (8.13.6/8.12.10) with ESMTP id k7U7ATeb029625
	for <grub-devel@gnu.org>; Wed, 30 Aug 2006 10:10:29 +0300
Received: from kurp.hut.fi (jwagner@localhost [127.0.0.1])
	by kurp.hut.fi (8.13.4/8.13.4/Debian-3sarge2) with ESMTP id
	k7U7ATgR006285
	for <grub-devel@gnu.org>; Wed, 30 Aug 2006 10:10:29 +0300
Received: from localhost (jwagner@localhost)
	by kurp.hut.fi (8.13.4/8.13.4/Submit) with ESMTP id k7U7ATaL006282
	for <grub-devel@gnu.org>; Wed, 30 Aug 2006 10:10:29 +0300
Date: Wed, 30 Aug 2006 10:10:29 +0300 (EEST)
From: Jan Wagner <jwagner@kurp.hut.fi>
To: grub-devel@gnu.org
In-Reply-To: <200608281608.k7SG8Zx0008531@smtp-2.hut.fi>
Message-ID: <Pine.LNX.4.58.0608300916170.4843@kurp.hut.fi>
References: <200608281608.k7SG8Zx0008531@smtp-2.hut.fi>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
X-TKK-Virus-Scanned: by amavisd-new-2.1.2-hutcc at katosiko.hut.fi
Subject: Re: NF4 and GRUB 0.97 not working - err 16, 18, 25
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
X-List-Received-Date: Wed, 30 Aug 2006 07:12:17 -0000


On Mon, 28 Aug 2006 grub-devel-request@gnu.org wrote:
> > When I move the exactly same test disks created on the A8N-SLI PC to
> > different PCs (tried 2), they boot just perfect on those, with GRUB menu
> > and all.
> >
> > Even when installing Fedora Core 5 or Debian 3.1 on the A8N-SLI PC, the
> > entire setup process completes fine, but upon reboot grub gives
> > alternatively errors 16, 18 or 25.
> >
> > Wiping the beginning of the disk with dd if=/dev/zero for a few blocks,
> > then reinstalling e.g. FC5, the problem still persists.
> >
> > So on the A8N-SLI Deluxe apparently no matter what, GRUB gets stuck on
> > stage 1.5, no menu.
> >
> > Any ideas?
> >
> > I already did update-grub, grub-install /dev/hda --recheck, after
> > booting with a recovery CD and chrooting to /dev/hda. Grub appears to
> > install itself just fine, but booting still gives those errors.
> >
> > Any thoughts on what to try next?
> >
>
> I've got the same motherbord and I don't have problems with it. I have
> only SATA disks however. Are you sure the BIOS actually boots hda and
> not sda? And that the above mapping is correct? It might be possible
> that sda is hd0 and hda is hd4. An easy way to find is to remove the
> SATA disks and see whether it works.

Tried that - with no SATA disks plugged in, ran Knoppix from CD, chrooted
the PATA system disk and did a 'grub-install /dev/hda --recheck', then
tried rebooting, still with no SATA, and mapping seems correct, but it
does not work.

Again errors 16 or 18, randomly, at every boot attempt. And again, the
same disk boots just fine in another PC.

Another strange thing is that I've one old 40GB PATA that was the old
system disk of this NF4, and LILO had been upgraded to GRUB,
and with this disk and its GRUB (0.95) booting works - not sure why since
GRUB device.map, /+swap partition layout, are identical to my new
nonworking grub disks.

Maybe grub install over lilo behaves differently than grub install onto a
disk with initially no bootloader ??

(I might give QEMU a go, maybe there is some way to debug GRUB from
inside there...?)

 - Jan



