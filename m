Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEugI-0001cf-1k
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 17:54:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEugG-0001b5-Bi
	for grub-devel@gnu.org; Tue, 15 Jan 2008 17:54:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEugF-0001aU-NH
	for grub-devel@gnu.org; Tue, 15 Jan 2008 17:54:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEugF-0001aO-I8
	for grub-devel@gnu.org; Tue, 15 Jan 2008 17:54:51 -0500
Received: from flatline.sindominio.net ([82.144.4.26])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1JEugE-0003rF-KW
	for grub-devel@gnu.org; Tue, 15 Jan 2008 17:54:51 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 66EDAA0A54CC
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 23:54:45 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id M-qZ3lRIl57c for <grub-devel@gnu.org>;
	Tue, 15 Jan 2008 23:54:45 +0100 (CET)
Received: from nubol.oskuro.net (17.pool85-52-167.static.orange.es
	[85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id 81CEDA005B96
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 23:54:44 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id C40683AF0F4; Tue, 15 Jan 2008 23:54:35 +0100 (CET)
Date: Tue, 15 Jan 2008 23:54:35 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20080115225435.GA21928@nubol.oskuro.net>
References: <20080114141015.GA27293@thorin>
	<20080114203225.GA21792@nubol.oskuro.net>
	<20080114231855.GA18277@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20080114231855.GA18277@thorin>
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
X-List-Received-Date: Tue, 15 Jan 2008 22:54:52 -0000

On Tue, Jan 15, 2008 at 12:18:55AM +0100, Robert Millan wrote:
> Is this better?
> +      char *msg =3D "   The highlighted entry will be booted automatic=
ally in %ds.    ";
> +      char *msg_end =3D grub_strchr (msg, '%');
> +
> +      grub_printf (second_stage ? msg_end : msg, timeout);

Yes; however as discussed on IRC we'll eventually have to take into
account plural form handling. I need to discuss this with Danilo Segan
or Christian Perrier for this particular case.

Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


