Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S6Ler-00007M-Nx
	for mharc-grub-devel@gnu.org; Sat, 10 Mar 2012 07:44:25 -0500
Received: from eggs.gnu.org ([208.118.235.92]:43102)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6Leo-00007D-8m
	for grub-devel@gnu.org; Sat, 10 Mar 2012 07:44:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6Lem-0005AB-FZ
	for grub-devel@gnu.org; Sat, 10 Mar 2012 07:44:21 -0500
Received: from mail-wi0-f177.google.com ([209.85.212.177]:34249)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6Lem-0005A5-6l
	for grub-devel@gnu.org; Sat, 10 Mar 2012 07:44:20 -0500
Received: by wibhj13 with SMTP id hj13so1305663wib.12
	for <grub-devel@gnu.org>; Sat, 10 Mar 2012 04:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=4xvNq/eh7fCoI+z6lx570ALo0T5g0xOHynDjTtMQE6w=;
	b=cGqdxDTlFmzDxoXFkdemzpaTpi9bHaj3JNA0cx2qVdpShYdw4hmoSSarXOHFrhJCyU
	M5ra8yk5vvx8xAaPwEeke86kJKqRm6ivXXMLPu7rYROc30jBAo6GBBHx1PTJyFbcdG1M
	r8UW0OPA5luIOVU2FyBZKccvv3tO7G3dkGjIo49/+nyquEaRePP9yY5bgY00bgIMk9CU
	X1+WGE9jA0VUnv7zs9N0CbQUgM/ofj5B3vrJ8alSe0w3bChlU40I20peQ/O8SCR1eAF3
	Due4USsbjWhSgQrhamsSje5Bu2sufux8QyP0+cVLanIldILc+LzrxorweVCVIr1X/J88
	2oow==
Received: by 10.180.91.10 with SMTP id ca10mr12172667wib.17.1331383458228;
	Sat, 10 Mar 2012 04:44:18 -0800 (PST)
Received: from fedora.x201.phnet (60-68.203-62.cust.bluewin.ch. [62.203.68.60])
	by mx.google.com with ESMTPS id d7sm25726177wiz.6.2012.03.10.04.44.15
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 10 Mar 2012 04:44:16 -0800 (PST)
Message-ID: <4F5B4C9E.60704@gmail.com>
Date: Sat, 10 Mar 2012 13:44:14 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0) Gecko/20120131 Thunderbird/10.0
MIME-Version: 1.0
To: Richard Laager <rlaager@wiktel.com>
Subject: Re: Remaining ZFS Changes for 2.00 (Was: Re: Freeze on 27 February)
References: <4F43C25C.2040106@gmail.com>
	<1329888906.16648.134.camel@watermelon.coderich.net>
	<4F45DDF0.2090908@gmail.com>
	<1330033617.3895.26.camel@watermelon.coderich.net>
	<4F4AC782.1090402@gmail.com>
	<1330322499.2901.5.camel@watermelon.coderich.net>
	<4F4BC95C.5040706@gmail.com>
	<1330371970.2901.34.camel@watermelon.coderich.net>
	<1331247110.6821.26.camel@watermelon.coderich.net>
In-Reply-To: <1331247110.6821.26.camel@watermelon.coderich.net>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigEEF6DA1851D0E41E42347AB0"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Sat, 10 Mar 2012 12:44:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigEEF6DA1851D0E41E42347AB0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08.03.2012 23:51, Richard Laager wrote:
> I believe the following change is still needed to support pool names
> with spaces. That said, maybe we shouldn't care about pool names with
> spaces. If a pool name has spaces, then we need some way to escape it
> when building the linux_entry command line.
HAve you tried simply putting single quotes around it
>  Then the initrd needs to
> unescape it.
If it uses /proc/cmdline then yes. If it gets arguments from init then
it wouldn't be a problem.
>  That seems like a lot of hassle for a configuration that's
> likely to be extremely uncommon even if GRUB does support it.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigEEF6DA1851D0E41E42347AB0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9bTJ4ACgkQNak7dOguQgkYqQD9EZ6eUBXeqTfs0iThHWm+oH6d
hjoQ9Pw123SzviaLyjgBAI6ytoAdKD0Jz4Q29Z7ZHkRSfKqCfiuo5TwGynr7OHXn
=ZDfl
-----END PGP SIGNATURE-----

--------------enigEEF6DA1851D0E41E42347AB0--

