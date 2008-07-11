Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHENx-0004q7-Fk
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 04:53:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHENv-0004pP-Hg
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:53:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHENt-0004oy-Su
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:53:47 -0400
Received: from [199.232.76.173] (port=59199 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHENt-0004os-OI
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:53:45 -0400
Received: from c60.cesmail.net ([216.154.195.49]:19250)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KHENs-0007F7-Co
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:53:45 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 11 Jul 2008 04:53:42 -0400
Received: from pool-71-175-118-78.phlapa.east.verizon.net
	(pool-71-175-118-78.phlapa.east.verizon.net [71.175.118.78]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 11 Jul 2008
	04:53:42 -0400
Message-ID: <20080711045342.b0nyj58aduwo0co8-cebfxv@webmail.spamcop.net>
Date: Fri, 11 Jul 2008 04:53:42 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 11 Jul 2008 08:53:47 -0000

Quoting Christian Franke <Christian.Franke@t-online.de>:

> #define grub_swap_bytes32(x) \
> ({ \
>   grub_uint32_t _x =3D (x), _y; \
>   asm ( \
>        "xchgb %b0,%h0\n" \
>        "roll $0x10,%0\n" \
>        "xchgb %b0,%h0\n" \
>        : "=3Dq"(_y) : "0"(_x) \
>    ); \
>    _y; \
> })

Results are much better for the inline implementation with gcc 4.3.1 =20
(Fedora development AKA Rawhide).

I tried the idea I suggested (let gcc use any register and optimize in =20
the assembler).  The result was a true monstrosity, and it failed to =20
beat your approach, where gcc is forced to use the first four =20
registers.  The size of all modules together increased by 8 bytes.

However, this code beats everything in my tests by a wide margin:

#define grub_swap_lo(x) \
({ \
   grub_uint32_t _x =3D (x), _y; \
   asm ( \
        "xchgb %b0,%h0\n" \
        : "=3Dq"(_y) : "0"(_x) \
    ); \
    _y; \
})
#define grub_swap_hi(x) \
({ \
   grub_uint32_t _x =3D (x), _y; \
   asm ( \
        "roll $0x10,%0\n" \
        : "=3Dr"(_y) : "0"(_x) \
    ); \
    _y; \
})
#define grub_swap_bytes32(x) grub_swap_lo(grub_swap_hi(grub_swap_lo(x)))

It needs some cleanups to avoid warnings and use better names, but I =20
think it should go in.  Telling gcc the little details really helps.

Sum of module sizes ("du -b -S"):

366976  original
364988  "=3Dq", xchgb
365460  "=3Dq", rolw $8,%w0
365420  "=3Dr", rolw $8,%w0
364996  monstrosity ("=3Dr", conditional xchgb/rolw)
364728  "little details"

With my compiler, everything beats the code we have.

--=20
Regards,
Pavel Roskin


