Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8LqS-0001o4-Fs
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 17:39:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8LqQ-0001lv-Ev
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:39:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8LqM-0001hh-Ob
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:39:18 -0500
Received: from [199.232.76.173] (port=40709 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8LqM-0001h1-DI
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:39:14 -0500
Received: from ey-out-1920.google.com ([74.125.78.145]:38013)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N8LqL-00010e-GJ
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:39:13 -0500
Received: by ey-out-1920.google.com with SMTP id 3so371067eyh.34
	for <grub-devel@gnu.org>; Wed, 11 Nov 2009 14:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=Z0jq9dfL0rIrkbjqFD+E9lgstO1Zaz2t2YtxiBX7MD8=;
	b=TUKXLHpJX+96buZErO0TWFUewZOjhAz3S4mV5wHt5Gwlz4Q0+HXfENn2qfZbGtEGg0
	ecIYgHhGe15GmkNQCaf32w4Ls8e8wEevohEgVs/gSa9OpGNRayK6G2GLh7qcJuX8jLcf
	uuKnVjW6RCF4MTj46p6Vx8o/IHWmV+EaGGD7g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=gHVm7XfmU8/H9eXms5yJ+8FqpME+ME8gxZ2jiBBzVdqYENrPVR3Hv9BugeczQ9ty7O
	d4JPljACDhx1OcjPrNGuYb1qwwZMd9n/nEFmiuiB0kW8kgMUz5oVypt+Xy92DSCuQED7
	TDj43vdnWeuJV5UJPYR7yY5B6uH/ECwZtYh1Q=
Received: by 10.213.96.136 with SMTP id h8mr1993822ebn.48.1257979151638;
	Wed, 11 Nov 2009 14:39:11 -0800 (PST)
Received: from debian.bg45.phnet (gprs37.swisscom-mobile.ch [193.247.250.37])
	by mx.google.com with ESMTPS id 23sm1610442eya.12.2009.11.11.14.39.10
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 11 Nov 2009 14:39:11 -0800 (PST)
Message-ID: <4AFB3CF3.8090304@gmail.com>
Date: Wed, 11 Nov 2009 23:38:43 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <8bb81f540911050959u4a240e62wc005f99ea2ee28de@mail.gmail.com>	<4AF3D2D7.10204@parallels.com>	<8bb81f540911101628o3d0613eer1d9cf4423a99112a@mail.gmail.com>	<alpine.GSO.2.00.0911102031250.22969@oretfbsg.Jrfg.Fha.PBZ>
	<8bb81f540911111433o52407d63u87563c1d8d454c3c@mail.gmail.com>
In-Reply-To: <8bb81f540911111433o52407d63u87563c1d8d454c3c@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5393EAAB09F5BB048733A252"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Feature request: network devices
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
X-List-Received-Date: Wed, 11 Nov 2009 22:39:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5393EAAB09F5BB048733A252
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

mardok45 wrote:
> I am interested in it as a learning project for me.  I only have
> access to New World Macintosh's, so I can only get TFTP working for
> Open Firmware Mac's.  I imagine that won't be of much use to you.=20
>
> Remember, I can't make any promises, but I am very interested in
> getting TFTP to work (with Open Firmware) since that will make my job
> much, much more centralized and convenient.=20
The best long-term and cross-platform approach is to import gpxe into
grub-extras. Are you willing to do it?

--=20
Regards
Vladimir 'phcoder' Serbinenko



--------------enig5393EAAB09F5BB048733A252
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkr7PQgACgkQNak7dOguQglycwEAnZWi2hReiFq/KREnI76Ympz1
Xj4MGktrJHmIw3JhJvsBAKLvbvxgNwyAv8k+R7qhhkRHPOobXEOtyTXGh//tW90+
=IVKt
-----END PGP SIGNATURE-----

--------------enig5393EAAB09F5BB048733A252--


