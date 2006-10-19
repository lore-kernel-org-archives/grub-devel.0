Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GaRya-0000RF-4b
	for mharc-grub-devel@gnu.org; Thu, 19 Oct 2006 03:06:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GaRyZ-0000RA-8N
	for grub-devel@gnu.org; Thu, 19 Oct 2006 03:05:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GaRyX-0000Qv-AV
	for grub-devel@gnu.org; Thu, 19 Oct 2006 03:05:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GaRyX-0000Qs-74
	for grub-devel@gnu.org; Thu, 19 Oct 2006 03:05:57 -0400
Received: from [80.24.127.245] (helo=manazas.ensanjose.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GaRyW-0002cZ-KL
	for grub-devel@gnu.org; Thu, 19 Oct 2006 03:05:56 -0400
Received: from localhost (manazas.ensanjose.net [127.0.0.1])
	by manazas.ensanjose.net (Postfix) with ESMTP id 1CF95D3245
	for <grub-devel@gnu.org>; Thu, 19 Oct 2006 09:05:45 +0200 (CEST)
Received: from manazas.ensanjose.net ([127.0.0.1])
	by localhost (manazas.ensanjose.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 21529-09 for <grub-devel@gnu.org>;
	Thu, 19 Oct 2006 09:05:44 +0200 (CEST)
Received: by manazas.ensanjose.net (Postfix, from userid 33)
	id DFC3DD3247; Thu, 19 Oct 2006 09:05:44 +0200 (CEST)
Received: from 193.144.12.226 (SquirrelMail authenticated user adrian15)
	by correo.ensanjose.net with HTTP;
	Thu, 19 Oct 2006 09:05:44 +0200 (CEST)
Message-ID: <41417.193.144.12.226.1161241544.squirrel@correo.ensanjose.net>
Date: Thu, 19 Oct 2006 09:05:44 +0200 (CEST)
From: =?iso-8859-1?Q?Adri=E1n?= <adrian15@raulete.net>
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: search command and usb boot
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
X-List-Received-Date: Thu, 19 Oct 2006 07:05:59 -0000

> Why is this a problem?
> This is only a problem when using search to look for files.  I assume
> this is what you are talking about?  Thus you can not determine which
> disk search will find?

I will make a better explanation. I want to use the current feature from
search command that saves into a variable the first partition where one
file has been found.

Once I have this variable I will be able to install grub2 'stage1' into
the mbr.

So the usb problem is the following one:

   You are using the usb device as a rescue disk not as a normal linux
boot device. So you do not want to reinstall grub on the usb itself (
hd0 ) but on hd1, which it is, in fact, your first hard disk.

>
> Adding the capability to use UUIDs can solve most of the problems you
> encounter.

Can you give me a link about documentation on UUIDs I do not know what
does mean.

>  The (existing) label feature can also be used.

label gives the hard disk labels and also the cdrom label ?

adrian15


