Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LmCu7-0005B6-PZ
	for mharc-grub-devel@gnu.org; Tue, 24 Mar 2009 16:07:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LmCu5-0005A2-4y
	for grub-devel@gnu.org; Tue, 24 Mar 2009 16:07:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LmCu0-00057q-A1
	for grub-devel@gnu.org; Tue, 24 Mar 2009 16:07:16 -0400
Received: from [199.232.76.173] (port=52831 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LmCu0-00057g-0j
	for grub-devel@gnu.org; Tue, 24 Mar 2009 16:07:12 -0400
Received: from io.pong.be ([208.94.48.42]:56037)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <ward@gnu.org>) id 1LmCtz-0004nR-Is
	for grub-devel@gnu.org; Tue, 24 Mar 2009 16:07:11 -0400
Received: from terminus-est.gnu.org ([66.92.78.210]:46038
	helo=countzero.vandewege.net)
	by io.pong.be with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <ward@gnu.org>) id 1LmCtz-0007aD-1Q
	for grub-devel@gnu.org; Tue, 24 Mar 2009 16:07:11 -0400
Date: Tue, 24 Mar 2009 16:07:13 -0400
From: Ward Vandewege <ward@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20090324200713.GA15132@localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-message-flag: Outlook (Express) is an extremely dangerous program that
	will get you all sorts of nasty viruses.
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by io.pong.be: Error: This connection is not (no
	longer?) in the cache.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: unknown command 'boot' with coreboot/grub2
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
X-List-Received-Date: Tue, 24 Mar 2009 20:07:17 -0000

I've built grub2 from source (r2045). My modules list is:

MODULES="minicmd normal ls cat help ext2 iso9660 reiserfs xfs fat pc gpt ata
serial memdisk multiboot linux configfile search tar"

but when booting a multiboot xen kernel I get

 unknown command 'boot'

My grub stanza is:

  menuentry "Xen 3.1.4" {
    set root=(ata0,1)
    multiboot /boot/xen-3.gz no-real-mode com1=115200,8n1 console=com1,vga
    module /boot/vmlinuz-2.6.18.8-xen root=/dev/hda1 ro console=tty0 console=ttyS0,115200n8
    module  /boot/initrd.img-2.6.18.8-xen
  }

Am I missing a module, or is the order wrong?

Thanks,
Ward.

-- 
Ward Vandewege <ward@fsf.org>
Free Software Foundation - Senior Systems Administrator


