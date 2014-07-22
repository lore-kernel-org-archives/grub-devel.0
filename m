Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X9ZRT-0000oT-2O
	for mharc-grub-devel@gnu.org; Tue, 22 Jul 2014 08:45:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45690)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tuxracer@hispeed.ch>) id 1X9ZRL-0000kj-OZ
	for grub-devel@gnu.org; Tue, 22 Jul 2014 08:45:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tuxracer@hispeed.ch>) id 1X9ZRG-0005hF-AP
	for grub-devel@gnu.org; Tue, 22 Jul 2014 08:45:07 -0400
Received: from fep28.mx.upcmail.net ([62.179.121.48]:57269)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tuxracer@hispeed.ch>) id 1X9ZRG-0005dP-19
	for grub-devel@gnu.org; Tue, 22 Jul 2014 08:45:02 -0400
Received: from edge03.upcmail.net ([192.168.13.238]) by viefep28-int.chello.at
	(InterMail vM.8.01.05.05 201-2260-151-110-20120111) with ESMTP
	id <20140722124500.IJEW5444.viefep28-int.chello.at@edge03.upcmail.net>; 
	Tue, 22 Jul 2014 14:45:00 +0200
Received: from viefep32 ([192.168.14.250]) by edge03.upcmail.net with edge
	id VQkz1o01D5PiXJQ03QkzXR; Tue, 22 Jul 2014 14:44:59 +0200
X-SourceIP: 192.168.14.250
Message-ID: <20140722144459.FPQWY.1433.root@viefep32>
Date: Tue, 22 Jul 2014 14:44:59 +0200
From: <tuxracer@hispeed.ch>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Chainloadig from grub2 to isolinux
In-Reply-To: <CAEaD8JP=aDWwzYgNRaeSfO6dn8RjYXAHWFw65c5uPRrmRU=tBw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Priority: 3 (Normal)
Sensitivity: Normal
X-Originating-IP: from 178.82.236.13 by www.upcmail.net;
	Tue, 22 Jul 2014 14:44:59 +0200
X-detected-operating-system: by eggs.gnu.org: Solaris 10
X-Received-From: 62.179.121.48
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Jul 2014 12:45:13 -0000

>If you have concrete change proposals tell so.
>Also you can use easy configs with grub2, you don't have to use all features for a simple setup.

The problem  with grub2 is not that a really simple config does not work. The problem is, that ALL what is a little bit more than a simple config is not or not really good documeted, so it looks like a not understandable black box, with no chance to do anything what it shoud be good for; to manage advanced boot configurations with a REALLY EASY USE so my first proposal is made it easier to use, or give step by step documentation so  that even a dummy can do more than a stupid single boot configuration without running the gauntlet through the net, and yet not find the neccesary answers what to do for case x or y or somewhat else.
I say it again. Made the use of advanced configurations a  lot more easier and better working
A good example is that os-prober is a good idea, that not really works. I have tested it with nearly all linux distros it gives on earth, and i have found out that if i give no boot partition for all systems i have installed it works, but a simple multiboot configuration with a seperated boot partition is impossiple, because the prober fails
My next proposal is that other people also had said
chainloading iso, without the needs of extracting kernel and initrd and loopmounting it 
Simple for the user is the keyword, the goal to reach


---- Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> schrieb:
> On 22 Jul 2014 12:37, <tuxracer@hispeed.ch> wrote:
> >
> > The esentially thing that goes allways forgotten; It gives no way ( or no
> really good documentation) , to chainloading iso files. It is a monster, to
> extract each live.iso then copy the kernel and the initrd, then find out
> the correct parameters and loopmout it. Why not a "real chainload" where it
> is possible to only say there is/are my iso/s
> There is no such thing as an iso chainload. Clarify your terms.
> > Ok os-prober is also "shitty" because it fails in 100%
> Os-prober is not even part of grub. The setup recommended by us is in
> manual.
> > My feeling about grub2 is that it can do extremely a lot of things, but
> not one of it, it can do perfect. The ideas behind  all together are very
> good, but the way to do it is so complex and bad documented that it is not
> really useful. i have allways the feeling one esential principle of
> developing  software was going forgotten by the authors of grub2. The
> "KISS" is missing
> > Keep It Simple and Stupid.
> > This is why i use grub1 for rpoductive use, and grub2 allways only to
> play a little bit with it, and then find out, it is still not final usable
> If you have concrete change proposals tell so.
> Also you can use easy configs with grub2, you don't have to use all
> features for a simple setup.
> >
> >
> > ---- Ben Hildred <42656e@gmail.com> schrieb:
> > > On Mon, Jul 21, 2014 at 3:55 PM, Raif S. Berent <rsb@berentweb.com>
> wrote:
> > >
> > > > <snip>
> > > > > The netboot images work just fine. (including live images)
> > > > Yes, but this is a "minimal image" as I understand and additional
> > > > binaries (for example if you want an lxde desktop) will be downloaded.
> > > > That's fine for a single install, but requires re-download of same
> > > > packages should one aim to install on several systems.
> > > >
> > > > yes,but a local repo takes care of that. (and that repo can be the
> > > contents of the cd)
> > >
> > >
> > > > If there is one, I have not come across a desktop (gnome/kde/lxde)
> live
> > > > image+netboot iso file in the repository.
> > > >
> > > you are right that there are no live+netboot/install images (iso or
> other),
> > > but since grub has great menu capability, you can offer either
> netinstall
> > > or live (which can be created from any iso created by debian live by
> > > extracting the kernel, initrd, cmdline and rootfs (I have done it with a
> > > gparted iso))
> > >
> > >
> > > --
> > > --
> > > Ben Hildred
> > > Automation Support Services
> > > 303 815 6721
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel


