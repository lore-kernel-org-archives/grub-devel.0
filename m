Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDdqI-0002Dq-FD
	for mharc-grub-devel@gnu.org; Thu, 26 Nov 2009 07:53:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDdqF-0002Ck-NX
	for grub-devel@gnu.org; Thu, 26 Nov 2009 07:53:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDdqB-0002A9-5E
	for grub-devel@gnu.org; Thu, 26 Nov 2009 07:52:59 -0500
Received: from [199.232.76.173] (port=56011 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDdqB-0002A5-1t
	for grub-devel@gnu.org; Thu, 26 Nov 2009 07:52:55 -0500
Received: from flatline.sindominio.net ([82.144.4.26]:57948)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1NDdq9-00024Z-Up
	for grub-devel@gnu.org; Thu, 26 Nov 2009 07:52:54 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id C04F726254D
	for <grub-devel@gnu.org>; Thu, 26 Nov 2009 13:52:48 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id KU8lGYgTWe2s for <grub-devel@gnu.org>;
	Thu, 26 Nov 2009 13:52:44 +0100 (CET)
Received: from nubol.oskuro.net (144.132.219.87.dynamic.jazztel.es
	[87.219.132.144])
	by flatline.sindominio.net (Postfix) with ESMTPA id 795D026249A
	for <grub-devel@gnu.org>; Thu, 26 Nov 2009 13:52:43 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 1B0413AE73D; Thu, 26 Nov 2009 13:52:39 +0100 (CET)
Date: Thu, 26 Nov 2009 13:52:38 +0100
From: Jordi Mallach <jordi@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091126125238.GA3511@nubol.oskuro.net>
References: <20091125223104.GA1032@pina.cat> <20091126015335.GB32241@thorin>
	<20091126123144.GL6439@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20091126123144.GL6439@riva.ucam.org>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.31-1-686 i686)
User-Agent: Mutt/1.5.20 (2009-06-14)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: --no-hash in msgmft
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
X-List-Received-Date: Thu, 26 Nov 2009 12:53:00 -0000

On Thu, Nov 26, 2009 at 12:31:45PM +0000, Colin Watson wrote:
> If nothing else, one could use something like 'msgunfmt - | msgfmt
> --no-hash -'; but I'd expect that we'd want to generate separate .mo
> files for /boot/grub anyway, since we don't need strings from util/ in
> there.

Yes, we'd probably want to make two domains: grub and grub-kernel or
whatever.

To avoid having two domains, we could try to have the strings for both ut=
ils
and kernel in just one po file (like now) but generate a temporary pot fi=
le
with just the kernel strings. Merging the full pos against this pot would
discard many strings, and compiling those temporary po files (w/o a hash)
would get rid of the unused strings.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


