Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1gtV-0006Yi-RE
	for mharc-grub-devel@gnu.org; Thu, 29 May 2008 08:06:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1gtT-0006Xm-AO
	for grub-devel@gnu.org; Thu, 29 May 2008 08:06:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1gtR-0006Wm-Fn
	for grub-devel@gnu.org; Thu, 29 May 2008 08:06:06 -0400
Received: from [199.232.76.173] (port=38221 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1gtR-0006Wg-2u
	for grub-devel@gnu.org; Thu, 29 May 2008 08:06:05 -0400
Received: from drak.ucw.cz ([212.71.128.78]:46852)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ebik@drak.ucw.cz>) id 1K1gtQ-0004Jr-5a
	for grub-devel@gnu.org; Thu, 29 May 2008 08:06:04 -0400
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id E0EF12D
	for <grub-devel@gnu.org>; Thu, 29 May 2008 14:05:59 +0200 (CEST)
Received: from u-pl18.ms.mff.cuni.cz ([195.113.21.148])
	(SquirrelMail authenticated user ebik) by drak.ucw.cz with HTTP;
	Thu, 29 May 2008 14:05:59 +0200 (CEST)
Message-ID: <57693.195.113.21.148.1212062759.squirrel@drak.ucw.cz>
In-Reply-To: <ca0f59980805290346v40ba9e26vf29ace2ec88462c@mail.gmail.com>
References: <ca0f59980805200322q7415b242mf4f3fd6ba4cc3401@mail.gmail.com>
	<20080528135402.GE26495@thorin>
	<ca0f59980805280753q5f51ce75h88899815958620c9@mail.gmail.com>
	<20080529095812.GA28156@thorin>
	<ca0f59980805290346v40ba9e26vf29ace2ec88462c@mail.gmail.com>
Date: Thu, 29 May 2008 14:05:59 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.5.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Scan root device dynamically at startup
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
X-List-Received-Date: Thu, 29 May 2008 12:06:07 -0000


Dne 29 Kv=ECten 2008, 12:46, Bean napsal(a):

> I think this is the most convenient way of installing grub2 in vista.
> User don't need any customization. They just add the entry and copy
> /boot/grub to any supported partition. Besides, our driver currently
> don't support UUID, and some partition doesn't have UUID (like FAT).
>

Every FAT has serial number, generated when first formating of partition,
it is only 4 bytes, so it is not as unique as UUID but it suffices.

Other filesystems often have similar identifiers.

--=20
Tomas Ebenlendr
                            http://drak.ucw.cz/~ebik



