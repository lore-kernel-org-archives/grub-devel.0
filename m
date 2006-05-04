Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fba3y-0000Wt-9A
	for mharc-grub-devel@gnu.org; Thu, 04 May 2006 05:23:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fba3x-0000Wo-0j
	for grub-devel@gnu.org; Thu, 04 May 2006 05:23:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fba3v-0000Wb-P9
	for grub-devel@gnu.org; Thu, 04 May 2006 05:23:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fba3v-0000WY-MB
	for grub-devel@gnu.org; Thu, 04 May 2006 05:23:55 -0400
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fba4V-0006t7-7d
	for grub-devel@gnu.org; Thu, 04 May 2006 05:24:31 -0400
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 3D29FAA
	for <grub-devel@gnu.org>; Thu,  4 May 2006 11:23:53 +0200 (CEST)
Received: from 213.192.3.1 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Thu, 4 May 2006 11:23:53 +0200 (CEST)
Message-ID: <3469.213.192.3.1.1146734633.squirrel@drak.ucw.cz>
In-Reply-To: <002101c66f09$ada21ff0$0b00a8c0@yoda>
References: <002101c66f09$ada21ff0$0b00a8c0@yoda>
Date: Thu, 4 May 2006 11:23:53 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: RE : grub-emu state of the art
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
X-List-Received-Date: Thu, 04 May 2006 09:23:57 -0000


> - let gdb know about dynamically loaded modules ;-), but I guess it
> won't be the easy part.

That depends how modules are loaded in grub-emu. With standard libdl it
couldn't be problem.

But I remember a situation when we run gdb on UML(user mode linux) kernel=
.
When we loaded a kernel module there (using kernel dynamic loader), gdb
was able to print adress where it is loaded, and also it was able to load
symbol table with given memory offset. But we had to read the address
by our eyes and type the offset (exactly same number) to gdb by hand.
Later we used expect script to do this.

--=20
                                            Tomas 'Ebi' Ebenlendr
                                            http://get.to/ebik



