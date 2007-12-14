Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J3DEb-00046I-3E
	for mharc-grub-devel@gnu.org; Fri, 14 Dec 2007 11:17:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J3DEZ-00043p-6w
	for grub-devel@gnu.org; Fri, 14 Dec 2007 11:17:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J3DEX-000414-Il
	for grub-devel@gnu.org; Fri, 14 Dec 2007 11:17:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J3DEX-00040x-B3
	for grub-devel@gnu.org; Fri, 14 Dec 2007 11:17:53 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J3DEX-0005bs-2h
	for grub-devel@gnu.org; Fri, 14 Dec 2007 11:17:53 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 14 Dec 2007 11:17:52 -0500
Received: from static-72-92-88-10.phlapa.fios.verizon.net
	(static-72-92-88-10.phlapa.fios.verizon.net [72.92.88.10]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 14 Dec 2007
	11:17:51 -0500
Message-ID: <20071214111751.sg14rfb84koksws0@webmail.spamcop.net>
Date: Fri, 14 Dec 2007 11:17:51 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Bean <bean123ch@gmail.com>
References: <ca0f59980712140411u1258c990k357776e57b97ae6f@mail.gmail.com>
In-Reply-To: <ca0f59980712140411u1258c990k357776e57b97ae6f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Fri, 14 Dec 2007 16:17:55 -0000

Quoting Bean <bean123ch@gmail.com>:

> Hi,
>
> This patch use customized linker script to build *.img and *.mod
> files, it should remove unnecessary sections created by the compiler.

Thanks!  Looks good to me.  Actually, if we stop using objcopy, we  
don't need to test it at all.  Or we can reuse the test to test ld in  
place of objcopy.

I tend to prefer the removal of grub_PROG_OBJCOPY_ABSOLUTE, as it's  
designed to find a specific bug in some old version of objcopy, and if  
we discover any issues with ld (I hope not), we'll have to use  
different tests to detect them.

We may want to use architecture specific ld scripts, but that can be  
corrected in further patches.

-- 
Regards,
Pavel Roskin


