Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIonm-0002pu-LW
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 15:03:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIonj-0002p3-U4
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:03:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIone-0002nC-BD
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:03:30 -0400
Received: from [199.232.76.173] (port=40598 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIone-0002n9-4H
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:03:26 -0400
Received: from flatline.sindominio.net ([82.144.4.26]:34118)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1MIond-0005Zd-AF
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:03:25 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id CD5E6A0A2089
	for <grub-devel@gnu.org>; Mon, 22 Jun 2009 21:03:22 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id oPEdDIGld+UA for <grub-devel@gnu.org>;
	Mon, 22 Jun 2009 21:03:22 +0200 (CEST)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id 9409FA06E55C
	for <grub-devel@gnu.org>; Mon, 22 Jun 2009 21:03:22 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 6C4BA3AE4BF; Mon, 22 Jun 2009 21:03:19 +0200 (CEST)
Date: Mon, 22 Jun 2009 21:03:19 +0200
From: Jordi Mallach <jordi@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090622190318.GA24608@nubol.oskuro.net>
References: <d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090618205607.GA20132@pina.cat> <20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
	<20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
	<20090621184230.GA21495@thorin> <1245611699.4250.19.camel@mj>
	<20090621210914.GB30440@pina.cat> <20090621211808.GA26117@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20090621211808.GA26117@thorin>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.29-2-686 i686)
User-Agent: Mutt/1.5.19 (2009-01-05)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Fw: gettext support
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
X-List-Received-Date: Mon, 22 Jun 2009 19:03:32 -0000

On Sun, Jun 21, 2009 at 11:18:08PM +0200, Robert Millan wrote:
> > +"      Use the %C and %C keys to select which entry is highlighted.\=
n"
> >=20
> > +"      Press enter to boot the selected OS, 'e' to edit the\n"
> > +"      commands before booting or 'c' for a command-line."
> Uhm this string seems problematic.  We shouldn't have a \n there.  I
> wonder if there's an easy way to solve this.

It'd be better if this was formed by a long, uncut string, but unless GRU=
B
will have problems displaying the same using more or less lines than the
original, it's not a very big deal. Translators can place the \n wherever
they find is OK to cut the line. Many other programs have similar stuff.

What is VERY important is that all the \n lines are part of a single msgi=
d.
What would be problematic (really!) would be something like:

msgid "Use the %C and %C keys to select which entry is highlighted."
msgid "Press enter to boot the selected OS, 'e' to edit the"
msgid "commands before booting or 'c' for a command-line."

Or even worse,

msgid "Use the"
msgid "keys to select which entry is highlighted."

Translators are completely lost in these two cases.

Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


