Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EbQ7o-0003zp-LQ
	for mharc-grub-devel@gnu.org; Sun, 13 Nov 2005 17:15:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EbQ7n-0003zV-1P
	for grub-devel@gnu.org; Sun, 13 Nov 2005 17:14:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EbQ7U-0003tf-Ig
	for grub-devel@gnu.org; Sun, 13 Nov 2005 17:14:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EbQ7U-0003tb-D6
	for grub-devel@gnu.org; Sun, 13 Nov 2005 17:14:40 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EbQ7S-0001op-Bl
	for grub-devel@gnu.org; Sun, 13 Nov 2005 17:14:39 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 450608919
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 23:14:22 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 08797-08 for <grub-devel@gnu.org>;
	Sun, 13 Nov 2005 23:14:21 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 4CA9288E0
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 23:14:21 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 13D33C045
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 23:14:21 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87r79kfcn7.fsf@student.han.nl> <21677.1131919301@www36.gmx.net>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 13 Nov 2005 23:14:22 +0100
In-Reply-To: <21677.1131919301@www36.gmx.net> (Alita Friedrichsen's message of
	"Sun, 13 Nov 2005 23:01:41 +0100 (MET)")
Message-ID: <87wtjcdwld.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Multiboot-compliant x84-64 Kernel?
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
X-List-Received-Date: Sun, 13 Nov 2005 22:14:59 -0000

"Alita Friedrichsen" <x-alita@gmx.net> writes:

> Hi Marco!
>
>> You could have a look at the archives of the list.  IIRC there was a
>> patch for 64 bits ELFs that was applied to GRUB 2.  That is for the
>> current multiboot.  Perhaps that's enough for you.
>
> Yes, thanks. But this Patch first is not Multiboot-compliant und secondly
> does not work with GRUB Legacy. I'm searching for way to boot my Kernel with
> a normal GRUB. If there ware a Multiboot Specification that specify that and
> the GRUB, that implement that, would released in the next month, this would
> something defferent, but today there is nothing fixed. So I'm looking for a
> preferably good way to boot my Kernel with the current Multiboot
> Specification.

It was applied by Okuji IIRC, so I assume the patch is multiboot
complaint...  But I didn't read the patch entirely.

If you have questions about GRUB Legacy you should ask on
bug-grub@gnu.org.  This list is about GRUB 2.

--
Marco



