Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GaS2L-0004ad-7G
	for mharc-grub-devel@gnu.org; Thu, 19 Oct 2006 03:09:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GaS2J-0004XJ-Be
	for grub-devel@gnu.org; Thu, 19 Oct 2006 03:09:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GaS2I-0004WZ-Oc
	for grub-devel@gnu.org; Thu, 19 Oct 2006 03:09:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GaS2I-0004WW-Lk
	for grub-devel@gnu.org; Thu, 19 Oct 2006 03:09:50 -0400
Received: from [80.24.127.245] (helo=manazas.ensanjose.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GaS2H-00036A-VQ
	for grub-devel@gnu.org; Thu, 19 Oct 2006 03:09:50 -0400
Received: from localhost (manazas.ensanjose.net [127.0.0.1])
	by manazas.ensanjose.net (Postfix) with ESMTP id 9FADCD3245
	for <grub-devel@gnu.org>; Thu, 19 Oct 2006 09:09:47 +0200 (CEST)
Received: from manazas.ensanjose.net ([127.0.0.1])
	by localhost (manazas.ensanjose.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 21295-10 for <grub-devel@gnu.org>;
	Thu, 19 Oct 2006 09:09:47 +0200 (CEST)
Received: by manazas.ensanjose.net (Postfix, from userid 33)
	id 4C413D3247; Thu, 19 Oct 2006 09:09:47 +0200 (CEST)
Received: from 193.144.12.226 (SquirrelMail authenticated user adrian15)
	by correo.ensanjose.net with HTTP;
	Thu, 19 Oct 2006 09:09:47 +0200 (CEST)
Message-ID: <41420.193.144.12.226.1161241787.squirrel@correo.ensanjose.net>
Date: Thu, 19 Oct 2006 09:09:47 +0200 (CEST)
From: =?iso-8859-1?Q?Adri=E1n?= <adrian15@raulete.net>
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: obtaining hard disk from partition or file or slice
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
X-List-Received-Date: Thu, 19 Oct 2006 07:09:51 -0000

Is there available on grub2 a command or function that works this way:

IN: (hd0,1)
OUT: (hd0)

and that also works this way:

IN: (hd0,1)/boot/grub/grub2.cfg
OUT: (hd0)

and also...

IN: (hd0,1,c)
OUT: (hd0)

that we can call hd_from()

?

As you might guess I will use this function in conjunction of search
command to automatise a grub2 reinstallation.

And other similar functions... as isolating the partition part of a given
"grub url" or the slice part ?

adrian15


