Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxmN7-0007pS-9M
	for mharc-grub-devel@gnu.org; Wed, 05 Nov 2008 12:40:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxmN6-0007oi-5P
	for grub-devel@gnu.org; Wed, 05 Nov 2008 12:40:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxmN3-0007nr-Or
	for grub-devel@gnu.org; Wed, 05 Nov 2008 12:40:47 -0500
Received: from [199.232.76.173] (port=50629 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxmN3-0007nm-Fb
	for grub-devel@gnu.org; Wed, 05 Nov 2008 12:40:45 -0500
Received: from drak.ucw.cz ([212.71.128.78]:41151)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ebik@drak.ucw.cz>) id 1KxmN3-0002U8-11
	for grub-devel@gnu.org; Wed, 05 Nov 2008 12:40:45 -0500
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 53505B6
	for <grub-devel@gnu.org>; Wed,  5 Nov 2008 18:40:32 +0100 (CET)
Received: from prg1-v-8-38.static.adsl.vol.cz ([88.146.1.38])
	(SquirrelMail authenticated user ebik) by drak.ucw.cz with HTTP;
	Wed, 5 Nov 2008 18:40:32 +0100 (CET)
Message-ID: <41896.88.146.1.38.1225906832.squirrel@drak.ucw.cz>
In-Reply-To: <20081104203627.GA28595@thorin>
References: <20081104203627.GA28595@thorin>
Date: Wed, 5 Nov 2008 18:40:32 +0100 (CET)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.5.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Multiboot2 header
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
X-List-Received-Date: Wed, 05 Nov 2008 17:40:48 -0000


Dne 4 Listopad 2008, 21:36, Robert Millan napsal(a):
>

> The Multiboot2 draft says a Multiboot2 header must be included in the O=
S
> image.  However, our code assumes (in code itself and in comments) that
> for MB2 this is optional.
>
>
> As a consequence, if you feed GRUB's multiboot loader any ELF, it will
> attempt to load it.  I think this is very confusing for those developin=
g a
> Multiboot _1_ OS.  If they happen to make a mistake and put the MB1
> header too high or unaligned, GRUB won't tell them about it but instead
> fail in a very confusing way.

Those developers will appretiate if grub will be VERBOSE when loading an
OS image. I.e., it should tell what header it found and where. Then the
developer will be able to get know that his MBR1 was not found, no matter
how much another headers were tried after.

> So I assume (I'd like to!) that the correct one is the draft, and it's
> the code that should be changed to reject executables that don't have
> either MB1 or MB2 headers?

But you are true, that the user should have control what headers are
tried. There may be some os image (binary, proprietary, thus not
repairable by
user) that would need specific way of loading (e.g. the elf-way). Such
image may fail in ambiguous way when booted other way (I mean, the image
fails, grub's part of bootloading will be okay).

> --
> Robert Millan
--=20
.                           Tomas Ebenlendr
.                           http://drak.ucw.cz/~ebik



