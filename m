Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J4ELJ-0005g6-UY
	for mharc-grub-devel@gnu.org; Mon, 17 Dec 2007 06:41:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J4ELH-0005dZ-Ub
	for grub-devel@gnu.org; Mon, 17 Dec 2007 06:41:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J4ELG-0005bG-DW
	for grub-devel@gnu.org; Mon, 17 Dec 2007 06:41:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J4ELG-0005az-4E
	for grub-devel@gnu.org; Mon, 17 Dec 2007 06:41:02 -0500
Received: from drak.ucw.cz ([212.71.128.78])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ebik@drak.ucw.cz>) id 1J4ELF-0003Jz-GP
	for grub-devel@gnu.org; Mon, 17 Dec 2007 06:41:01 -0500
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 614C52D
	for <grub-devel@gnu.org>; Mon, 17 Dec 2007 12:40:49 +0100 (CET)
Received: from prg1-v-8-38.static.adsl.vol.cz ([88.146.1.38])
	(SquirrelMail authenticated user ebik) by drak.ucw.cz with HTTP;
	Mon, 17 Dec 2007 12:40:49 +0100 (CET)
Message-ID: <1120.88.146.1.38.1197891649.squirrel@drak.ucw.cz>
In-Reply-To: <200712170802.54944.okuji@enbug.org>
References: <1196963148.15804.44.camel@dv> <20071215105453.GB16364@thorin>
	<200712170802.54944.okuji@enbug.org>
Date: Mon, 17 Dec 2007 12:40:49 +0100 (CET)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.5.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Switching to git?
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
X-List-Received-Date: Mon, 17 Dec 2007 11:41:04 -0000


Dne 17 Prosinec 2007, 08:02, Yoshinori K. Okuji napsal(a):
> I do object. Personally, I believe that git is inferior to other modern
> version control systems, thus I don't want to move. If we do, I prefer =
to
> go with something better.
>
> Okuji

Inferior? I see the disadvantage, that now it works only on unix.
But I think that Linuz had very good reasons to write git.
Git is young, but it was/is written with very deep knowledge of
development process, which is not true for other free version systems. (I=
t
also uses ideas from BitKeeper, which is commercial, as linux developers
were using it before.) Git does not need 'server' so it is simple for
users to clone git repository and track their changes there. (This holds
not for subversion.)

I took a look on wikipedia's comparison of rcs:
http://en.wikipedia.org/wiki/Comparison_of_revision_control_software
E.g. the table 'Features' is interresting. There are very few totally
green rows, git is one of them. (mercurial is the other noncomercial gree=
n
row).

--=20

                            Tomas Ebenlendr
                            http://drak.ucw.cz/~ebik



