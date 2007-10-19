Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iizia-00058O-RO
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2007 17:49:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IiziZ-00057q-E3
	for grub-devel@gnu.org; Fri, 19 Oct 2007 17:49:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IiziW-000569-7y
	for grub-devel@gnu.org; Fri, 19 Oct 2007 17:49:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IiziW-000566-5D
	for grub-devel@gnu.org; Fri, 19 Oct 2007 17:49:16 -0400
Received: from pne-smtpout3-sn1.fre.skanova.net ([81.228.11.120])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1IiziV-0004Fk-O8
	for grub-devel@gnu.org; Fri, 19 Oct 2007 17:49:15 -0400
Received: from [127.0.0.1] (88.193.32.97) by pne-smtpout3-sn1.fre.skanova.net
	(7.3.129) id 4717E5DD0000ED77 for grub-devel@gnu.org;
	Fri, 19 Oct 2007 23:49:11 +0200
Message-ID: <4719265F.6090805@nic.fi>
Date: Sat, 20 Oct 2007 00:49:19 +0300
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.6 (Windows/20070728)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Layout testing for graphical menu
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
X-List-Received-Date: Fri, 19 Oct 2007 21:49:19 -0000

Hi,

I was hoping that someone else might stand-up but as there wasn't really
interest I made a draft. This is basically using Okuji's idea of using
CSS for specifying look. I made HTML page and example CSS filling
information. And of course it looks ugly as I didn't spent too much on
tuning it.

At first layout of the page would be hard-coded to grub2 graphical menu
to make it simple, but now I would like to invite people with some
stylish touch (and free time) to try it out and pin-point possible
problems with the layout and possibly design some menu theme that could
be used as a basis for official grub2 (or at least for testing it out)
:). Please be free to use bitmaps, preferably PNG or other lossless
format (so it can be easily converted to another if needed for testing
purposes).

Contents of the HTML basicly is changeable, div tags are for now
hardcoded to be as they are specified. With a good reason that can be
changed (eg. discuss it before hand).

I haven't yet decided what kind of layout engine there would be but
something simple most likely. There is most likely need to have scroll
bar support for menuitems, haven't figured out yet how define it nicely.
Possibly there needs to be some UI components, eg. way to specify what
kind of progress bar there is, some flags for about it etc.

Final style sheet will be most likely some extension to CSS in order to
give more flexibility, but I think the common concepts should be saved
to make it easier to adapt to it.

All ideas are welcome and now would be good time to share them...

And the links are:
http://nokkau.net/~chaac/files/grub2/grub2.html
http://nokkau.net/~chaac/files/grub2/grub2.css

Thanks,
Vesa J=C3=A4=C3=A4skel=C3=A4inen


