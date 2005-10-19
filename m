Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ES76e-0004NU-RW
	for mharc-grub-devel@gnu.org; Wed, 19 Oct 2005 02:07:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ES76b-0004N0-Ec
	for grub-devel@gnu.org; Wed, 19 Oct 2005 02:07:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ES76Y-0004MX-Qb
	for grub-devel@gnu.org; Wed, 19 Oct 2005 02:07:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ES76Y-0004MO-9b
	for grub-devel@gnu.org; Wed, 19 Oct 2005 02:07:14 -0400
Received: from [81.169.145.161] (helo=natfrord.rzone.de)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ES76Y-00048o-18
	for grub-devel@gnu.org; Wed, 19 Oct 2005 02:07:14 -0400
Received: from www.strato-webmail.de (salami.rzone.de [81.169.145.14])
	by post.webmailer.de (8.13.1/8.13.1) with ESMTP id j9J679Xs000162;
	Wed, 19 Oct 2005 08:07:09 +0200 (MEST)
From: jochen@mades.net
To: grub-devel@gnu.org
X-Mailer: STRATO-Webmail.de, powered by PHlyMail OEM, http://phlymail.com
X-Sender-IP: 212.126.201.26
Message-Id: <20051019060709.43E289000A@www.strato-webmail.de>
Date: Wed, 19 Oct 2005 08:07:09 +0200 (CEST)
Subject: AW: USB kernel driver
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
X-List-Received-Date: Wed, 19 Oct 2005 06:07:18 -0000

> > jochen@mades.net writes:
> > 
> > Hi,
> > 
> > > can somebody tell me if it is possible to integrate an USB kernel
> > > driver (f. ex. linux-2.6.0\drivers\usb) into GRUB2 to access USB
> > > devices?
> > >
> > > If possible, it would be great if somebody could tell me what basic
> > > steps I have to do.
> > 
> > I don't think it is possible.  Linux has multitasking, interrupt
> > handing, a drive framework including the required bus drives, etc.
> > 
> > For GRUB we have to write our own drivers, I think.  And besides
that,
> > I don't think it is nice to maintain the glue code.
> 

First of all thanks for your comments!

So it seems to me the only way is to write it our own. Or are there any
more ideas where to "borrow" code from?

Writing a own GRUB USB driver seems to be a complicated task, starting
with the three standards UHCI, EHCI and OHCI.

Furthermore I have no experience with GRUB drivers! Is there any
documentation besides the source code?

Jochen


