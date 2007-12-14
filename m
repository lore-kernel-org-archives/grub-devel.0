Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J34KH-0003eh-Ie
	for mharc-grub-devel@gnu.org; Fri, 14 Dec 2007 01:47:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J34KF-0003cC-NK
	for grub-devel@gnu.org; Fri, 14 Dec 2007 01:47:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J34KD-0003Y3-Aa
	for grub-devel@gnu.org; Fri, 14 Dec 2007 01:47:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J34KD-0003Xl-4O
	for grub-devel@gnu.org; Fri, 14 Dec 2007 01:47:09 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J34KC-0005ET-KG
	for grub-devel@gnu.org; Fri, 14 Dec 2007 01:47:08 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 14 Dec 2007 01:47:07 -0500
Received: from pool-71-175-123-81.phlapa.east.verizon.net
	(pool-71-175-123-81.phlapa.east.verizon.net [71.175.123.81]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 14 Dec 2007
	01:47:07 -0500
Message-ID: <20071214014707.fd3g4ayeoskw0gcs@webmail.spamcop.net>
Date: Fri, 14 Dec 2007 01:47:07 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Bean <bean123ch@gmail.com>
References: <1195873630.7449.8.camel@dv>
	<1196029564.26555.9.camel@localhost.localdomain>
	<1196072924.26555.13.camel@localhost.localdomain>
	<1196080540.13422.7.camel@dv>
	<1196081685.26555.25.camel@localhost.localdomain>
	<1196082387.14380.6.camel@dv> <20071212154534.GB8783@thorin>
	<20071214004538.pthqu4q1fooookwc@webmail.spamcop.net>
	<ca0f59980712132210s3df9379aw8d639b8e19bbdfd9@mail.gmail.com>
In-Reply-To: <ca0f59980712132210s3df9379aw8d639b8e19bbdfd9@mail.gmail.com>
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
Subject: Re: [PATCH] Fix for linker build ID in Fedora 8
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
X-List-Received-Date: Fri, 14 Dec 2007 06:47:11 -0000

Quoting Bean <bean123ch@gmail.com>:

> Hi,
>
> In fact, i would prefer to use linker script to solve this problem.

OK, one approach would be to have an equivalent to "--build-id=3Dnone" =20
that would work with all versions of ld.  That would be a nice =20
simplification, but it would still be working around objcopy bugs =20
before objcopy.

Another, more radical approach, would be to make ld work as objcopy =20
and output the binary, thus avoiding the stage with *.exec files.

We would depend on the fact that if objcopy can output in the binary =20
format, ld can do it as well.  I think it's a safe assumption.

We could have separate ld scripts for different targets and different =20
outputs, such as *.mod and *.img files.

> Linker script direct the link process, you can combine the sections in
> any way you want. For example, the following linker script:
>
> SECTIONS
>      {
>        .=3D0x8000
>        .text :
>        {
>          *(.text)
>        }
>      }
>
> should only copy .text section to the output expectable.

We would need a script to remove a section (.note.gnu.build-id) or =20
maybe all sections with names starting with ".note" and a command to =20
set output format to  binary (if possible, it can be done on the =20
command line too).

--=20
Regards,
Pavel Roskin


