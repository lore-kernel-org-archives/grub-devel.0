Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J6Iuk-0001rT-8i
	for mharc-grub-devel@gnu.org; Sat, 22 Dec 2007 23:58:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J6Iui-0001pS-Qm
	for grub-devel@gnu.org; Sat, 22 Dec 2007 23:58:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J6Iue-0001mY-In
	for grub-devel@gnu.org; Sat, 22 Dec 2007 23:58:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J6Iue-0001mV-Du
	for grub-devel@gnu.org; Sat, 22 Dec 2007 23:58:08 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J6Iue-0007Ja-4L
	for grub-devel@gnu.org; Sat, 22 Dec 2007 23:58:08 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 22 Dec 2007 23:58:07 -0500
Received: from pool-72-82-58-60.rcmdva.east.verizon.net
	(pool-72-82-58-60.rcmdva.east.verizon.net [72.82.58.60]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sat, 22 Dec 2007
	23:58:07 -0500
Message-ID: <20071222235807.7f3fpatkcgw4w400@webmail.spamcop.net>
Date: Sat, 22 Dec 2007 23:58:07 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <1196963148.15804.44.camel@dv> <200712180357.38552.okuji@enbug.org>
	<8763yww6mc.fsf@lab.ossystems.com.br>
	<200712220928.28355.okuji@enbug.org> <20071222111629.GA4788@thorin>
In-Reply-To: <20071222111629.GA4788@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: Switching to git?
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
X-List-Received-Date: Sun, 23 Dec 2007 04:58:13 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> Maybe you find interesting to know that I never use RCS (any of them) merg=
ing
> feature at all.  I prefer to extract patches from RCS and manage them myse=
lf.
> I often even manage branches by hand as well.

Just to clear any misunderstanding, extracting a patch and applying to =20
another file is still merging.  Unlike the 3-way merge, the patch =20
command won't generate a merged file with conflicts that require =20
manual editing.  But more trivial kinds of merging will happen is the =20
patch command considers it safe.  Applying a patch cleanly doesn't =20
guarantee that the resulting file will compile and/or work properly.

Some bugs caused by merging can be avoided like other bugs, i.e. by =20
using sane programming and testing practices.  Some bugs just need to =20
be tracked down.  That's just a fact of life.  For instance, some code =20
could be duplicated in one branch and fixed in another, resulting in =20
one copy being unfixed.  A patch could introduce a call to a function =20
that changed its semantic after the base revision of the patch.  Both =20
can be prevented, but only to a degree.

--=20
Regards,
Pavel Roskin


