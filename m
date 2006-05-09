Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FdMUS-0003b2-At
	for mharc-grub-devel@gnu.org; Tue, 09 May 2006 03:18:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FdMUR-0003aD-7N
	for grub-devel@gnu.org; Tue, 09 May 2006 03:18:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FdMUO-0003Yg-OG
	for grub-devel@gnu.org; Tue, 09 May 2006 03:18:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FdMUO-0003Yb-4E
	for grub-devel@gnu.org; Tue, 09 May 2006 03:18:36 -0400
Received: from [192.116.227.193] (helo=srv2003.bladefusion.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FdMVO-0005KW-LR
	for grub-devel@gnu.org; Tue, 09 May 2006 03:19:38 -0400
X-MimeOLE: Produced By Microsoft Exchange V6.5
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 9 May 2006 10:25:05 +0300
Message-ID: <63DA313E79D4B947ABC7AE6DDC9CC309040EA2@srv2003.bladefusion.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: GRUB2 netboot development
thread-index: AcZyuggh8/UfiKO8Sp2L1NZUTFULVAAfyNfQ
From: "Rudy Attias" <Rudy.Attias@bladefusion.com>
To: <grub-devel@gnu.org>
Subject: RE: GRUB2 netboot development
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
X-List-Received-Date: Tue, 09 May 2006 07:18:39 -0000



Netboot is taking a different direction? I'm curious about that, can you
give some details? =20

Rudy Attias


>Well I followed you advice but I came across some issues, probably on
>customization of the driver, I'm trying to add the tg3 to it. I made
>some adjustments on the code add some here and remove some there to
>resolve dependencies but one dependency I can't resolve. This function
>is not in the tg3.c or tg3.h code ... :(=20

>I probably don't know enough C++ do understand that. If you have any
>ideas I would appreciate it very much.

=20

>genmoddep: error: pcibios_read_config_dword in tg3 is not defined

>make: *** [moddep.lst] Error 1


yes, this is right, this function is not implemented anywhere. I have
published grub2_netboot_8.tgz on my website so that you can have a look.
The module tg3.mod compiles successfully but I did not test it. By the
way, this is not c++ but c (although with a nice object oriented
design)!

I hope it will work, but if it does not, I think we should not worry too
much about that for the moment as the netboot development is taking
quite a different direction now.

Cheers!


