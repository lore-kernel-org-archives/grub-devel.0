Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FzaQJ-000625-P2
	for mharc-grub-devel@gnu.org; Sun, 09 Jul 2006 10:38:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FzaQH-00061f-Gh
	for grub-devel@gnu.org; Sun, 09 Jul 2006 10:38:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FzaQF-00061P-CC
	for grub-devel@gnu.org; Sun, 09 Jul 2006 10:38:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FzaQF-00061M-6Y
	for grub-devel@gnu.org; Sun, 09 Jul 2006 10:38:11 -0400
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FzaR7-0005To-JK
	for grub-devel@gnu.org; Sun, 09 Jul 2006 10:39:05 -0400
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id B61F79B
	for <grub-devel@gnu.org>; Sun,  9 Jul 2006 16:38:03 +0200 (CEST)
Received: from 213.192.3.1 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Sun, 9 Jul 2006 16:38:03 +0200 (CEST)
Message-ID: <1834.213.192.3.1.1152455883.squirrel@drak.ucw.cz>
In-Reply-To: <200607091529.18278.okuji@enbug.org>
References: <87wtarepr8.wl%jeroen@vrijschrift.org>
	<200607090311.33372.okuji@enbug.org>
	<87fyhbhtrt.wl%jeroen@vrijschrift.org>
	<200607091529.18278.okuji@enbug.org>
Date: Sun, 9 Jul 2006 16:38:03 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] Set size of partition correctly in grub_disk_open()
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
X-List-Received-Date: Sun, 09 Jul 2006 14:38:14 -0000

Maybe Jeroen (and me) thinks that a 'disk' and 'partition' does not
differ, as  there can be some strange disk with filesystem directly on it
(some flash memories, etc.) and also partitions containing another
partitions. Standard terminology typically defines 'disk' as "root"
partition. I.e. its parent is 'device' instead of partition.

But I haven't seen the code, so this is only guess or proposal how things
can be.

--=20
                                            Tomas 'Ebi' Ebenlendr
                                            http://get.to/ebik



