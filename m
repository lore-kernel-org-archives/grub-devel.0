Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LPlS5-0007ao-P9
	for mharc-grub-devel@gnu.org; Wed, 21 Jan 2009 17:21:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LPlS4-0007ZD-8n
	for grub-devel@gnu.org; Wed, 21 Jan 2009 17:21:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LPlS2-0007XN-IT
	for grub-devel@gnu.org; Wed, 21 Jan 2009 17:21:35 -0500
Received: from [199.232.76.173] (port=35453 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LPlS2-0007XK-DY
	for grub-devel@gnu.org; Wed, 21 Jan 2009 17:21:34 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:45697
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1LPlS1-0002YX-VN
	for grub-devel@gnu.org; Wed, 21 Jan 2009 17:21:34 -0500
Received: from pinux (19.61.221.87.dynamic.jazztel.es [87.221.61.19])
	by mail.pina.cat (Postfix) with ESMTP id 0E5BA288FBA1E
	for <grub-devel@gnu.org>; Wed, 21 Jan 2009 23:21:33 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 45D47C611C; Wed, 21 Jan 2009 23:21:31 +0100 (CET)
Date: Wed, 21 Jan 2009 23:21:31 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090121222131.GA7251@pina.cat>
References: <20090121211706.GA4175@pina.cat> <497795B8.7040705@nic.fi>
	<20090121214847.GA4916@pina.cat> <49779CDC.5030801@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <49779CDC.5030801@nic.fi>
User-Agent: Mutt/1.5.18 (2008-05-17)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext patch (beta)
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
X-List-Received-Date: Wed, 21 Jan 2009 22:21:36 -0000


Hi,

On Jan/22/2009, Vesa J=E4=E4skel=E4inen wrote:
> Carles Pina i Estany wrote:
> > Hello,
> >=20
> > On Jan/21/2009, Vesa J=E4=E4skel=E4inen wrote:
> >> Carles Pina i Estany wrote:
> >>> -I have seen that Grub2 is not printing correctly the accents,
> >>> could be a problem in gettext or in some other layer
> >> Please provide example what is wrong and how it should look like.
> >=20
> > po/ca.po contains:
> > "      les comandes abans d'arrancar, 'c' per l=EDnia d'ordres."
> >=20
> > in Grub i get "l?ia" and not "l=EDnia".
> >=20
> > I've changed a non-gettext text in Grub and I've written "l=EDnia" (i=
n a
> > standard grub_printf, like "The highlighted entry..." and I have the
> > same result (so it's not specific about gettext).
>=20
> Are you using gfxterm ? If yes, then your font is missing =ED. Try to l=
oad

using everything by default from Grub2 SVN

> unifont.bf2 or unicode.bf2. I think debian defaults to ascii.bf2 which
> may not include that glyph.

I'll try, any instructions?

But looks strange: I write "l=EDnia", if =ED is missing should appear
"l?nia", not "l?ia". Maybe expecting some UTF8 (multi-byte) special
character?

--=20
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


