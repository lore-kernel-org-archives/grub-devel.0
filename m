Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJObf-0000Tb-S7
	for mharc-grub-devel@gnu.org; Wed, 24 Jun 2009 05:17:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJObc-0000SI-D0
	for grub-devel@gnu.org; Wed, 24 Jun 2009 05:17:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJObX-0000QY-CQ
	for grub-devel@gnu.org; Wed, 24 Jun 2009 05:17:23 -0400
Received: from [199.232.76.173] (port=51775 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJObX-0000QU-5D
	for grub-devel@gnu.org; Wed, 24 Jun 2009 05:17:19 -0400
Received: from flatline.sindominio.net ([82.144.4.26]:48242)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1MJObV-00049J-Qd
	for grub-devel@gnu.org; Wed, 24 Jun 2009 05:17:19 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 45F14A0A4D3B
	for <grub-devel@gnu.org>; Wed, 24 Jun 2009 11:17:11 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id HGK91kNU42sO for <grub-devel@gnu.org>;
	Wed, 24 Jun 2009 11:17:11 +0200 (CEST)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id DD979A06D9F5
	for <grub-devel@gnu.org>; Wed, 24 Jun 2009 11:17:10 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 9DE9A3AE52D; Wed, 24 Jun 2009 11:17:05 +0200 (CEST)
Date: Wed, 24 Jun 2009 11:17:05 +0200
From: Jordi Mallach <jordi@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090624091704.GB31126@nubol.oskuro.net>
References: <20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
	<20090621184230.GA21495@thorin> <1245611699.4250.19.camel@mj>
	<20090621210914.GB30440@pina.cat> <20090621211808.GA26117@thorin>
	<20090622190318.GA24608@nubol.oskuro.net>
	<1245699737.5522.10.camel@accesodirecto.casa>
	<20090623100545.GB26846@nubol.oskuro.net>
	<1245753939.4663.13.camel@accesodirecto.casa>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <1245753939.4663.13.camel@accesodirecto.casa>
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
X-List-Received-Date: Wed, 24 Jun 2009 09:17:24 -0000

On Tue, Jun 23, 2009 at 12:45:39PM +0200, Javier Mart=EDn wrote:
> Why not? A msgid does not necessarily mean a \n, you can printf("%s %s"=
,
> _("first"), _("second")) just OK without an intervening line break. In
> this particular case the gettext "directives" [0] don't tell us either
> to merge or split: the two sentences are related, yes, but are perfectl=
y
> translatable on their own as their particular meaning does not depend o=
n
> one another. I guess it's a design decision.

What I was trying to say is that in this case, that the two strings are
both part of a full paragraph, and it's better to have them in a single
msgid if possible. Splitting them can cause its own problems for some
languages, if the translated text is just slightly longer than the origin=
al.

> > Well, s/Utilize/Utilice/
> > s/Enter/Intro/
> >=20
> >  ;)
> Heh... This is cruel and unusual punishment, I'm in exams (rocket
> science, literally) and too stressed to be able to use my own native
> language properly. Nevertheless, if you want to be a purist, you might
> want to s/Enter/Entrar/ or even s/Enter/Retorno de carro/. ;P

Didn't intend to sound as a punishment ;)

Getting a bit offtopic, but I think Enter is one key, Return is another,
so Retorno would be the translation for Return.

Good luck with your exams!

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


