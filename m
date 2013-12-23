Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vv5NF-0006KW-5l
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 08:16:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37905)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vv5NB-0006GH-VK
	for grub-devel@gnu.org; Mon, 23 Dec 2013 08:16:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vv5N7-0000oA-3A
	for grub-devel@gnu.org; Mon, 23 Dec 2013 08:16:41 -0500
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:47560)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vv5N6-0000o1-SD
	for grub-devel@gnu.org; Mon, 23 Dec 2013 08:16:37 -0500
Received: by mail-wi0-f177.google.com with SMTP id cc10so6176660wib.10
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 05:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=V9sCspBvhfHY8nG1XsdjixHui2u8fAdGCwmGS8v4SAI=;
	b=Aijk9TONxKn7gmWwkUCXuZycVikhWVArHACHpDxPqLpJ3KbAU55cy7tfilgWNpGl1r
	lH48XQf/Bpc0ImdpRm+uM0m9QFPRCGJkYgOU3LNqrp1ocOs9eqPrX4fKwq5q9WBo9OCW
	fKgDHf/jaFkMgNkeLbpnOHl4Yk0MRRGe9A/5M16ToVz9woh6S91NVcgLgk8xIbiBJ/x+
	ph9o9UAfIUdRwv2rwGKlWhBB2ET5TebdIJ/bEcFwNnmoGNn9cwHi7WYVULfMEgQX2kEn
	2CYAJmQTAjTdjLuSB2Jz7woiOSCeKdMMO+K8+OHxu36db88Vs6duxyI30t3hOdgIzEkI
	UKKg==
MIME-Version: 1.0
X-Received: by 10.194.20.230 with SMTP id q6mr1743529wje.49.1387804595969;
	Mon, 23 Dec 2013 05:16:35 -0800 (PST)
Received: by 10.180.84.38 with HTTP; Mon, 23 Dec 2013 05:16:35 -0800 (PST)
Received: by 10.180.84.38 with HTTP; Mon, 23 Dec 2013 05:16:35 -0800 (PST)
In-Reply-To: <CAA91j0Vot==0Sn9oiLWX7MHDKn28T5uOfVSK7t1iQHy+m247Zw@mail.gmail.com>
References: <CAA91j0Vot==0Sn9oiLWX7MHDKn28T5uOfVSK7t1iQHy+m247Zw@mail.gmail.com>
Date: Mon, 23 Dec 2013 14:16:35 +0100
Message-ID: <CAEaD8JPTHGRa-C8eQy8kU6u-5DMt+p54fS=yBys-6xygEHL-pA@mail.gmail.com>
Subject: Re: "Decompressor is too big" building i386-pc image on Cygwin
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b5d971bf5e4fc04ee336f3d
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::231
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
X-List-Received-Date: Mon, 23 Dec 2013 13:16:43 -0000

--047d7b5d971bf5e4fc04ee336f3d
Content-Type: text/plain; charset=ISO-8859-1

coyld you objdunp lzma_decompressor.image ?
On Dec 23, 2013 1:43 PM, "Andrey Borzenkov" <arvidjaar@gmail.com> wrote:

> bor@server ~/grub-2.02~beta1
> $ ./grub-mkimage -d grub-core -O i386-pc -o grub.img
> ./grub-mkimage: error: Decompressor is too big.
>
> bor@server ~/grub-2.02~beta1
> $ ls -l grub-core/*_decompress.img
> -rwxr-xr-x 1 bor None 3604 Dec 23 15:53 grub-core/lzma_decompress.img
>
> bor@server ~/grub-2.02~beta1
> $
>
> Well, 3604 is indeed more than size it checks (0x9000 - 0x8200 ==
> 3584). As I definitely can use beta1 on Linux for the same platform,
> it looks like Cygwin related?
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b5d971bf5e4fc04ee336f3d
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>coyld you objdunp lzma_decompressor.image ?</p>
<div class=3D"gmail_quote">On Dec 23, 2013 1:43 PM, &quot;Andrey Borzenkov&=
quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt=
; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
bor@server ~/grub-2.02~beta1<br>
$ ./grub-mkimage -d grub-core -O i386-pc -o grub.img<br>
./grub-mkimage: error: Decompressor is too big.<br>
<br>
bor@server ~/grub-2.02~beta1<br>
$ ls -l grub-core/*_decompress.img<br>
-rwxr-xr-x 1 bor None 3604 Dec 23 15:53 grub-core/lzma_decompress.img<br>
<br>
bor@server ~/grub-2.02~beta1<br>
$<br>
<br>
Well, 3604 is indeed more than size it checks (0x9000 - 0x8200 =3D=3D<br>
3584). As I definitely can use beta1 on Linux for the same platform,<br>
it looks like Cygwin related?<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7b5d971bf5e4fc04ee336f3d--

