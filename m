Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNM7l-0002xw-7q
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2012 06:40:33 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50179)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SNM7g-0002xe-W6
	for grub-devel@gnu.org; Thu, 26 Apr 2012 06:40:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SNM7a-0005MO-9T
	for grub-devel@gnu.org; Thu, 26 Apr 2012 06:40:28 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:34324)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SNM7a-0005Jo-12
	for grub-devel@gnu.org; Thu, 26 Apr 2012 06:40:22 -0400
Received: by werj55 with SMTP id j55so864362wer.0
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 03:40:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=T7qgI/pBMQD219wSWLCDbbTRFDYvZyVNVezsCiMilMA=;
	b=JYknvli+baJNopXES+XyN8KVmCQCvnAsqxKWWPY+B2f+VGey/tG8WvciqJ4zwMnQ9r
	t2X6IUDh/PMZO/DIyn19aUutlZ6KZazD3+Jovh/W1TfcP4drrb9VGs7oPcMkI2L8p/ph
	xlXc+W0/VGsxygx/sYn5K9TdwECQ2lDdBoXHvIBZk0yGR0vcnWnCofNbkzlsBg8OFrN9
	sTWfFCVKLyhZeXtjcjOgwWKvnMVUFkYTMouM9nJtoEIh0XNnqdGCUsXvbGU4L3QPuJua
	p6m+AzMz5Dk+X2/ZdkDkOTCUrkQ8CatpTLIsT1clPFaR9Nf2tA42Y0kyqHpXJ3yC/vHt
	o5Hw==
Received: by 10.180.76.240 with SMTP id n16mr4285987wiw.10.1335436818819;
	Thu, 26 Apr 2012 03:40:18 -0700 (PDT)
Received: from debian.x201.phnet (13-233.197-178.cust.bluewin.ch.
	[178.197.233.13])
	by mx.google.com with ESMTPS id 17sm45478230wis.0.2012.04.26.03.40.16
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 26 Apr 2012 03:40:17 -0700 (PDT)
Message-ID: <4F99260E.3050500@gmail.com>
Date: Thu, 26 Apr 2012 12:40:14 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: Jiro SEKIBA <jir@unicus.jp>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: NILFS2 in GRUB with blocksize=1024
References: <4F984C87.8050506@gmail.com> <4F989876.2090600@gmail.com>
	<4F99133D.9080009@gmail.com>
In-Reply-To: <4F99133D.9080009@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA34340E6976278A566D7E547"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Thu, 26 Apr 2012 10:40:31 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA34340E6976278A566D7E547
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.04.2012 11:19, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 26.04.2012 02:36, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> On 25.04.2012 21:12, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:=

>>> Hello, with the attached script grub-fstest fails completely with
>>> blocksize=3D1024 and partially with 2048. Do you have any idea why? I=

>>> tried to debug and my finding is that grub_nilfs2_read_checkpoint rea=
ds
>>> garbage. pptr makes sense but it points inside a file instead of to t=
he
>>> metadata. If I load the other superblock I'm able to read empty disk
>>> (what's there before script starts putting files).
Nailed the problem down. Sorry for the noise.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA34340E6976278A566D7E547
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+ZJg4ACgkQNak7dOguQglGMQEAuZZTKO6vQI3/zb6vvYpGrIIQ
Hqe+enX8kvg9QrxLcSsA/RvuJrCrsqtRPh2JPLgP4mbkvV9pzhDGhvoYzvrUnNfn
=gwVc
-----END PGP SIGNATURE-----

--------------enigA34340E6976278A566D7E547--

