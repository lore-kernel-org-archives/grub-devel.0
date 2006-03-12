Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FIE3Z-0003UY-JH
	for mharc-grub-devel@gnu.org; Sat, 11 Mar 2006 19:03:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FIE3Y-0003UG-2f
	for grub-devel@gnu.org; Sat, 11 Mar 2006 19:03:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FIE3W-0003RZ-0t
	for grub-devel@gnu.org; Sat, 11 Mar 2006 19:03:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FIE3U-0003RP-SS
	for grub-devel@gnu.org; Sat, 11 Mar 2006 19:03:28 -0500
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FIE77-0004O1-88
	for grub-devel@gnu.org; Sat, 11 Mar 2006 19:07:13 -0500
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 5C53FC5
	for <grub-devel@gnu.org>; Sun, 12 Mar 2006 01:03:26 +0100 (CET)
Received: from 213.192.3.1 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Sun, 12 Mar 2006 01:03:26 +0100 (CET)
Message-ID: <1068.213.192.3.1.1142121806.squirrel@drak.ucw.cz>
In-Reply-To: <87hd64u2ul.fsf@xs4all.nl>
References: <44107EAC.5030300@yahoo.com> <200603111108.23859.okuji@enbug.org>
	<87mzfxujxi.fsf@xs4all.nl> <200603112028.59600.okuji@enbug.org>
	<87hd64u2ul.fsf@xs4all.nl>
Date: Sun, 12 Mar 2006 01:03:26 +0100 (CET)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: mkfs command in grub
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
X-List-Received-Date: Sun, 12 Mar 2006 00:03:32 -0000


On 11 B=F8ezen 2006, 21:46, Marco Gerards napsal(a):
> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>
>>> The main reason for this feature request was that swap space can be
>>> shared between windows and GNU/Linux this way.  So you can make a fat
>>> filesystem when booting windows and a swap filesystem when booting
>>> GNU/Linux.  Although this is not something really important for us, I
>>> do see the use of such feature.
>>
>> So? Why does a boot loader have to deal with that? Is a swap partition
>> creation critical for booting? Why don't you just make a swap partitio=
n
>> in
>> the boot process of each operation system and activate it? I really
>> don't see
>> this as a task for a boot loader.
>
> Heh, now I am defending a feature I don't really want, need or care
> about myself.  It's just that the idea is not that bad, not that I
> want it or so.
>
> The problem of the person who proposed this, is that he can not change
> some of his operating systems.  Which of course is a problem of
> non-free software.
>
> --
> Marco

But he can use swapfile that is already created on that filesystem for
linux. As windoze need no checksum or magic identifying a swapfile, he
needs only to run mkswap on that file on each boot. (This is the way I
solved this problem. But I think that windoze should support swap
partition, because I can't make them to stop displaying warnings about
small amount of free space on partition with swap file. Or I have lot of
unused space on that partition.)

--=20
                                            Tomas 'Ebi' Ebenlendr
                                            http://get.to/ebik



