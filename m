Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LW1Qi-0001E4-CL
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 23:38:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LW1Qg-0001CT-OX
	for grub-devel@gnu.org; Sat, 07 Feb 2009 23:38:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LW1Qf-0001Ad-1Q
	for grub-devel@gnu.org; Sat, 07 Feb 2009 23:38:02 -0500
Received: from [199.232.76.173] (port=43753 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LW1Qe-0001AL-Qy
	for grub-devel@gnu.org; Sat, 07 Feb 2009 23:38:00 -0500
Received: from c60.cesmail.net ([216.154.195.49]:47638)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LW1Qe-0003sx-Fa
	for grub-devel@gnu.org; Sat, 07 Feb 2009 23:38:00 -0500
Received: from unknown (HELO webmail1) ([192.168.1.181])
	by c60.cesmail.net with ESMTP; 07 Feb 2009 23:37:59 -0500
Received: from 209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com
	(209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com [209.6.146.114])
	by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sat, 07 Feb 2009
	23:38:36 -0500
Message-ID: <20090207233836.1yh2s7te1ccgo0wc-cebfxv@webmail.spamcop.net>
Date: Sat, 07 Feb 2009 23:38:36 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <1233040781.5108.98.camel@thor.local> <20090207194859.GC988@thorin>
In-Reply-To: <20090207194859.GC988@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Michel =?utf-8?b?RMOkbnplcg==?= <michel@daenzer.net>
Subject: Re: hfs patch (Re: State of GRUB on PowerPC)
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
X-List-Received-Date: Sun, 08 Feb 2009 04:38:03 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Tue, Jan 27, 2009 at 08:19:41AM +0100, Michel D=C3=A4nzer wrote:
>> +/*
>> + * unsigned char caseorder[]
>> + *
>> + * Defines the lexical ordering of characters on the Macintosh
>> + *
>> + * Composition of the 'casefold' and 'order' tables from ARDI's code
>> + * with the entry for 0x20 changed to match that for 0xCA to remove
>> + * special case for those two characters.
>> + */
>> +static unsigned char caseorder[256] =3D {
>> +=090x00,0x01,0x02,0x03,0x04,0x05,0x06,0x07,0x08,0x09,0x0A,0x0B,0x0C,0x0D=
,0x0E,0x0F,
>
> Could you be more specific about what the table contents mean?

Michel may know better, but I think it's the order of characters.  =20
Those with the lower order go first in the sorted binary tree.  Those =20
with the same order are equivalent on the filesystem level.  That is, =20
"foo" can only be between "bar" and "quux" in the node tree.  "foo" =20
and "Foo" are the same tree node and thus the same file.

>> +  for (i =3D 0; i < k1->strlen && i < k2->strlen; i++) {
>> +    cmp =3D caseorder[k1->str[i]] - caseorder[k2->str[i]];
>
> I think "a =3D (b !=3D c)" would be more efficient (and also work).

I don't think so.

"The function strcasecmp() returns a positive integer if, disregarding =20
case, string s1 is lexically greater than string s2; zero if, other =20
than case the two strings are identical; and a negative integer if, =20
disregarding case, string s1 is lexically less than string s2."

--=20
Regards,
Pavel Roskin


