Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJnoe-0002B2-CJ
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 05:35:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJnob-00029G-Pk
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:35:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJnoX-00026B-TU
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:35:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJnoX-00025t-9r
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:35:37 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tgingold@free.fr>) id 1JJnoX-0007Vz-1U
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:35:37 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 004EC17F555;
	Tue, 29 Jan 2008 11:35:29 +0100 (CET)
Received: from imp6-g19.free.fr (imp6-g19.free.fr [212.27.42.6])
	by smtp8-g19.free.fr (Postfix) with ESMTP id E146317F54B;
	Tue, 29 Jan 2008 11:35:28 +0100 (CET)
Received: by imp6-g19.free.fr (Postfix, from userid 33)
	id 5CC4442BA; Tue, 29 Jan 2008 11:35:26 +0100 (CET)
Received: from dhcp-guest.act-europe.fr (dhcp-guest.act-europe.fr
	[212.99.106.127]) by imp.free.fr (IMP) with HTTP 
	for <tgingold@212.27.42.71>; Tue, 29 Jan 2008 11:35:26 +0100
Message-ID: <1201602926.479f016e27f08@imp.free.fr>
Date: Tue, 29 Jan 2008 11:35:26 +0100
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>,
	Robert Millan <rmh@aybabtu.com>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129051252.GA2504@saphi> <20080129095922.GA31756@thorin>
In-Reply-To: <20080129095922.GA31756@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.8
X-Originating-IP: 212.99.106.127
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 29 Jan 2008 10:35:42 -0000

Quoting Robert Millan <rmh@aybabtu.com>:
> > > Why is this needed?  I'm not sure if it's good to exploit this
> "unreliability"
> > > feature that fat provides us ;-)
> >
> > On EFI, the prefix is extracted from an EFI path, whose case may not =
match
> > the FAT entries.
>
> Can you be more specific about this?  What do the specs say?  We wrote
> /boot/grub ourselves via grub-install;  is an EFI-compliant firmware
> allowed to actively mess up case in paths we provided?

On EFI, we don't really know where grub is stored.  There is a filesystem
layout convention we'd better to follow.  As a consequence, we extract th=
e
path from an EFI structure (I didn't write this code - it's in the EFI co=
mmon
code).

Did I answer to all your concerns on this topic ?


