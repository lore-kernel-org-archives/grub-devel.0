Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LnBKa-0001o0-7O
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2009 08:38:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LnBKY-0001ls-Er
	for grub-devel@gnu.org; Fri, 27 Mar 2009 08:38:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LnBKS-0001ex-SA
	for grub-devel@gnu.org; Fri, 27 Mar 2009 08:38:37 -0400
Received: from [199.232.76.173] (port=57044 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LnBKS-0001eu-Pb
	for grub-devel@gnu.org; Fri, 27 Mar 2009 08:38:32 -0400
Received: from io.pong.be ([208.94.48.42]:42286)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <ward@gnu.org>) id 1LnBKS-0000tZ-1I
	for grub-devel@gnu.org; Fri, 27 Mar 2009 08:38:32 -0400
Received: from 207-172-212-131.c3-0.smr-ubr1.sbo-smr.ma.static.cable.rcn.com
	([207.172.212.131]:40058 helo=countzero.vandewege.net)
	by io.pong.be with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <ward@gnu.org>) id 1LnBKR-0006hf-8w
	for grub-devel@gnu.org; Fri, 27 Mar 2009 08:38:31 -0400
Date: Fri, 27 Mar 2009 08:38:34 -0400
From: Ward Vandewege <ward@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090327123834.GA467@localdomain>
References: <20090324200713.GA15132@localdomain> <1238128961.21597.1.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1238128961.21597.1.camel@mj>
X-URL: http://pong.be/
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by io.pong.be: Error: This connection is not (no
	longer?) in the cache.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Fri, 27 Mar 2009 12:38:39 -0000

On Fri, Mar 27, 2009 at 12:42:41AM -0400, Pavel Roskin wrote:
> On Tue, 2009-03-24 at 16:07 -0400, Ward Vandewege wrote:
> > I've built grub2 from source (r2045). My modules list is:
> > 
> > MODULES="minicmd normal ls cat help ext2 iso9660 reiserfs xfs fat pc gpt ata
> > serial memdisk multiboot linux configfile search tar"
> > 
> > but when booting a multiboot xen kernel I get
> > 
> >  unknown command 'boot'
> > 
> > My grub stanza is:
> > 
> >   menuentry "Xen 3.1.4" {
> >     set root=(ata0,1)
> >     multiboot /boot/xen-3.gz no-real-mode com1=115200,8n1 console=com1,vga
> >     module /boot/vmlinuz-2.6.18.8-xen root=/dev/hda1 ro console=tty0 console=ttyS0,115200n8
> >     module  /boot/initrd.img-2.6.18.8-xen
> >   }
> > 
> > Am I missing a module, or is the order wrong?
> 
> Perhaps you have the bogus "boot" command elsewhere in grub.cfg.  "boot"
> used to be a module.  You may have stale boot.mod installed.

It works fine with bochs + grub2, with the same grub.cfg.

The grub.cfg file does not have the boot keyword anywhere.

There is no boot.mod file anywhere in my grub2 tree.

Thanks,
Ward.



