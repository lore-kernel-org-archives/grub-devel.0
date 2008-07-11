Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHEc2-00036X-5j
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 05:08:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHEbu-0002y2-Eb
	for grub-devel@gnu.org; Fri, 11 Jul 2008 05:08:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHEbn-0002t9-AG
	for grub-devel@gnu.org; Fri, 11 Jul 2008 05:08:12 -0400
Received: from [199.232.76.173] (port=53232 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHEbh-0002rO-Ic
	for grub-devel@gnu.org; Fri, 11 Jul 2008 05:08:01 -0400
Received: from c60.cesmail.net ([216.154.195.49]:52226)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KHEbf-0002L4-VM
	for grub-devel@gnu.org; Fri, 11 Jul 2008 05:08:00 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 11 Jul 2008 05:07:58 -0400
Received: from pool-71-175-118-78.phlapa.east.verizon.net
	(pool-71-175-118-78.phlapa.east.verizon.net [71.175.118.78]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 11 Jul 2008
	05:07:58 -0400
Message-ID: <20080711050758.mg9lg38ioksocosw-cebfxv@webmail.spamcop.net>
Date: Fri, 11 Jul 2008 05:07:58 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <1215264476.26019.160.camel@localhost>
	<1215293427.17114.2.camel@dv> <1215298499.26019.192.camel@localhost>
	<20080706183042.GA22023@thorin> <1215374534.26019.194.camel@localhost>
	<48726DB3.9000809@t-online.de> <4873AC32.3060004@t-online.de>
	<1215586047.31230.27.camel@dv> <1KGZ7b-1EcJsG0@fwd32.aul.t-online.de>
	<1215626250.26246.9.camel@dv> <48766231.9050006@t-online.de>
	<20080711045342.b0nyj58aduwo0co8-cebfxv@webmail.spamcop.net>
In-Reply-To: <20080711045342.b0nyj58aduwo0co8-cebfxv@webmail.spamcop.net>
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
X-List-Received-Date: Fri, 11 Jul 2008 09:08:17 -0000

Quoting Pavel Roskin <proski@gnu.org>:

> 366976  original
> 364988  "=3Dq", xchgb
> 365460  "=3Dq", rolw $8,%w0
> 365420  "=3Dr", rolw $8,%w0
> 364996  monstrosity ("=3Dr", conditional xchgb/rolw)
> 364728  "little details"

Marginally better (by just 12 bytes):
364716  "little details" + "monstrosity"

#define grub_swap_lo(x) \
({ \
   grub_uint32_t _x =3D (x), _y; \
   asm ( \
        ".ifc %0,%%eax\n" \
        "xchgb %b0,%h0\n" \
        ".else\n" \
        ".ifc %0,%%ebx\n" \
        "xchgb %b0,%h0\n" \
        ".else\n" \
        ".ifc %0,%%ecx\n" \
        "xchgb %b0,%h0\n" \
        ".else\n" \
        ".ifc %0,%%edx\n" \
        "xchgb %b0,%h0\n" \
        ".else\n" \
        "rolw $8,%w0\n" \
        ".endif\n" \
        ".endif\n" \
        ".endif\n" \
        ".endif\n" \
        : "=3Dr"(_y) : "0"(_x) \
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

--=20
Regards,
Pavel Roskin


