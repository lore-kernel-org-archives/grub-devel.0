Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KE2J8-0005jz-HM
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2008 09:23:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KE2J6-0005jK-DU
	for grub-devel@gnu.org; Wed, 02 Jul 2008 09:23:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KE2J4-0005iz-NJ
	for grub-devel@gnu.org; Wed, 02 Jul 2008 09:23:35 -0400
Received: from [199.232.76.173] (port=56295 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KE2J4-0005iw-L2
	for grub-devel@gnu.org; Wed, 02 Jul 2008 09:23:34 -0400
Received: from c60.cesmail.net ([216.154.195.49]:35027)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KE2J4-0004lV-BB
	for grub-devel@gnu.org; Wed, 02 Jul 2008 09:23:34 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 02 Jul 2008 09:23:33 -0400
Received: from pool-71-175-118-78.phlapa.east.verizon.net
	(pool-71-175-118-78.phlapa.east.verizon.net [71.175.118.78]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 02 Jul 2008
	09:23:33 -0400
Message-ID: <20080702092333.dfxxd0pl008so448-cebfxv@webmail.spamcop.net>
Date: Wed, 02 Jul 2008 09:23:33 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1214964880.7362.17.camel@dv> <1214966028.9353.95.camel@localhost>
	<20080702002031.7gkuoel14wg80c0k-cebfxv@webmail.spamcop.net>
	<486B57EF.2050300@isaac.cedarswampstudios.org>
In-Reply-To: <486B57EF.2050300@isaac.cedarswampstudios.org>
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
Subject: Re: Eliminating grub_size_t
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
X-List-Received-Date: Wed, 02 Jul 2008 13:23:36 -0000

Quoting Isaac Dupree <id@isaac.cedarswampstudios.org>:

>> I mean that if, say, GRUB fails to read reiserfs, I'd like to be  =20
>> able to reproduce the problem in grub-fstest even if I'm compiling  =20
>> it on x86_64.
>
> In this case, so we're producing a 32-bit, pc grub image.  To have a
> similar effect in grub-fstest, we'd need to define grub_size_t to be a
> 32-bit quantity when compiling that too, am I right?  Is there any
> reason not to just have grub-fstest try to imitate whatever the
> bootloader image decides it needs?  So if some platform requires a
> 64-bit bootloader and we're running on 32-bits, we may need a 64-bit
> grub_size_t in both places (well, this is maybe not likely to work
> entirely, but GCC can generate the operations -- or we could just use
> 32 bit for grub-fstest then if we think it's the least-nonsensical
> thing to do in that hypothetical situation).

I don't think we need 64-bit grub_size_t anywhere, even in 64-bit bootloader=
s.

--=20
Regards,
Pavel Roskin


