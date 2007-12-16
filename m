Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J3wN1-00049o-5M
	for mharc-grub-devel@gnu.org; Sun, 16 Dec 2007 11:29:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J3wN0-00047d-56
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:29:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J3wMv-0003vF-Cx
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:29:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J3wMv-0003v0-9r
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:29:33 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J3wMu-0008Sq-Ve
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:29:33 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 16 Dec 2007 11:29:31 -0500
Received: from 146-115-31-231.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com
	(146-115-31-231.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com
	[146.115.31.231]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 16 Dec 2007
	11:29:31 -0500
Message-ID: <20071216112931.jbeer76zkgsgkc8w@webmail.spamcop.net>
Date: Sun, 16 Dec 2007 11:29:31 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <ca0f59980712140411u1258c990k357776e57b97ae6f@mail.gmail.com>
	<20071216111750.GB7945@thorin>
In-Reply-To: <20071216111750.GB7945@thorin>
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
Subject: Re: [PATCH] Use linker script to remove unnecessary sections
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
X-List-Received-Date: Sun, 16 Dec 2007 16:29:38 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Fri, Dec 14, 2007 at 08:11:36PM +0800, Bean wrote:
>> Hi,
>>
>> This patch use customized linker script to build *.img and *.mod
>> files, it should remove unnecessary sections created by the compiler.
>>
>>
>> 2007-12-14  Bean  <bean123ch@gmail.com>
>>
>> =09* conf/i386-pc.rmk (COMMON_LDFLAGS): Use ldscript to link.
>>
>> =09* aclocal.m4 (grub_PROG_OBJCOPY_ABSOLUTE): Test ldscript.
>>
>> =09* configure.ac : Remove the '--build-id=3Dnone' flag.
>
> This probably breaks other targets than i386-pc.  linuxbios and ieee1275
> both use ELF.

But they don't use objcopy, they use strip.  The goal is to switch =20
i386-pc from the buggy and simple objcopy to more powerful and =20
flexible ld.  The same could be done to replace strip for other =20
platforms while keeping ELF format for the output.

I agree that we should avoid naming highly target-specific linker =20
scripts in a generic way.  "i386-pc.ld" might be a better name.  The =20
linker script for modules perhaps could be generic, but this is for =20
*.img files.

--=20
Regards,
Pavel Roskin


