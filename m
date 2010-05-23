Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OGGyB-0004Cq-3X
	for mharc-grub-devel@gnu.org; Sun, 23 May 2010 15:36:19 -0400
Received: from [140.186.70.92] (port=41200 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OGGy7-0004Al-UB
	for grub-devel@gnu.org; Sun, 23 May 2010 15:36:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OGGy2-0001mp-HX
	for grub-devel@gnu.org; Sun, 23 May 2010 15:36:15 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:50083)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OGGy2-0001mg-Bf
	for grub-devel@gnu.org; Sun, 23 May 2010 15:36:10 -0400
Received: by bwz2 with SMTP id 2so700972bwz.0
	for <grub-devel@gnu.org>; Sun, 23 May 2010 12:36:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=ksCBdyjZa3a18XbiTOmBuXQWumVKNcUv4RMnwU3LO0E=;
	b=A8CBIM7K+z7V8mpkQBGdAO8F2sRVWE7P1w5AAgstUdiFBXJNi6IDyKbM8zbtsfTkIy
	uI7RQS5gDCCEGrgZGp8WKJuVZW9pcinafr0VcVQiyR5klNclQaQBEn2txm4fBpsyysXd
	Ta4zskJMoKEMDSnE1QDoTgf3OKEkQFrDIn8Yo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=DJDvHD/ov9hAvklZcjRr2swDpvpB3zxRSk5oIjwKejxbjTZOxD0Bu8nMqLn2qzLsEh
	3+nws5oAV5lBcMEqAdsSQNWZMdtO/c1tL9VWSmKntZka9uj8Y57yAFtEx6DJZLqu19Sq
	h7s502t+k5vzXr+DpwfFI5Y+H7hdV+zMEg7tY=
Received: by 10.204.132.194 with SMTP id c2mr1526448bkt.167.1274643369152;
	Sun, 23 May 2010 12:36:09 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.115.213])
	by mx.google.com with ESMTPS id d5sm15498382bkd.19.2010.05.23.12.36.07
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 23 May 2010 12:36:08 -0700 (PDT)
Message-ID: <4BF9839A.2030704@gmail.com>
Date: Sun, 23 May 2010 21:35:54 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1268605383.2839.26.camel@homenes1>
	<4BB657BB.60801@gmail.com>	<1270669741.2732.129.camel@homenes1>
	<4BBCED68.3080900@gmail.com>	<1270762038.2730.37.camel@homenes1>
	<4BC892C3.3090507@gmail.com>	<1271794445.4221.93.camel@pracovna>	<1274485618.18038.56.camel@pracovna>	<4BF86523.4090509@gmail.com>
	<1274610426.5231.67.camel@pracovna>	<4BF93F58.3080307@gmail.com>
	<1274634978.6742.13.camel@pracovna>
In-Reply-To: <1274634978.6742.13.camel@pracovna>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC3374A16BF224406EDBB29E8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Patch] [bug #26237] multiple problems with usb devices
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
X-List-Received-Date: Sun, 23 May 2010 19:36:17 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC3374A16BF224406EDBB29E8
Ale=C5=A1 Nesrsta wrote: 
> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote: 

>  =20
>> Ale=C5=A1 Nesrsta wrote:
>>    =20
>>> I will look into yeeloongfw branch, I got Bazaar working yesterday
>>> evening only... I agree with You, first should be solved known proble=
ms
>>> on simple base.
>>> Unfortunately, I probably cannot help You as I don't have GEODE or
>>> Yeeloong... I can hope only that my corrections would help You or
>>> inspire You in some other ways.
>>> For me were very "disgusting", unexpected and hard to find problems w=
ith
>>> short max. packet size on control pipe and problem with toggling bulk=

>>> transfers when EP have numbers 0x01 and 0x81.
>>>
>>>  =20
>>>      =20
>> Forgot to mention: on Yeeloong the value you write into  registers
>> expecting the memory address is not the same as the value of the point=
er
>> so simple cast won't work. You need to use dma32_alloc, dma_get_virt a=
nd
>> dma_get_phys functions.
>>    =20
>
> Hi,
>
> it is interesting - why on Yeeloong only ? Why it is not needed on
> "normal" GRUB ?
>  =20
There are multiple considerations:
1) PCI BARs on Yeeloong don't map into standard address space but in
separate windows found at 0xb0000000.
2) In kernel mode memory starts from 0x80000000 and not 0 as on x86 in
no-paging mode.
3) But if you want to circumvent cache you need to OR 0x20000000 to your
address
4) PCI DMA space starts from 0x80000000
So if you allocate e.g. 0x81234560 then you have to write 0x81234560 to
registers but use 0xa1234560 in pointer.
On some platforms like sparc and PPC grub has to work in an environment
where mapping is even more difficult.
> And another idea - could be there some problem with PCI memory mapped
> register access caching ? Some Linux drivers uses so called "barrier"
> when doing access to PCI memory to be sure that previous access was
> really done - could be there such case ?
>  =20
I'm not sure. I've looked into intel manual and it looks like it
supposes mobo has some kind of way to inform CPU of memory writes/reads.
This may be wrong impression from very fast look into spec.
Also there are MTRR and cacheability attribute in page table.
> Best regards
> Ales
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigC3374A16BF224406EDBB29E8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkv5g6cACgkQNak7dOguQgklSQD/UecbTKdxbl/HR0rXTsZGbPq+
M0aN6CoIM1vC1DYCvVUA/A942r2dFqciy+H0ZzCSDy0mjmyKTIDnDNmd7Np6gmsX
=N9Bt
-----END PGP SIGNATURE-----

--------------enigC3374A16BF224406EDBB29E8--

