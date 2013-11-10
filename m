Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfTon-0002ie-GP
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 07:08:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41807)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfToh-0002hU-5n
	for grub-devel@gnu.org; Sun, 10 Nov 2013 07:08:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfToa-0008RS-BP
	for grub-devel@gnu.org; Sun, 10 Nov 2013 07:08:35 -0500
Received: from mail-ee0-x22a.google.com ([2a00:1450:4013:c00::22a]:41110)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfToa-0008RI-4a
	for grub-devel@gnu.org; Sun, 10 Nov 2013 07:08:28 -0500
Received: by mail-ee0-f42.google.com with SMTP id e52so555989eek.1
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 04:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Dwk1Wiiv0G9dx3HF1n2GVzLwU7ZOor/iPhC8ahq12i0=;
	b=0C6Fa7UjPFqRhTrkOqX1+S7tK2/HFCd8nfjOySmuva2uyHKks1Lsz0SkjTz1ETFO8c
	fPXFkJIdSkr9Qgnz8s2aT00mu1aN6taybbtEAM/0EFyzMFWPolLz6FSce8foVFXIpfid
	oSaxMV/PHxMT/Eu9n0Bj1t4vt3sUaiefis8sye6d1x6FxpJExl/jwuayvBh5WA2xogLw
	q2SQ8xEBLD934XQ5fBCTIeMktIRiZdwUTb4cwP3A3mNkHoTzf79d8dzPGJaZanV9UdAH
	IL8/N9GAf5Y2zsMmT1zjVuKrrRK7ARqBcM4RUn6v4AnmKrz+B/Igi8qzT/QpF6LjSA3B
	7Wjw==
X-Received: by 10.14.102.66 with SMTP id c42mr2024001eeg.47.1384085306860;
	Sun, 10 Nov 2013 04:08:26 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id 8sm48478121eem.15.2013.11.10.04.08.25
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 10 Nov 2013 04:08:25 -0800 (PST)
Message-ID: <527F7737.5090606@gmail.com>
Date: Sun, 10 Nov 2013 13:08:23 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTskv1k5OUY3kAP4afLk6srz6p4EayPhbb_n_JrxaTUrv_Sg@mail.gmail.com>
	<CAPSTskvVoS9h+iD=riJfmOWsZdKw9Y0cx-4UO4ubKKy=X0a4mg@mail.gmail.com>
	<CAPSTsktsH6STCjmf+ALUZJydk7yhoSMnLjV2A-5tfPwWns5MRg@mail.gmail.com>
	<CAPSTsksNYQqi_ReucG3bV0Us0n8QKtL6HPg4QqrUTNLSK6vKtA@mail.gmail.com>
	<CAPSTsktb6iCGQJSpWCqHgJZrHtYAY99eJ3j8ggvRHUecSsU4GA@mail.gmail.com>
In-Reply-To: <CAPSTsktb6iCGQJSpWCqHgJZrHtYAY99eJ3j8ggvRHUecSsU4GA@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2LXAQVGOBCAKWSLSQMKAF"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22a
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
X-List-Received-Date: Sun, 10 Nov 2013 12:08:40 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2LXAQVGOBCAKWSLSQMKAF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.11.2013 11:28, Beeblebrox wrote:
>>> Did you rerun ./autogen.sh?
> I ran gmake clean and cleaned all conig**** folders, then re-started
> from scratch.
>=20
>>> What is the value of your target_os ?
> Build, host & target are all the same. I tried setting all 3 as
> i386-freebsd for one of my runs, but that did not work.
> Otherwise, I did not set it in the configure command, as I expect the
> build should be able to identify the target on its own. Is this
> incorrect?

This i not quite what I asked. Please attach your config.log
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2LXAQVGOBCAKWSLSQMKAF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF0EAREKAAYFAlJ/dzgACgkQmBXlbbo5nOs7nQD/fKqTv2V1XAkR8yWLSXO18rr6
GlBgYYhEH6d5LUS0bGYA93/yrG14hz3OBCdNyWm5N4HMCr3Gbm00WtGHwlLMOLo=
=lTOX
-----END PGP SIGNATURE-----

------enig2LXAQVGOBCAKWSLSQMKAF--

