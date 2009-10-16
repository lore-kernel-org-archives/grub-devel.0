Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MypFt-00031q-Bp
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 12:02:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MypFr-0002zy-Bv
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:02:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MypFm-0002wh-DB
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:02:10 -0400
Received: from [199.232.76.173] (port=37028 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MypFl-0002wW-Tg
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:02:06 -0400
Received: from flatline.sindominio.net ([82.144.4.26]:43724)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1MypFl-0006Bu-AW
	for grub-devel@gnu.org; Fri, 16 Oct 2009 12:02:05 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id E1E9E262BC0
	for <grub-devel@gnu.org>; Fri, 16 Oct 2009 18:02:02 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id e6aELq5gwKYo for <grub-devel@gnu.org>;
	Fri, 16 Oct 2009 18:01:59 +0200 (CEST)
Received: from nubol.oskuro.net (249.109.221.87.dynamic.jazztel.es
	[87.221.109.249])
	by flatline.sindominio.net (Postfix) with ESMTPA id C74D3262B84
	for <grub-devel@gnu.org>; Fri, 16 Oct 2009 18:01:58 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id E1AF23AE42F; Fri, 16 Oct 2009 18:01:56 +0200 (CEST)
Date: Fri, 16 Oct 2009 18:01:56 +0200
From: Jordi Mallach <jordi@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091016160156.GA4986@nubol.oskuro.net>
References: <4AD8514E.2040304@gmail.com>
 <4AD87D15.7060408@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <4AD87D15.7060408@gmail.com>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.30-2-686 i686)
User-Agent: Mutt/1.5.20 (2009-06-14)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Refuse to install on XFS destroying its superblock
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
X-List-Received-Date: Fri, 16 Oct 2009 16:02:11 -0000

On Fri, Oct 16, 2009 at 04:03:01PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
> +  if (memcmp (tmp_img, "XFSB", 4) =3D=3D 0)
> +    grub_util_error ("Can't install on XFS.");

Can this error message give some more detail on what the problem is?

Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


