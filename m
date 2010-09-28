Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0fJl-0001Wc-IT
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 14:54:21 -0400
Received: from [140.186.70.92] (port=50596 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0fJi-0001VR-Bk
	for grub-devel@gnu.org; Tue, 28 Sep 2010 14:54:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1P0fJh-000884-5e
	for grub-devel@gnu.org; Tue, 28 Sep 2010 14:54:18 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:56442)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1P0fJg-00087y-VR
	for grub-devel@gnu.org; Tue, 28 Sep 2010 14:54:17 -0400
Received: by bwz10 with SMTP id 10so8254bwz.0
	for <grub-devel@gnu.org>; Tue, 28 Sep 2010 11:54:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=xVMaiwTOipvVPU7JNW3Cp362qo99As9WmzcI3e8v5Vc=;
	b=UY0mDt8LyhLOM5FJEizYQcbfmPzhmIZaURdI+xbsRYnPNTiL34eWvkSY1mvMBhUurY
	yJBvPqY98/L3r1wX4pekllY1NrSsE4m85hJTokUJ3bwXVIJneM1IWXBFaP5waBUvm2KY
	i1y5xxn1uhUOCLleOklyu1HmK2XrNnONXd/6A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=JrdOfhSnFOvsrEIQVHvkxOTa8ox3+uv1v++dVAruUuExAmikN/6FNXQOqtBkDSrD+k
	1N8z6pYAg9rK1h7DVonDRu24iDWRRw0VbzsQfg7MseAUzb4rYG8IvxqNiZndjTb0QVN+
	auFNLmN4wr/86iyuhCYsTfUzJdSTuWX8Wz3Ds=
Received: by 10.204.127.71 with SMTP id f7mr340298bks.139.1285700055780;
	Tue, 28 Sep 2010 11:54:15 -0700 (PDT)
Received: from debian.bg45.phnet (gprs59.swisscom-mobile.ch [193.247.250.59])
	by mx.google.com with ESMTPS id x13sm5882834bki.0.2010.09.28.11.54.11
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 28 Sep 2010 11:54:14 -0700 (PDT)
Message-ID: <4CA239C8.8080703@gmail.com>
Date: Tue, 28 Sep 2010 20:54:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: Phillip Susi <psusi@cfl.rr.com>
References: <4C9E5AA3.4030109@gmail.com>	<4CA0B3F4.9090607@cfl.rr.com>	<20100927161222.GM21862@riva.ucam.org>	<4CA1083F.4020301@cfl.rr.com>	<20100927233431.GO8579@caffeine.csclub.uwaterloo.ca>	<4CA20624.70904@cfl.rr.com>	<20100928152634.GT21862@riva.ucam.org>
	<4CA2199C.2090602@gmail.com> <4CA237D6.1060403@cfl.rr.com>
In-Reply-To: <4CA237D6.1060403@cfl.rr.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE2F4D2037E559151EE9E8307"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFT] Reed-Solomon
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
X-List-Received-Date: Tue, 28 Sep 2010 18:54:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE2F4D2037E559151EE9E8307
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09/28/2010 08:45 PM, Phillip Susi wrote:
> On 9/28/2010 12:36 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote=
:
>  =20
>> My branch uses every available sector for redundancy info. So if you
>> have 2*n sectors left in MBR gap you can survive n corrupted sectors.
>>    =20
> You might want to place a reasonable limit on that.  With conventional
> 62 sector gaps this could be a good idea, but with everyone moving to 1=

> MB gaps these days, over 2000 sectors of ecc could be overkill ;)
>
>  =20
Yes, limit is that redumdance is never longer as the data.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE2F4D2037E559151EE9E8307
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyiOcgACgkQNak7dOguQgmz6wD+My2gxzG6Oe42tWfdFGDcWiuc
GGwa/XE4sUp+FwAxVREA/jmmgdF/yCQX1cO1pKrihhZ2PNjawPfVlO978g1xm4W9
=POBP
-----END PGP SIGNATURE-----

--------------enigE2F4D2037E559151EE9E8307--

