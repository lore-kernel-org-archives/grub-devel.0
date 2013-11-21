Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VjWEA-000051-Gv
	for mharc-grub-devel@gnu.org; Thu, 21 Nov 2013 10:31:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45082)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjWE3-0008VK-Jj
	for grub-devel@gnu.org; Thu, 21 Nov 2013 10:31:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjWDy-0007Dh-J0
	for grub-devel@gnu.org; Thu, 21 Nov 2013 10:31:27 -0500
Received: from mail-we0-x232.google.com ([2a00:1450:400c:c03::232]:61025)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjWDy-0007DA-7Y
	for grub-devel@gnu.org; Thu, 21 Nov 2013 10:31:22 -0500
Received: by mail-we0-f178.google.com with SMTP id u56so3623462wes.9
	for <grub-devel@gnu.org>; Thu, 21 Nov 2013 07:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=7Oz8Lbo2xE5rAPmL2KMEACm2ok26bxRqVuCTqVMk2lk=;
	b=CFNFsMTud5YoGTh3+Zw0nGztrN/c5ZT5shO12EmaYae46EXKha8wu2udiyJFDstd2N
	rrdtrTSRd3RSIl3Jru7Ah1RnOtuCdZCQTvevfJAa7AxPO5fhBYRxz6gbVtcOBDyHSitO
	So6c5j9oma+qmHVstbeWWwsgsoUBgdGbumGPMxBzAAdpRmyXoWX9EShmrg4ek2GoIGBF
	0Bikj7XcYuFCIw+UspbROFrw0zxqDjfGrsT1gE+IDq5lWOIFIwBEeYND/cITkGHuntq8
	F+QVNtgZuPjRTXvJiWDZ2ffBKmbcm+Omzlz0hC078yst4ec+vf8otG7kv82x8lbjWnp/
	IXAg==
MIME-Version: 1.0
X-Received: by 10.180.36.80 with SMTP id o16mr6386269wij.1.1385047881248; Thu,
	21 Nov 2013 07:31:21 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Thu, 21 Nov 2013 07:31:21 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Thu, 21 Nov 2013 07:31:21 -0800 (PST)
In-Reply-To: <528BF7A9.8010702@ramses-pyramidenbau.de>
References: <528BF7A9.8010702@ramses-pyramidenbau.de>
Date: Thu, 21 Nov 2013 16:31:21 +0100
Message-ID: <CAEaD8JN-8cmubGMh7Okzry2yJ6yHfG5D1VuUStWqwGpqDt4wKw@mail.gmail.com>
Subject: Re: Keyfile Support for GRUBs LUKS
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=e89a8f50350ef579a604ebb196e5
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::232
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
X-List-Received-Date: Thu, 21 Nov 2013 15:31:32 -0000

--e89a8f50350ef579a604ebb196e5
Content-Type: text/plain; charset=ISO-8859-1

Why do you need offset and size options? keyfile option should be
repeteable. The whole array would be passed down and file would be opened
instead before reading password and concatebated with it unless
--no-password was specified as well. If you have remaining questions feel
free to ask here or on IRC.
On Nov 20, 2013 12:43 AM, "Ralf Ramsauer" <ralf+grub@ramses-pyramidenbau.de>
wrote:

> Hi,
>
> yesterday I realised, that GRUB is already supporting LUKS and even
> simple DSA signature checking.
>
> I was thinking about the following setup:
>   - fully encrypted harddisk (LUKS) (incl. rootfs).
>   - no bootloader on harddisk
>   - kernel + initrd inside encrypted partition
>   - optionally: signatures of the kernel + initrd
>
> For "trusted" booting, I thought about an USB stick, that just includes
> GRUB, a public key for verification and a keyfile for LUKS.
> Using that setup, no password input would be required during boot. The
> USB stick can be considered as "trusted environment".
>
> Unfortunately, GRUB doesn't support keyfile for Luks up to now. As I'm
> quite familiar with dm-crypt and LUKS I tried to implement the keyfile
> feature to GRUB.
> After spending several hours trying to get a deeper insight into the
> GRUB internas I finally resigned, as I was missing documentation on
> several things...
>
> I was very confused about the way how GRUB2 is handling its modules and
> about the strategies how functions are exactly called.
> The aim is to implement three additional options to cryptodisk.c resp.
> luks.c:
>  -k keyfile [e.g. (hd2,msdos3)/mysecretkey]
>  -o keyfile offset [optional, default: 0]
>  -s keyfile size [optional, default: keyfilesize]
>
> Using LUKS, a keyfile can simply be treated like a passphrase, which
> basically is already implemented.
>
> I would appreciate, if perhaps someone of you could help me with this
> issue.
>
> Thanks in advance!
>   Ralf
>
> --
> Ralf Ramsauer
>
> PGP: 0x8F10049B
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--e89a8f50350ef579a604ebb196e5
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>Why do you need offset and size options? keyfile option should be repete=
able. The whole array would be passed down and file would be opened instead=
 before reading password and concatebated with it unless --no-password was =
specified as well. If you have remaining questions feel free to ask here or=
 on IRC.</p>

<div class=3D"gmail_quote">On Nov 20, 2013 12:43 AM, &quot;Ralf Ramsauer&qu=
ot; &lt;<a href=3D"mailto:ralf%2Bgrub@ramses-pyramidenbau.de">ralf+grub@ram=
ses-pyramidenbau.de</a>&gt; wrote:<br type=3D"attribution"><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">
Hi,<br>
<br>
yesterday I realised, that GRUB is already supporting LUKS and even<br>
simple DSA signature checking.<br>
<br>
I was thinking about the following setup:<br>
=A0 - fully encrypted harddisk (LUKS) (incl. rootfs).<br>
=A0 - no bootloader on harddisk<br>
=A0 - kernel + initrd inside encrypted partition<br>
=A0 - optionally: signatures of the kernel + initrd<br>
<br>
For &quot;trusted&quot; booting, I thought about an USB stick, that just in=
cludes<br>
GRUB, a public key for verification and a keyfile for LUKS.<br>
Using that setup, no password input would be required during boot. The<br>
USB stick can be considered as &quot;trusted environment&quot;.<br>
<br>
Unfortunately, GRUB doesn&#39;t support keyfile for Luks up to now. As I&#3=
9;m<br>
quite familiar with dm-crypt and LUKS I tried to implement the keyfile<br>
feature to GRUB.<br>
After spending several hours trying to get a deeper insight into the<br>
GRUB internas I finally resigned, as I was missing documentation on<br>
several things...<br>
<br>
I was very confused about the way how GRUB2 is handling its modules and<br>
about the strategies how functions are exactly called.<br>
The aim is to implement three additional options to cryptodisk.c resp.<br>
luks.c:<br>
=A0-k keyfile [e.g. (hd2,msdos3)/mysecretkey]<br>
=A0-o keyfile offset [optional, default: 0]<br>
=A0-s keyfile size [optional, default: keyfilesize]<br>
<br>
Using LUKS, a keyfile can simply be treated like a passphrase, which<br>
basically is already implemented.<br>
<br>
I would appreciate, if perhaps someone of you could help me with this issue=
.<br>
<br>
Thanks in advance!<br>
=A0 Ralf<br>
<br>
--<br>
Ralf Ramsauer<br>
<br>
PGP: 0x8F10049B<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--e89a8f50350ef579a604ebb196e5--

