Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHCiH-0005Jq-QP
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 03:06:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHCiG-0005GZ-0Q
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:06:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHCiE-0005DF-E5
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:06:39 -0400
Received: from [199.232.76.173] (port=33427 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHCiE-0005Cq-9H
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:06:38 -0400
Received: from mx20.gnu.org ([199.232.41.8]:41770)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jordi@gnu.org>) id 1KHCiE-0001um-F3
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:06:38 -0400
Received: from flatline.sindominio.net ([82.144.4.26])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1KHCiC-0003Fj-Nb
	for grub-devel@gnu.org; Fri, 11 Jul 2008 03:06:37 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 6F497A17050B
	for <grub-devel@gnu.org>; Fri, 11 Jul 2008 09:06:34 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id AgX+Q2t462Sn for <grub-devel@gnu.org>;
	Fri, 11 Jul 2008 09:06:34 +0200 (CEST)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id 2F472A16C58D
	for <grub-devel@gnu.org>; Fri, 11 Jul 2008 09:06:34 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 866C43AFB8D; Fri, 11 Jul 2008 09:06:32 +0200 (CEST)
Date: Fri, 11 Jul 2008 09:06:32 +0200
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20080711070632.GA956@nubol.oskuro.net>
References: <1215298499.26019.192.camel@localhost>
	<20080706183042.GA22023@thorin>
	<1215374534.26019.194.camel@localhost>
	<48726DB3.9000809@t-online.de> <4873AC32.3060004@t-online.de>
	<1215586047.31230.27.camel@dv>
	<1KGZ7b-1EcJsG0@fwd32.aul.t-online.de>
	<1215626250.26246.9.camel@dv> <48766231.9050006@t-online.de>
	<20080710155914.ptwl8lyulk4oc0gk-cebfxv@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20080710155914.ptwl8lyulk4oc0gk-cebfxv@webmail.spamcop.net>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.25-2-686 i686)
User-Agent: Mutt/1.5.18 (2008-05-17)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Endianness macros capitalization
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
X-List-Received-Date: Fri, 11 Jul 2008 07:06:40 -0000

On Thu, Jul 10, 2008 at 03:59:14PM -0400, Pavel Roskin wrote:
> Thank you for testing!  We could do better with the bswap instruction, =
=20
> but it appeared in 486.  I think we still need to support 386.

Do we, or better yet, can we? I thought most distros had dropped 386
support from kernels and toolchains.

At least Debian has, and Debian isn't know for dropping old hardware
that easily. We even had libc5 toolchain until before the etch release,
iirc. :)

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


