Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PY261-0005b8-LR
	for mharc-grub-devel@gnu.org; Wed, 29 Dec 2010 14:54:05 -0500
Received: from [140.186.70.92] (port=35068 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PY25z-0005au-DS
	for grub-devel@gnu.org; Wed, 29 Dec 2010 14:54:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1PY25y-0005IG-8F
	for grub-devel@gnu.org; Wed, 29 Dec 2010 14:54:03 -0500
Received: from mail-qy0-f169.google.com ([209.85.216.169]:40140)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1PY25y-0005Hx-5P
	for grub-devel@gnu.org; Wed, 29 Dec 2010 14:54:02 -0500
Received: by qyk7 with SMTP id 7so11319100qyk.0
	for <grub-devel@gnu.org>; Wed, 29 Dec 2010 11:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=xErjTxdxkxb7BVD1pMhoR/rkoHlFj2wpH6ykGIPlMYY=;
	b=WhmfQatpcc2pjMnPPFL9q3pFlbdaWlitR7CDM6JoVGkJJWRkS5P5SYfFQOut+IettL
	IbvhSs6WWO9ER3qBIqfBVJ9+Go605mzN8ho2vaUcr7kUFpsPVXn9PUH9GSlr8g8mhwac
	KgvTNjgfgZ1yfPXtfvjgyJMF1LQAuoFKn+ngE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qY/9cl1Py78fJWFslf40m6jhstO85FC5fzA0i1CfhNnqa3HP/dFDFaM3+d1T7EVN1m
	e+Y15djeF9iWVnUR+jaTvc9ypu7a3hH8txPLe99kPxlkHDnLWwBW/9m3BXJDNTkvm0RO
	MHTCTm9FM+sHZOpKCz7hxVdx1d6yxAQuo6W0s=
MIME-Version: 1.0
Received: by 10.229.186.141 with SMTP id cs13mr2729539qcb.283.1293652441242;
	Wed, 29 Dec 2010 11:54:01 -0800 (PST)
Received: by 10.220.160.201 with HTTP; Wed, 29 Dec 2010 11:54:01 -0800 (PST)
In-Reply-To: <4D17B9C8.8080301@gmail.com>
References: <201012262115.oBQLFpQL072419@m5p.com> <4D17B9C8.8080301@gmail.com>
Date: Thu, 30 Dec 2010 06:24:01 +1030
Message-ID: <AANLkTinzvYW3BbGg_vjhGduZGkn26HFmKhGJ5KvSPhJU@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Two Small Patches (x86 VolId & Sun Label Checking)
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
X-List-Received-Date: Wed, 29 Dec 2010 19:54:04 -0000

Hi,

2010/12/27 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 12/26/2010 10:15 PM, ehem+grub@m5p.com wrote:
>> Quite simple, the disk slice scheme detection routines vary in the
>> quality of their detection. In particular, the MSDOS-style detection is
>> *extremely* brittle. The only even mildly distinguishing characteristic
>> it finds is ensuring only the msb of the boot-flag byte is set. The othe=
r
>> thing it looks for is the 0xAA55 signature, but that is merely a signal
>> to PC-BIOSes that the disk is bootable; as such *any* bootable disk for =
a
>> IBM-PC will have that signature, whether or not it is actually using the
>> MSDOS-style header. A 1 in 65536 chance of a false positive is bad.

If a disk is bootable then it should have the 0xAA55 signature,
regardless of whether or not there's a partition table.

If a disk is *not* bootable then it should *not* have the 0xAA55
signature, regardless of whether or not there's a partition table.
Lots of OSs (including Linux/fdisk) have the same stupid bug where
they put the 0xAA55 signature on pure data disks where it doesn't
belong. The worst case here is that the computer crashes during boot
if the disk ever becomes the "first" disk (rather than the BIOS moving
on to the next type of bootable device, and/or rather than the user
getting a "No OS found" BIOS error message), so it's usually just an
annoying bug (and not a serious bug, unless someone is perverted
enough to attempt to use a bootable CD-ROM or something as a type of
fail-safe in case their first drive goes missing), but it's still
"wrong".

To check if there is/isn't an "MBR partition table", first check for
GPT. If there's no GPT then; for each (potential) MBR partition table
entry that isn't "type =3D unused" check for "(boot-flag & 0x7F =3D=3D 0)"
then check if the starting CHS address is sane (e.g. not an invalid
sector, and with work-arounds for "unrepresentable") and if the ending
CHS address is sane (e.g. not invalid and not less than or equal to
the starting CHS, and with work-arounds for "unrepresentable") and
then do the same for the starting and ending LBA addresses. Then you
could check for overlapping partitions.

If a partition is marked as "active" then you could check for the
0xAA55 signature in the first sector of that partition, but that is
the only case where checking the 0xAA55 signature makes any sense.

> Actually 1 in 2^(7*4+16) =3D2^44 in you take into account the both checks
> and consider every possible sector equiprobable.

Actually, if you take into account that the second check is worthless
and/or wrong; then for the current code; if there's 4 (assumed)
"usable" partitions there's 1 chance in 4*127 of thinking there's a
partition table when there isn't, and if there's only one (assumed)
"usable" partition then it drops to 1 chance in 127; and if the MBR
contains random data the former is much more likely than the latter (I
was too lazy to do the calculation properly).


Cheers,

Brendan

