Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NN7cJ-00067k-Eb
	for mharc-grub-devel@gnu.org; Tue, 22 Dec 2009 11:29:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NN7cG-00062m-LL
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:29:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NN7cC-0005wz-R9
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:29:44 -0500
Received: from [199.232.76.173] (port=55349 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NN7cC-0005wL-Eh
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:29:40 -0500
Received: from flatline.sindominio.net ([82.144.4.26]:57169)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1NN7cB-0002bH-Rc
	for grub-devel@gnu.org; Tue, 22 Dec 2009 11:29:40 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id C782134801F
	for <grub-devel@gnu.org>; Tue, 22 Dec 2009 17:29:37 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id W2lPegDqnUqf for <grub-devel@gnu.org>;
	Tue, 22 Dec 2009 17:29:34 +0100 (CET)
Received: from nubol.oskuro.net (246.132.219.87.dynamic.jazztel.es
	[87.219.132.246])
	by flatline.sindominio.net (Postfix) with ESMTPA id 29E55348019
	for <grub-devel@gnu.org>; Tue, 22 Dec 2009 17:29:34 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 40F9B3AE98E; Tue, 22 Dec 2009 17:29:31 +0100 (CET)
Date: Tue, 22 Dec 2009 17:29:31 +0100
From: Jordi Mallach <jordi@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091222162931.GA26979@nubol.oskuro.net>
References: <20091221221916.GA26517@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20091221221916.GA26517@pina.cat>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.31-1-686 i686)
User-Agent: Mutt/1.5.20 (2009-06-14)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub_error messages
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
X-List-Received-Date: Tue, 22 Dec 2009 16:29:46 -0000

On Mon, Dec 21, 2009 at 10:19:16PM +0000, Carles Pina i Estany wrote:
> b) At beginning I thought that we would not gettext error messages, but
> I see that lot of these messages appears to the end user. Do we gettext
> using N_(" ") and then where it's printed I use _(" ") ? I would say
> yes.

No! Don't use any of N_() or _() if the message isn't meant to be transla=
ted.
If it's extracted into the pot file but then it's not used by GRUB (not
being marked with the necessary gettext call), it's a waste of time for
translators, of course.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


