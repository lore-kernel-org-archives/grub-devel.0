Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CsOgE-0005OR-5A
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2005 12:04:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CsOaf-0003pQ-On
	for grub-devel@gnu.org; Sat, 22 Jan 2005 11:58:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CsOaX-0003lo-3l
	for grub-devel@gnu.org; Sat, 22 Jan 2005 11:58:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CsOaW-0003e8-UW
	for grub-devel@gnu.org; Sat, 22 Jan 2005 11:58:16 -0500
Received: from [193.65.45.232] (helo=youzen.ext.b2.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CsNzU-0005cK-Bt
	for grub-devel@gnu.org; Sat, 22 Jan 2005 11:20:00 -0500
Received: from cmouse (helo=localhost)
	by youzen.ext.b2.fi with local-esmtp (Exim 3.35 #1 (Debian))
	id 1CsNzO-0004qN-00
	for <grub-devel@gnu.org>; Sat, 22 Jan 2005 18:19:54 +0200
Date: Sat, 22 Jan 2005 18:19:54 +0200 (EET)
From: Aki Tossavainen <cmouse@desteem.org>
X-X-Sender: cmouse@youzen.ext.b2.fi
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200501221618.27972.okuji@enbug.org>
Message-ID: <Pine.LNX.4.58.0501221818460.18471@youzen.ext.b2.fi>
References: <Pine.LNX.4.58.0501121144040.9263@youzen.ext.b2.fi>
	<873bwt7e8g.fsf@marco.marco-g.com> <200501221618.27972.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Sender: Aki Tossavainen <cmouse@youzen.ext.b2.fi>
Subject: Re: Feature suggestion to grub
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
X-List-Received-Date: Sat, 22 Jan 2005 17:04:08 -0000

Um. Sorry, but I seem to be missing something here..
Yes there is failsafe option, but afaik it only affects when the kernel
cannot be booted. What if the kernel panics after it has been started for
example because it cannot mount root fs? How do you tell grub to boot the
next kernel next time?

----------
Aki Tossavainen


On Sat, 22 Jan 2005, Yoshinori K. Okuji wrote:

> On Saturday 22 January 2005 15:03, Marco Gerards wrote:
> > Aki Tossavainen <cmouse@desteem.org> writes:
> > > This is something I've been wondering a while, but would it be
> > > possible to build a "failsafe" system for grub which would work as
> > > follows:
> > >
> > > When grub loads an image and starts it, it'll write into a
> > > well-known location value (say: 0), which means that the boot has
> > > not succeeded. Then the booted system could write using a tool into
> > > the same location a value (say: 1), which means that the boot
> > > succeeded. If the computer is booted before the value has been
> > > changed, grub would choose next option or failsafe
> > > option to boot.
> > >
> > > Does this sound like something that could be made?
> >
> > Scripting is on the TODO, it is likely that for GRUB 2 such things
> > will be made possible.  I have no idea yet how this will work...
>
> GRUB Legacy already has this feature.
>
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


