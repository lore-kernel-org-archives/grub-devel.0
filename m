Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OGDLe-0000n0-Tg
	for mharc-grub-devel@gnu.org; Sun, 23 May 2010 11:44:19 -0400
Received: from [140.186.70.92] (port=57795 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OGDLb-0000jt-1p
	for grub-devel@gnu.org; Sun, 23 May 2010 11:44:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OGDLZ-0000PT-FX
	for grub-devel@gnu.org; Sun, 23 May 2010 11:44:14 -0400
Received: from mail-ww0-f51.google.com ([74.125.82.51]:33402)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OGDLZ-0000PG-BR
	for grub-devel@gnu.org; Sun, 23 May 2010 11:44:13 -0400
Received: by wwi18 with SMTP id 18so382401wwi.38
	for <grub-devel@gnu.org>; Sun, 23 May 2010 08:44:11 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.216.166.68 with SMTP id f46mr2586413wel.6.1274629451606; Sun, 
	23 May 2010 08:44:11 -0700 (PDT)
Received: by 10.216.28.209 with HTTP; Sun, 23 May 2010 08:44:11 -0700 (PDT)
X-Originating-IP: [93.203.58.146]
In-Reply-To: <4BF8FA66.5060702@gmail.com>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<AANLkTin9J7QOZKkJfRBwH8M6K_s6sAQ2QNBAX61NSuEj@mail.gmail.com>
	<AANLkTilE-pmPXwkzqasVLGIkVixUF1KmF2sVmk8k4t0I@mail.gmail.com>
	<4BF42759.1010503@gmail.com>
	<AANLkTilM_rdrTmH_NP-TZYGX2vrtnc4XSQ-zse_sKffd@mail.gmail.com>
	<AANLkTik2lzjb6fSQtQxKLT74tZT29E8ED5xf3fwK6wyA@mail.gmail.com>
	<4BF43302.6080106@gmail.com>
	<AANLkTikfVzzQnIUyOKr6SqAuanrDSB_uoHV-3aWLBz8e@mail.gmail.com>
	<4BF43A0A.80801@gmail.com> <4BF8FA66.5060702@gmail.com>
Date: Sun, 23 May 2010 17:44:11 +0200
Message-ID: <AANLkTimP8a1A5Q6gso-0se9QKXg12umFDQQGhsZGUXfZ@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Are BSD partitions not supported?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 23 May 2010 15:44:16 -0000

2010/5/23 Gr=C3=A9goire Sutre <gregoire.sutre@gmail.com>:
> On 05/19/2010 09:20 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>
> [snip]
> - =C2=A0delta =3D grub_partition_get_start (disk->partition);
> + =C2=A0 =C2=A0 =C2=A0delta =3D grub_le_to_cpu32 (whole_disk_be.offset);
>
> As dicsussed on irc, this makes the delta completely dependent on the
> c: entry of the disklabel, which could be bogus.

(...)

> What we want here is to diverge from that code when the disklabel
> offsets are relative. =C2=A0I believe that testing whether c: has a null
> offset gives the answer. =C2=A0I changed Vladimir's second patch to do th=
at.

With bsdlabel_v3.diff, and the image I've posted here, I get dropped
into grub_rescue. This breaks Vladimir's second patch on FreeBSD. :-(

-cpghost.

--=20
Cordula's Web. http://www.cordula.ws/

