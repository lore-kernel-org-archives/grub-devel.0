Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RR4cn-0004Lp-UX
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2011 11:15:41 -0500
Received: from eggs.gnu.org ([140.186.70.92]:35522)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR4cl-0004LE-4E
	for grub-devel@gnu.org; Thu, 17 Nov 2011 11:15:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR4cj-0008FP-Mc
	for grub-devel@gnu.org; Thu, 17 Nov 2011 11:15:38 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:64320)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR4cj-0008FH-Eu
	for grub-devel@gnu.org; Thu, 17 Nov 2011 11:15:37 -0500
Received: by faas10 with SMTP id s10so3857337faa.0
	for <grub-devel@gnu.org>; Thu, 17 Nov 2011 08:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=Avhn2UxlUTZEWVSAClxgFtBl/Q7suJY1vl4ifeEKT94=;
	b=iu1q6hZ/gLrORqrXVsAIIPTZexE0WZEUtT/GYHiQcz/ArdHOey/5Oqq6V1iNPszDSM
	uABW7eBvQ7xwJ3fiMsNCNj9ua1hMQ3kn9CB/7iwebnLsJy59OPwAuuKXMzoh7SLkfL69
	6u79LMPwSUA7ZwArMFCo8wEFWRrHj/hij5vnU=
Received: by 10.204.10.67 with SMTP id o3mr34615513bko.3.1321546536291;
	Thu, 17 Nov 2011 08:15:36 -0800 (PST)
Received: from debian.x201.phnet (63-232.197-178.cust.bluewin.ch.
	[178.197.232.63])
	by mx.google.com with ESMTPS id j4sm2502684fae.3.2011.11.17.08.15.32
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 17 Nov 2011 08:15:35 -0800 (PST)
Message-ID: <4EC53322.2070805@gmail.com>
Date: Thu, 17 Nov 2011 17:15:30 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: boot/i386/pc/startup_raw.S:115: Error: attempt to move
	.org	backwards
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>	<4EC14160.5020404@gmail.com>	<CAAJw_ZsFcae4rATuK4oMNV7bJzVfAQd5_gJw1t7tXhR59S-zzQ@mail.gmail.com>	<4EC458D4.2090602@gmail.com>	<CAAJw_ZucPUZA-r4uD7TzWSYzQhZfDTQ20JRReZVJP=jMf2keTA@mail.gmail.com>	<4EC4DE5B.4000405@gmail.com>
	<CAAJw_ZvyjKhrwecUHyPb2y=q9P2se_D7Y2PypZJ-wUozT9B6jA@mail.gmail.com>
In-Reply-To: <CAAJw_ZvyjKhrwecUHyPb2y=q9P2se_D7Y2PypZJ-wUozT9B6jA@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE38394CBB98032C9DD9FD9A1"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Thu, 17 Nov 2011 16:15:40 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE38394CBB98032C9DD9FD9A1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.11.2011 16:38, Jeff Chua wrote:
> 2011/11/17 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>
>> Is it "GRUB" or "GRUB Loading"?
>
> Vladimir,
>
> It's "GRUB Loading".
>
>
>> Your lzma_decompress.image is fine (as in: I added it into my build
>> system and then resulting grub-mkrescue image still works fine. I will=

>> need your diskboot.img, boot.img lzma_decompress.img, core.img and
>> kernel.img.
> Can't find the "core.img" file. The rest of the files are attached.
core.img is in /boot/grub. I still was unable to reproduce. All of the
files you sent are fine. Are you sure that your grub-mkimage and
grub-setup were updated?
Do you have an x86-64 or i386 system?
> Thanks,
> Jeff
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE38394CBB98032C9DD9FD9A1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk7FMyIACgkQNak7dOguQgk0xwD9Gvv9WMClx5r7SrZTfCjHH4l5
Y1cYUUIrIzmFAVKRaAMA/3+8Ciq3S87nJ8vXOAar8AJ9JZ9llW2mK6iGfU8bkuLT
=Om6Q
-----END PGP SIGNATURE-----

--------------enigE38394CBB98032C9DD9FD9A1--

