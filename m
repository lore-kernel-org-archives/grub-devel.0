Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NAiaO-0001rz-8q
	for mharc-grub-devel@gnu.org; Wed, 18 Nov 2009 06:20:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NAiaL-0001qN-UZ
	for grub-devel@gnu.org; Wed, 18 Nov 2009 06:20:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NAiaH-0001lo-Op
	for grub-devel@gnu.org; Wed, 18 Nov 2009 06:20:29 -0500
Received: from [199.232.76.173] (port=56953 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NAiaH-0001lZ-KJ
	for grub-devel@gnu.org; Wed, 18 Nov 2009 06:20:25 -0500
Received: from flatline.sindominio.net ([82.144.4.26]:35186)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1NAiaF-0002kG-SM
	for grub-devel@gnu.org; Wed, 18 Nov 2009 06:20:25 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 412762628A9
	for <grub-devel@gnu.org>; Wed, 18 Nov 2009 12:20:22 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 67pUrEe2--DN for <grub-devel@gnu.org>;
	Wed, 18 Nov 2009 12:20:19 +0100 (CET)
Received: from nubol.oskuro.net (140.109.221.87.dynamic.jazztel.es
	[87.221.109.140])
	by flatline.sindominio.net (Postfix) with ESMTPA id C4D9A2627B8
	for <grub-devel@gnu.org>; Wed, 18 Nov 2009 12:20:18 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id E2C5E3AE749; Wed, 18 Nov 2009 12:20:16 +0100 (CET)
Date: Wed, 18 Nov 2009 12:20:16 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20091118112016.GA4032@nubol.oskuro.net>
References: <20091117203959.GA17636@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20091117203959.GA17636@thorin>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.30-2-686 i686)
User-Agent: Mutt/1.5.20 (2009-06-14)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Handling of translations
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
X-List-Received-Date: Wed, 18 Nov 2009 11:20:30 -0000

On Tue, Nov 17, 2009 at 09:39:59PM +0100, Robert Millan wrote:
> Note to translators: Code needs to be prepared before we're ready to
> accept new translations.  We'll need your help, but not yet!  :-)

We need to decide what to do about translators though. The GNU way is
to delegate this to the Translation Project. This helps having translatio=
ns
disclaimed, and the GRUB release manager only needs to sync the po tree w=
ith
the latest files from the TP prior to a release, or periodically as they
find convenient.

See http://translationproject.org/html/maintainers.html for some interest=
ing
info for upstream authors.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


