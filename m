Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RwBru-0000mH-Q0
	for mharc-grub-devel@gnu.org; Sat, 11 Feb 2012 07:15:54 -0500
Received: from eggs.gnu.org ([140.186.70.92]:49031)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RwBrr-0000lA-J4
	for grub-devel@gnu.org; Sat, 11 Feb 2012 07:15:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RwBrq-0007Ux-EY
	for grub-devel@gnu.org; Sat, 11 Feb 2012 07:15:51 -0500
Received: from mail-we0-f169.google.com ([74.125.82.169]:46537)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RwBrq-0007Uj-8p
	for grub-devel@gnu.org; Sat, 11 Feb 2012 07:15:50 -0500
Received: by wera13 with SMTP id a13so3178328wer.0
	for <grub-devel@gnu.org>; Sat, 11 Feb 2012 04:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=kZl9ToSQ9xDQN+ssl2pPm1BZVJzX2YvbN2ITMyNkaB0=;
	b=lqCDhTCP+SA/vz3gqyZ29VJhaYjK0Gt8j8F+aEuB5lHwt8WvzIhAK91U+0Y9woG2UR
	lCVFJUp8/s10v4MV5WOn0qQ2tvBEcRhjZtSdYEhhTi89e7SkJZUw4NPC17uULe3v1py7
	t5ctGKpCHBcQzhNTw6E4K6+Fv518ch3ALeltY=
Received: by 10.180.96.230 with SMTP id dv6mr14564266wib.11.1328962549558;
	Sat, 11 Feb 2012 04:15:49 -0800 (PST)
Received: from fedora.x201.phnet (39-63.203-62.cust.bluewin.ch. [62.203.63.39])
	by mx.google.com with ESMTPS id s8sm9146228wiz.8.2012.02.11.04.15.47
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 11 Feb 2012 04:15:48 -0800 (PST)
Message-ID: <4F365BF2.3090809@gmail.com>
Date: Sat, 11 Feb 2012 13:15:46 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0) Gecko/20120131 Thunderbird/10.0
MIME-Version: 1.0
To: John Hughes <john@calvaedi.com>
Subject: Re: Bug#659460: grub-pc: grub-install can't install on raid0 device
	(grub-probe can't find /boot)
References: <20120211101400.32649.13427.reportbug@debian>
	<4F3642FF.1080205@gmail.com> <4F364ABC.6050806@calvaedi.com>
	<4F364ED4.2000402@gmail.com> <4F3652A2.8040000@calvaedi.com>
In-Reply-To: <4F3652A2.8040000@calvaedi.com>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBD9F3165ABABB94E71D32DF7"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	John Hughes <john@Calva.COM>, 659460@bugs.debian.org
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
X-List-Received-Date: Sat, 11 Feb 2012 12:15:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBD9F3165ABABB94E71D32DF7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11.02.2012 12:36, John Hughes wrote:
> On 11/02/12 12:19, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> On 11.02.2012 12:02, John Hughes wrote:
>>>
>>> The difference is rather blurred now that it's mdadm that's handling
>>> it rather than the old dm-raid.
>>>
>> This is exactly the problem. GRUB can't distinguish between the both. =
Do
>> you know an ioctl, or at very least a command to distinguish them?
>> Also honest raid doesn't try to scam you into believing that it's a
>> hardware raid.
>
> What scam?  As far as I can tell it's just a mdadm raid with an intel
> container format rather than a mdadm container format.
>
Adding BIOS driver for this screws things up.
And the scam is adding this to mobo features as a "RAID" and an attempt
to make this pass as if it was a hardware RAID.
GRUB currently considers mdX as a non-available through BIOS unless user
overrides it in device.map, we need to add a logic to handle the
fakeraid as a BIOS disk.
It's possible to add support for intel RAID but it will be useless since
the member disks aren't available through BIOS to begin with.
>
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigBD9F3165ABABB94E71D32DF7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk82W/IACgkQNak7dOguQgloeAD9F/sKRBHptNnCyqnXxoSzt6o4
B/T4oj9kT/3278wuLX4BAI/VkJ7Pjx1Zl9R8BITyPe4qfbuOJvvBW5iBcm8jUd/q
=cw4a
-----END PGP SIGNATURE-----

--------------enigBD9F3165ABABB94E71D32DF7--

