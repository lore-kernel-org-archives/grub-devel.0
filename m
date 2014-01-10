Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W1gkc-0006Ce-Cy
	for mharc-grub-devel@gnu.org; Fri, 10 Jan 2014 13:24:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38693)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W1gkR-00060J-S6
	for grub-devel@gnu.org; Fri, 10 Jan 2014 13:24:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W1gkD-0003VT-P1
	for grub-devel@gnu.org; Fri, 10 Jan 2014 13:23:59 -0500
Received: from mail-la0-x234.google.com ([2a00:1450:4010:c03::234]:52931)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W1gkD-0003VH-C3
	for grub-devel@gnu.org; Fri, 10 Jan 2014 13:23:45 -0500
Received: by mail-la0-f52.google.com with SMTP id y1so3523689lam.11
	for <grub-devel@gnu.org>; Fri, 10 Jan 2014 10:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=NeZcYWt/sH6lo6igjf+d+kChdY8Wrkb5ji9eXICCzDc=;
	b=hiUKFrHcsvcmbNCC72gzPf0VsyGQwWtnC3W8nzwByC0wrrBSVrxTWBRIL+QQKlGr6s
	I6AE2YOTmTCSS2ptmfPIsYs4J5XaIzi1ilL4szyIx6o/Wy039C+aYElX9CTnwPMEGnTE
	DHDYB5cXME0GTCutVNcaPy9CZgyRUFonf2uh6bBuiAIUAH4XSi9LWwvCfS98528R1MGk
	ewb6Z6c/Jp2YPvBBglsdbqq6IvDZpmB4oT9La9mkJbS0wO8GTHNjGrurJ/bYYmOnyqYI
	0EBMZqQe343da0R9mdLic7atJ9LCat7oX8018No1UKheelKnRy5ey/4+nqeWtTNXtw2e
	XqXA==
X-Received: by 10.112.149.70 with SMTP id ty6mr4189868lbb.54.1389378224256;
	Fri, 10 Jan 2014 10:23:44 -0800 (PST)
Received: from opensuse.site (ppp91-76-163-241.pppoe.mtu-net.ru.
	[91.76.163.241])
	by mx.google.com with ESMTPSA id rb4sm3873096lbb.1.2014.01.10.10.23.42
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 10 Jan 2014 10:23:43 -0800 (PST)
Date: Fri, 10 Jan 2014 22:23:38 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: booting btrfs
Message-ID: <20140110222338.02c17964@opensuse.site>
In-Reply-To: <52B90B83.3090104@gmail.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<4B3D9706-740B-49A2-8314-FF3893071A12@colorremedies.com>
	<20131016065045.51027e72@opensuse.site>
	<CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
	<526DB36A.7090201@gmail.com>
	<20131219201350.289470c7@opensuse.site>
	<52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<52B90B83.3090104@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/waKRYU6S0eXniczWiVJEvsZ";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::234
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
X-List-Received-Date: Fri, 10 Jan 2014 18:24:08 -0000

--Sig_/waKRYU6S0eXniczWiVJEvsZ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Tue, 24 Dec 2013 05:20:19 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 24.12.2013 04:43, Chris Murphy wrote:
> > d point. Your snapshot tool could first create a read only snapshot, th=
en for no space
> > cost also create a rw snapshot of the read only one, then add the rw sn=
apshot to the grub.cfg.
> > The tool could give the user the option to always "revert" the changes =
caused by booting a snapshot
> > - this would cause the rw snapshot being deleted and a new rw snapshot =
created from the read only one.
> I don't like the idea of constantly modifying grub.cfg.
> Points to consider:
> - core of GRUB be it in embedding area or efi executable isn't snapshotta=
ble
> - core and modules version have to match.
> - translations should match originating strings.
> Three together imply that snapshotting $prefix/$cpu-$platform is useless
> if not outright harmful. modules should reside either in .efi
> (mkstandalone way) or in a separate volume, never to be snapshotted.
> The path to this volume would be baked in core, so default volume
> changes won't create core/module mismatch.
>

This is true if we mandate that embedded core image is *the*
bootloader. But it can simply chainload core.img from $prefix which will
guarantee that core.img always matches its modules. This would allow
snapshot $prefix on grub update (or any grub change for that matter) to
have fallback case if anything goes wrong.

So this is similar to stage1.5, which also in principle could be
installed once and never changed.
=20
> The configuration of master GRUB could have a list of all
> snapshots/distros/w/e

That exactly means "constantly modifying grub.cfg" on every
snapshot creation, unless I'm mistaken? :)

>                       (alternatively they could be listed at runtime)
> and source a grub.cfg from this snapshot (either directly or after user
> has chosen the submenu) setting some variable to indicate the path to
> snapshot. This slave grub.cfg would contain only entries.
>

This is a bit cumbersome today. Snapshot is done from master; and as
far as I understand from this discussion, most people like to avoid
special steps to prepare snapshot for booting. Which means that
snapshot contains exactly the same entries as master. We need to either
somehow filter entries, or change how grub configuration is generated.

Something like

grub-mkconfig --split

which creates separate configuration file for each script
in /etc/grub.d allowing master to selectively source (extract entries
from) only parts of it. Or always generate two different configs -
"master" and "slave".

BTW 30_os-prober will happily fetch boot entries from every existing
snapshot, presenting them all with identical names and "merging" all
boot entries from all snapshots because it generates the same menu id
(it includes only fs UUID, but no subvolume information).

> Configuration like themes and timeouts would be set on master level.
> In case of submenu it's possible to change resolution/theme/font and so
> on but it seems like only waste of time.
>=20

Another possibility would be to a) snapshot /boot/grub together with the
rest of / and b) chainload grub from snapshot. Then nothing needs
changing at all (except some small magic to set BTRFS subvolume at
runtime). The only problem here is to pass $prefix on chainloaded grub.
For EFI we get this almost for free, but for other platforms I'm not
sure. Could we pass this information as parameter when multiboot'ing
core.img?=20

> Init scripts will take care of creating rw clone of snapshot if necessarr=
y.
>=20
> In this scenario you don't care what the default volume is, and that's
> the way it should be as single btrfs may contain several distributions
> but only one can own the default.
>=20

--Sig_/waKRYU6S0eXniczWiVJEvsZ
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlLQOq4ACgkQR6LMutpd94xXAQCfSJoyItKxAbMUO4YjyMefKUB1
1MQAnivvYYrr3zoCEMpUfHORMLJkBKtH
=3zq0
-----END PGP SIGNATURE-----

--Sig_/waKRYU6S0eXniczWiVJEvsZ--

