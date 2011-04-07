Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7qeN-0002W9-HA
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2011 10:57:35 -0400
Received: from [140.186.70.92] (port=55444 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7qeL-0002Vc-2i
	for grub-devel@gnu.org; Thu, 07 Apr 2011 10:57:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7qeJ-0007SY-V4
	for grub-devel@gnu.org; Thu, 07 Apr 2011 10:57:32 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:55557)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7qeJ-0007SR-Pq
	for grub-devel@gnu.org; Thu, 07 Apr 2011 10:57:31 -0400
Received: by bwz17 with SMTP id 17so2419864bwz.0
	for <grub-devel@gnu.org>; Thu, 07 Apr 2011 07:57:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=SjdhfFs25Yx0bqGE1lxAO0LJCUB5u/7DDqnEwceYulI=;
	b=aZQjbqF0uHK36PD0BG8M080yiCzCn6cs0nHB2A9RhzSqvALSIMocltKyLuDwGGkw1R
	LrNIrAo+13sJSXBgT9fGrhcdNPfGVFp+XQsEnawuAW9MqsKXlAjmfPta+MdMNxFQZpXv
	rg90XoERyGiTd1B/fE3dFjCd/6Dzl/s9T976k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=rhle+1w73fx1LQbwmHHxPnb2c2AR9pxw9AaASYLkLF8+9TJGM0/nEG1P5UQahkZ2U8
	XqeybOw6KEnqNqZA/Rm14buPy+8RyZzFobXKg/bnp4cdl2z+cQesZpBoN1YNXkQvTkB0
	H29dTCJR5LoLQAPCVkvHuwBP2gCFx/3OAmI+E=
Received: by 10.204.127.68 with SMTP id f4mr889103bks.42.1302188250561;
	Thu, 07 Apr 2011 07:57:30 -0700 (PDT)
Received: from debian.x201.phnet (gprs59.swisscom-mobile.ch [193.247.250.59])
	by mx.google.com with ESMTPS id j13sm607102faa.1.2011.04.07.07.57.28
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 07 Apr 2011 07:57:29 -0700 (PDT)
Message-ID: <4D9DD0CD.5040904@gmail.com>
Date: Thu, 07 Apr 2011 16:57:17 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: Goswin von Brederlow <goswin-v-b@web.de>
References: <87r59efek1.fsf@frosties.localnet> <4D9DB463.20903@gmail.com>
	<87y63mnmja.fsf@frosties.localnet>
In-Reply-To: <87y63mnmja.fsf@frosties.localnet>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7B8BB86D751201F897F50B9B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Would a cleanup+extending of docs/multiboot.h be acceptable?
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
X-List-Received-Date: Thu, 07 Apr 2011 14:57:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7B8BB86D751201F897F50B9B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.04.2011 16:50, Goswin von Brederlow wrote:
> "Vladimir '=C3=8F=E2=80=A0-coder/phcoder' Serbinenko" <phcoder@gmail.co=
m> writes:
>
>> On 07.04.2011 14:09, Goswin von Brederlow wrote:
>>> Hi,
>>>
>>> I've been working on a 32bit->64bit trampoline based on the example
>>> kernel that just switches to 64bit mode and executes a real kernel
>>> passed as module. As real kernel I want to use grubs example kernel a=
s
>>> well to just verify the multiboot infos passed through the trampoline=

>>> are intact.
>> Please don't use outdated code as base. Now we work on multiboot2 and
> I've seen multiboot2 mentioned but I can't find specs for it. What I
> did find are the "Multiboot Specification version 0.6.96" [1]
>
> So where is this multiboot2?
>
Latest multiboot1 (cleanups) is at
http://bzr.savannah.gnu.org/r/grub/trunk/multiboot/
Multiboot2 is at http://bzr.savannah.gnu.org/r/grub/branches/multiboot2/
>> before just "let's replace all 32 with 64" some things like page table=

>> need to be du=C3=83=C2=AEscussed. Please start a discussion thread for=
 those
> Actualy what I needed to do was replace the 64 with 32. My 64bit mode
> still uses the multiboot specs with its 32bit fields. I use that becaus=
e
> that is what grub and kvm give me. Most changes were just to make it us=
e
> 32bit data types in 32bit and 64bit mode as required by the specs.
>
> For page tables I use 6 pages. 1x Level 4, 1x Level 3, 4x Level 2 with
> 2MB granularity creating a 1:1 mapping of the first 4 GB ram. But I've
> been thinking that maybe the multiboot header could have entries for
> the gpt and page table to be used. But that is something do discuss in
> another thread.
>
> MfG
>         Goswin
>
> [1] http://www.gnu.org/software/grub/manual/multiboot/multiboot.html
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7B8BB86D751201F897F50B9B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2d0NIACgkQNak7dOguQgmi0AD/V8Mbx31YvzvaKimZ3x693st1
aGBVFEo9pGhnXqDcFnUA/ivcG8a631bn3fcnxEbPo95dISMvdS5IQ2wVttusQs1B
=kIsk
-----END PGP SIGNATURE-----

--------------enig7B8BB86D751201F897F50B9B--

