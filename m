Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUNMD-0008NW-50
	for mharc-grub-devel@gnu.org; Sat, 16 Aug 2008 11:06:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUNMA-0008KW-VK
	for grub-devel@gnu.org; Sat, 16 Aug 2008 11:06:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUNM7-0008Dx-EX
	for grub-devel@gnu.org; Sat, 16 Aug 2008 11:06:18 -0400
Received: from [199.232.76.173] (port=48069 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUNM7-0008Dq-7F
	for grub-devel@gnu.org; Sat, 16 Aug 2008 11:06:15 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:64106)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KUNM6-000486-HO
	for grub-devel@gnu.org; Sat, 16 Aug 2008 11:06:14 -0400
Received: from [85.180.13.198] (e180013198.adsl.alicedsl.de [85.180.13.198])
	by mrelayeu.kundenserver.de (node=mrelayeu6) with ESMTP (Nemesis)
	id 0ML29c-1KUNM52dvK-0001PG; Sat, 16 Aug 2008 17:06:13 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080814175415.GA5614@thorin>
References: <1218555015.1604.6.camel@fz.local> <87ljz1b6gc.fsf@xs4all.nl>
	<1218648926.9951.12.camel@fz.local> <87ljz021w9.fsf@xs4all.nl>
	<1218654844.10474.13.camel@fz.local> <87zlngyszj.fsf@xs4all.nl>
	<1218699584.4065.26.camel@fz.local> <87r68syqeo.fsf@xs4all.nl>
	<20080814175415.GA5614@thorin>
Content-Type: text/plain
Date: Sat, 16 Aug 2008 17:06:18 +0200
Message-Id: <1218899178.4036.3.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/nrRVCuRW78YV3c3HmjSPIjkL5uKEEirc8hf+
	NY3vZdz8kuWrqZIL+B+5jEAkm0ay8kBsI38PM6TMQZ2YReeI07
	e0nPTRkAhWl7K2cg1Fulk6AjbH5uem1
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [RFC] change grub_print_error to use stderr for the utils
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
X-List-Received-Date: Sat, 16 Aug 2008 15:06:19 -0000

Am Donnerstag, den 14.08.2008, 19:54 +0200 schrieb Robert Millan:

> Anyway, please let's not waste time in this discussion.  It's only a matter
> on which patch goes first.  If Bean wants to checkin his code first, then
> it just means we'll need to adjust the raid.c part a bit, and that's all.
> 
This is with the current SVN without any patches except Marco's atap
scsi one.
This is on my real system, i.e. with my 2 SATA RAID 0 disks.

Does it get now clear why I want a discussion about this whole topic?

fz:~# update-grub
        error: out of disk
        error: out of disk
        Updating /boot/grub/grub.cfg ...
        error: out of disk
        error: out of disk
        error: out of disk
        Found Debian background: debian-blueish-wallpaper-640x480.png
        error: out of disk
        error: out of disk
        error: out of disk
        error: out of disk
        Found linux image: /boot/vmlinuz-2.6.26-1-amd64
        Found initrd image: /boot/initrd.img-2.6.26-1-amd64
        error: out of disk
        error: out of disk
        error: out of disk
        error: out of disk
        done
        fz:~# grub-install /dev/sda
        error: out of disk
        error: out of disk
        error: out of disk
        error: out of disk
        error: out of disk
        error: out of disk
        error: out of disk
        Installation finished. No error reported.
        This is the contents of the device map /boot/grub/device.map.
        Check if this is correct or not. If any of the lines is incorrect,
        fix it and re-run the script `grub-install'.
        (hd0)	/dev/hda
        (hd1)	/dev/sda
        (hd2)	/dev/sdb



