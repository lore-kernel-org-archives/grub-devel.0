Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DFDBo-0003Iu-Qt
	for mharc-grub-devel@gnu.org; Sat, 26 Mar 2005 10:27:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DFDBd-0003Ct-9H
	for grub-devel@gnu.org; Sat, 26 Mar 2005 10:26:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DFDBV-00037j-3u
	for grub-devel@gnu.org; Sat, 26 Mar 2005 10:26:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DFDBU-0002zA-Hi
	for grub-devel@gnu.org; Sat, 26 Mar 2005 10:26:44 -0500
Received: from [213.228.0.176] (helo=postfix4-2.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DFCha-00040q-RA
	for grub-devel@gnu.org; Sat, 26 Mar 2005 09:55:51 -0500
Received: from imp6-q.free.fr (imp6-q.free.fr [212.27.42.6])
	by postfix4-2.free.fr (Postfix) with ESMTP id 7169D2EC975
	for <grub-devel@gnu.org>; Sat, 26 Mar 2005 15:55:50 +0100 (CET)
Received: by imp6-q.free.fr (Postfix, from userid 33)
	id 5E27920F3E; Sat, 26 Mar 2005 15:55:50 +0100 (MET)
Received: from m131.net81-67-132.noos.fr (m131.net81-67-132.noos.fr
	[81.67.132.131]) by imp6-q.free.fr (IMP) with HTTP 
	for <antoine.terrienne@imap.free.fr>; Sat, 26 Mar 2005 15:55:50 +0100
Message-ID: <1111848950.424577f63f35d@imp6-q.free.fr>
Date: Sat, 26 Mar 2005 15:55:50 +0100
From: Antoine Terrienne <antoine.terrienne@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <74cfc9a471d7669b38b24a5a89f35538@free.fr>
	<200503232145.04398.okuji@enbug.org>
	<1111616923.4241ed9b706fe@imp5-q.free.fr>
	<200503260122.10488.okuji@enbug.org>
	<1111838991.4245510f6e902@imp6-q.free.fr>
	<87eke2qztz.fsf@student.han.nl>
In-Reply-To: <87eke2qztz.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 81.67.132.131
Content-Transfer-Encoding: quoted-printable
Subject: Re: Grub2 on Mac OS X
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
X-List-Received-Date: Sat, 26 Mar 2005 15:27:01 -0000

Selon Marco Gerards <metgerards@student.han.nl>:

>
> If that is used, you could replace int32_t by grub_uint32_t, etc.
>

ok I was wondering if here were a specific reason for using both grub_int=
32_t
and int32_t types like one for the host part and one for the build part. =
But if
we can always use grub_xxx types it will make it a lot easier.

>
> Not including generated files will make the patch a lot smaller.  I
> personally don't have problems with big patches on the mailinglist.
> Having the patch in the email will make it a lot easier for me to
> review the patch.
>
> Please use -p as well.  It will make reviewing the patch a *LOT*
> easier.
>

Ok I will do this

> First you have to compile GRUB 2.  After that you can use grub-mkimage
> to create an ELF file that is loadable by open firmware.  Using
> grub-mkimage you should specify the name of the output executable and
> which modules should be included.  For testing you should at least incl=
ude
> apple.mod, ext2.mod, hfs.mod, ls.mod and normal.mod I think.
>
> After that I just load it using "boot" or tftp.
>

Thank's I will try

>
> I thought GRUBOF was not used anymore, but I see you replaced it.  I
> hope I can find some time to have a look at your patch soon, but
> please understand if it will take a while.
>

Yes GRUBOF have been removed from everywere exept in one .h file in the p=
owerpc
part. Must have been forgotten. In fact many little problems like this on=
e
seems to come from some great improvements made to Grub2-i386 that have n=
ot
been ported to the powerpc part.

>
> Cool!  please check if your modification did not add any warnings or
> so, we would like to keep GRUB quite clean.
>

most warnings come from the memcpy function that conflicts with the gcc b=
uiltin.

> A complete review has to follow... sorry...
>

No problem there's no rush.
By the way I will probably put a more complete patch in a few days with a=
ll your
remarks.

Thank's

--
--
  ____
 /    \  / antoine.terrienne@free.fr
|  o o | - http://antoine.terrienne.free.fr
|   o  | \ #153026466
\  V V /
 \_/\_/


