Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2tBQ-0000FG-Q9
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2005 12:12:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2tBO-0000ES-Ja
	for grub-devel@gnu.org; Wed, 10 Aug 2005 12:11:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2tBG-0000BQ-Ru
	for grub-devel@gnu.org; Wed, 10 Aug 2005 12:11:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2tBG-0000B8-5l
	for grub-devel@gnu.org; Wed, 10 Aug 2005 12:11:50 -0400
Received: from [64.146.134.43] (helo=localhost.localdomain)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E2tKO-0004tE-53
	for grub-devel@gnu.org; Wed, 10 Aug 2005 12:21:16 -0400
Received: from [9.47.17.61] (bi01p1.co.us.ibm.com [32.97.110.142])
	by localhost.localdomain (Postfix) with ESMTP id F35C66713D
	for <grub-devel@gnu.org>; Wed, 10 Aug 2005 09:06:33 -0700 (PDT)
Message-ID: <42FA2608.80600@mauery.com>
Date: Wed, 10 Aug 2005 09:06:32 -0700
From: Vernon Mauery <vernon-grub@mauery.com>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050331)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200508071939.45278.okuji@enbug.org>
In-Reply-To: <200508071939.45278.okuji@enbug.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: GRUB 1.90 is released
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
X-List-Received-Date: Wed, 10 Aug 2005 16:11:59 -0000

Yoshinori K. Okuji wrote:
> I'm happy to announce the release of GRUB 1.90. This is the first of
> our prereleases leading up to GRUB 2.0. We encourage you to try it, as
> we have done a significant amount of work towards GRUB 2. Note that this 
> release is mainly for developers who are willing to contribute to our 
> project. If you need a working solution immediately, you'd better to stick to 
> GRUB Legacy at the moment.

I am seeing unaligned pointer messages when I use grub2 on /dev/hda2.  If I type 'root (hd0,2)', I get 'unaligned pointer 0x7ff94' and if I type 'insmod (hd0,2)/boot/grub/mulitboot.mod', I get 'unaligned pointer 0x7ff64'.

I downloaded the source, built it and installed it on my hard drive to test it out.  I had an unused partition that contains a fork of my live system, so I figured I could put grub2 on that.  That partition was hda3 (hd0,2).  So I ran grub-install /dev/hda3 and that went okay.  The files showed up in the right spot in /boot/grub.  Then I ran grub-setup "(hd0,2)" which also went fine.  I tried booting the image in bochs and qemu using /dev/hda as the drive for the emulated machine, chainloading from grub-legacy on (hd0) to grub2 on (hd0,2).  I get the grub prompt and all looks fine until I try to do something interesting.  Then I got the above messages.  I tried running on the actual harware rather than the emulator, but that gave the same messages, so I figured I should report them.

--Vernon


