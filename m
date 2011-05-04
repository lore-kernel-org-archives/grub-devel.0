Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QHdts-0002tA-Lf
	for mharc-grub-devel@gnu.org; Wed, 04 May 2011 11:22:04 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48486)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHdtq-0002sp-QE
	for grub-devel@gnu.org; Wed, 04 May 2011 11:22:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHdtp-0003Qd-P6
	for grub-devel@gnu.org; Wed, 04 May 2011 11:22:02 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:48030)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHdtp-0003QO-Kk
	for grub-devel@gnu.org; Wed, 04 May 2011 11:22:01 -0400
Received: by wyf19 with SMTP id 19so1157362wyf.0
	for <grub-devel@gnu.org>; Wed, 04 May 2011 08:22:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=eqy9TKE8D5cND201hlTcyG/VDqcQ1J+vx+ZKYQ+sJ4Q=;
	b=f7edzCXTrDuzPmQTIBMZNfu86AvArbTnpUqglZiigRRimsibX9gkxqtDV9fO9evBOH
	qEMCn/lhRUS5mvEC06lsuEFw/90ZHFB4Dp1+oVvmqB8oVEGVxYIS8fBpe6g5edJaKUoK
	nYRA0KWjSQr16s0hPSh4yGtkow1NxFyWQE1YQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=dwDVPfCngIoExSTnvoYp3eXNMtb18aeR8rLp6fPdLArgjuoIKQl3r3GAVGR5tj5maY
	wHoD+OnyilC21BXhLNZ31WJDNbogOOKp8gp4n1MWl+ctQcCPyIk0pOjoTAV6rk7Miy0n
	vD8wTah3j36fmdfvlPexdR2Qgvndjm+7HyM5E=
Received: by 10.227.182.79 with SMTP id cb15mr1324717wbb.49.1304522520320;
	Wed, 04 May 2011 08:22:00 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-4-194.ethz.ch
	[129.132.244.194])
	by mx.google.com with ESMTPS id bs4sm763509wbb.52.2011.05.04.08.21.57
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 04 May 2011 08:21:58 -0700 (PDT)
Message-ID: <4DC16F14.1040505@gmail.com>
Date: Wed, 04 May 2011 17:21:56 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Raid5 regression
References: <4DC0124A.7010508@cfl.rr.com>	<4DC067F1.4060901@cfl.rr.com>	<871v0ebtfn.fsf@frosties.localnet>	<4DC1597C.1040507@cfl.rr.com>
	<4DC16C3B.5000800@cfl.rr.com>
In-Reply-To: <4DC16C3B.5000800@cfl.rr.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF344047295937CE4139BE8B8"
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
X-List-Received-Date: Wed, 04 May 2011 15:22:03 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF344047295937CE4139BE8B8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 04.05.2011 17:09, Phillip Susi wrote:
> Something has gone wrong with the disk size detection.  Grub thinks
> the size of the disk is 488396800 sectors instead of the 488397168
> that fdisk reports.  This shorter size causes the partition to appear
> to run right up to the end of the disk and thus, the raid superblock
> is found both at the end of the disk and the end of the partition.
>
Does it happen with grub-fstest ? Some BIOSes are known to chop away
some sectors in the end of disk.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF344047295937CE4139BE8B8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3BbxQACgkQNak7dOguQgmfIgD/ewLuRWoGyZ/99g3dA3RT3H1o
FxK4x3b2b+NB1Vz6M4EA/RRtSyUsELgxwcGGilZ5sqWZmUFpKd+nIQUXoqYUcxhV
=RpiP
-----END PGP SIGNATURE-----

--------------enigF344047295937CE4139BE8B8--

