Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Llac8-0004GP-Oo
	for mharc-grub-devel@gnu.org; Sun, 22 Mar 2009 23:14:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Llac7-0004EZ-0U
	for grub-devel@gnu.org; Sun, 22 Mar 2009 23:14:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Llac2-00047x-EH
	for grub-devel@gnu.org; Sun, 22 Mar 2009 23:14:10 -0400
Received: from [199.232.76.173] (port=32936 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Llac2-00047n-AQ
	for grub-devel@gnu.org; Sun, 22 Mar 2009 23:14:06 -0400
Received: from flatline.sindominio.net ([82.144.4.26]:36075)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1Llac1-0002mo-To
	for grub-devel@gnu.org; Sun, 22 Mar 2009 23:14:06 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id A41E5A1D4917;
	Mon, 23 Mar 2009 04:14:03 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024)
	with ESMTP id T-iQ2z93Godl; Mon, 23 Mar 2009 04:14:03 +0100 (CET)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id 5EC0FA1B0297;
	Mon, 23 Mar 2009 04:14:03 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id AAD113AFCD3; Mon, 23 Mar 2009 04:23:39 +0100 (CET)
Date: Mon, 23 Mar 2009 04:23:39 +0100
From: Jordi Mallach <jordi@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090323032339.GA27423@nubol.oskuro.net>
References: <1236620234.16943.20.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <1236620234.16943.20.camel@mj>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.26-1-686 i686)
User-Agent: Mutt/1.5.18 (2008-05-17)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: daenzer@debian.org
Subject: Re: [PATCH] Use hfs case ordering - another try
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
X-List-Received-Date: Mon, 23 Mar 2009 03:14:11 -0000

Hi Pavel,

On Mon, Mar 09, 2009 at 01:37:14PM -0400, Pavel Roskin wrote:
> Hello!
>=20
> It's a shame the discussion about hfs got nowhere.  I've made another
> patch.  I didn't look at the Linux hfs sources or at any previous
> patches.  I took the case ordering table from hfsutils 3.2.6, which is
> licensed under GPL v2 or newer.  Then I ran the table through a simple
> program to make it more readable (attached for reference).  The values
> in the table have been normalized to avoid gaps.  Values for equal
> characters are initialized on the same line for readability.

Thanks for rescuing this fix!

Felix uploaded a new GRUB snapshot which should include this patch.

However, I'm having the same boot problems as before. I've installed
the new version of GRUB to OF, and when I boot I get the known "initrd:
command not found" error.

Furthermore, the search command still appears to fail on at least Apple
OF, and if it's in my boot commandlist, it'll set root to an invalid devi=
ce,
making the boot fail with "you need to load the kernel first".

Has anyone else had success with this patch in Debian or using SVN/Git co=
de,
on PPC?

Thanks,
Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/


