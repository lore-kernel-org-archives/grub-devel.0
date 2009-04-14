Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtduZ-0004BG-1e
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 04:22:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtduW-0004B9-AO
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:22:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtduQ-0004AU-Sa
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:22:27 -0400
Received: from [199.232.76.173] (port=42201 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtduQ-0004AP-Gh
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:22:22 -0400
Received: from asmtpout017.mac.com ([17.148.16.92]:34247)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <drewsta@mac.com>) id 1LtduQ-0003LP-6I
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:22:22 -0400
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Received: from drewsta.home ([98.112.63.147])
	by asmtp017.mac.com (Sun Java(tm) System Messaging Server 6.3-8.01
	(built Dec
	16 2008; 32bit)) with ESMTPSA id <0KI3009F60L66H50@asmtp017.mac.com> for
	grub-devel@gnu.org; Tue, 14 Apr 2009 01:22:19 -0700 (PDT)
Message-id: <63BFAF74-73DE-4AB9-9243-FB54293863C8@mac.com>
From: Drew Rosen <drewsta@mac.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-reply-to: <fd8d61830903180622w622c5892wf92ad2d7de73ad00@mail.gmail.com>
Date: Tue, 14 Apr 2009 01:22:18 -0700
References: <fd8d61830903180608l2ad4b32ag8122fbc748c64515@mail.gmail.com>
	<fd8d61830903180622w622c5892wf92ad2d7de73ad00@mail.gmail.com>
X-Mailer: Apple Mail (2.930.3)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: multiboot module in grub2 --with-platform=efi --target=i386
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
X-List-Received-Date: Tue, 14 Apr 2009 08:22:28 -0000

Hi Uzer Cheg.

Any progress on the Xserve?


On Mar 18, 2009, at 6:22 AM, uzer cheg wrote:

> Dear all,
>
> I'm trying to run Xen Dom0 kernel on my Xserve.
> As I see I need Grub's entry like this:
>
> menuentry "Xen 3.3 unstable -i386
> {
>   search --set /boot/xen-3.3.gz
>   multiboot /boot/xen-3.3.gz
>   module /boot/vmlinuz-2.6.29-rc8-tip root=LABEL=/ ro console=tty0
>   module /boot/initrd-2.6.29-rc8-tip.img
> }
>
> I just downloaded from svn latest grub2 (revision 2032) and tried to  
> build it.
> # cd grub2
> # ./configure --with-platform=efi --target=i386
> # make
> # ./grub-mkimage -d . -o grub.efi apple appleldr boot cat chain
> configfile cpio date ext2 echo fat gpt help hexdump hfs hfsplus
> iso9660 linux ls normal pc reboot reiserfs scsi search sleep xfs
> multiboot module
>
> I got error message
> # grub-mkimage: error: cannot stat ./multiboot.mod
>
> I think that make did not build multiboot.mod for efi.
> Help me please.
> Tell me please how to enable multiboot and module support in efi  
> grub2?
>
> Thank you in advance.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



