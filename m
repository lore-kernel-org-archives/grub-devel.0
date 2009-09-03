Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjHO5-0006DV-0N
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 14:50:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjHO2-0006CO-04
	for grub-devel@gnu.org; Thu, 03 Sep 2009 14:50:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjHNx-0006Ak-Iq
	for grub-devel@gnu.org; Thu, 03 Sep 2009 14:50:21 -0400
Received: from [199.232.76.173] (port=41157 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjHNx-0006AZ-Ac
	for grub-devel@gnu.org; Thu, 03 Sep 2009 14:50:17 -0400
Received: from flatline.sindominio.net ([82.144.4.26]:35046)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1MjHNw-000815-T9
	for grub-devel@gnu.org; Thu, 03 Sep 2009 14:50:17 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id A425E262920
	for <grub-devel@gnu.org>; Thu,  3 Sep 2009 20:50:11 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 86L+fiBYte1i for <grub-devel@gnu.org>;
	Thu,  3 Sep 2009 20:50:05 +0200 (CEST)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTPA id EE3BE2626D7
	for <grub-devel@gnu.org>; Thu,  3 Sep 2009 20:50:03 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 6E75E3AE5B4; Thu,  3 Sep 2009 20:49:45 +0200 (CEST)
Date: Thu, 3 Sep 2009 20:49:44 +0200
From: Jordi Mallach <jordi@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090903184944.GA22531@nubol.oskuro.net>
References: <20090902090651.GN13423@riva.ucam.org>
	<d7ead6de0909020213l36d1eb9cu42b91078689d0fe6@mail.gmail.com>
	<20090902093008.GQ13423@riva.ucam.org>
	<20090903143031.GG6656@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20090903143031.GG6656@thorin>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.30-1-686 i686)
User-Agent: Mutt/1.5.20 (2009-06-14)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Some documentation updates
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
X-List-Received-Date: Thu, 03 Sep 2009 18:50:22 -0000

On Thu, Sep 03, 2009 at 04:30:31PM +0200, Robert Millan wrote:
> I wonder if we should enable grub.texi in the build system.  Core docum=
entation
> is not complete yet, but it's better than nothing.
> What do you think?

If we do, I suggest it ships with a complete index, even if the missing
sections have a "to be written" placeholder content.

This way users know it's not just an omission (we know it's missing) and
also know where the manual needs more help.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


