Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NUqBf-00070l-Uj
	for mharc-grub-devel@gnu.org; Tue, 12 Jan 2010 18:30:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NUqBd-0006zg-Sn
	for grub-devel@gnu.org; Tue, 12 Jan 2010 18:30:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NUqBZ-0006ya-C7
	for grub-devel@gnu.org; Tue, 12 Jan 2010 18:30:09 -0500
Received: from [199.232.76.173] (port=44930 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NUqBZ-0006yX-6g
	for grub-devel@gnu.org; Tue, 12 Jan 2010 18:30:05 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:43872
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NUqBY-0008It-M1
	for grub-devel@gnu.org; Tue, 12 Jan 2010 18:30:05 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id 9187A2894B248
	for <grub-devel@gnu.org>; Wed, 13 Jan 2010 00:30:00 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 53119EF52A; Wed, 13 Jan 2010 00:29:59 +0100 (CET)
Date: Tue, 12 Jan 2010 23:29:59 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100112232959.GA6071@pina.cat>
References: <20100112214743.GA3945@pina.cat>
	<20100112225354.GL5847@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100112225354.GL5847@riva.ucam.org>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: keyboard layouts
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Jan 2010 23:30:10 -0000


Hi,

On Jan/12/2010, Colin Watson wrote:
> On Tue, Jan 12, 2010 at 09:47:43PM +0000, Carles Pina i Estany wrote:
> > Plan:

> > * Approach 2
> > Small program (I guess that you prefer C, Python would be nice too) that
> > when Grub is installed would process the /usr/share/X11/xkb/symbols
> > files and generates the files that Grub will read. Code to read this
> > files would be much easier than before.
> > 
> > This way, the layout tables could stay in /boot/grub/layouts . These
> > files would look like keycode - symbol pairs. Everything already in
> > binary, and only for the things that differ from English.
> > 
> > So, if a layout has 40 different keycode-symbol pairs compared with
> > English, this would be 80 bytes per layout. Probably will be more, but
> > it should be of this order of magnitude.
> 
> I can't remember whether I mentioned this before, but have a look at

I haven't read about it previously.

> the gfxboot-theme-ubuntu package in Ubuntu, specifically the
> scrape-console-setup script.  It makes use of console-setup to process
> XKB keymaps into a form that can then be run through loadkeys and
> reformatted so that gfxboot can use them.  A similar approach might be
> feasible in GRUB.

Legal question: gfxboot-theme-ubuntu is licensed under GPL 2. I
understand that this means that we cannot share code. In the other hand,
I think that you are the author, so you could give the copyright of this
code to the FSF if needed. Is it possible?

Integration question: some of that code is done using Perl. Actually are
quite small scripts (373 lines the longer one). I don't know if we want
to add Perl as a Grub dependency :-/, or if it's worth. We can redo the
script in C.

Ok, the process of scrape-console-setup (I have not been able to test it
yet) is to use ckbcomp to convert from XKB keymaps to the "loadkeys"
keymaps, and then does some process on this second keymaps.

My approach was avoiding ckbcomp (actually I didn't know it :-) ). The
loadkeys keymaps are easier to parse, so for me looks fine to use. In
the other hand adds a new dependency, only for the laziness of
processing the XKB layouts.

Can you write in two lines the format of the layout that gfxboot use?
(else I will try to generate it soon...)

Thanks,

-- 
Carles Pina i Estany
	http://pinux.info


