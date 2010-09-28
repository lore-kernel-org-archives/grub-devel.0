Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0hGF-00046j-Pd
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 16:58:51 -0400
Received: from [140.186.70.92] (port=43826 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0hGD-00045L-61
	for grub-devel@gnu.org; Tue, 28 Sep 2010 16:58:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1P0hGB-0008Oi-VE
	for grub-devel@gnu.org; Tue, 28 Sep 2010 16:58:49 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:43400)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1P0hGB-0008OX-Kn
	for grub-devel@gnu.org; Tue, 28 Sep 2010 16:58:47 -0400
Received: by bwz10 with SMTP id 10so128653bwz.0
	for <grub-devel@gnu.org>; Tue, 28 Sep 2010 13:58:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=Pbls9rJL1L8Ru/KzMo+c8PxNx804HfU1ho56Gxd31I8=;
	b=VfCurZgVQWRgBYYbrmxEUrI6B1Uuh2JuAK1AaXxFy0BxdfdC6DmMgkvXI4O4Zb4gqU
	aR5tg2xDti2N3m0Kp2XAhuE6nwCMcCkcixb8sJpkdtYJYedsSbYO/73ZYlhznlG+fhkK
	c0cNJfG/qe6WFDOu7CCotj44FgZHiyd5rlfSI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=aqpNWoamBtdq7/gGca6W/lClAdmc72Sh7V+tyLtUogJ30PzoxU8lbywfyEUhdZ2ZCO
	cydJ1QhaMhv/bCFdqYUvBZLtKGMS9TzYnvXXNHHaK0HC7EkZ8+vWKO6bBrq2RcPNtiFh
	rI5facY6/N/8CIGVxeqkDZgGULE6GmoxA18cU=
Received: by 10.204.98.19 with SMTP id o19mr558310bkn.6.1285707526569;
	Tue, 28 Sep 2010 13:58:46 -0700 (PDT)
Received: from debian.bg45.phnet (gprs49.swisscom-mobile.ch [193.247.250.49])
	by mx.google.com with ESMTPS id g12sm6012454bkb.2.2010.09.28.13.58.42
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 28 Sep 2010 13:58:45 -0700 (PDT)
Message-ID: <4CA256F7.5040704@gmail.com>
Date: Tue, 28 Sep 2010 22:58:31 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20100923221923.GA21862@riva.ucam.org>	<20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>	<E1Oz8yL-0005zn-29@fencepost.gnu.org>	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>	<197110.28172.qm@web113213.mail.gq1.yahoo.com>	<20100928080423.GN21862@riva.ucam.org>
	<4CA23C71.9040601@gmail.com>	<20100928191538.GU8579@caffeine.csclub.uwaterloo.ca>	<4CA2455D.2070105@gmail.com>
	<20100928200700.GV8579@caffeine.csclub.uwaterloo.ca>
In-Reply-To: <20100928200700.GV8579@caffeine.csclub.uwaterloo.ca>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD511C4CD6754A6CC9286B4A7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Guidance on conflicts between GNU GRUB and proprietary software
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
X-List-Received-Date: Tue, 28 Sep 2010 20:58:50 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD511C4CD6754A6CC9286B4A7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09/28/2010 10:07 PM, Lennart Sorensen wrote:
> On Tue, Sep 28, 2010 at 09:43:25PM +0200, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
>  =20
>> GPT has new types.
>>    =20
> GPT has an msdos partition type for itself for use in hybrid setups.
> I know GPT partition tables have new types, but GPT itself has a type
> reserved in the old dos partition table.
>  =20
You probably mean the 0xee type. But it's used only to mark the whole
space as used. In our case it's a partition which is identified to have
all the data deleted. Let's just take a famous collision between Solaris
and Linux swap. I doubt that any of them willingly choose the type in
order to collide with other. If Linux relied solely on the partition
type to identify its swap it would be a disaster for dual-boot system.
>  =20
>> in msdos there are only 255 possible types. Some are known to be used =
by
>> well known software but during 10 years of no central body for this an=
d
>> everybody willing a type just taking one in self-service I think every=

>> single type is used by either widely known or mostly unknown software.=

>> And destroying someone's hobby OS would be a bad thing.
>>    =20
> And not having a reliable grub on actual used OSs isn't a bad thing?
> Someone's hobby OS could change if it was an issue.
>
>  =20
Destroying the data which is on its rightful place is bad independently
what you use the place for, how important your usage is or how
"unimportant" you judge the current occupant.
I believe it's possible to have something something much more reliable.
We could have a tool grub-mkembed (analog of mkswap) which would mark
the partition as available for GRUB embedding (perhaps in addition of
checking type). This signature must be written in a way to be
overwritten when formatted in known filesystems
>> GRUB has a design principle of being cross-platform installable.
>> Moreover the same disk can contain multiple grub installation. I
>> personally regularly move the disk between yeeloong and amd64 laptop,
>> well it has only one GRUB since on yeeloong my GRUB is in flash but it=

>> could easily have one on disk too.
>>    =20
> If two architectures expect sector 0 to contain boot code, then that
> can't work.  I certainly would not consider that a worthy design goal
> compared to lots of other things.
>
>  =20
Some architestures are incompatible because of such reasons but many
others don't conflict in such ways.
When you abandon a design goal or give an exception you first have to
make sure that there is no way to reconcile the given features.
Just one example: I'm ready to give an exception to multiterm design in
order to get the features required for ubuntu CDs but first I discussed
in order to find compromise which would result in less mess on codepath
intersections and it looks like there is actually one.
In this case taking PReP partition type would be unfounded.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD511C4CD6754A6CC9286B4A7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyiVvcACgkQNak7dOguQgkfZgD+OcsyR1FOr0vTQrykFU1/9Xrf
BJaV/iB3yF3tvRPof3gBAJv0DGwFIZM9Qla/wkTnueHudsOR2QUYMrPOE+pQhSa6
=YCXg
-----END PGP SIGNATURE-----

--------------enigD511C4CD6754A6CC9286B4A7--

