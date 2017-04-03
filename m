Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cvFtP-00028w-MZ
	for mharc-grub-devel@gnu.org; Tue, 04 Apr 2017 00:16:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50334)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <invernomuto@paranoici.org>) id 1cv8Vp-0001r0-KS
	for grub-devel@gnu.org; Mon, 03 Apr 2017 16:23:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <invernomuto@paranoici.org>) id 1cv8Vk-0000gj-Ps
	for grub-devel@gnu.org; Mon, 03 Apr 2017 16:23:41 -0400
Received: from perdizione.investici.org ([2001:41d0:2:33d0::19]:47790)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <invernomuto@paranoici.org>)
	id 1cv8Vk-0000ei-Fs
	for grub-devel@gnu.org; Mon, 03 Apr 2017 16:23:36 -0400
Received: from [94.23.50.208] (perdizione [94.23.50.208]) (Authenticated
	sender: invernomuto@paranoici.org) by localhost (Postfix) with
	ESMTPSA id EEB68120246; Mon,  3 Apr 2017 20:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=paranoici.org;
	s=stigmate; t=1491251011;
	bh=zfl03JJzCiO1JSVIrIg+/biMY0TwpsgVQa/P0LZfS3M=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=H9PUXjabNQMVD5TlP1vFe3LK0jq+obvzFpcbidYTOqM+pTzXvgIpfuYsPhFzGPeM0
	Kqyl4ViGNVv4ZgIeOchMOAR0+RSQ7FtNRUAVROqWQtQ4kqKpZURP/a5m4OaesY2tlQ
	GZDg4yUk8xDvRzsI7lrUxG4vup37URNYvL+qwG80=
Received: from frx by crunch with local (Exim 4.88)
	(envelope-from <invernomuto@paranoici.org>)
	id 1cv8Ve-0001ho-Gn; Mon, 03 Apr 2017 22:23:30 +0200
Date: Mon, 3 Apr 2017 22:22:40 +0200
From: Francesco Poli <invernomuto@paranoici.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Debian-efi
	<debian-efi@lists.debian.org>
Subject: Patch to support ESP redundancy [was: Re: [weasel@debian.org:
	Bug#858832: calls efibootmgr with invalid options]]
Message-Id: <20170403222240.414a02f0089fdfecf7baf55c@paranoici.org>
In-Reply-To: <cd9d9dd1-37e5-32c8-915e-7fb7e346bf73@gmail.com>
References: <20170327124133.GG9002@riva.ucam.org>
	<77c9256a-784f-2063-86c4-afa3990f6155@gmail.com>
	<20170328063411.GJ10005@sarek.noreply.org>
	<cd9d9dd1-37e5-32c8-915e-7fb7e346bf73@gmail.com>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.31; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg="PGP-SHA512";
	boundary="Signature=_Mon__3_Apr_2017_22_22_40_+0200_t35j=8VtR+NCPgeD"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 2001:41d0:2:33d0::19
X-Mailman-Approved-At: Tue, 04 Apr 2017 00:16:30 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 03 Apr 2017 20:23:42 -0000

--Signature=_Mon__3_Apr_2017_22_22_40_+0200_t35j=8VtR+NCPgeD
Content-Type: text/plain; charset=US-ASCII
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, 28 Mar 2017 20:59:30 +0300 Andrei Borzenkov wrote:

[...]
> The (IMHO) correct way to handle ESP redundancy is to call "grub-install
> /path/to/first/ESP /path/to/second/ESP". I have half-finished patch
> allowing this, but it will need distributions cooperation to actually be
> useful.

Hello Andrei,
I stumbled upon this [message] of yours.

[message]: <https://bugs.debian.org/858832#35>

If I understand correctly, you are talking about the support for ESP
redundancy that I have been wanting since September 2015!

I wanted to prepare a patch to implement this support, but,
unfortunately, I haven't yet managed to find the time to do so.
My effort has not seen any progress since January 2016.
Please take a look at my [status update] (and maybe the thread that
followed).

[status update]: <https://lists.debian.org/debian-efi/2016/01/msg00016.html>

Does your half-finished patch address the exact need described in my
[status update]?
Please let me know, thanks for your time!

P.S.: Please note that I am not subscribed to grub-devel or to
debian-efi, hence please Cc me on replies. Thanks for your
understanding!


--=20
 http://www.inventati.org/frx/
 There's not a second to spare! To the laboratory!
..................................................... Francesco Poli .
 GnuPG key fpr =3D=3D CA01 1147 9CD2 EFDF FB82  3925 3E1C 27E1 1F69 BFFE

--Signature=_Mon__3_Apr_2017_22_22_40_+0200_t35j=8VtR+NCPgeD
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----

iQIyBAEBCgAdFiEEygERR5zS79/7gjklPhwn4R9pv/4FAljirxAACgkQPhwn4R9p
v/4IsQ/4zoNWJidTrIE3UqP57xoTsmtTDhBJim9ZnfvtIq3KJn2D/pUk0ao4X1tS
H/LBialpwviBM0Bb16nREXbr/l15aBhsoInSX/qGIbaIIc6FfjKTBgyR6t2h/jlO
MVHlgUsleaNjM4tyc4VuYrSH/W2Ut8tRDtkqjZGRtd6X1n9KL3fxZTn07Re7iDNq
SaQUf/cJpA27vno9qq50cyl0XYdgIKL4flaj7mC3jUdN93jVXLP5fkx2HLD+tmmg
gWW7kgU7kUa3xF8NCLdHj9qOKKUj1eV6mX60Psr20KFMqlT+cYnm+l4xeoGlDuu7
3cWVdayN4eaa60lhiMZ/HxeOH9oIk9VhZTpqVb/87+dGUgM6LEb7M8t6sYmqy39j
gViwn7aZzzoykwhpMoVAveUsd2IDPMaaNdYPNp12e/9FDFi84+JilqFbo6mif1X9
NOBljg/BdkK6QmI3qgq/NjjXfBThYC9VHxekqExCYOwrQJmIlxjWI6B2BPGAwceh
a0RSkaJnvpVMPE79uFW6E+Kim1L6TocOWz00mDtRX34X+nIM2jqIjCtNdRHqfe5t
rPb/VZNIobF3L+zzwjxHW8X7aFFbcdioe8IYUFuDbFu7imfg4hsxbX7oLuAI5hko
oc12QU+ClwPENhx2C1sjdLMWfWwI9Imjrjfp8Sr8ptoDjkmQkg==
=WI0o
-----END PGP SIGNATURE-----

--Signature=_Mon__3_Apr_2017_22_22_40_+0200_t35j=8VtR+NCPgeD--

