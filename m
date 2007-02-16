Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HI6ZU-0004Rd-GW
	for mharc-grub-devel@gnu.org; Fri, 16 Feb 2007 12:08:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HI6ZS-0004Qp-Ei
	for grub-devel@gnu.org; Fri, 16 Feb 2007 12:08:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HI6ZQ-0004Q5-Mt
	for grub-devel@gnu.org; Fri, 16 Feb 2007 12:08:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HI6ZQ-0004Q1-HU
	for grub-devel@gnu.org; Fri, 16 Feb 2007 12:08:28 -0500
Received: from emh02.mail.saunalahti.fi ([62.142.5.108])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1HI6ZP-0001Uw-RL
	for grub-devel@gnu.org; Fri, 16 Feb 2007 12:08:28 -0500
Received: from [127.0.0.1] (85-156-49-107.elisa-mobile.fi [85.156.49.107])
	by emh02.mail.saunalahti.fi (Postfix) with ESMTP id 2737E2BFFE
	for <grub-devel@gnu.org>; Fri, 16 Feb 2007 19:08:20 +0200 (EET)
Message-ID: <45D5E592.90802@nic.fi>
Date: Fri, 16 Feb 2007 19:10:42 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 1.5.0.9 (Windows/20061207)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <45D5EF5C.30706@gmail.com>
In-Reply-To: <45D5EF5C.30706@gmail.com>
X-Enigmail-Version: 0.94.0.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Summer of code: Fancy menu interface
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
X-List-Received-Date: Fri, 16 Feb 2007 17:08:30 -0000

Alexandre Paz Mena wrote:
> Hi, I have  been working on a grub fork for a couple of months and now
> I'm quite familiar with its sources. Now, i would like to help
> developing a "fancy menu interface", so if anybody could give me some
> information about the current developing state of this feature I would
> be very thankful.

Let me borrow other e-mail I wrote recently to Jason Morganson. ;)

You two could co-operate on this one :). There are lot to do to improve i=
t.

-snip-
You might have noticed that I said when someone makes the menu code
sentence there  :) . So basicly I haven't got time to do any GRUB
hacking for 5 months or so. There were some good discussions on how menu
system could be done on mailing list (MVC model). But basicly our ideas
has been that either you use text mode or graphics mode you can use the
same menu data. In text mode actual menu entries can be mapped to
predefined style, but on graphics mode other settings should be effective=
.

As you mentioned fonts that is one major thing that should be improved.
Problem with fonts is that if you have really big screen like 1080p
(Full-HD), the 8x8 or 16x8 pixel fonts are way too small to see. I think
there were some links on the wiki to freetype so please take a look at
it. I quickly take a look at it and there were lots of different drivers
for different systems. Another idea I had that there were some vector
library that also uses freetype, so that would be even more nicer
solution, but I think on that road we have a complete OS and that is not
what we want  :) . But starting with freetype port would be really nice.

About bitmap formats, I think I already committed TGA support (incl.
alpha support) to CVS. But basicly there would be later on need to have
support for PNG, JPEG, and then perhaps some X-windows specific formats.
With PNG we already have deflate coded by Okuji on the code base so that
could be reused. Also bitmap functionality should support of combining
two bitmaps (color + mask) to create bitmap with alpha information when
the format does not support it.

For now I have tried to make all code to be modularized. So if someone
doesn't need or want to have video code linked in I am not going to
force them. (There have been some mails about this to verifying it).

You asked about the order of things. I think improving glyph/font system
 would be really beneficial one so that one would be great. Secondly I
would either start with menu system or with PNG support. And thirdly
second step reversed  ;) . In current state you can basicly start with
menu system but then you just need to think how rest of things will
affect it.
-snip-

There might be couple of points not important for your query, but
basicly please study mailing list archives for discussions on the topic.
There has been some good posts about it. Otherwise I think state is what
we have in CVS. If there are still unanswered questions, please post to
this list so we can discuss it.

Thanks,
Vesa J=E4=E4skel=E4inen


