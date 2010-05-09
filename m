Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OB7vr-0007aq-BA
	for mharc-grub-devel@gnu.org; Sun, 09 May 2010 10:56:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1OB7vo-0007ZC-Kn
	for grub-devel@gnu.org; Sun, 09 May 2010 10:56:36 -0400
Received: from [140.186.70.92] (port=53725 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OB7vm-0007YA-S4
	for grub-devel@gnu.org; Sun, 09 May 2010 10:56:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB7vl-0000zd-3p
	for grub-devel@gnu.org; Sun, 09 May 2010 10:56:34 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:2956)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OB7vk-0000zM-VW
	for grub-devel@gnu.org; Sun, 09 May 2010 10:56:33 -0400
Received: by fg-out-1718.google.com with SMTP id e12so1736130fga.12
	for <grub-devel@gnu.org>; Sun, 09 May 2010 07:56:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=vx3gw5XYttMfv0HowjC+xhds8DyQEz5fCgMHv4DIJnk=;
	b=iu0z1WSm+Wu1TBhUfRTMSfdauBUSL338ZH1ldkM+AXy1hAp/TYsZjcpoH9CQ93m/oh
	Bj4Hh9g48MrwFy8wFSgNsOGcokRDSPTSfbdWnDHLAgEWYrKjyenJkMTuDyeRvokzrdt1
	teZV0Sp/y0Iy2pW9o7jYX3EtmT3WK4GEB5ePE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=ZOxrEFTY/6V5YzvFg9zvz5RsUjz0AwSyazfTrTufLXONIFBSs0y7FGlD48GIPl4pfB
	q+Xeh3w4TZ1jWKr7t8b6ZIaIhZUE3z2WPQuaJR9leysKo440NSos1PD1f+1+rOU+2OFo
	v5TaiC39oxZoqeJPosEKnqJwjFyUGT5Mgs+Rc=
Received: by 10.87.48.18 with SMTP id a18mr7625096fgk.53.1273416991793;
	Sun, 09 May 2010 07:56:31 -0700 (PDT)
Received: from debian.bg45.phnet (4-97.203-62.cust.bluewin.ch [62.203.97.4])
	by mx.google.com with ESMTPS id 22sm7781081fkr.59.2010.05.09.07.56.30
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 09 May 2010 07:56:31 -0700 (PDT)
Message-ID: <4BE6CD16.8040602@gmail.com>
Date: Sun, 09 May 2010 16:56:22 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BE1D239.8090207@t-online.de> <4BE6B89F.1020406@gmail.com>
	<4BE6C898.4070704@t-online.de>
In-Reply-To: <4BE6C898.4070704@t-online.de>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF578919748C6A4F2A1DCE005"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix grub.d/10_windows for Cygwin 1.7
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
X-List-Received-Date: Sun, 09 May 2010 14:56:37 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF578919748C6A4F2A1DCE005
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Christian Franke wrote:=20
>> -
>> +  test -z "$needmap" || cat<<EOF
>> +    drivemap -s (hd0) \$root
>> +EOF
>> You can't be sure on script runtime that C: is on hd0. Ironically
>> especially when drivemap is used.
>> But drivemap -s (hd0) (hd0) is a nop, so no harm done.
>> On the other hand Vista and 7 are incompatible with drivemap so you
>> have to skip drivemap on those systems.
>>   =20
>
> This is already considered in the script: $needmap is set if ntldr is
> found but not if bootmgr is found.
>
I misread your script then. You can commit the patch into mainline.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF578919748C6A4F2A1DCE005
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvmzRwACgkQNak7dOguQgkCDQD/f/fbkR3vkYbuVmy6XLL6ire4
83JCAEOZ6Ku4HUlE0cEA/jw85jlTOOS38SFi2jQ6WA5TVZWtfULBv68aMCl++OT/
=Wvi1
-----END PGP SIGNATURE-----

--------------enigF578919748C6A4F2A1DCE005--


