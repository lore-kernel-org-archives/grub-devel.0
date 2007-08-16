Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ILo4M-0007uR-3U
	for mharc-grub-devel@gnu.org; Thu, 16 Aug 2007 18:43:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ILo4I-0007pq-JR
	for grub-devel@gnu.org; Thu, 16 Aug 2007 18:43:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ILo4F-0007nP-Gm
	for grub-devel@gnu.org; Thu, 16 Aug 2007 18:43:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ILo4F-0007nK-Ce
	for grub-devel@gnu.org; Thu, 16 Aug 2007 18:43:51 -0400
Received: from nf-out-0910.google.com ([64.233.182.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1ILo4F-00046P-1G
	for grub-devel@gnu.org; Thu, 16 Aug 2007 18:43:51 -0400
Received: by nf-out-0910.google.com with SMTP id f5so257851nfh
	for <grub-devel@gnu.org>; Thu, 16 Aug 2007 15:43:47 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=TVREbE6tMzMM3x9KwLzV6Ouwb1KwXwNA1rDnJBHhvBUX3C3iCwLL0a+kir0/acFI+mLNjtW8GYAV37fH2ZsCIxJrNcL3bj7WdcV8TlBSaUuoOJjpNUqV/9m2UunZz76dGYvg3RKY/4wtMV2ZsP8KDn+jthodlQ2nbKVOpZzjZiM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=oC+Z8K3m22FyYrxePHie4+8ir8gC+Yl13NsQ2CVfGhKQOtjr2KnrdLDVz1KHUkYUhPSe/czv7AXv9iDIw99P/wnK8/ZW+AbB+SDenJuGGuwKWA3uzU4rBCmCnksL2ctRoOfxA7V6maAsXB2jLn4GZ6GCH4IZg0ogdDrMeFAKEzY=
Received: by 10.86.91.9 with SMTP id o9mr1618594fgb.1187304227222;
	Thu, 16 Aug 2007 15:43:47 -0700 (PDT)
Received: by 10.86.91.3 with HTTP; Thu, 16 Aug 2007 15:43:47 -0700 (PDT)
Message-ID: <8c0c43de0708161543t3afdf3f3ldfcc1ba02c306cf9@mail.gmail.com>
Date: Thu, 16 Aug 2007 18:43:47 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87vebf87cg.wl@dekkers.cx>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0708120914i6e759dbar83f286e826f02a48@mail.gmail.com>
	<87bqdb5o4s.fsf@xs4all.nl>
	<8c0c43de0708131144y7bc5c627m16811695945a1818@mail.gmail.com>
	<8c0c43de0708131740j60a74092q436f5e73a7ea91a9@mail.gmail.com>
	<873ayl177k.wl@dekkers.cx>
	<8c0c43de0708150654u21f814eeg23bec50ef204d2b5@mail.gmail.com>
	<87vebf87cg.wl@dekkers.cx>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: Using GRUB2 for booting from CD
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
X-List-Received-Date: Thu, 16 Aug 2007 22:43:55 -0000

On 16/08/07, Jeroen Dekkers <jeroen@vrijschrift.org> wrote:
>
> Why are you using CHS and not LBA?

The get diskinfo int13 extension will return a grub_biosdisk_drp
structure which contains the c/h/s values along with the total number
of sectors...

On my PC it looks like the drive number is different, I'm going to try
to find the right drive number and query it to see what kind of
response I get.

Basically the problem that happens is that the size of the CD is not
read correctly, so at the kern/disk.c layer the reads are not even
attempted because they "look" out of range, thus causing the iso9660
detection to fail.

I'll also try to fake the size of the CD to see if that helps...


-- 
Alex Roman <alex.roman@gmail.com>


