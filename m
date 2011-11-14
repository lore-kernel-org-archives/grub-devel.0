Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RPvWe-0005RP-Uu
	for mharc-grub-devel@gnu.org; Mon, 14 Nov 2011 07:20:36 -0500
Received: from eggs.gnu.org ([140.186.70.92]:46789)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RPvWc-0005RJ-HS
	for grub-devel@gnu.org; Mon, 14 Nov 2011 07:20:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RPvWb-0007Hx-8s
	for grub-devel@gnu.org; Mon, 14 Nov 2011 07:20:34 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:38027)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RPvWa-0007Hn-T3
	for grub-devel@gnu.org; Mon, 14 Nov 2011 07:20:33 -0500
Received: by bke17 with SMTP id 17so5652957bke.0
	for <grub-devel@gnu.org>; Mon, 14 Nov 2011 04:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=F4/hdUX3/lFq/DGZXX9ziym0P9tjb0vufAmpglLmOS8=;
	b=b5aCWcmt0v3zu39fJh85d/X63MzLjSDFVR2OkDxcZOkz8kW81mP1JelafgQzjrdMEp
	3LgRp2Uxdk/ut3O8pf+uOr3TN8OG8lziOEz9X052gwwS9Kmm676ZLki9lRrstWEfS6xF
	TEsF3RKOJz+pS47Ff5hFL+XxZ4s9fLQV28bwM=
Received: by 10.205.127.142 with SMTP id ha14mr11280842bkc.116.1321273232005; 
	Mon, 14 Nov 2011 04:20:32 -0800 (PST)
Received: from debian.x201.phnet (17-232.197-178.cust.bluewin.ch.
	[178.197.232.17])
	by mx.google.com with ESMTPS id o7sm21974653bkw.16.2011.11.14.04.20.29
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 14 Nov 2011 04:20:30 -0800 (PST)
Message-ID: <4EC1078B.4000704@gmail.com>
Date: Mon, 14 Nov 2011 13:20:27 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [FEATURE REQUEST] firewire IEEE 1394 (ohci) module
References: <j9pld1$70s$1@dough.gmane.org>
	<4EC05F17.8070108@gmail.com>	<j9r01r$2qe$1@dough.gmane.org>
	<j9r0lc$725$1@dough.gmane.org>
In-Reply-To: <j9r0lc$725$1@dough.gmane.org>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2E3D134C4A5C26B0C62A85AB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Mon, 14 Nov 2011 12:20:35 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2E3D134C4A5C26B0C62A85AB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 14.11.2011 13:13, Robert wrote:
> Robert wrote:
>>
>> (as far as Linux is concerned, currently I help me using FiWi by
>> loading the Linux kernel&initrd from another device, which needs
>> special updates etc.)
>>
>
> Note: I remember the first installation of Grub into the internal HD
> MBR while installing Debian 6 on Firewire: Where was no warning, but
> on reboot the Laptop was dead on the rescue prompt of Grub (which
> could do only 'ls' and nothing else). "error: device not found" or so.
> and even the original Windows on intern could not be started.
>
> Maybe there can be added a check&warning at install time if Grub
> cannot load its own modules (which obviously remained on the Firewire
> parititition.)
>
It's not easy to check whether BIOS has firewire support.
> Robert
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig2E3D134C4A5C26B0C62A85AB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk7BB4sACgkQNak7dOguQgmBzgD/T7XGDOqN+wJtdgm7LKr0QgYI
AJTvbL/RA4f/wQSMQ0cA/jhq4EAOz31YlaUOfUAfSnelYmmT/K24kpJYVLIdsMA2
=hIrX
-----END PGP SIGNATURE-----

--------------enig2E3D134C4A5C26B0C62A85AB--

