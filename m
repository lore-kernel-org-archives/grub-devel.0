Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QHVPQ-00051h-Ey
	for mharc-grub-devel@gnu.org; Wed, 04 May 2011 02:18:04 -0400
Received: from eggs.gnu.org ([140.186.70.92]:51421)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHVPN-00051R-NV
	for grub-devel@gnu.org; Wed, 04 May 2011 02:18:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHVPM-00072C-Hc
	for grub-devel@gnu.org; Wed, 04 May 2011 02:18:01 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:56654)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHVPM-000725-D9
	for grub-devel@gnu.org; Wed, 04 May 2011 02:18:00 -0400
Received: by wyf19 with SMTP id 19so731672wyf.0
	for <grub-devel@gnu.org>; Tue, 03 May 2011 23:17:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=dB0RyKcB5zr0eZsZ91iwKUhhkQTjgiDXKK2FAouOaCk=;
	b=ie9eAOVcmSLJDk/bc2fF1XBIhIaCXcE5tFaelrS8Vjw+NcIbC/zDqgRt9NQkJ10hPa
	9jxMu1FZd/wJNbJJTWANzsvgnX61wv0Fqmq4LYABrXmYHXnbecxHXjQzXrJ3OyQgSjm/
	DV0OU3O0CCHc0cgji8ZNdpVMZ1udy/mQaI+qQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=vgzj6VV8AvQOLS0TxC2t1oyCIknBiboEmfqF9rIF7o6t7fSrt/T1bHXuUsaopc9hF4
	beaPaKCoish/RH21emkHVnjDIU9sZVT+Fj5OvkOHDQO6WOf6xoDSuQWme5TpI33wVIVp
	0p+xCmbH4T/CkOqRHGq4RuRsEtZviA8npAcTk=
Received: by 10.227.2.81 with SMTP id 17mr752771wbi.15.1304489879336;
	Tue, 03 May 2011 23:17:59 -0700 (PDT)
Received: from debian.x201.phnet (gprs09.swisscom-mobile.ch [193.247.250.9])
	by mx.google.com with ESMTPS id z9sm470682wbx.34.2011.05.03.23.17.57
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 03 May 2011 23:17:57 -0700 (PDT)
Message-ID: <4DC0EF92.3060002@gmail.com>
Date: Wed, 04 May 2011 08:17:54 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Raid5 regression
References: <4DC0124A.7010508@cfl.rr.com> <4DC067F1.4060901@cfl.rr.com>
	<BANLkTime1_sh3w-i3C0TWvyAAN7a5xgXzA@mail.gmail.com>
In-Reply-To: <BANLkTime1_sh3w-i3C0TWvyAAN7a5xgXzA@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig58231761C2686C1030757CD8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Wed, 04 May 2011 06:18:02 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig58231761C2686C1030757CD8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 03.05.2011 23:15, J=C3=A9r=C3=B4me Poulin wrote:
> On Tue, May 3, 2011 at 4:39 PM, Phillip Susi <psusi@cfl.rr.com> wrote:
>> After enabling raid debug output and then loading mdraid09.mod, I can =
see
>> that it is scanning and detecting the superblock on both (hdx) and
>> (hdx,msdos1).
> I've had this problem too, it is a bug that should be fixed, phcoder
> told me he didn't know enough of mdraid to change the behavior of its
> module. I say it needs to be changed to scan partitions first, then
> full disk.
This would only swap one problem for another (think about partitioned rai=
d1)
> See: http://www.mail-archive.com/grub-devel@gnu.org/msg16926.html
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig58231761C2686C1030757CD8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3A75IACgkQNak7dOguQglDQQD/THUVWh+Zn2yN7BbGTHqQHpuM
nCIsHvB8Zvb4Z7xBqPcA/il5QlXcaH+r9S4VKvxiLHcEctgSw+4VxY/VKNdfYEjz
=Hx92
-----END PGP SIGNATURE-----

--------------enig58231761C2686C1030757CD8--

