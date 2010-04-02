Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nxkbe-0005iA-Ox
	for mharc-grub-devel@gnu.org; Fri, 02 Apr 2010 13:24:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nxkbc-0005ek-1d
	for grub-devel@gnu.org; Fri, 02 Apr 2010 13:24:28 -0400
Received: from [140.186.70.92] (port=34932 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nxkba-0005e0-Rt
	for grub-devel@gnu.org; Fri, 02 Apr 2010 13:24:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NxkbZ-0003Ux-7T
	for grub-devel@gnu.org; Fri, 02 Apr 2010 13:24:26 -0400
Received: from mail-fx0-f227.google.com ([209.85.220.227]:46959)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NxkbZ-0003Up-2w
	for grub-devel@gnu.org; Fri, 02 Apr 2010 13:24:25 -0400
Received: by fxm27 with SMTP id 27so1271857fxm.8
	for <grub-devel@gnu.org>; Fri, 02 Apr 2010 10:24:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=+rt4fFBm6Ceghf7zzpXq3BoPpn49vYrCk93fHafmkxQ=;
	b=mNufqlnmptuDfZZr1EPTfxywkbowWbA056tBAvrs2o80/Y4NyVsmoPzrnR0LWI+hC2
	/Gs11C0fu1C+RpdqUuIJjg5NxjnKXNcSReHvfO4ymT94onrDPwPa0A0RS4AezxQMTDEN
	oShJq3NozQtupSXH9fm0OuyJlZgZk1HNvMxiw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=o8p4Eqq9ducPaIb+MsxOmgrJleNd6RuX72fng/LyLEvJQa/pq8YE7RZl2aVtjKjYd4
	ONHoWRP6vP9gPMswGj4+eaD0z4qSZLTGNsqsG6PurcI+chji9MfCp3qiZYXI8or29P9F
	M++S8Y5bwhtghtzuGZAX/Qk3IK0G6bB5yGeXw=
Received: by 10.223.98.83 with SMTP id p19mr2255141fan.27.1270229064004;
	Fri, 02 Apr 2010 10:24:24 -0700 (PDT)
Received: from debian.bg45.phnet (222-14.77-83.cust.bluewin.ch [83.77.14.222])
	by mx.google.com with ESMTPS id 28sm6682652fkx.36.2010.04.02.10.24.22
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 02 Apr 2010 10:24:23 -0700 (PDT)
Message-ID: <4BB62840.2060403@gmail.com>
Date: Fri, 02 Apr 2010 19:24:16 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BB5DA32.8000401@gmail.com> <10582138382459@192.168.2.69>
In-Reply-To: <10582138382459@192.168.2.69>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD7C3B4E786BEE4149EC39980"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: How to prepare an ISO 9660 CD for booting via GRUB ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 02 Apr 2010 17:24:28 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD7C3B4E786BEE4149EC39980
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thomas Schmitt wrote:
>> Feel free to ask. But please use current versions.
>>    =20
>
> The urge to upgrade might earn you a whining user.
>
>  =20
Well, if you develop you have to use current version (IMO).
> I will backup the 31.5 kB of pre-partition space
> and the Debian partition. So hopefully i can
> always roll back.
>  =20
If you do it with dd then yes.
>> http://developer.apple.com/legacy/mac/library/documentation/mac/Files/=
Files-2.html
>>    =20
>
> The interesting part seems to begin at
>   http://developer.apple.com/legacy/mac/library/documentation/mac/Files=
/Files-99.html
> (I hate that "Legacy Document" overlay)
>
>
>  =20
>> Bad news are that it needs B* trees
>>    =20
>
> Do i find that in Knuth's "The Art of
> Computer Programming" ?
> Yep. Volume 3, page 474 looks very similar.
> Brand new art of the 1970s. :))
>
>  =20
I can't find my copy of Knuth's books. But wikipedia should be enough.
>> and isn't compatible with embedded
>> boot trick.
>>    =20
>
> Because of the Master Directory Block at
> block 3 and because the Partition Map at
> block 0 is not compatible with a PC MBR ?
>
>  =20
Actually for CD to be macppc-bootable it has to have an apple partition
map (at least all hybrid disks I've seen so far followed this
convention). It will go into 16 sector space and we can put real start
of HFS at any point we like
>> Just being sorted is mostly enough. Trouble is that HFS uses its own w=
ay
>> of sorting.
>>    =20
>
> We will have to learn how to express our file
> objects as Node Records.
> And how do the tree keys map to a hierarchical
> file naming system with directories ?
>  =20
I don't know yet but grub already has read-only hfs implementation. I
think it can be "upgraded" to use for creating hfs.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD7C3B4E786BEE4149EC39980
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAku2KEUACgkQNak7dOguQglIRwD/cZbFy6aLEE49O2pU15aB0QCk
enAdQgFiupg+81FCVT8A/29nV3cg/MsPwcxzz7SrCuPbfdyc/+ncTKK3GPcWTWpp
=5nl/
-----END PGP SIGNATURE-----

--------------enigD7C3B4E786BEE4149EC39980--


