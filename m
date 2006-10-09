Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GX19E-0008Ke-0b
	for mharc-grub-devel@gnu.org; Mon, 09 Oct 2006 15:50:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GX19C-0008KN-LT
	for grub-devel@gnu.org; Mon, 09 Oct 2006 15:50:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GX197-0008Io-VL
	for grub-devel@gnu.org; Mon, 09 Oct 2006 15:50:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GX197-0008Il-Ph
	for grub-devel@gnu.org; Mon, 09 Oct 2006 15:50:41 -0400
Received: from [66.111.4.25] (helo=out1.smtp.messagingengine.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GX1Gj-0008RI-Sd
	for grub-devel@gnu.org; Mon, 09 Oct 2006 15:58:34 -0400
Received: from db2.internal (db2.internal [10.202.2.12])
	by frontend1.messagingengine.com (Postfix) with ESMTP id F2163DB2271
	for <grub-devel@gnu.org>; Mon,  9 Oct 2006 15:50:32 -0400 (EDT)
Received: from heartbeat2.messagingengine.com ([10.202.2.161])
	by db2.internal (MEProxy); Mon, 09 Oct 2006 15:50:35 -0400
X-Sasl-enc: 21ObBoj3PAQdLXS0C68HeBJ4skc7O+33C4I9TmbGoMYw 1160423435
Received: from basalt.austin.ibm.com (bi01p1.co.us.ibm.com [32.97.110.142])
	by mail.messagingengine.com (Postfix) with ESMTP id 3F7221FF2
	for <grub-devel@gnu.org>; Mon,  9 Oct 2006 15:50:35 -0400 (EDT)
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200610011618.31530.subdino2004@yahoo.fr>
References: <200610011618.31530.subdino2004@yahoo.fr>
Content-Type: text/plain
Date: Mon, 09 Oct 2006 14:50:31 -0500
Message-Id: <1160423432.30482.53.camel@basalt.austin.ibm.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: Reiserfs v3 support for grub 2 (alpha version)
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
X-List-Received-Date: Mon, 09 Oct 2006 19:50:46 -0000

Thanks for sending this out Vincent!

I had an opportunity to test it. It works well enough to mount a
filesystem, but unfortunately beyond that it was rather flaky:
        grub> ls -l (disk,3)/boot
        DIR         symtypes-2.6.16.21-0.8-ppc64.gz/
        DIR         vmlinux-2.6.16.21-0.8-ppc64/
        DIR         symsets-2.6.16.21-0.8-ppc64.tar.gz/
        7235441179746107399vmlinux
        DIR         symvers-2.6.16.21-0.8-ppc64.gz/
        
        grub> ls -l (disk,3)/boot/vmlinux-2.6.16.21-0.8-ppc64/
        error: file not found
        grub> ls -l (disk,3)/boot/vmlinux-2.6.16.21-0.8-ppc64
        DIR         ftp/
        DIR         www/
        
        grub> ls -l (disk,3)/boot/vmlinux
        error: not a regular file
        grub> ls -l (disk,3)/boot/vmlinux/
        DIR         gnome/

-Hollis

On Sun, 2006-10-01 at 16:18 +0200, Vincent Pelletier wrote:
> Here is attached the latest working version of reiserfs handling.
> 
> What it does :
> - Recognises the partition type
> - Read the partition label (needs confirmation of the label position)
> - List directory content (see limitations)
> - Read file content (see limitations)
> 
> Limitations :
> - Item (file & dir) size limited to one indirection block. Readable size is a 
> bit less than number_of_contiguous_indirect_pointers * block_size, which 
> means at most 16MB on a 8192 bytes/block reiserfs, 4MB on a 4096 bytes/block, 
> etc.
> - No symlink support : although the symlinks can be read, they are read as a 
> text file containing a path, nothing more.
> - No journal playback
> - Alpha version : will potentially leak memory, be slow, not suitable for your 
> needs, not tested with all kinds of reiserfs options & versions... Play 
> with^W^WUse it at your own risks - risks which should be limited to wasting 
> time because no write is ever done to the partition, of course. 
> 
> Ah, and it's not always 80-columns wordwrapped, other than that the coding 
> style should be respected. This will be fixed in the final version.
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



