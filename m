Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IqwC8-0000o6-PD
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 14:40:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IqwC7-0000nB-26
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:40:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IqwC2-0000jP-CB
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:40:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IqwC1-0000jB-SI
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:40:33 -0500
Received: from flatline.sindominio.net ([82.144.4.26])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1IqwC1-0001yq-Fh
	for grub-devel@gnu.org; Sat, 10 Nov 2007 14:40:33 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 6B3BEA0A43CB
	for <grub-devel@gnu.org>; Sat, 10 Nov 2007 20:40:31 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id wDOZ0LdliTEk for <grub-devel@gnu.org>;
	Sat, 10 Nov 2007 20:40:28 +0100 (CET)
Received: from nubol.oskuro.net (17.pool85-52-167.static.orange.es
	[85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id D55A6A06D9C1
	for <grub-devel@gnu.org>; Sat, 10 Nov 2007 20:40:27 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 842B670A746; Sat, 10 Nov 2007 20:40:26 +0100 (CET)
Date: Sat, 10 Nov 2007 20:40:26 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20071110194026.GA22931@nubol.oskuro.net>
References: <87hcjuc7gw.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <87hcjuc7gw.fsf@xs4all.nl>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.22-3-k7 i686)
User-Agent: Mutt/1.5.17 (2007-11-01)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: GRUB 2 development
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
X-List-Received-Date: Sat, 10 Nov 2007 19:40:39 -0000

On Sat, Nov 10, 2007 at 06:53:51PM +0100, Marco Gerards wrote:
> Hopefully we can start using a bug tracker soon.  There are many that
> are good.  In my opinion the mailinglist and wiki doesn't work for us
> anymore.
>=20
> If we have a bug tracker, bugs and patches won't be forgotted until we
> actively close them.  This will fix a serious problem in GRUB
> development.  At the moment I am a bit more active.  But I can not
> promise if I can keep being this active...
>=20
> Many projects use bugzilla.  Perhaps it isn't perfect, but it does
> what I want.  I just do not have the resources to set that up.
> Perhaps someone else knows something better.

Have you considered using Trac? It's way lighter than bugzilla, and
offers a few other simple features that could ease this project's
management. Finding a place to host trac.enbug.org or whatever domain
would be trivial.

http://trac.edgewall.org/

Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


