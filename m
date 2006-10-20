Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GaxXf-0000hc-CK
	for mharc-grub-devel@gnu.org; Fri, 20 Oct 2006 12:48:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GasGy-00079m-P5
	for grub-devel@gnu.org; Fri, 20 Oct 2006 07:10:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GasGv-00073D-1J
	for grub-devel@gnu.org; Fri, 20 Oct 2006 07:10:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GasGu-000731-V6
	for grub-devel@gnu.org; Fri, 20 Oct 2006 07:10:40 -0400
Received: from [80.24.127.245] (helo=manazas.ensanjose.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GasGs-00084n-7L
	for grub-devel@gnu.org; Fri, 20 Oct 2006 07:10:40 -0400
Received: from localhost (manazas.ensanjose.net [127.0.0.1])
	by manazas.ensanjose.net (Postfix) with ESMTP id 34887D3245
	for <grub-devel@gnu.org>; Fri, 20 Oct 2006 13:10:22 +0200 (CEST)
Received: from manazas.ensanjose.net ([127.0.0.1])
	by localhost (manazas.ensanjose.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 21796-07 for <grub-devel@gnu.org>;
	Fri, 20 Oct 2006 13:10:22 +0200 (CEST)
Received: by manazas.ensanjose.net (Postfix, from userid 33)
	id D018BD3247; Fri, 20 Oct 2006 13:10:21 +0200 (CEST)
Received: from 193.144.12.226 (SquirrelMail authenticated user adrian15)
	by correo.ensanjose.net with HTTP;
	Fri, 20 Oct 2006 13:10:20 +0200 (CEST)
Message-ID: <57702.193.144.12.226.1161342620.squirrel@correo.ensanjose.net>
Date: Fri, 20 Oct 2006 13:10:20 +0200 (CEST)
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
X-List-Received-Date: Fri, 20 Oct 2006 11:10:44 -0000

>> Once I have this variable I will be able to install grub2 'stage1' int=
o
>> the mbr.
>
>You can't install GRUB 2 from GRUB 2, only by using grub-setup and
>grub-install.

Currently in SGD I run the following thing:

findf /boot/grub/stage1
This command:
It saves the partition where the file is found into: $(out_device)
It saves the hard disk where the file is found into: $(hd)

then i do:
root $(out_device)
setup ($(hd))

and Grub legacy is reinstalled to the mbr.

That does not mean that files are copied... only stage1 from the hard dis=
k
is installed to the mbr and it is modified so that it calles stage1_5 if
available, else it calles stage2 directly.
In my process I suppose that stage1 and stage1_5,stage2 files are
available at the hard disks.

IS THERE NOT ANYTHING EQUIVALENT ON grub2 (talking about grub legacy root
and setup commands )?

adrian15


