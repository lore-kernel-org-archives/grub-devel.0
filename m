Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GoH5v-0001zD-Mn
	for mharc-grub-devel@gnu.org; Sun, 26 Nov 2006 05:18:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GoH5u-0001xb-80
	for grub-devel@gnu.org; Sun, 26 Nov 2006 05:18:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GoH5p-0001vU-6v
	for grub-devel@gnu.org; Sun, 26 Nov 2006 05:18:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GoH5p-0001vG-1C
	for grub-devel@gnu.org; Sun, 26 Nov 2006 05:18:37 -0500
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GoH5o-0004yN-QR
	for grub-devel@gnu.org; Sun, 26 Nov 2006 05:18:37 -0500
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 9298357
	for <grub-devel@gnu.org>; Sun, 26 Nov 2006 11:18:34 +0100 (CET)
Received: from 84.242.81.204 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Sun, 26 Nov 2006 11:18:34 +0100 (CET)
Message-ID: <1399.84.242.81.204.1164536314.squirrel@drak.ucw.cz>
In-Reply-To: <200611250356.51500.okuji@enbug.org>
References: <1163466980.1801.44.camel@basalt>
	<200611152315.22348.okuji@enbug.org> <1163630906.8873.134.camel@basalt>
	<200611250356.51500.okuji@enbug.org>
Date: Sun, 26 Nov 2006 11:18:34 +0100 (CET)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.5.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC] multiboot2 loader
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
X-List-Received-Date: Sun, 26 Nov 2006 10:18:42 -0000


>> There is plenty of precedent here. So I still see nothing wrong with
>> putting a header file, which describes an interface, under a non-GPL
>> license.
>
> Because GRUB is not a library. The spec is available independently, so
> you can write your own header easily. Nothing prevents you from doing
> this.
>
> Okuji
>

And should the multiboot header file be "Grub's"? What about having
"Multiboot's" header as a part of "Multiboot project". Such project shoul=
d
contain only specification, and header file, that can be freely copied.
The only thing that should be forbidden is that some third party will
claim she owns the header. I think that GPL is too restrictive for this
purpose. Such header file can be then added to grub as well as to
BSD-licenced and other software.

--
                            Tomas Ebenlendr
                            http://drak.ucw.cz/ebik



