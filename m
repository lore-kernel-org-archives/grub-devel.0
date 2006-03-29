Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOTXS-0003cy-EZ
	for mharc-grub-devel@gnu.org; Wed, 29 Mar 2006 00:48:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOTXQ-0003ba-R1
	for grub-devel@gnu.org; Wed, 29 Mar 2006 00:48:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOTXN-0003XS-A8
	for grub-devel@gnu.org; Wed, 29 Mar 2006 00:48:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOTXN-0003XF-5f
	for grub-devel@gnu.org; Wed, 29 Mar 2006 00:48:09 -0500
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FOTZF-0006Ub-Uo
	for grub-devel@gnu.org; Wed, 29 Mar 2006 00:50:06 -0500
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 97DCEAF
	for <grub-devel@gnu.org>; Wed, 29 Mar 2006 07:48:07 +0200 (CEST)
Received: from 213.192.3.1 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Wed, 29 Mar 2006 07:48:07 +0200 (CEST)
Message-ID: <1120.213.192.3.1.1143611287.squirrel@drak.ucw.cz>
In-Reply-To: <1143586032.3095.65.camel@vroomfondel.internal.datastacks.com>
References: <44209DCE.4070208@personnelware.com> <87d5gelv81.fsf@xs4all.nl>
	<44289B57.1010906@personnelware.com>
	<4428C79F.6060106@personnelware.com>
	<35063.195.113.21.150.1143545344.squirrel@secured.xercom.cz>
	<1143586032.3095.65.camel@vroomfondel.internal.datastacks.com>
Date: Wed, 29 Mar 2006 07:48:07 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: software raid1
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
X-List-Received-Date: Wed, 29 Mar 2006 05:48:13 -0000


> ... but grub loads the kernel and the ramdisk, and then the kernel
> executes the ramdisk.  The RAID has to work (for reads, anyway) before
> then.
>
> --
>   Peter

What do you mean work? Grub will read from one disk ignoring it is in RAI=
D1,
in this case. And I don't know current implementation of raid now, but th=
ere
was implementation where one must say to kernel by script (in ramdisk)
which partition is joint whith wich... But now there might be some
autodetection...

--=20
                                            Tomas 'Ebi' Ebenlendr
                                            http://get.to/ebik



