Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IQXE5-00061b-3E
	for mharc-grub-devel@gnu.org; Wed, 29 Aug 2007 19:45:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IQXE2-0005zN-CA
	for grub-devel@gnu.org; Wed, 29 Aug 2007 19:45:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IQXE0-0005zB-0D
	for grub-devel@gnu.org; Wed, 29 Aug 2007 19:45:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IQXDz-0005z8-QN
	for grub-devel@gnu.org; Wed, 29 Aug 2007 19:45:27 -0400
Received: from flatline.sindominio.net ([82.144.4.26])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1IQXDz-0006aA-C4
	for grub-devel@gnu.org; Wed, 29 Aug 2007 19:45:27 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 5302CA0A3408
	for <grub-devel@gnu.org>; Thu, 30 Aug 2007 01:45:20 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id HQLj2kKO2Sjz for <grub-devel@gnu.org>;
	Thu, 30 Aug 2007 01:45:16 +0200 (CEST)
Received: from nubol.oskuro.net (17.pool85-52-167.static.orange.es
	[85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id 75E60A0A33CD
	for <grub-devel@gnu.org>; Thu, 30 Aug 2007 01:45:15 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 76E6270A74F; Thu, 30 Aug 2007 01:45:07 +0200 (CEST)
Date: Thu, 30 Aug 2007 01:45:07 +0200
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20070829234507.GA5925@nubol.oskuro.net>
References: <46D5C3FB.2020807@redback.com>
	<9f50a7a00708291303s5b44c11by5d1e026cbc97b25f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <9f50a7a00708291303s5b44c11by5d1e026cbc97b25f@mail.gmail.com>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.22-1-k7 i686)
User-Agent: Mutt/1.5.16 (2007-06-11)
Content-Transfer-Encoding: quoted-printable
X-Detected-Kernel: Linux 2.6 (newer, 3)
Subject: Re: GRUB on powerpc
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
X-List-Received-Date: Wed, 29 Aug 2007 23:45:31 -0000

On Wed, Aug 29, 2007 at 03:03:59PM -0500, Jerone Young wrote:
> The grub  have to be on a FAT filesystem so that Open Firmware can
> read them.

I have grub2 installed in a hfs Apple bootstrap partition.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


