Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vi78P-0000Ok-J0
	for mharc-grub-devel@gnu.org; Sun, 17 Nov 2013 13:31:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59885)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1Vi78M-0000OB-E5
	for grub-devel@gnu.org; Sun, 17 Nov 2013 13:31:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1Vi78L-00027W-9L
	for grub-devel@gnu.org; Sun, 17 Nov 2013 13:31:46 -0500
Received: from mail-ve0-x22c.google.com ([2607:f8b0:400c:c01::22c]:43108)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1Vi78L-00027D-4b
	for grub-devel@gnu.org; Sun, 17 Nov 2013 13:31:45 -0500
Received: by mail-ve0-f172.google.com with SMTP id oz11so4366864veb.17
	for <grub-devel@gnu.org>; Sun, 17 Nov 2013 10:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=VrBNSbV4siA7xqgAko9wvl3vzwSi0MoipBWEFF6atFk=;
	b=qsl7i0lApW8fJIL1M2ketSRhxErCiJ9fxfkWUSFLyauoNaRjDQpbqyYiPNY2N3CS+U
	6P2GUCT0Af6sFNh87wLuo9x0xrPl1ZawfPHRgLO5uDy+824LqicyqQEY/ok0tvEqIUTY
	7nvf3fyRurFzvbhWfHT+ibzBxHd1Qdh3KSF8XYcE76Qy4pChzjINQlRlwEAb6tSarjaB
	FHu5NNNbUEONh6qoqnGCXZBq9f8NPCrDRtLZGTfa+kE3t5mqJVuQwS9ub+mYz67wNZuo
	oNo5Lai7unbFGqZ6tU+HA9152TqWvQeq7bbDjpg9gOKhMDDya/MzhJ9MYIuc0kpV4xt1
	pQbw==
MIME-Version: 1.0
X-Received: by 10.52.157.232 with SMTP id wp8mr9621327vdb.4.1384713104416;
	Sun, 17 Nov 2013 10:31:44 -0800 (PST)
Received: by 10.220.44.147 with HTTP; Sun, 17 Nov 2013 10:31:44 -0800 (PST)
In-Reply-To: <5288B0D6.3030005@volny.cz>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<51F2AE5E.5070700@gmail.com>
	<CALUrRGchN_chd5L_A0BVHyZ7e3LJ0gv7tqry0q8yFeKffZVyDQ@mail.gmail.com>
	<51F522F1.1030507@volny.cz> <51F524DE.4040903@volny.cz>
	<CALUrRGeS7zMGhz6A_SRrv0YLo5gvwoaPZngoKGn69Puu5a6kbw@mail.gmail.com>
	<5238AD0C.60608@gmail.com>
	<CALUrRGeduz4CEZmCq-oQRVp=u+6uRNP2UqZOQuVjxLe0FKWG=A@mail.gmail.com>
	<CALUrRGeXHE7pCAtdEc0vR1KD0DLR2b_yfbKhFLF3DBuD4tRJ3g@mail.gmail.com>
	<526D5531.7030601@gmail.com>
	<CALUrRGcXHm+S9cFxGc+kUYYZaKEobJBWjCVAEB_S-KfntS6vLw@mail.gmail.com>
	<526D7190.2090305@volny.cz> <526D9702.4060403@gmail.com>
	<52700009.1020903@volny.cz> <52741C88.8090803@volny.cz>
	<5274243E.3080101@gmail.com>
	<CALUrRGeai5wPs2rJb_bA6DRCPxrkGuwmGzCDm7H19Z=nbTHuZA@mail.gmail.com>
	<5276F585.6020701@gmail.com>
	<CALUrRGd0FazN+a=q7eyk6-GcWuAAreyNfzE-nnkC5D-1M3UrNA@mail.gmail.com>
	<CALUrRGfy-dCSkQiPRom_uvD+b1i3ufhQL1W2eGsTQgMmV5VyVw@mail.gmail.com>
	<5288B0D6.3030005@volny.cz>
Date: Sun, 17 Nov 2013 12:31:44 -0600
Message-ID: <CALUrRGfWrgVNoLF9EsRjsLKMOizePCPmbM1VEQ5CAoenAuOBpw@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=089e016339eeb472c104eb63a4c5
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::22c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 17 Nov 2013 18:31:47 -0000

--089e016339eeb472c104eb63a4c5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11/17/13, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote:
> ...
> Did you change
> something else than misc.c?

No, please see attached diff.

Thanks,

--=20
Javier.

--089e016339eeb472c104eb63a4c5
Content-Type: text/plain; charset=US-ASCII; name="misc_changes.txt"
Content-Disposition: attachment; filename="misc_changes.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: file0

LS0tIG9yaWcvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCTIwMTMtMTEtMDkgMTQ6MDc6NTYuMzA2MDY5
MzUyIC0wNjAwCisrKyBkYmcvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCTIwMTMtMTEtMDkgMTQ6MTc6
NDkuNjcwNjU5NTg4IC0wNjAwCkBAIC0xNTQsNyArMTU0LDExIEBACiAgIGNvbnN0IGNoYXIgKmRl
YnVnID0gZ3J1Yl9lbnZfZ2V0ICgiZGVidWciKTsKIAogICBpZiAoISBkZWJ1ZykKKyNpZmRlZiBH
UlVCX1VUSUwKICAgICByZXR1cm47CisjZWxzZQorICAgIGRlYnVnPSJhbGwiOworI2VuZGlmCiAK
ICAgaWYgKGdydWJfc3Ryd29yZCAoZGVidWcsICJhbGwiKSB8fCBncnViX3N0cndvcmQgKGRlYnVn
LCBjb25kaXRpb24pKQogICAgIHsK
--089e016339eeb472c104eb63a4c5--

