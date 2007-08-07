Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IIOSC-0001cF-4i
	for mharc-grub-devel@gnu.org; Tue, 07 Aug 2007 08:46:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IIOSA-0001bR-Bh
	for grub-devel@gnu.org; Tue, 07 Aug 2007 08:46:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IIOS7-0001aM-JU
	for grub-devel@gnu.org; Tue, 07 Aug 2007 08:46:25 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IIOS7-0001aI-FV
	for grub-devel@gnu.org; Tue, 07 Aug 2007 08:46:23 -0400
Received: from flatline.sindominio.net ([82.144.4.26])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1IIOS5-0008EV-NW
	for grub-devel@gnu.org; Tue, 07 Aug 2007 08:46:22 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 4D541A0A33DA
	for <grub-devel@gnu.org>; Tue,  7 Aug 2007 14:45:55 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id fR89KVTHPA+x for <grub-devel@gnu.org>;
	Tue,  7 Aug 2007 14:45:51 +0200 (CEST)
Received: from nubol.oskuro.net (17.pool85-52-167.static.orange.es
	[85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id A6BF7A0A32D0
	for <grub-devel@gnu.org>; Tue,  7 Aug 2007 14:45:51 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 0495C70A747; Tue,  7 Aug 2007 14:45:50 +0200 (CEST)
Date: Tue, 7 Aug 2007 14:45:50 +0200
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20070807124550.GA30639@nubol.oskuro.net>
References: <46B6193D.4010403@gmail.com> <877io7fyag.fsf@xs4all.nl>
	<ed88bdf20708070517u650a596ldd3bc87859684194@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <ed88bdf20708070517u650a596ldd3bc87859684194@mail.gmail.com>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.22-1-k7 i686)
User-Agent: Mutt/1.5.16 (2007-06-11)
Content-Transfer-Encoding: quoted-printable
X-Detected-Kernel: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] password command implementation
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
X-List-Received-Date: Tue, 07 Aug 2007 12:46:26 -0000

On Tue, Aug 07, 2007 at 02:17:16PM +0200, Julien Ranc wrote:
>  - plain text passwords are indeed very insecure, but I kept them, as i=
t was
> possible in Grub legacy. Should I remove them ?

I think there's plenty of people who will have use for plain, insecure
passwords.

The first security problem of having access to the grub menu is that in
a lot of cases, it is equal to having access to the hardware. That blows
up pretty much all of your security measures, if you're not using
encrypted filesystems or whatever.

Plain password is easy to beat, but at least it adds a minimal layer of
"annoyance" for anyone wanting to boot what they aren't supposed to
boot.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


