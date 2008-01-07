Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JBiAt-0003vT-T1
	for mharc-grub-devel@gnu.org; Sun, 06 Jan 2008 21:57:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JBiAr-0003tv-E2
	for grub-devel@gnu.org; Sun, 06 Jan 2008 21:57:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JBiAo-0003s1-QV
	for grub-devel@gnu.org; Sun, 06 Jan 2008 21:57:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JBiAo-0003rq-LV
	for grub-devel@gnu.org; Sun, 06 Jan 2008 21:57:10 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JBiAo-0000kP-73
	for grub-devel@gnu.org; Sun, 06 Jan 2008 21:57:10 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 06 Jan 2008 21:57:10 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 0604B618FE1;
	Sun,  6 Jan 2008 21:57:08 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <BAY114-W28CEF96F3A359CBB4BE1158D4E0@phx.gbl>
References: <BAY114-W28CEF96F3A359CBB4BE1158D4E0@phx.gbl>
Content-Type: text/plain
Date: Sun, 06 Jan 2008 21:57:08 -0500
Message-Id: <1199674628.29011.17.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 (2.12.2-2.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: roger p <rog_per@hotmail.com>
Subject: Re: Problems with GRUB + LVM + RAID-6 in Fedora Core 8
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
X-List-Received-Date: Mon, 07 Jan 2008 02:57:13 -0000

On Sun, 2008-01-06 at 23:40 +0100, roger p wrote:
> I have installed Fedora Core 8 in a machine with 4 disks each 200
> GBytes; sda, sdb, sdc, sdd
> 
> the partitioning is the following:
> 
> md0: /boot     (Raid-0 (2 disks + 2 spare disks))
> md1: /            (RAID-6, (4 disks) + LVM)
> - the LVM has logical volumes:
>   - / for the linux (00)
>   - /home the rest (02)
>   - swap (01)
> 
> When I now start the server it stops without any GRUB menu coming up,
> the error message "GRUB hard disk error" is displayed.
> 
> When I start through the linux rescue it works fine. It reads the hard
> disk and no problem when I do the chroot /mnt/sysimage
> 
> What is the problem? It seems that the hard disk ctructure can not be
> read by GRUB.
> 
> What to do?

This list is only about GRUB 2.  If you have problems with GRUB 1, then
bug-grub@gnu.org is the place to ask.

Whatever version you are using, you shouldn't be using RAID 0 for the
boot partition.  GRUB bootsector would not be able to load the rest of
GRUB from RAID-0.  The whole purpose of the boot partition is to have a
simple partition that the bootloader can understand.

-- 
Regards,
Pavel Roskin


