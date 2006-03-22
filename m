Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FLtWV-00040X-84
	for mharc-grub-devel@gnu.org; Tue, 21 Mar 2006 21:56:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FLtWT-0003zd-Qh
	for grub-devel@gnu.org; Tue, 21 Mar 2006 21:56:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FLtWQ-0003yb-2o
	for grub-devel@gnu.org; Tue, 21 Mar 2006 21:56:33 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FLtWP-0003yV-SX
	for grub-devel@gnu.org; Tue, 21 Mar 2006 21:56:29 -0500
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FLtWU-0005aZ-AE
	for grub-devel@gnu.org; Tue, 21 Mar 2006 21:56:34 -0500
Received: from secured.xercom.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 6467315D
	for <grub-devel@gnu.org>; Wed, 22 Mar 2006 03:56:13 +0100 (CET)
Received: from 213.192.3.1 (SquirrelMail authenticated user ebik)
	by secured.xercom.cz with HTTP; Wed, 22 Mar 2006 03:56:13 +0100 (CET)
Message-ID: <39594.213.192.3.1.1142996173.squirrel@secured.xercom.cz>
In-Reply-To: <44209DCE.4070208@personnelware.com>
References: <44209DCE.4070208@personnelware.com>
Date: Wed, 22 Mar 2006 03:56:13 +0100 (CET)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: [OFFTOPIC] Re: software raid1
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
X-List-Received-Date: Wed, 22 Mar 2006 02:56:34 -0000

I marked this offtopic, as this has nothing to do with grub2 development.=
..

On 22 B=F8ezen 2006, 1:43, Carl Karsten napsal(a):
> I have been messing around with software raid1 - mirroring 2 drives -
> including
> the boot sectors. The goal is to be able to remove either drive and sti=
ll
> have a
> functioning system.
>
> I realize that this is "not supported" given that "Add support for
> software
> RAID" is on the http://grub.enbug.org/TodoList but I have heard it can =
be
> done
> with some trickery: install grub on both drives and rely on the fact th=
at
> /dev/hda1 and /dev/hda2 and /dev/md0 are all "the same thing" as long a=
s
> md0 is
> the only one that gets written to.


I think so. (You must instruct grub that your (hd0) is /dev/md0, and
then do everything like there was only one drive.)


> I did run into one problem:  if you have ide master and slave, and you
> pull the
> master, the slave dissapears and the box/bios won't see it so it won't
> boot from
> it.  so I am guessing I have to make each drive the master on a seperat=
e
> ide bus
> so that pulling one won't take out the other.
>
> Before I spend too much time trying to make this work, anyone know of a
> HowTo
> that outlines this?
>
> CarlFK

As the RAID HOWTO says: if you have 2 IDE discs in raid on one IDE bus, i=
t
is likely the fault of master drive causes data fault of slave. So you
should use 2 IDE buses anyway. (Otherwise you have same fault-tolerancy a=
s
with one drive and no RAID.)
(here are hw issues: http://www.tldp.org/HOWTO/Software-RAID-HOWTO-4.html=
)

--=20
                                            Tomas 'Ebi' Ebenlendr
                                            http://get.to/ebik



