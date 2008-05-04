Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JsgdS-0007PX-HR
	for mharc-grub-devel@gnu.org; Sun, 04 May 2008 12:00:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JsgdP-0007MU-SX
	for grub-devel@gnu.org; Sun, 04 May 2008 12:00:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JsgdO-0007Kl-AK
	for grub-devel@gnu.org; Sun, 04 May 2008 12:00:18 -0400
Received: from [199.232.76.173] (port=52331 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JsgdO-0007Ke-0Q
	for grub-devel@gnu.org; Sun, 04 May 2008 12:00:18 -0400
Received: from ti-out-0910.google.com ([209.85.142.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JsgdN-0003QB-T5
	for grub-devel@gnu.org; Sun, 04 May 2008 12:00:18 -0400
Received: by ti-out-0910.google.com with SMTP id u5so407860tia.10
	for <grub-devel@gnu.org>; Sun, 04 May 2008 09:00:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=2n9u0mwSaP4LXZ3SFr7d0s2zelMZbyWwrpZgoJZSQcY=;
	b=QtpbtHW8RWQuBVDBBm2x7XFBmwz1MTDTGhfnCEpsE+bGQXtfvG0ebxbKZaQUI00e+FIHR/R5v7z9BpIazySMM5pBR12QB4adMnak5aqsbjaW0N4KH5iIZ8kNdNbivvIi6vjHJM/YvpjbXh++uXWvpfty62pIzVRR215rVUKMMh8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=q6vmxoXJqxz5wnEvgRFCiB8UENzSKPvaHzHrHXJIcT22WqZ6Vo7NRlGyXII68c+7nQOVAnGmEhSBb3jiqm6CRLcgy6MxfzkTzWqoia40ocVbzOezVLYJQjHQwafzJgExOcGTDHruR9Od7b8Akrd+JcXv8wG5UeN898gei0JJsdI=
Received: by 10.110.90.9 with SMTP id n9mr175183tib.53.1209916814618;
	Sun, 04 May 2008 09:00:14 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 4 May 2008 09:00:14 -0700 (PDT)
Message-ID: <ca0f59980805040900s291b9799n1d5888b8559df9fc@mail.gmail.com>
Date: Mon, 5 May 2008 00:00:14 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <alpine.LNX.1.00.0805040700050.2453@x9.ybpnyarg>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <alpine.LNX.1.00.0805040700050.2453@x9.ybpnyarg>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Booting a floppy disk image?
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
X-List-Received-Date: Sun, 04 May 2008 16:00:20 -0000

On Sun, May 4, 2008 at 10:16 PM, walt <wa1ter@myrealbox.com> wrote:
> I'm now using grub4dos to boot a floppy DOS image like this:
>
>  map --mem (hd0,0)/floppy.img (fd0)
>  map --hook
>  chainloader (fd0)+1
>  rootnoverify (fd0)
>
>  I'd like to switch to grub2 but so far I can't get it to
>  boot the same image.  I've tried two methods:
>
>  loopback fd1 (hd0,1)/floppy.img
>  set root=fd1
>  chainloader (fd1)+1
>
>  or:
>
>  chainloader (hd0,1)/floppy.img
>
>  Both methods give the same result:  a typical DOS
>  "missing system, hit any key to reboot" error, but
>  hitting any key does nothing and I have to do a hard
>  reset to reboot.  (BTW, I see the floppy disk drive
>  light come on during the boot.  Should this happen
>  when trying to boot a floppy image?)
>
>  What am I doing wrong?

GRUB2 doesn't support int 13 emulation yet. However, you can use
memdisk from the syslinux package to archive similar result:

linux (hd0,1)/memdisk
initrd (hd0,1)/floppy.img

-- 
Bean


