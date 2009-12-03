Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGIEH-0004fA-QZ
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 15:24:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGIEG-0004f2-8D
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:24:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGIEB-0004dd-PH
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:24:43 -0500
Received: from [199.232.76.173] (port=60675 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGIEB-0004dW-DY
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:24:39 -0500
Received: from mail-ew0-f210.google.com ([209.85.219.210]:48128)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NGIEB-0007is-1Y
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:24:39 -0500
Received: by ewy2 with SMTP id 2so924904ewy.8
	for <grub-devel@gnu.org>; Thu, 03 Dec 2009 12:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=iMZ4qQJvZshU75mXk7W7gKzfwCFgFq0pG0SG8+8CkZw=;
	b=Ztsj0zHWjXqzDZmM5C5f5ScZOGXql1zcxVES98amyoPxFJ+Z+QsPEdQ1hTECY2F0uv
	WRUrr5QdY90wWSi9dNb4fTRoJOnsw+G9es0zSbzQdktwFK/xPLvDv5l5+J/6x0INsRqJ
	JlA+vREwKTSdQoRtVYET8NaWrUzXfAA/QSVH8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=pCtrLh04AHhdArN3iKwJEpuXodrwcmHT3aoPeCRi8nmYbXHn/nrXF2khK6bPVOJDHq
	lxva92hcaKuyTvCmBbE88Hr9QimtwHWcZy/86CpO8X2dNMojGiMA0Xyh0uwmF+5hEMCg
	iNcK5HofhcwDVJau6pYZga/g0Zd5UAMh/9f5w=
Received: by 10.213.38.200 with SMTP id c8mr2209926ebe.59.1259871877280;
	Thu, 03 Dec 2009 12:24:37 -0800 (PST)
Received: from debian.bg45.phnet (gprs01.swisscom-mobile.ch [193.247.250.1])
	by mx.google.com with ESMTPS id 14sm1519460ewy.11.2009.12.03.12.24.34
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 03 Dec 2009 12:24:35 -0800 (PST)
Message-ID: <4B181E7F.7030809@gmail.com>
Date: Thu, 03 Dec 2009 21:24:31 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20091202202646.GD23641@turki.gavron.org>	<4B17D641.4070000@gmail.com>
	<20091203180151.GH23641@turki.gavron.org>
In-Reply-To: <20091203180151.GH23641@turki.gavron.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8C9FA9C7A2281CDE94B081E4"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: USB device not seen by grub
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
X-List-Received-Date: Thu, 03 Dec 2009 20:24:44 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8C9FA9C7A2281CDE94B081E4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Chris Jones wrote:
>> Can you issue:
>> debug=3Dall
>> insmod uhci
>> insmod usbms
>> debug=3Dall
>> ls -l
>> debug=3D
>> ls -l
>> And to post the result?
>>    =20
>
> Certainly.
>
> Any way I could redirect the output to something like a file, both in
> the interest of efficiency and accuracy?
>  =20
No. We don't have any file writing support except saving environment
because although handy for cases like this it's potentially dangerous. I
guess you prefer to have to use your camera to take a picture of GRUB
rather than having GRUB damage your FS.
> CJ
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



--------------enig8C9FA9C7A2281CDE94B081E4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksYHn8ACgkQNak7dOguQglaXgEAhEVvU5TO6r0bmf/8ywAOa1il
aZo4n7HhEfG9j/Plq10A/1w0IViP4I455avScVRcK4Zu/6Ea5RzLUspNEq7Mi/Jm
=Lynw
-----END PGP SIGNATURE-----

--------------enig8C9FA9C7A2281CDE94B081E4--


