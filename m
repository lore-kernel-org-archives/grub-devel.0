Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J9w3a-0003A5-WD
	for mharc-grub-devel@gnu.org; Wed, 02 Jan 2008 00:22:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J9w3Z-00037Z-1i
	for grub-devel@gnu.org; Wed, 02 Jan 2008 00:22:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J9w3X-00035i-CW
	for grub-devel@gnu.org; Wed, 02 Jan 2008 00:22:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J9w3X-00035c-9Z
	for grub-devel@gnu.org; Wed, 02 Jan 2008 00:22:19 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J9w3X-0005rP-0B
	for grub-devel@gnu.org; Wed, 02 Jan 2008 00:22:19 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 02 Jan 2008 00:22:18 -0500
Received: from pool-71-185-139-43.phlapa.east.verizon.net
	(pool-71-185-139-43.phlapa.east.verizon.net [71.185.139.43]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 02 Jan 2008
	00:22:18 -0500
Message-ID: <20080102002218.v3s9922n8k0800s8@webmail.spamcop.net>
Date: Wed, 02 Jan 2008 00:22:18 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, shirish
	<shirishag75@gmail.com>
References: <511f47f50801012020l6335235an9d42db865e987ac4@mail.gmail.com>
In-Reply-To: <511f47f50801012020l6335235an9d42db865e987ac4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: package for distribution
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
X-List-Received-Date: Wed, 02 Jan 2008 05:22:21 -0000

Hello!

Quoting shirish <shirishag75@gmail.com>:

>  Hi all,
>       I have been trying to see when GRUB2 is packaged so I could try
> it, use it & understand all or any differences. I am running Ubuntu
> Hardy Heron (unstable).

I think you make a wrong assumption here, that if GRUB2 is packaged, =20
changing the bootloader will be easy and safe.  I really doubt that =20
it's possible to make such package at this stage of GRUB2 development. =20
  Whoever makes such package will be bombarded with questions and =20
complaints about systems that don't boot.

In particular, the current code is known to be broken on PowerMac.

> AFAIK Ubuntu sources the GRUB2 package from
> Debian Sid & the last packaging was done on 20071101-1
> http://packages.debian.org/sid/grub2 . I was just wondering if
> somebody knows of any discussion as to what kind of decisions are made
> for packaging it and/or somehow to get a feed of whenever they package
> it i.e. the latest.

If you interested in packaging for Debian and Ubuntu, perhaps you =20
should talk to the packagers.

>       I know its nothing to do with GRUB2 development but I'm just
> interested to see & know what you guys have been working hard at :)

You can see ChangeLog and the mailing list to learn about the development.

If you want to try GRUB2, I suggest that you install it from the =20
sources.  But first make sure you can recover the system if things go =20
wrong.  At very least, make sure you have rescue disks.

--=20
Regards,
Pavel Roskin


