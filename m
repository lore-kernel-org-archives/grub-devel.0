Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKtNm-0002hY-W8
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2008 07:16:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKtNk-0002hG-2I
	for grub-devel@gnu.org; Mon, 21 Jul 2008 07:16:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKtNh-0002h4-Si
	for grub-devel@gnu.org; Mon, 21 Jul 2008 07:16:42 -0400
Received: from [199.232.76.173] (port=50372 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKtNh-0002h1-N3
	for grub-devel@gnu.org; Mon, 21 Jul 2008 07:16:41 -0400
Received: from mailout11.t-online.de ([194.25.134.85]:41596)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1KKtNh-0007u4-9z
	for grub-devel@gnu.org; Mon, 21 Jul 2008 07:16:41 -0400
Received: from fwd35.aul.t-online.de by mailout11.sul.t-online.de with smtp 
	id 1KKtNf-0002T9-02; Mon, 21 Jul 2008 13:16:39 +0200
Received: from localhost
	(TQ6hcwZUohQKRoU8rumScsfA2ZZ9nwfFK8NqMZS9dYgMBb1BguUbOnRJgygLzWfQDY@[172.20.101.250])
	by fwd35.aul.t-online.de
	with esmtp id 1KKtNR-1LpROi0; Mon, 21 Jul 2008 13:16:25 +0200
MIME-Version: 1.0
In-Reply-To: <1216638178.8334.153.camel@localhost>
References: <4883A568.10709@t-online.de>
	<ca0f59980807210002v479176bcm363e11aa52454f56@mail.gmail.com>
	<ca0f59980807210025y21fa51dbjcadddb6a1d48fc29@mail.gmail.com>
	<1KKshv-1kdy2C0@fwd33.aul.t-online.de>
	<1216638178.8334.153.camel@localhost>
Date: Mon, 21 Jul 2008 13:16:25 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-2-9
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 8bit
Message-ID: <1KKtNR-1LpROi0@fwd35.aul.t-online.de>
X-ID: TQ6hcwZUohQKRoU8rumScsfA2ZZ9nwfFK8NqMZS9dYgMBb1BguUbOnRJgygLzWfQDY@t-dialin.net
X-TOI-MSGID: ff274111-dd21-46a2-b5bc-62cb1b6d80c1
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Kernel fixes for Cygwin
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
X-List-Received-Date: Mon, 21 Jul 2008 11:16:44 -0000

Javier Martín wrote:
> El lun, 21-07-2008 a las 12:33 +0200, Christian Franke escribió:
> > Bean wrote:
> > > BTW, if you have time, you can consider writing a tool that
> > > convert pe to elf directly, thus avoiding objcopy altogether. This
> > > shouldn't be too difficult, you can take a look at
> > > util/i386/efi/grub-mkimage.c, which does exactly the opposite,
> > > converting elf to pe32.
> > > 
> > 
> > due to the complexity of PE, a stand-alone converter may likely be
> > larger than the ~680 LoC converter I already offered here.
> Why do we even consider a PE->ELF converter? I think the easier way to
> go would have the people building GRUB in cygwin (not exactly newbies)
> to have an i386-pc-elf "cross compiler" built first, then use that for
> the bootloader programs and the normal gcc for tools. Even a "naked"
> (i.e. libraryless) cross compiler would work, since the bootloader
> part of GRUB is does not need libs (in C terminology, it's
> "freestanding").
> That way, we are free from "objcopy bugs" or "BFD design limitations".
> 

Yes, but this is not yet possible for the grub2 package in the Cygwin
distro, see:
http://lists.gnu.org/archive/html/grub-devel/2008-07/msg00263.html

Christian





