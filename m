Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5fxB-0001Mb-TY
	for mharc-grub-devel@gnu.org; Fri, 01 Apr 2011 11:08:01 -0400
Received: from [140.186.70.92] (port=58590 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5fx9-0001Gm-Od
	for grub-devel@gnu.org; Fri, 01 Apr 2011 11:08:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q5fx7-0006xF-TU
	for grub-devel@gnu.org; Fri, 01 Apr 2011 11:07:59 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:51567)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q5fx7-0006x9-Np
	for grub-devel@gnu.org; Fri, 01 Apr 2011 11:07:57 -0400
Received: by wyf19 with SMTP id 19so3587667wyf.0
	for <grub-devel@gnu.org>; Fri, 01 Apr 2011 08:07:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=4SAZ4jqMtFWfnf6gDA47db0WLOrRZYPTI+oxt4w7Pr0=;
	b=gFRCCZiDmRgxUHc71bBStRk7+HUyZnpUYAPCmNZ1jty4IFg5HQGoSYAoYmjvJ5xrKv
	D35A3kGOm5XuCqVz1ClVt4hJALnDwlla3iq8u98SkYCFJyBDZb1dYShxihCKkgAfpyn4
	0cxjPfscse1WmhJI7YQ3hz0H3mQINJnP3AHOY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=KrlKArWLD0WaBbYf/JCZyw+kEVhXQ4OaY7aC6GMOSodkni5nmM5BmQGMyM4VP5I+ML
	UicQYr319+2whIYiOzndLK4wXrRWIc3fo9onfvH1YJT/96mNmzHzkiYO8DdQlplyMxM2
	w9ouQdRZolkw70ad66p7VeCruZqPdwv523DhA=
Received: by 10.227.98.9 with SMTP id o9mr562869wbn.25.1301670477022;
	Fri, 01 Apr 2011 08:07:57 -0700 (PDT)
Received: from debian.x201.phnet (gprs15.swisscom-mobile.ch [193.247.250.15])
	by mx.google.com with ESMTPS id g7sm1324705wby.14.2011.04.01.08.07.54
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 01 Apr 2011 08:07:55 -0700 (PDT)
Message-ID: <4D95EA42.1020005@gmail.com>
Date: Fri, 01 Apr 2011 17:07:46 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Iceowl/1.0b1 Icedove/3.0.11
MIME-Version: 1.0
To: Sean Porth <sporth@tortus.com>
References: <4D52EBFA.6040307@tortus.com> <4D94D420.8090505@gmail.com>
	<4D95E486.8030803@tortus.com> <4D95E716.9060503@gmail.com>
	<4D95E852.20503@tortus.com>
In-Reply-To: <4D95E852.20503@tortus.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBEEA15972BF32EFB044CF3A9"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Grub not working under software RAID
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
X-List-Received-Date: Fri, 01 Apr 2011 15:08:00 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBEEA15972BF32EFB044CF3A9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01.04.2011 16:59, Sean Porth wrote:
> backup:~# cat /proc/mdstat
> >> Personalities : [linear] [raid1]
> >> md1 : active raid1 sdb3[1] sda3[0]
> >>       945513536 blocks [2/2] [UU]
> >>
> >> md0 : active raid1 sdb1[1] sda1[0]
> >>       29294400 blocks [2/2] [UU]
>  =20
How do you access those disks? Do you have /dev/sd[ab][13]. Is it some
kind of VM? If none of /dev/sd[ab][13] /dev/sd[ab] exist it probably
means that there is a bug in udev. Mdraid detection is probably done in
kernel and so presence of nodes under /dev is irrelevant. But any action
attempted with devices from userspace is obviously bound to fail.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigBEEA15972BF32EFB044CF3A9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2V6kIACgkQNak7dOguQgkycAD/efobkBV3ZQ7rKC8Dnj96S72P
5tNekG/IK+LyC2IOFVEA/3djH0SEczxYQZAIxeuIDOcmS3t5y7NqGRg+E055rBam
=AiN6
-----END PGP SIGNATURE-----

--------------enigBEEA15972BF32EFB044CF3A9--

