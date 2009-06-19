Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHevU-0007MJ-Pu
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 10:18:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHevT-0007Lx-JZ
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:18:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHevP-0007K8-1G
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:18:43 -0400
Received: from [199.232.76.173] (port=60642 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHevO-0007Js-RY
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:18:38 -0400
Received: from flatline.sindominio.net ([82.144.4.26]:59742)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1MHevO-0007fB-28
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:18:38 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id EC3FAA04C175
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 16:18:34 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id ZsmfUf37NZWf for <grub-devel@gnu.org>;
	Fri, 19 Jun 2009 16:18:34 +0200 (CEST)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id 76F38A005D1E
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 15:55:50 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 62DBD3AE525; Fri, 19 Jun 2009 15:55:48 +0200 (CEST)
Date: Fri, 19 Jun 2009 15:55:48 +0200
From: Jordi Mallach <jordi@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090619135548.GB12537@nubol.oskuro.net>
References: <20090616214709.GA31314@pina.cat>
	<d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090618205607.GA20132@pina.cat> <20090619103747.GC19777@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20090619103747.GC19777@thorin>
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
X-List-Received-Date: Fri, 19 Jun 2009 14:18:43 -0000

On Fri, Jun 19, 2009 at 12:37:47PM +0200, Robert Millan wrote:
> > Now the gettext module will search in $prefix/locale/lang.mo, where l=
ang
> > is the variable that the user will setup in grub.cfg (e.g. ca for
> > catalan) and $prefix is usually /boot/grub
> Uhm I'm not sure I agree on this one.  Sure, they may be inaccessible, =
but
> only in very rare setups.  On the other hand, we _still_ need a .mo in =
the
> standard directory, because some strings in grub-mkconfig are critical
> (they generate text that populates menu entry titles).  So that would m=
ean
> installing two .mo files.  Is it really worth the hassle?

I agree with Robert. These should be in /usr/share/locale; if you can't f=
ind
it (due to a separate partition, or problems to read it), I think you sho=
uld
either:

 - lose, and get the C locale messages
 - try to set it up using the correct grub device that contains the local=
es.
   Probably grub.d/ could make that configurable somehow.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


