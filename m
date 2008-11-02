Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KwgQO-0006GH-Vh
	for mharc-grub-devel@gnu.org; Sun, 02 Nov 2008 12:07:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KwgQM-0006Fz-V2
	for grub-devel@gnu.org; Sun, 02 Nov 2008 12:07:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KwgQL-0006Ev-Ic
	for grub-devel@gnu.org; Sun, 02 Nov 2008 12:07:38 -0500
Received: from [199.232.76.173] (port=59868 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KwgQL-0006Es-Eb
	for grub-devel@gnu.org; Sun, 02 Nov 2008 12:07:37 -0500
Received: from flatline.sindominio.net ([82.144.4.26]:44430)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1KwgQL-0003s5-BF
	for grub-devel@gnu.org; Sun, 02 Nov 2008 12:07:37 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 2F662A188503
	for <grub-devel@gnu.org>; Sun,  2 Nov 2008 18:07:33 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id GNkPk2XsmvXY for <grub-devel@gnu.org>;
	Sun,  2 Nov 2008 18:07:33 +0100 (CET)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id E2BBCA066F86
	for <grub-devel@gnu.org>; Sun,  2 Nov 2008 18:07:32 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id DF5B13AF312; Sun,  2 Nov 2008 18:07:30 +0100 (CET)
Date: Sun, 2 Nov 2008 18:07:30 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20081102170730.GA20848@nubol.oskuro.net>
References: <87y711o7z5.fsf@jidanni.org> <20081101124610.GB14721@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20081101124610.GB14721@thorin>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.26-1-686 i686)
User-Agent: Mutt/1.5.18 (2008-05-17)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: too many commands, "help" output rolls of screen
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
X-List-Received-Date: Sun, 02 Nov 2008 17:07:39 -0000

On Sat, Nov 01, 2008 at 01:46:10PM +0100, Robert Millan wrote:
> > output will roll off the standard sized console. Please remove some
> > commands so there aren't so many that they roll off the screen.
> 'set pager=3D1' solves this.  Btw, should we make it the default?

totally, this is very annoying by default. :)

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


