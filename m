Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GXbhq-0002M5-2r
	for mharc-grub-devel@gnu.org; Wed, 11 Oct 2006 06:52:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GXbho-0002J8-Uh
	for grub-devel@gnu.org; Wed, 11 Oct 2006 06:52:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GXbhl-0002AY-Tb
	for grub-devel@gnu.org; Wed, 11 Oct 2006 06:52:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GXbhl-0002AM-Ph
	for grub-devel@gnu.org; Wed, 11 Oct 2006 06:52:53 -0400
Received: from [195.54.107.79] (helo=mxfep04.bredband.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GXbpk-0004Ky-CG
	for grub-devel@gnu.org; Wed, 11 Oct 2006 07:01:08 -0400
Received: from ironport2.bredband.com ([195.54.107.84] [195.54.107.84])
	by mxfep04.bredband.com with ESMTP id
	<20061011105252.KYKY20348.mxfep04.bredband.com@ironport2.bredband.com>
	for <grub-devel@gnu.org>; Wed, 11 Oct 2006 12:52:52 +0200
Received: from c-f8df71d5.029-19-73746f13.cust.bredbandsbolaget.se (HELO
	localhost.localdomain) ([213.113.223.248])
	by ironport2.bredband.com with ESMTP; 11 Oct 2006 12:52:52 +0200
From: Johan Rydberg <jrydberg@night.trouble.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1159443706.451bb4fad4e1a@imp6-g19.free.fr>
	<87hcys9k6r.fsf@night.trouble.net> <87r6xg6nr5.fsf@night.trouble.net>
	<20061010220323.GC29394@titanium.v3.ca>
Date: Wed, 11 Oct 2006 13:19:33 +0200
In-Reply-To: <20061010220323.GC29394@titanium.v3.ca> (Jeff Bailey's message of
	"Tue, 10 Oct 2006 15:03:23 -0700")
Message-ID: <87mz836qwq.fsf@night.trouble.net>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
Subject: Re: Grub for ia64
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
X-List-Received-Date: Wed, 11 Oct 2006 10:52:57 -0000

--=-=-=
Content-Transfer-Encoding: quoted-printable

Jeff Bailey <jbailey@raspberryginger.com> writes:

>> > Anyhow, when I get a few more minutes over I'll try to review your
>> > patches more in depth.=20=20
>>=20
>> A few comments;
>>=20
>>  * Would it be possible for you to rewrite kern/ia64/efi/startup.S,
>>    so that you hold the copyright for it?
>>=20
>>  * Same goes for kern/ia64/efi/reloc_ia64.S.
>
> Who holds the copyright now?  If it's folks at HP, we can probably get a
> disclaimer for it.

Some files are both copyrighted by both HP and Mosberger-Tang:

+  * Copyright (C) 2000 Hewlett-Packard Co
+  * Copyright (C) 2000 David Mosberger-Tang <davidm@hpl.hp.com>

Files that are from the GNU EFI package seem to be just copyrighted by
HP:

+    Copyright (C) 1999 Hewlett-Packard Co.
+ 	Contributed by David Mosberger <davidm@hpl.hp.com>.

How would one go about to get a disclaimer for them?

~j

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2.2 (GNU/Linux)

iD8DBQBFLNNI3CqIy3K3X2ERAjwjAJsGKkiFXtfLEtUKHt+6LJUIk8GrdwCePPJl
YFTZiebJSYXkq/joYzz7td0=
=HF2t
-----END PGP SIGNATURE-----
--=-=-=--


