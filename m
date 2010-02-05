Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NdSvQ-0000Y4-UK
	for mharc-grub-devel@gnu.org; Fri, 05 Feb 2010 13:29:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NdSvO-0000Ws-Ih
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:29:02 -0500
Received: from [199.232.76.173] (port=50220 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NdSvM-0000W6-JN
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:29:00 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <phcoder@gmail.com>) id 1NdSvL-00028S-6U
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:29:00 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:59562)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NdSvI-00026q-Tg
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:28:58 -0500
Received: by bwz19 with SMTP id 19so47600bwz.8
	for <grub-devel@gnu.org>; Fri, 05 Feb 2010 10:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=TeuVBJ5khz5OCPwP25QjVoXOlPI0doMGOqu4Qbsv5lc=;
	b=oUa2VRzrN75LrV+/JE+d1P0Gntn/7qqp0w240Kaj3lSyuOg0KlWcRqdzfX3XrZdptW
	PWpqPQlmtK0eipX3F7NjYArWBYSLevaY6Y9syQj6ACYLrijenitSw3WR9yrih88DKNu0
	+brrnldF71oKNkLmmJ8NkQ4t5AGoCcsg/xdT8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=VrahMKwNdllLxECWQB4tKivHYYPLUe1+XgNxJSdNScSq7X8J8drPcItzLAUirIvACx
	DVaPoFq7tA6eG1anXoVpO5AKzsJh+dJL/PkvEd7tMwTDGuaPNiX/WwW+T3v6/+RQNBS/
	dgHEwhxigKrn+KdIUhN3r7tbMEggYnBpgEBCg=
Received: by 10.204.24.132 with SMTP id v4mr2010001bkb.31.1265394535419;
	Fri, 05 Feb 2010 10:28:55 -0800 (PST)
Received: from debian.bg45.phnet (gprs41.swisscom-mobile.ch [193.247.250.41])
	by mx.google.com with ESMTPS id 16sm764061bwz.3.2010.02.05.10.28.53
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 05 Feb 2010 10:28:54 -0800 (PST)
Message-ID: <4B6C635B.2080507@gmail.com>
Date: Fri, 05 Feb 2010 19:28:43 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100202130916.GH6401@const.bordeaux.inria.fr>	<1265119787.2605.2.camel@fz.local>	<20100202230043.GA7619@const.famille.thibault.fr>	<4B6C4CB2.1040805@gmail.com>
	<20100205181118.GE5621@const.c.hospitality.swisscom.com>
In-Reply-To: <20100205181118.GE5621@const.c.hospitality.swisscom.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigEF202B0E22FA2246EA062319"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: beep support?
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
X-List-Received-Date: Fri, 05 Feb 2010 18:29:03 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigEF202B0E22FA2246EA062319
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Samuel Thibault wrote:
> Vladimir '=CF=86-coder/phcoder' Serbinenko, le Fri 05 Feb 2010 17:52:02=
 +0100, a =C3=A9crit :
>  =20
>> Could you detail at which events beep should be produced and propose a=

>> patch to add appropriate hooks?
>>    =20
>
> A beep just when the menu is first drawn is already a good thing and is=

> trivial to add by just calling play in the main menu.
>
> An additional very useful hook would be when browsing between items:
> giving a play file name for each different menu entry for instance.
>  =20
BTW in exp we have:
menuentry "blah blah" --hotkey b {
 ...
}
Then to boot "blah blah" one has just to press 'b'.
> Samuel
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



--------------enigEF202B0E22FA2246EA062319
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAktsY1sACgkQNak7dOguQgldjQEAm7omhZBDgf1q8H0rZIIqe7oG
i741IpqTx3U9pXv2v24A/j7iSG/8IAWJO2Z2v8Kiw17LhTYPd6Ac/AyFgSnL8bAY
=k+oD
-----END PGP SIGNATURE-----

--------------enigEF202B0E22FA2246EA062319--


