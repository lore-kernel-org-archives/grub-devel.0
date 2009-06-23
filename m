Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJ2tT-0001Rj-8m
	for mharc-grub-devel@gnu.org; Tue, 23 Jun 2009 06:06:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJ2tQ-0001Q7-Fk
	for grub-devel@gnu.org; Tue, 23 Jun 2009 06:06:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJ2tK-0001NE-Ep
	for grub-devel@gnu.org; Tue, 23 Jun 2009 06:06:18 -0400
Received: from [199.232.76.173] (port=51639 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJ2tK-0001N2-52
	for grub-devel@gnu.org; Tue, 23 Jun 2009 06:06:14 -0400
Received: from mx20.gnu.org ([199.232.41.8]:61267)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jordi@gnu.org>) id 1MJ2tJ-0001IY-Eh
	for grub-devel@gnu.org; Tue, 23 Jun 2009 06:06:13 -0400
Received: from flatline.sindominio.net ([82.144.4.26])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1MJ2tI-0002Dz-Eh
	for grub-devel@gnu.org; Tue, 23 Jun 2009 06:06:12 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id F2BE8A0D2C42
	for <grub-devel@gnu.org>; Tue, 23 Jun 2009 12:06:05 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id gF-9kICXM841 for <grub-devel@gnu.org>;
	Tue, 23 Jun 2009 12:06:05 +0200 (CEST)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id D52FBA124145
	for <grub-devel@gnu.org>; Tue, 23 Jun 2009 12:05:58 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 891473AE509; Tue, 23 Jun 2009 12:05:46 +0200 (CEST)
Date: Tue, 23 Jun 2009 12:05:45 +0200
From: Jordi Mallach <jordi@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090623100545.GB26846@nubol.oskuro.net>
References: <20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
	<20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
	<20090621184230.GA21495@thorin> <1245611699.4250.19.camel@mj>
	<20090621210914.GB30440@pina.cat> <20090621211808.GA26117@thorin>
	<20090622190318.GA24608@nubol.oskuro.net>
	<1245699737.5522.10.camel@accesodirecto.casa>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <1245699737.5522.10.camel@accesodirecto.casa>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.29-2-686 i686)
User-Agent: Mutt/1.5.19 (2009-01-05)
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Tue, 23 Jun 2009 10:06:21 -0000

On Mon, Jun 22, 2009 at 09:42:17PM +0200, Javier Mart=EDn wrote:
> > msgid "Use the %C and %C keys to select which entry is highlighted."
> > msgid "Press enter to boot the selected OS, 'e' to edit the"
> > msgid "commands before booting or 'c' for a command-line."
> Actually, the first string could stand on its own just fine, but the
> second and the third should be joined.

I don't agree. This is part of a full paragraph, and the ideal string wou=
ld
be just one. It's a mere coincidence that the first example msgid I wrote
ends on a full stop. A translation would possibly span to two lines, and
then you would have a problem, with the first "single" line taking one
complete line and possibly just a few columns of the second, but you woul=
dn't
be able to add more to the second line, as the msgid ended there.

> msgid "Use the %C and %C keys to select which entry is highlighted."
> msgstr "Utilize las teclas %C y %C para seleccionar la entrada
> resaltada."

Well, s/Utilize/Utilice/

> "Pulse Enter para iniciar el SO seleccionado, 'e' para editar la"
> "lista de comandos antes de arrancar, =F3 'c' para abrir un int=E9rpret=
e."

s/Enter/Intro/

 ;)

Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


