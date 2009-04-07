Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrG98-0000UH-7p
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2009 14:35:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrG95-0000Qv-NB
	for grub-devel@gnu.org; Tue, 07 Apr 2009 14:35:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrG90-0000GH-JZ
	for grub-devel@gnu.org; Tue, 07 Apr 2009 14:35:39 -0400
Received: from [199.232.76.173] (port=53808 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrG90-0000Fw-3r
	for grub-devel@gnu.org; Tue, 07 Apr 2009 14:35:34 -0400
Received: from flatline.sindominio.net ([82.144.4.26]:52097)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1LrG8z-0005hN-Eh
	for grub-devel@gnu.org; Tue, 07 Apr 2009 14:35:33 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id E9BAAA1DA4D4
	for <grub-devel@gnu.org>; Tue,  7 Apr 2009 20:35:26 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id b9DT3+GZUPdb for <grub-devel@gnu.org>;
	Tue,  7 Apr 2009 20:35:26 +0200 (CEST)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id 6C9FEA19B5A5
	for <grub-devel@gnu.org>; Tue,  7 Apr 2009 20:35:26 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 34F2F3AE5E3; Tue,  7 Apr 2009 20:35:25 +0200 (CEST)
Date: Tue, 7 Apr 2009 20:35:25 +0200
From: Jordi Mallach <jordi@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090407183524.GA6830@nubol.oskuro.net>
References: <20090402205915.GA21691@nubol.oskuro.net>
	<49DB77DF.1070808@gentoo.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <49DB77DF.1070808@gentoo.org>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.29-1-686 i686)
User-Agent: Mutt/1.5.18 (2008-05-17)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: PowerPC build is broken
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
X-List-Received-Date: Tue, 07 Apr 2009 18:35:40 -0000

On Tue, Apr 07, 2009 at 11:57:19AM -0400, Joseph Jezak wrote:
> > I've looked here and there, and can't figure out what's missing. Can =
anyone
> > help? I strongly suspect this was caused by Bean's huge patch on 2009=
-03-21,
> > versions up to 2009-03-14 did build.
> I tried with a checkout from today and it builds and boots fine on my
> Powerbook G4. Are you still having issues building grub?

No, this was related to the [BUGFIX] thread and was fixed by phcoder on a
recent commit.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


