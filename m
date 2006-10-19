Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GaUaI-0002J4-KL
	for mharc-grub-devel@gnu.org; Thu, 19 Oct 2006 05:53:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GaUaF-0002H3-Sf
	for grub-devel@gnu.org; Thu, 19 Oct 2006 05:53:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GaUaE-0002E0-0u
	for grub-devel@gnu.org; Thu, 19 Oct 2006 05:53:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GaUaD-0002Dh-Ld
	for grub-devel@gnu.org; Thu, 19 Oct 2006 05:53:01 -0400
Received: from [194.109.24.34] (helo=smtp-vbr14.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GaUaD-0006iX-Gi
	for grub-devel@gnu.org; Thu, 19 Oct 2006 05:53:01 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr14.xs4all.nl (8.13.8/8.13.8) with ESMTP id k9J9qxa7006983
	for <grub-devel@gnu.org>; Thu, 19 Oct 2006 11:53:00 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <41417.193.144.12.226.1161241544.squirrel@correo.ensanjose.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 19 Oct 2006 12:01:47 +0200
In-Reply-To: <41417.193.144.12.226.1161241544.squirrel@correo.ensanjose.net>
	(adrian15@raulete.net's message of "Thu, 19 Oct 2006 09:05:44 +0200
	(CEST)")
Message-ID: <87psco1v5g.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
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
X-List-Received-Date: Thu, 19 Oct 2006 09:53:04 -0000

Adri=E1n <adrian15@raulete.net> writes:

>> Why is this a problem?
>> This is only a problem when using search to look for files.  I assume
>> this is what you are talking about?  Thus you can not determine which
>> disk search will find?
>
> I will make a better explanation. I want to use the current feature from
> search command that saves into a variable the first partition where one
> file has been found.
>
> Once I have this variable I will be able to install grub2 'stage1' into
> the mbr.

You can't install GRUB 2 from GRUB 2, only by using grub-setup and
grub-install.

> So the usb problem is the following one:
>
>    You are using the usb device as a rescue disk not as a normal linux
> boot device. So you do not want to reinstall grub on the usb itself (
> hd0 ) but on hd1, which it is, in fact, your first hard disk.

That sounds like something that can be scripted.

>> Adding the capability to use UUIDs can solve most of the problems you
>> encounter.
>
> Can you give me a link about documentation on UUIDs I do not know what
> does mean.

http://en.wikipedia.org/wiki/UUID

>>  The (existing) label feature can also be used.
>
> label gives the hard disk labels and also the cdrom label ?

To be more precise: It gives the label of the filesystem.  Perhaps it
is not implemented in every fileystem (you could check that).  In that
case it should be added to our TODO list.

--
Marco




