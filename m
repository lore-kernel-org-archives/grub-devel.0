Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MULRV-0007u9-SP
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2009 10:08:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MULRV-0007u4-0T
	for grub-devel@gnu.org; Fri, 24 Jul 2009 10:08:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MULRQ-0007tX-QU
	for grub-devel@gnu.org; Fri, 24 Jul 2009 10:08:12 -0400
Received: from [199.232.76.173] (port=35332 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MULRQ-0007tT-Dl
	for grub-devel@gnu.org; Fri, 24 Jul 2009 10:08:08 -0400
Received: from flatline.sindominio.net ([82.144.4.26]:50508)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1MULRP-00032k-IH
	for grub-devel@gnu.org; Fri, 24 Jul 2009 10:08:07 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 98B2BA063471
	for <grub-devel@gnu.org>; Fri, 24 Jul 2009 16:08:05 +0200 (CEST)
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id NmR6CP42G4ds for <grub-devel@gnu.org>;
	Fri, 24 Jul 2009 16:08:05 +0200 (CEST)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTPA id 6AC2EA002214
	for <grub-devel@gnu.org>; Fri, 24 Jul 2009 16:08:05 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id DB50F3AE535; Fri, 24 Jul 2009 16:08:03 +0200 (CEST)
Date: Fri, 24 Jul 2009 16:08:03 +0200
From: Jordi Mallach <jordi@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090724140803.GA12713@nubol.oskuro.net>
References: <1248440101.3510.32.camel@fz.local>
	<20090724135312.GA12558@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20090724135312.GA12558@nubol.oskuro.net>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.30-1-686 i686)
User-Agent: Mutt/1.5.20 (2009-06-14)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [Fwd: Bug#536846: grub-pc: /boot/vmlinux entry cannot be booted]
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
X-List-Received-Date: Fri, 24 Jul 2009 14:08:13 -0000

On Fri, Jul 24, 2009 at 03:53:12PM +0200, Jordi Mallach wrote:
> More interestingly, if I try to boot the vmlinuz entry I get dropped to
> OpenFirmware, with a friendly Illegal Memory Access error message.

Invalid memory access at %SRR0: 00203b94     %Srr1: 00003030
  load-size=3Dedc0 adler32=3De7f75f9f

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


