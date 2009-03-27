Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ln3u8-0004gw-P9
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2009 00:42:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ln3u6-0004go-CS
	for grub-devel@gnu.org; Fri, 27 Mar 2009 00:42:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ln3u1-0004gY-1D
	for grub-devel@gnu.org; Fri, 27 Mar 2009 00:42:49 -0400
Received: from [199.232.76.173] (port=35531 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ln3u0-0004gV-S8
	for grub-devel@gnu.org; Fri, 27 Mar 2009 00:42:44 -0400
Received: from c60.cesmail.net ([216.154.195.49]:27551)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Ln3u0-0003mi-GB
	for grub-devel@gnu.org; Fri, 27 Mar 2009 00:42:44 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 27 Mar 2009 00:42:44 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 37D8634C6A
	for <grub-devel@gnu.org>; Fri, 27 Mar 2009 00:43:17 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090324200713.GA15132@localdomain>
References: <20090324200713.GA15132@localdomain>
Content-Type: text/plain
Date: Fri, 27 Mar 2009 00:42:41 -0400
Message-Id: <1238128961.21597.1.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: unknown command 'boot' with coreboot/grub2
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
X-List-Received-Date: Fri, 27 Mar 2009 04:42:50 -0000

On Tue, 2009-03-24 at 16:07 -0400, Ward Vandewege wrote:
> I've built grub2 from source (r2045). My modules list is:
> 
> MODULES="minicmd normal ls cat help ext2 iso9660 reiserfs xfs fat pc gpt ata
> serial memdisk multiboot linux configfile search tar"
> 
> but when booting a multiboot xen kernel I get
> 
>  unknown command 'boot'
> 
> My grub stanza is:
> 
>   menuentry "Xen 3.1.4" {
>     set root=(ata0,1)
>     multiboot /boot/xen-3.gz no-real-mode com1=115200,8n1 console=com1,vga
>     module /boot/vmlinuz-2.6.18.8-xen root=/dev/hda1 ro console=tty0 console=ttyS0,115200n8
>     module  /boot/initrd.img-2.6.18.8-xen
>   }
> 
> Am I missing a module, or is the order wrong?

Perhaps you have the bogus "boot" command elsewhere in grub.cfg.  "boot"
used to be a module.  You may have stale boot.mod installed.

-- 
Regards,
Pavel Roskin


