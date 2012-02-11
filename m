Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RwAzk-0006NZ-NF
	for mharc-grub-devel@gnu.org; Sat, 11 Feb 2012 06:19:56 -0500
Received: from eggs.gnu.org ([140.186.70.92]:50852)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RwAzh-0006LV-LK
	for grub-devel@gnu.org; Sat, 11 Feb 2012 06:19:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RwAzg-0008TA-F6
	for grub-devel@gnu.org; Sat, 11 Feb 2012 06:19:53 -0500
Received: from mail-we0-f169.google.com ([74.125.82.169]:42542)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RwAzg-0008T5-9h
	for grub-devel@gnu.org; Sat, 11 Feb 2012 06:19:52 -0500
Received: by wera13 with SMTP id a13so3156366wer.0
	for <grub-devel@gnu.org>; Sat, 11 Feb 2012 03:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=2NHzSthzLr+ao2xsUleJKvUwvBRt7T9DtpBY8XKHIuM=;
	b=WbAtmdh4EhycSe74YFI5TRUbdbQnH8eqaozPXEizTSm7WWjI+xxZ83jtWjrMJpTmj1
	A+jUaSZ5oLGrVw+qTCYMIDe+f7wYhUAMq2ujOxgfVYP6sRlL8N3BI9WWfJ7lllae1yGR
	djX2tiHnyrXzpKWLuQI8MB2apmG/8UBMNzia4=
Received: by 10.216.139.165 with SMTP id c37mr3576620wej.53.1328959191606;
	Sat, 11 Feb 2012 03:19:51 -0800 (PST)
Received: from fedora.x201.phnet (39-63.203-62.cust.bluewin.ch. [62.203.63.39])
	by mx.google.com with ESMTPS id y6sm8882719wix.10.2012.02.11.03.19.49
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 11 Feb 2012 03:19:50 -0800 (PST)
Message-ID: <4F364ED4.2000402@gmail.com>
Date: Sat, 11 Feb 2012 12:19:48 +0100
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
In-Reply-To: <4F364ABC.6050806@calvaedi.com>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigAA0ECC348A0C6DC6BAA3C685"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	John Hughes <john@calva.com>, 659460@bugs.debian.org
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
X-List-Received-Date: Sat, 11 Feb 2012 11:19:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigAA0ECC348A0C6DC6BAA3C685
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11.02.2012 12:02, John Hughes wrote:
> On 11/02/12 11:29, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> On 11.02.2012 11:14, John Hughes wrote:
>>> Package: grub-pc
>>> Version: 1.99-14
>>> Severity: important
>>> Tags: d-i
>>>
>>>
>>> /usr/sbin/grub-probe: error: no such disk /dev/md126p5
>> This looks like fakeraid rather than a honest software raid. You need =
to
>> manually add it to device.map.
>
> The difference is rather blurred now that it's mdadm that's handling
> it rather than the old dm-raid.
>
This is exactly the problem. GRUB can't distinguish between the both. Do
you know an ioctl, or at very least a command to distinguish them?
Also honest raid doesn't try to scam you into believing that it's a
hardware raid.
> I'll try adding it to the map by hand.
>
> Which seems to work.
>
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigAA0ECC348A0C6DC6BAA3C685
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk82TtQACgkQNak7dOguQglCqQEAlyXBM4kWJuh4Bo2tJpa3Dgyy
qst3oxmxznPKGRREajgA/2c1NrMRmG+nmQlvTZNPpwmMoZZK03DngG+Cx7uaW5Va
=k/YH
-----END PGP SIGNATURE-----

--------------enigAA0ECC348A0C6DC6BAA3C685--

