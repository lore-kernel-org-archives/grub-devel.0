Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MmBup-0007HQ-5B
	for mharc-grub-devel@gnu.org; Fri, 11 Sep 2009 15:36:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MmBuo-0007FH-EN
	for grub-devel@gnu.org; Fri, 11 Sep 2009 15:36:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MmBuj-000714-Fz
	for grub-devel@gnu.org; Fri, 11 Sep 2009 15:36:13 -0400
Received: from [199.232.76.173] (port=57962 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MmBuj-00070i-By
	for grub-devel@gnu.org; Fri, 11 Sep 2009 15:36:09 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:50158)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MmBui-0008Ab-Mm
	for grub-devel@gnu.org; Fri, 11 Sep 2009 15:36:09 -0400
Received: from [85.180.45.9] (e180045009.adsl.alicedsl.de [85.180.45.9])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MKv1o-1MmBuh1wFD-000HR4; Fri, 11 Sep 2009 21:36:07 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <168a4c780909111215w79f2518cr8f9dbd85436e84e1@mail.gmail.com>
References: <168a4c780909111215w79f2518cr8f9dbd85436e84e1@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Fri, 11 Sep 2009 21:36:04 +0200
Message-Id: <1252697764.2881.14.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.92 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18hlmPx4VXU+SVkfdj5Dcq0WmzJI5aK/Tyrr6y
	s36Hhcy5ThvA3i1Fpz44EHY0Vu7NB7memhuR4DKYcFnU/Kog55
	FI7f8UOyODwiU7mb2ciOQ==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Upgrade bug: Misconfiguration of menu.lst in test stage of .97
 to  GRUB 2 upgrade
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
X-List-Received-Date: Fri, 11 Sep 2009 19:36:14 -0000

Am Freitag, den 11.09.2009, 14:15 -0500 schrieb Christopher Whaley:
> Ubuntu 9.04, kernel 2.6.28.15
> Performing GRUB upgrade with debian installer
> 
> Hey Guys,
> 
> Pardon me if I'm off on the format of this message  -new to mailing
> lists.
> 
> I performed an upgrade from GRUB v. 97 to GRUB 2 today and was
> initially stymied by an error the install program made in editing my
> original menu.lst.
> 
> After successfully running:
> 
> "sudo apt-get install grub2"
> 
> from a terminal and ignoring the prompt to make changes to the "kopt"
> section (in the installer, the field meant to show my current setting
> was blank - I assumed that leaving it blank and hitting enter would
> cause the installer to use current UUID settings),
> 
> I rebooted the machine and attempted to boot boot through the
> chainloader to the GRUB2 image and (after restart) to windows. I also
> attempted to boot from what appeared to be my old item entries for my
> current install of ubuntu. All attempts were unsuccessful
> 
> I was informed that the partitions or files did not exist.
> 
> in the menu item "Chainload into GRUB 2" I entered the editing screen
> and replaced the UUID with the drive number (hd0.4) on the "root" line
> and in the "root=" section of the "kernel" line.
> 
> That did the trick, allowing me to use the GRUB2 image to successfully
> enter and boot from the GRUB2 menu.
> 
> After booting into linux, I ran "sudo upgrade-from-boot-legacy" and
> had no trouble booting with the GRUB2 boot loader on subsequent boots.
> 
> I'm assuming that the installer added the UUIDs incorrectly into the
> modified menu.lst - maybe the script failed to add "UUID=" to the
> string before adding it to the "root" line of the boot items?
> 
> This is how that menu item looks in my modified menu.lst file (actual
> UUID obscured):
> 
> title        Chainload into GRUB 2
> root        XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX
> kernel        /boot/grub/core.img
> 
> The UUID in that section of the modified menu.lst file does match the
> UUID of the partition holding the GRUB .97 files.
> 
> Hope that helps you guys work out the kinks before people start
> migrating from ubuntu 9.04 to 9.10.
> I think you guys have a great product and am looking forward to
> exploring the capabilities of this latest version.
> 

Wrong mailinglist.
This is (well was) an Ubuntu specific bug.
This has been fixed in karmic and I think it should be also fixed in
jaunty.


-- 
Felix Zielcke
Proud Debian Maintainer



