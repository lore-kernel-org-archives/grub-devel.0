Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BRDMp-0005Ew-OH
	for mharc-grub-devel@gnu.org; Fri, 21 May 2004 12:59:31 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BRDMn-0005EK-By
	for grub-devel@gnu.org; Fri, 21 May 2004 12:59:29 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BRDMG-00054N-7l
	for grub-devel@gnu.org; Fri, 21 May 2004 12:59:28 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BRDMF-000546-JO
	for grub-devel@gnu.org; Fri, 21 May 2004 12:58:55 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 27BD8887D; Fri, 21 May 2004 18:57:58 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 07281-06; Fri, 21 May 2004 18:57:54 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 268EF8E8A; Fri, 21 May 2004 18:18:50 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id A2892C04C; Fri, 21 May 2004 17:18:48 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: Jotinha <jaimedias@paralelo27.com.br>
References: <2bf1806a490d95dbb267036a1c833f8c@200.162.240.13>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 21 May 2004 18:21:13 +0200
In-Reply-To: <2bf1806a490d95dbb267036a1c833f8c@200.162.240.13>
	(jaimedias@paralelo27.com.br's
	message of "Fri, 21 May 2004 07:08:18 -0300")
Message-ID: <873c5t7nuu.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Amiga FFS
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 21 May 2004 16:59:29 -0000

> i didnt get any response of you about your opinion on the project
> www.aros.org anyway as i said before they are using a hacked grub1 to
> support amiga-ffs and rdb-partition.

Well, I told you that I was willing to implement affs and rdb
partition support for GRUB 2.  It will not happens immediately, but I
will do so eventually.

> linux kernel had for sometime a-ffs support, and do have rdb support, so i
> think we have enough resources

I'm not worried about that.

> AROS is supposed to be multiplataform (x86, ppc and m68k), but now it only
> works native on x86, there is also sfs and a-ffs2 (amigaos4 and morphos on
> ppc arch), but i had no info about those. (if you want i could try to get
> some)

Documentation will make my life easier and an implementation more
likely.  I don't even know what sfs and affs2 are, so I need to do
some reading about that.

> if you like the idea is also possible to make changes on the aros boot
> design to meet better some grub2 specification. (any ideia!?!?)

Currently there is only multiboot support, it is in Legacy GRUB and
you can use that already.  It is only usable on the PC.  I will work
on making it portable.

> i think the AROS team also could help about the hardware specification of
> the  M68K port of grub2, even without a M68K port of AROS itself. (little
> darkness humor   dont have a 68k port of it) =o)

Ok, that would be useful.  Please understand I will not work on this
right away, so I will get back to you on this.

> On other hand, i would like to know if grub2 is stable enough to be the
> default boo-loader of AROS. (or if not be the deault, to be usefull for beta
> testing)

Not at the moment.  At the moment you can better use Legacy GRUB until
GRUB 2 has more features.  At the moment it can't even do whatever
Legacy GRUB can do.

> If you need anything about a-ffs, rdb partitions, M68K specs, aros or
> relateds, please let me know that i will try to help!

I will let you know.  Thanks for the offer.

> PS1: you answer me in private messenger, should i use the list or your
> email?

Last time I sent a wide reply.  Perhaps something went wrong?

> PS2: is grub2 allready supporting splash-boot-images?

No, not yet.  But that will go into GRUB 2.

Thanks,
Marco



