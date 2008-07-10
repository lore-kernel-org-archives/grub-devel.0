Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KH2IU-0001iU-7L
	for mharc-grub-devel@gnu.org; Thu, 10 Jul 2008 15:59:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KH2IS-0001hd-7E
	for grub-devel@gnu.org; Thu, 10 Jul 2008 15:59:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KH2IQ-0001gl-IF
	for grub-devel@gnu.org; Thu, 10 Jul 2008 15:59:19 -0400
Received: from [199.232.76.173] (port=39251 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KH2IQ-0001gg-Fb
	for grub-devel@gnu.org; Thu, 10 Jul 2008 15:59:18 -0400
Received: from c60.cesmail.net ([216.154.195.49]:12771)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KH2IP-0002IJ-SV
	for grub-devel@gnu.org; Thu, 10 Jul 2008 15:59:18 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 10 Jul 2008 15:59:14 -0400
Received: from 72-165-98-67.dia.static.qwest.net
	(72-165-98-67.dia.static.qwest.net [72.165.98.67]) by
	webmail.spamcop.net
	(Horde MIME library) with HTTP; Thu, 10 Jul 2008 15:59:14 -0400
Message-ID: <20080710155914.ptwl8lyulk4oc0gk-cebfxv@webmail.spamcop.net>
Date: Thu, 10 Jul 2008 15:59:14 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <1215264476.26019.160.camel@localhost>
	<1215293427.17114.2.camel@dv> <1215298499.26019.192.camel@localhost>
	<20080706183042.GA22023@thorin> <1215374534.26019.194.camel@localhost>
	<48726DB3.9000809@t-online.de> <4873AC32.3060004@t-online.de>
	<1215586047.31230.27.camel@dv> <1KGZ7b-1EcJsG0@fwd32.aul.t-online.de>
	<1215626250.26246.9.camel@dv> <48766231.9050006@t-online.de>
In-Reply-To: <48766231.9050006@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Endianness macros capitalization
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
X-List-Received-Date: Thu, 10 Jul 2008 19:59:20 -0000

Quoting Christian Franke <Christian.Franke@t-online.de>:

> GCC optimizer does a good job optimizing register use, but function
> call is still better:
>
> Debian gcc 4.1.2-7:
> inline (portable)=3D357,asm (%%eax)=3D126, asm (%0)=3D107, function=3D104
>
> Cygwin gcc 3.4.4:
> inline (portable)=3D340, asm (%%eax)=3D124, asm (%0)=3D104, function=3D96

Thank you for testing!  We could do better with the bswap instruction, =20
but it appeared in 486.  I think we still need to support 386.

I understand you are counting the function body, so the =20
calling/inlining code is bigger by more than just 3 or 8 bytes.  If =20
the code grows, so will the number of the calls or the inline sites.  =20
Yet the function size will remain the same.

Chances are that if we use 3 "rol"s and allow all general purpose =20
registers, we may save a couple more bytes, because the assembler will =20
still convert rol to xchg when possible, whereas gcc will be able to =20
use non-e*x registers if needed.

But I don't want to ask you to spend any more time on it.  I think =20
we'll have to go with the function for 32 bit.

--=20
Regards,
Pavel Roskin


