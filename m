Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMIod-0003Hr-NF
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 08:56:27 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39446)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMIoX-0003HZ-Mu
	for grub-devel@gnu.org; Mon, 23 Apr 2012 08:56:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMIoS-0003B0-Py
	for grub-devel@gnu.org; Mon, 23 Apr 2012 08:56:21 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:40071)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMIoS-0003As-Gm
	for grub-devel@gnu.org; Mon, 23 Apr 2012 08:56:16 -0400
Received: by werj55 with SMTP id j55so9642338wer.0
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 05:56:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=nsn+cj/0PBlTnzyN14O9XJxGG4r+jgvbPESeV6rucvA=;
	b=ZnYdi7ZbLtby3oXgCuJe6usS65NtRKTzQJbqRE4G7DNqzSz4mJlbpnaYvRoqER6Kqq
	0j8yyaPLtElbRqFA1DanpTb+1zhI4UG9ZTAtcJhe0TV47kPwj85GtwCKMgfEoAXDgul/
	EnxRmdbPxeBtt36vLXf+rc1bxe9XkaeryhgRN5euSH80pdN0q0pp1HMnpYKz6+HW2b48
	lCE0AWaFWZtkL14XU/OtCPUV6k9abZTBlJT+geHQZ2fTlU2vWFcKMHEnH4CmzcNYHxv+
	ceX0S8fCktWy7rC3Tp+uvzoyDpDcJoI5SErOkpkNa1Ntg44ByeaZxMrpQj/D38b5EcCT
	DNqg==
Received: by 10.180.100.230 with SMTP id fb6mr24162011wib.3.1335185774003;
	Mon, 23 Apr 2012 05:56:14 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-etx-4-111.ethz.ch.
	[129.132.168.111])
	by mx.google.com with ESMTPS id ff2sm34897035wib.9.2012.04.23.05.56.12
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 23 Apr 2012 05:56:12 -0700 (PDT)
Message-ID: <4F955163.4070806@gmail.com>
Date: Mon, 23 Apr 2012 14:56:03 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: select menu item depending on frontkey
References: <4F955106.8010603@jomammele.de>
In-Reply-To: <4F955106.8010603@jomammele.de>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF21649ABC8566DCAC37403F4"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Mon, 23 Apr 2012 12:56:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF21649ABC8566DCAC37403F4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.04.2012 14:54, Joachim Mammele wrote:
> Hi,
> accrding to Vladimirs hints I adapted my grub-configuration.
>
> What I changed in /boot/grub/grub.cfg is the following: (I'm aware
> that editing grub.cfg isn't the best option as it gets rewritten on
> executing the config-scripts)
> (the whole file can be found here http://pastebin.com/K57RHjwn)
>
> ### BEGIN /etc/grub.d/00_header ###
> if [ -s $prefix/grubenv ]; then
>   load_env
> fi
>
> #unsigned char bits9, keybits;
>
> set keybits =3D "32";
> grub_outb(keybits, 0x20A);
> grub_outw(-16832, 0x20C);
> set bits9 =3D grub_inb(0x209);
>
> echo "bits9=3D "
> echo bits9
>
> if (bits9 =3D=3D 64)
>     set default=3D"1"
> if (bits9 =3D=3D 32)
>     set default=3D"2"
> if (bits9 =3D=3D 16)
>     set default=3D"3"
> else
>     set default=3D"0"
>
> On starting grub I see some error log-messages but before I can read
> them the grub-menu appears.
> I'm using ubuntu 10.04 (Kernel 2.6.32-40)
>
> Any help would be appreciated.
>
grub.cfg is written in GRUB bash-like, not C. Modules are in C.
> Greetings
> Joachim
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF21649ABC8566DCAC37403F4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+VUWoACgkQNak7dOguQgmKawD/QHOuM46cxqIwtLAOs57SrONQ
zSrQy78PlvgcCPvGj/8A/3Eve8oexghss8ypAX0MVoriek0Fib85bbBLIx70mfsj
=1ns/
-----END PGP SIGNATURE-----

--------------enigF21649ABC8566DCAC37403F4--

