Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HoD3H-0002tZ-RQ
	for mharc-grub-devel@gnu.org; Wed, 16 May 2007 02:31:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HoD3F-0002tO-Ta
	for grub-devel@gnu.org; Wed, 16 May 2007 02:31:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HoD3D-0002tC-GR
	for grub-devel@gnu.org; Wed, 16 May 2007 02:31:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HoD3D-0002t9-Av
	for grub-devel@gnu.org; Wed, 16 May 2007 02:31:55 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HoCvE-0007iH-Ej
	for grub-devel@gnu.org; Wed, 16 May 2007 02:23:41 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HoCv7-0005Ze-U8
	for grub-devel@gnu.org; Wed, 16 May 2007 08:23:34 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HoCwu-0005yH-Hz
	for grub-devel@gnu.org; Wed, 16 May 2007 08:25:24 +0200
Date: Wed, 16 May 2007 08:25:24 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070516062524.GB22567@aragorn>
References: <20070511160314.GA30111@aragorn>
	<200705152216.11272.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200705152216.11272.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: [PATCH] grub-install for EFI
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
X-List-Received-Date: Wed, 16 May 2007 06:31:58 -0000

On Tue, May 15, 2007 at 10:16:11PM +0200, Yoshinori K. Okuji wrote:
> On Friday 11 May 2007 18:03, Robert Millan wrote:
> > Please have a look at this patch that adds grub-install for EFI and tell me
> > what you think.  I have some doubts/comments myself, and I'll reply to my
> > own message to use the patch context.
> 
> In my opinion, grub-install is not very useful without grub-setup.

It saves a pair of things to the user (figuring out which modules are needed,
and what to do with the resulting grub.efi image).  From Debian POV, it's very
important so that grub installs can be automated from debian-installer (without
duplicating code, that is).

> As I 
> haven't reverse-engineered "bless" yet, I don't know how to implement it. I 
> guess it just modifies some bytes in a superblock or somewhere, though.

What is bless needed for?  In my environment (Debian GNU/Linux on a qemu
sandbox with EFI firmware), it was not necessary to get grub.efi booting
(although later it had issues accessing filesystems other than the EFI
partition, but I suppose this might be a qemu/firmware bug).

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


