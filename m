Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZ1WW-0005Ua-3f
	for mharc-grub-devel@gnu.org; Thu, 06 Aug 2009 07:52:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZ1WV-0005TK-6g
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:52:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZ1WQ-0005Pq-LK
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:52:42 -0400
Received: from [199.232.76.173] (port=34181 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZ1WQ-0005Pk-Iq
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:52:38 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:61359)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MZ1WP-0000Z2-Rb
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:52:38 -0400
Received: from [85.180.12.79] (e180012079.adsl.alicedsl.de [85.180.12.79])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MKv5w-1MZ1WN3LHt-000bog; Thu, 06 Aug 2009 13:52:35 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
	<d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
	<5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
Content-Type: text/plain
Date: Thu, 06 Aug 2009 13:53:34 +0200
Message-Id: <1249559614.3663.8.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/qRb9go6lnvCxxHutEe/GyN+CRFPBc8ZO0KB1
	R4+fdlu78NL4e7nG7VWOjv5d2YKbcXrWd+6fwHaDmUF5FQUgpT
	kdozObN+LomUyLFWkQwbg==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Thu, 06 Aug 2009 11:52:43 -0000

Am Donnerstag, den 06.08.2009, 17:18 +0530 schrieb J.Bakshi:
> On Thu, Aug 6, 2009 at 4:16 PM, Vladimir 'phcoder'
> Serbinenko<phcoder@gmail.com> wrote:
> >>> It's not an issue. Just bypass the syslinux and boot the kernel you
> >>> want with options you want and initrd you want using linux and initrd
> >>> commands
> >>>> Thanks
> >>>>
> >>
> >> I have done that and here is the menu entry
> >>
> >> ```````````````````
> >> menuentry "gparted"
> >> {
> >> loopback loop (hd0,2)/gparted-live-0.4.5-2.iso
> >> linux (loop)/live/vmlinuz1 union=aufs boot=live noswap noprompt
> >> vga=791 toram ip=frommedia nolocales isofrom=/gparted-live-0.4.5-2.iso
> >> initrd (loop)/live/initrd1.img
> >> }
> >> `````````````````````````
> >>
> >> and grub reports "invalid magic number "  Obviously the
> >> gparted-live-0.4.5-2.iso is located at the second partition of my usb
> >> stick and the file system is reiserfs.  The options with kernel is
> >> collected from the syslinux.cfg file
> >>
> > Are you sure your kernel /live/vmlinuz1 is correct? Check that iso was
> > copied correctly (chacksum)
> >>
> 
> Thanks for your kind guidance.
> The kernel path is correct. But after getting your response, I have
> downloaded the iso again and overwrite the existing one in usb-stick.
> Also check the md5sum and it is correct. And something *NEW* has
> happend this time. No more error like before ( invalid magic number )
> .  Though not sucees yet. Now grub display "Linux-bzimage" and just
> stick there. No further progress.

Try loading the kernel with the old linux loader with linux16 and
initrd16.


-- 
Felix Zielcke
Proud Debian Maintainer



