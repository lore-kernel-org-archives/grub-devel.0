Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJqjX-000058-CK
	for mharc-grub-devel@gnu.org; Fri, 18 Jul 2008 10:14:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJqjW-0008W8-2v
	for grub-devel@gnu.org; Fri, 18 Jul 2008 10:14:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJqjT-0008VA-9x
	for grub-devel@gnu.org; Fri, 18 Jul 2008 10:14:53 -0400
Received: from [199.232.76.173] (port=41422 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJqjT-0008V7-4f
	for grub-devel@gnu.org; Fri, 18 Jul 2008 10:14:51 -0400
Received: from gw03.mail.saunalahti.fi ([195.197.172.111]:60471)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KJqjS-0000DR-OZ
	for grub-devel@gnu.org; Fri, 18 Jul 2008 10:14:50 -0400
Received: from capuccino.webmail.saunalahti.fi
	(capuccino.webmail.saunalahti.fi [195.197.55.114])
	by gw03.mail.saunalahti.fi (Postfix) with ESMTP id D28202167DC
	for <grub-devel@gnu.org>; Fri, 18 Jul 2008 17:14:45 +0300 (EEST)
Date: Fri, 18 Jul 2008 17:14:45 +0300 (EEST)
From: chaac@nic.fi
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <18089483.3400681216390485746.JavaMail.chaac@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; Charset=iso-8859-1; Format=Flowed
Content-Transfer-Encoding: quoted-printable
X-Mailer: Saunalahti webmail - http://saunalahti.fi
X-Originating-IP: 220.98.90.220
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Warnings in kern/dl.c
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
X-List-Received-Date: Fri, 18 Jul 2008 14:14:54 -0000

Pavel Roskin [proski@gnu.org] kirjoitti:=20
> The warnings could be suppressed somehow, but I don't think it's the =20
> right thing to do.  64-bit grub-emu cannot load 32-bit modules (and =20
> vice versa).  64-bit grub-emu could load 64-bit modules in principle, =20
> although we don't compile them.   We could compile special grub-emu =20
> modules, but I would not spend any serious effort on it.

Hi,

I think that using grub-emu might be a good idea for testing. I think there=
 should be grub-emu architecture that could be compiled and in example ther=
e would be grub-emu specific disk layer, input layer and so on. So we could=
 use grub-emu almost as same way we can do in real runtime environment. I k=
now Marco will be using grub-emu like this on his GSoC project and I think =
it is a good thing too. But it needs some work of course.

We could do some special testing framework using this method. Eg. we could =
drive user input from special user input module that can be controlled from=
 outside.

So please, do not at least remove support for using 64bit modules on 64bit =
systems :) (or otherwise make it harder to be supported later on)

Thanks,
Vesa J=E4=E4skel=E4inen



