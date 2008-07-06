Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFPrQ-0004hf-K9
	for mharc-grub-devel@gnu.org; Sun, 06 Jul 2008 04:44:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFPrP-0004gr-B0
	for grub-devel@gnu.org; Sun, 06 Jul 2008 04:44:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFPrN-0004fv-By
	for grub-devel@gnu.org; Sun, 06 Jul 2008 04:44:42 -0400
Received: from [199.232.76.173] (port=48701 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFPrN-0004fh-56
	for grub-devel@gnu.org; Sun, 06 Jul 2008 04:44:41 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:61167)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KFPrM-0003ei-Ed
	for grub-devel@gnu.org; Sun, 06 Jul 2008 04:44:40 -0400
Received: from fz (e180040031.adsl.alicedsl.de [85.180.40.31])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1KFPrK2S06-0002N7; Sun, 06 Jul 2008 10:44:39 +0200
Message-ID: <79473B66D75541C3BB8B51D9B3C07E9E@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com><093372862DBE4609B5E55A4C604737C8@fz><1215264343.26019.156.camel@localhost><262BB7DC1FC147F1B3D090FC721CCB00@fz>
	<1215281387.26019.165.camel@localhost>
Date: Sun, 6 Jul 2008 10:44:18 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="UTF-8"; reply-type=original
Content-Transfer-Encoding: 8bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX18HC0Inkl+jSr5Z1J3vJvj/jBXTqv5oFNpE4D5
	rLdWSXi3erwqLpy/rY67hH5jNxoYyku1fvi8gXLOuwqDiWrieL
	3PnYB5QK2OVJmW0pDopGHtH+p+cJzHs
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] ext4 extent support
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
X-List-Received-Date: Sun, 06 Jul 2008 08:44:43 -0000



--------------------------------------------------
From: "JavierMartín" <lordhabbit@gmail.com>
Sent: Saturday, July 05, 2008 8:09 PM
To: "The development of GRUB 2" <grub-devel@gnu.org>
Subject: Re: [PATCH] ext4 extent support

> I mean unimplemented in GRUB right now.

Ah yeah of course :)

> IIrc, flex_bg relaxes some of
> the rules governing the location of the metadata block groups or
> something like that, so that they can be placed in "arbitrary"
> locations.
> Uninit_bg allows yet-unused block groups and inode tables to be
> initalized on first use, and saves a lot of time in mkfs (because it
> doesn't have to write all the inode tables) and fsck (because there's
> no
> need to check unused block groups at all).

Yeah I read sth. about these ext4 features before I started to try it out.
But I thought extN on a small new created filesystem with no deleted files 
works like
inode/block 0 to x is used and x+1 to end is unused so it shouldn't make a 
difference with uninit_bg enabled or not
GRUB wouldn't get to these unused inodes/blocks
Seems like there's still much I could learn :)


Oh and by the way
http://tytso.livejournal.com/57492.html
The ext4 developer is now using ext4 as primary fs on his notebook
and he says it should be in a few weeks ready to be used for production data
So seems like not a bad Idea to think about ext4 support in GRUB :)
I only had problems with 2.6.25 Kernel. Since I switched from that one to 
2.6.26-rc7 ext4 worked fine
But I only use it in a VMware test system which isn't used much 



