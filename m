Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOUVj-000454-Fk
	for mharc-grub-devel@gnu.org; Mon, 11 Feb 2008 03:59:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOUVi-00044z-DO
	for grub-devel@gnu.org; Mon, 11 Feb 2008 03:59:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOUVg-00044n-0m
	for grub-devel@gnu.org; Mon, 11 Feb 2008 03:59:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOUVf-00044k-Qz
	for grub-devel@gnu.org; Mon, 11 Feb 2008 03:59:31 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tgingold@free.fr>) id 1JOUVf-0001Fc-KP
	for grub-devel@gnu.org; Mon, 11 Feb 2008 03:59:31 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 8A23A17F571;
	Mon, 11 Feb 2008 09:59:28 +0100 (CET)
Received: from imp6-g19.free.fr (imp6-g19.free.fr [212.27.42.6])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 790F517F568;
	Mon, 11 Feb 2008 09:59:28 +0100 (CET)
Received: by imp6-g19.free.fr (Postfix, from userid 33)
	id B3ED64322; Mon, 11 Feb 2008 09:59:26 +0100 (CET)
Received: from dhcp-guest.act-europe.fr (dhcp-guest.act-europe.fr
	[212.99.106.127]) by imp.free.fr (IMP) with HTTP 
	for <tgingold@212.27.42.71>; Mon, 11 Feb 2008 09:59:26 +0100
Message-ID: <1202720366.47b00e6e71e5a@imp.free.fr>
Date: Mon, 11 Feb 2008 09:59:26 +0100
From: tgingold@free.fr
To: Alexandre Boeglin <alex@boeglin.org>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129051252.GA2504@saphi> <20080129095922.GA31756@thorin>
	<1201602926.479f016e27f08@imp.free.fr>
	<20080129113219.GA22894@thorin>
	<1201611409.479f22918bed6@imp.free.fr>
	<20080129131934.GB26291@thorin> <871w80adut.fsf@xs4all.nl>
	<20080130054811.GA4665@saphi> <20080210224348.GA3306@boeglin.org>
In-Reply-To: <20080210224348.GA3306@boeglin.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.8
X-Originating-IP: 212.99.106.127
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: tgingold@free.fr, The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: IA64 port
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
X-List-Received-Date: Mon, 11 Feb 2008 08:59:34 -0000

Quoting Alexandre Boeglin <alex@boeglin.org>:

> Le mer 30 jan 2008 =E0 06:48:11 +0100, Tristan Gingold a =E9crit :
> > 	* loader/ia64/efi/linux_normal.c: New file.
> > 	* loader/ia64/efi/linux.c: New file.
>
> Hello,
>
> Wouldn't it be possible to merge these and the current loader/i386/efi/=
linux*
> into one single loader/efi/linux.c and linux_normal.c ?
>
> As far as I've seen, the only IA64 specific part is the FPSWA driver.

Not only.
The parameters are very different, the jump to the kernel too as well as
the memory allocation (we don't want to bother with < 1 MB limit on ia64)=
.

Very few common lines as a consequence.



