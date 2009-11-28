Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NEAk3-0007qY-VO
	for mharc-grub-devel@gnu.org; Fri, 27 Nov 2009 19:00:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NEAk2-0007qK-IZ
	for grub-devel@gnu.org; Fri, 27 Nov 2009 19:00:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NEAjx-0007ps-6f
	for grub-devel@gnu.org; Fri, 27 Nov 2009 19:00:45 -0500
Received: from [199.232.76.173] (port=55028 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NEAjx-0007pp-1l
	for grub-devel@gnu.org; Fri, 27 Nov 2009 19:00:41 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:65360)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NEAjw-0001Gj-OO
	for grub-devel@gnu.org; Fri, 27 Nov 2009 19:00:40 -0500
Received: by bwz7 with SMTP id 7so754813bwz.26
	for <grub-devel@gnu.org>; Fri, 27 Nov 2009 16:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=9pdSp1FYtx8XYsogIiQI1LBVx+9/nQmOfON6eYGsxHU=;
	b=rqUSOdIFKCJQ1ZV+09Q0E9PIpfujMdNdZ4jmxt9ZVJTD+EhzE+lio2YCub2PcUiHut
	rujny2x2Wm4PnceUMda+3vAn4YrwXnUgMp/ea/TM6cLC7QM5C+/PP+xb+g+L5U39tYms
	uQbR07xyqnHP+nc9HFesxPuJLhMI/Wej/M38I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=nQLyaF+/oeDo9082DPQl+qD2fy9MVpZ2z34v+mrjFR6QpCxFDQwWdCZc6DV1QxlHY2
	MNUWqcDx75aLurlSk/FWxYgzXCAN4gKqe6lsGdZYlkFFvkEyKs2azvI+UohgNZbdz85/
	uYQeBBi+8N5V/sMSse8p7Mgl0syMGdvrMJK+g=
Received: by 10.204.153.3 with SMTP id i3mr1755818bkw.26.1259366439827;
	Fri, 27 Nov 2009 16:00:39 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.65.69])
	by mx.google.com with ESMTPS id 15sm521034bwz.4.2009.11.27.16.00.38
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 27 Nov 2009 16:00:38 -0800 (PST)
Message-ID: <4B10681D.5090406@gmail.com>
Date: Sat, 28 Nov 2009 01:00:29 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <ca0f59980908160020r481bc660k21f10df2279aca7c@mail.gmail.com>	<20090817134639.GJ32551@thorin>	<ca0f59980908180626y644dd5b9idc64e0f424fb11ba@mail.gmail.com>
	<20091123112634.GA24427@thorin>
In-Reply-To: <20091123112634.GA24427@thorin>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2D4E6AF8880C4C9EC2D2DF35"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: UGA FB driver (Re: [GITGRUB] FB driver for EFI)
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
X-List-Received-Date: Sat, 28 Nov 2009 00:00:46 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2D4E6AF8880C4C9EC2D2DF35
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Robert Millan wrote:
> I merged this patch, with some adjustments.
>
> GOP is intentionally left out.  It depends on missing struct definition=
s
> not present in the patch, which would be easy to reconstruct based reus=
ing
> UGA ones but I don't have the hardware to test it.
>
>  =20
I reconstructed GOP parts using qemu-tianocore-x64 as test platform.
Already merged.
> And in any case, our future direction are standalone, free drivers.
>  =20
Agreed but till our free drivers mature (I'm really looking forward for
your lib-linux) we'll need this fallback

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig2D4E6AF8880C4C9EC2D2DF35
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksQaCUACgkQNak7dOguQgmTHwD9EijoZA6/7GRxBt/xvgE3ryW+
3BdUCC2XRKeVP2+qeYAA/0CwFKLXn6fQP3bDUXQfK42/z7oef+AM0rwSu9dFtV7+
=rqGn
-----END PGP SIGNATURE-----

--------------enig2D4E6AF8880C4C9EC2D2DF35--


