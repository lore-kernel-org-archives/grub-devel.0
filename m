Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OyTd4-0005o9-Qg
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2010 14:01:14 -0400
Received: from [140.186.70.92] (port=59651 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OyTd1-0005n2-Mr
	for grub-devel@gnu.org; Wed, 22 Sep 2010 14:01:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OyTd0-00025P-Fu
	for grub-devel@gnu.org; Wed, 22 Sep 2010 14:01:11 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:59378)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OyTd0-00024w-9b
	for grub-devel@gnu.org; Wed, 22 Sep 2010 14:01:10 -0400
Received: by bwz10 with SMTP id 10so880856bwz.0
	for <grub-devel@gnu.org>; Wed, 22 Sep 2010 11:01:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=ZpsHhnvUmSA2Td2lGbPTjoXsrMJDqxVDl1q9DDMeQ94=;
	b=UTru83CZ38zKXlB5jcI6QdhINxZ7MnyhxCjhrqXXwkdlL56tCCMiWjAexdJRVE1cZL
	UJKAgwXyl+apfM2P4uKD/Q9+T5gMwWLI+hL9lUI5EhOrircgxcbtj9YNTX/YPhJp/lh2
	B4CFANPALYQfmWqDTuo24gRjhkshDAN2AyXGU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=eAmVJx1zBLkb51Z7LVvv/4se6zUNhhIxuXP8AR9vzjBHUiVWIKWzkmUj7j+GXPKeXT
	ukWM/G5Rw7L1XYVhprTkE9bAV+VZ+8vDgYtnF+ASJhXeLf6crt87VGPsDus4CeR5CsGo
	H9R32jw0TOUnfmNIHR27kxYIn+fUYloBUiaQQ=
Received: by 10.204.79.199 with SMTP id q7mr336523bkk.76.1285178468948;
	Wed, 22 Sep 2010 11:01:08 -0700 (PDT)
Received: from debian.bg45.phnet (gprs41.swisscom-mobile.ch [193.247.250.41])
	by mx.google.com with ESMTPS id
	d27sm8897524bku.22.2010.09.22.11.01.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 22 Sep 2010 11:01:07 -0700 (PDT)
Message-ID: <4C9A4457.4040800@gmail.com>
Date: Wed, 22 Sep 2010 20:00:55 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <1285054276.10425.39.camel@hp.my.own.domain>	<20100921145445.GQ8579@caffeine.csclub.uwaterloo.ca>	<4C9A2C8A.5070904@cfl.rr.com>	<20100922164428.GW8579@caffeine.csclub.uwaterloo.ca>	<4C9A3821.1060306@gmail.com>
	<20100922174422.GX8579@caffeine.csclub.uwaterloo.ca>
In-Reply-To: <20100922174422.GX8579@caffeine.csclub.uwaterloo.ca>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig879DE6C815D08BAB308C39DE"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Improperly nested partitions, help needed!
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
X-List-Received-Date: Wed, 22 Sep 2010 18:01:12 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig879DE6C815D08BAB308C39DE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09/22/2010 07:44 PM, Lennart Sorensen wrote:
> On Wed, Sep 22, 2010 at 07:08:49PM +0200, Gr=C3=A9goire Sutre wrote:
>  =20
>> On 09/22/2010 18:44, Lennart Sorensen wrote:
>>
>>    =20
>>> After all msdos partitions tables may only exist in MBR and extended
>>> partitions
>>>      =20
>> According to which standard?
>>    =20
> Well, I think DOS and common practice.
>
> Can you think of any OS that supports any other cases?
>
>  =20
Minix.
Before ranting about anything please (a) check list archives (b) use the
latest version.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig879DE6C815D08BAB308C39DE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyaRF4ACgkQNak7dOguQgkmlgD+Pvx8jvrLNYUpIT7kaeMGtzKQ
jFE77cZA1LEaIUB7zrcA/2r8uIlox8TJnd5ZKXTDa5oc0ZXVjMvPjp4tCe07uk/R
=puSV
-----END PGP SIGNATURE-----

--------------enig879DE6C815D08BAB308C39DE--

