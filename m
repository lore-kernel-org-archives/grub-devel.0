Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LPkwP-0006in-Qp
	for mharc-grub-devel@gnu.org; Wed, 21 Jan 2009 16:48:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LPkwO-0006iN-Jf
	for grub-devel@gnu.org; Wed, 21 Jan 2009 16:48:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LPkwM-0006hU-ON
	for grub-devel@gnu.org; Wed, 21 Jan 2009 16:48:52 -0500
Received: from [199.232.76.173] (port=40830 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LPkwM-0006hO-IF
	for grub-devel@gnu.org; Wed, 21 Jan 2009 16:48:50 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:39262
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1LPkwM-0008C1-02
	for grub-devel@gnu.org; Wed, 21 Jan 2009 16:48:50 -0500
Received: from pinux (19.61.221.87.dynamic.jazztel.es [87.221.61.19])
	by mail.pina.cat (Postfix) with ESMTP id D4B15288FBA1E
	for <grub-devel@gnu.org>; Wed, 21 Jan 2009 22:48:48 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id AF7DDC611C; Wed, 21 Jan 2009 22:48:47 +0100 (CET)
Date: Wed, 21 Jan 2009 22:48:47 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090121214847.GA4916@pina.cat>
References: <20090121211706.GA4175@pina.cat> <497795B8.7040705@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <497795B8.7040705@nic.fi>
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
X-List-Received-Date: Wed, 21 Jan 2009 21:48:52 -0000


Hello,

On Jan/21/2009, Vesa J=E4=E4skel=E4inen wrote:
> Carles Pina i Estany wrote:
> > -I have seen that Grub2 is not printing correctly the accents,
> > could be a problem in gettext or in some other layer
>=20
> Please provide example what is wrong and how it should look like.

po/ca.po contains:
"      les comandes abans d'arrancar, 'c' per l=EDnia d'ordres."

in Grub i get "l?ia" and not "l=EDnia".

I've changed a non-gettext text in Grub and I've written "l=EDnia" (in a
standard grub_printf, like "The highlighted entry..." and I have the
same result (so it's not specific about gettext).

--=20
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


