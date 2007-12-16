Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J3xBS-00049X-NR
	for mharc-grub-devel@gnu.org; Sun, 16 Dec 2007 12:21:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J3xBP-00048w-SW
	for grub-devel@gnu.org; Sun, 16 Dec 2007 12:21:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J3xBN-00048N-Dj
	for grub-devel@gnu.org; Sun, 16 Dec 2007 12:21:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J3xBN-00048K-7a
	for grub-devel@gnu.org; Sun, 16 Dec 2007 12:21:41 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J3xBM-0001Ye-Tz
	for grub-devel@gnu.org; Sun, 16 Dec 2007 12:21:41 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 16 Dec 2007 12:21:40 -0500
Received: from 146-115-31-231.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com
	(146-115-31-231.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com
	[146.115.31.231]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 16 Dec 2007
	12:21:39 -0500
Message-ID: <20071216122139.abxcq4cicc8gwoco@webmail.spamcop.net>
Date: Sun, 16 Dec 2007 12:21:39 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <1196963148.15804.44.camel@dv> <20071215105453.GB16364@thorin>
	<87wsrf2raa.fsf@lab.ossystems.com.br> <20071216110342.GB7069@thorin>
In-Reply-To: <20071216110342.GB7069@thorin>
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
X-List-Received-Date: Sun, 16 Dec 2007 17:21:44 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Sun, Dec 16, 2007 at 02:32:29AM -0200, Otavio Salvador wrote:
>> Robert Millan <rmh@aybabtu.com> writes:
>>
>> > So it seems nobody objected.  What do we need to proceed?
>>
>> Prepare a file with authors names to be used during the conversion and
>> a run to git-cvsimport using it? :-)
>
> I mean in the context of Savannah.

This page has the necessary information:
http://savannah.gnu.org/maintenance/UsingGit

You'll probably need to enable Git support on Savannah first (I don't =20
see it mentioned, but it should be easy), just to make sure it's OK =20
and you have the necessary permissions.

Next step is the conversion.  That page tells how to get the CVS =20
repository from Savannah.  I would probably use git-cvsimport from the =20
latest git for the conversion.  Or maybe I would try parsecvs as well =20
and check the results.  It's very important to verify the repository =20
with gitk and qgit.

Then push the repository to Savannah as described.  Make sure you can =20
check out.  If you have anything to commit and push, check it too =20
(maybe some documentation change mentioning git).  Once everything is =20
working, disable CVS support for the project.

--=20
Regards,
Pavel Roskin


