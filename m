Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEY4F-0000dI-Ot
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2008 17:46:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEY4C-0000ZJ-SZ
	for grub-devel@gnu.org; Mon, 14 Jan 2008 17:46:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEY4B-0000W8-AX
	for grub-devel@gnu.org; Mon, 14 Jan 2008 17:46:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEY4B-0000Vx-3U
	for grub-devel@gnu.org; Mon, 14 Jan 2008 17:46:03 -0500
Received: from flatline.sindominio.net ([82.144.4.26])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1JEY4B-0002sp-1e
	for grub-devel@gnu.org; Mon, 14 Jan 2008 17:46:03 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 5F375A1C1E7B
	for <grub-devel@gnu.org>; Mon, 14 Jan 2008 23:45:58 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id Ytf8wHSpCpqb for <grub-devel@gnu.org>;
	Mon, 14 Jan 2008 23:45:58 +0100 (CET)
Received: from nubol.oskuro.net (17.pool85-52-167.static.orange.es
	[85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id 97D45A1C1E7E
	for <grub-devel@gnu.org>; Mon, 14 Jan 2008 21:32:39 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 673773AF0BC; Mon, 14 Jan 2008 21:32:25 +0100 (CET)
Date: Mon, 14 Jan 2008 21:32:25 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20080114203225.GA21792@nubol.oskuro.net>
References: <20080114141015.GA27293@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20080114141015.GA27293@thorin>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.23-1-686 i686)
User-Agent: Mutt/1.5.17 (2007-12-11)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] fix flickering timeout message for slow terminals
	(gfxterm)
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
X-List-Received-Date: Mon, 14 Jan 2008 22:46:05 -0000

Hi Robert,

On Mon, Jan 14, 2008 at 03:10:15PM +0100, Robert Millan wrote:
> +      char *prelude =3D "   The highlighted entry will be booted autom=
atically in";
> +      grub_printf ("%s %ds.    ", second_stage ? "" : prelude, timeout=
);

As you feared, this is not nice from a i18n POV. Concatenating strings
like this will make the message untranslatable for a number of
languages.

> -	  grub_printf ("\
> -   The highlighted entry will be booted automatically in %d s.    ",
> -		       timeout);

This one is ok, though.

Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


