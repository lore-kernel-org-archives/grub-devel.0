Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4rEA-0005DF-AN
	for mharc-grub-devel@gnu.org; Sat, 07 Jun 2008 01:44:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4rE7-0005BQ-D0
	for grub-devel@gnu.org; Sat, 07 Jun 2008 01:44:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4rE5-0005Aa-J7
	for grub-devel@gnu.org; Sat, 07 Jun 2008 01:44:30 -0400
Received: from [199.232.76.173] (port=56401 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4rE5-0005AQ-DT
	for grub-devel@gnu.org; Sat, 07 Jun 2008 01:44:29 -0400
Received: from drak.ucw.cz ([212.71.128.78]:56084)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ebik@drak.ucw.cz>) id 1K4rE5-0003j5-3P
	for grub-devel@gnu.org; Sat, 07 Jun 2008 01:44:29 -0400
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id DB8282B
	for <grub-devel@gnu.org>; Sat,  7 Jun 2008 07:44:26 +0200 (CEST)
Received: from 88.146.1.38 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Sat, 7 Jun 2008 07:44:26 +0200 (CEST)
Message-ID: <1470.88.146.1.38.1212817466.squirrel@drak.ucw.cz>
In-Reply-To: <20080606233131.GA7956@thorin>
References: <ca0f59980805301327w7a5aa4c3n2b15777a15ef9032@mail.gmail.com>
	<20080531101042.GF6619@thorin>
	<ca0f59980805310354m4d40cd0rc0ea248cb13babb9@mail.gmail.com>
	<20080531113901.GA20946@thorin>
	<ca0f59980805310509r1c066583ra5c6e71c795e8f58@mail.gmail.com>
	<ca0f59980805310809p45b3b99fy5d4b6bd585287c83@mail.gmail.com>
	<20080603210925.GA10712@thorin>
	<ca0f59980806032049i6ae386c0p33d82f793626d147@mail.gmail.com>
	<20080606164300.GA14910@thorin>
	<ca0f59980806061022s336d0b90ie4a4643c3cb66dc0@mail.gmail.com>
	<20080606233131.GA7956@thorin>
Date: Sat, 7 Jun 2008 07:44:26 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.5.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ntfs UUIDs (Re: UUID-based boot (Re: [PATCH] 
 Environment block support for grub2))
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
X-List-Received-Date: Sat, 07 Jun 2008 05:44:32 -0000


Dne 7 =C8erven 2008, 01:31, Robert Millan napsal(a):
> This patch adds the 64-bit serial number as UUID.  But I'm not sure wha=
t
> is the "standard" method to stringify this number.  Apparently, Windows
> only prints half of it in the dir command.

That seems to me as some backward (pronounce: awkward) compatibility of
M$ Volume ID. Volume ID in M$ windows is (as you say) 'xxxx-xxxx' two
16 bit hexadecimal numbers. And all programs I tested report the number
this way. So if we want user to enter these numbers manually we should
ignore the remaining four bits. Alternatively we can provide utility that
prints out whole serial number.

--=20
                            Tomas Ebenlendr
                            http://drak.ucw.cz/~ebik



