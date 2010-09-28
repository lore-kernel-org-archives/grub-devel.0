Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0fVc-0006WD-GA
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 15:06:36 -0400
Received: from [140.186.70.92] (port=51553 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0fVZ-0006W8-Rc
	for grub-devel@gnu.org; Tue, 28 Sep 2010 15:06:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1P0fVY-0001du-IC
	for grub-devel@gnu.org; Tue, 28 Sep 2010 15:06:33 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:47318)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1P0fVY-0001do-Ay
	for grub-devel@gnu.org; Tue, 28 Sep 2010 15:06:32 -0400
Received: by bwz10 with SMTP id 10so20257bwz.0
	for <grub-devel@gnu.org>; Tue, 28 Sep 2010 12:06:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=+r2WOxEbj6HBC1NdlHVJlTUq7VnDYw1mbSbx5fx0osE=;
	b=JxvOPiH30M4IeMi97jDKrllWt1gPgdZcLB/czRT7mWsDVS+ogC+6GSxh/oE/rliy0u
	qNm3929Mg+UslIPCEMS1jIRLhOaZtwvH7WJop00DGr+1JANPbPkG3FylELoQGkiTqdE5
	UHLWH8+JhB8JqbpSWvM0Okq0KUA1+A9k/YTts=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=hvu+vl/EGO7x/qtmSWer7u+4ewsOTQCjGSQ/JGz3ROYD+hqo1kdvza6A5tMbyuxPU6
	/Mm5k2Uez7r+lYan4c436jQYN1vaCfmPTdyzLe9pW9koV7lWWNtNrnUQPtgHFqX1aA3j
	pyPHhq5uWFA+bWiIJFv4DgWunO7sLTb0fAJpI=
Received: by 10.204.82.167 with SMTP id b39mr341169bkl.164.1285700791368;
	Tue, 28 Sep 2010 12:06:31 -0700 (PDT)
Received: from debian.bg45.phnet (gprs59.swisscom-mobile.ch [193.247.250.59])
	by mx.google.com with ESMTPS id
	x19sm5907918bkv.21.2010.09.28.12.05.44
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 28 Sep 2010 12:05:53 -0700 (PDT)
Message-ID: <4CA23C71.9040601@gmail.com>
Date: Tue, 28 Sep 2010 21:05:21 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20100923221923.GA21862@riva.ucam.org>	<20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>	<E1Oz8yL-0005zn-29@fencepost.gnu.org>	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>	<197110.28172.qm@web113213.mail.gq1.yahoo.com>
	<20100928080423.GN21862@riva.ucam.org>
In-Reply-To: <20100928080423.GN21862@riva.ucam.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF275D6A270FCDE735827DE2D"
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
X-List-Received-Date: Tue, 28 Sep 2010 19:06:35 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF275D6A270FCDE735827DE2D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09/28/2010 10:04 AM, Colin Watson wrote:
> On Mon, Sep 27, 2010 at 09:55:17PM -0700, Bogdan wrote:
>  =20
>> Another potential solution that I have not seen proposed - GRUB could =
create its=20
>> own partition in order to reserve space.
>>    =20
> We do this - well, we expect that the user or the OS installer does thi=
s
> - on GPT, as it's obviously the right and proper thing to do there.  On=

> MBR, it's unfortunately mostly impractical for a couple of reasons (the=

> first is the most important, though the second does come back to bite
> you):
>
>   * The BIOS can often only read from relatively near the start of the
>     disk, and core.img must be readable by the BIOS.  If some other
>     operating system is already installed - the common dual-boot case,
>     and the case where this problem is overwhelmingly most likely to
>     matter - it's likely to occupy a large stretch of partitioned space=

>     right after the boot track.
>
>   * The MBR format has so many irritating restrictions on primary
>     partitions that the more partitions an operating system needs to
>     create by default, the more stress we put on partitioning
>     algorithms.  (Most people don't notice any of this until they try t=
o
>     install on a machine whose OEM helpfully created three or four
>     primary partitions already.)
>
>  =20
Using an embedding partition on msdos as an optional alternative (not as
replacement) to MBR gap is a clear possibility, good idea and was
proposed before but details are very unclear. Like:
- How to create such partition
- How does grub find it and ensures that it's an embedding partition?
Any false positive will result in data loss. Obviously no msdos type is
completely unused by now so it's not a way.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF275D6A270FCDE735827DE2D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyiPHEACgkQNak7dOguQgmxiwD+O6ieUXHQ+NlQKsAO+qhTyRYA
9ZgwyDRoaFtt/OhVstsBAJZA7wLhBvwEum2m6ChaRsvqz3QTbu4C3Z6L+rrjU9Aq
=MGE5
-----END PGP SIGNATURE-----

--------------enigF275D6A270FCDE735827DE2D--

