Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YfEL0-00028w-U6
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2015 17:13:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43366)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1YfEKy-00028c-HS
	for grub-devel@gnu.org; Mon, 06 Apr 2015 17:13:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1YfEKv-0006dq-9B
	for grub-devel@gnu.org; Mon, 06 Apr 2015 17:13:40 -0400
Received: from mail.gw90.de ([188.40.100.199]:46597)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1YfEKv-0006da-2m
	for grub-devel@gnu.org; Mon, 06 Apr 2015 17:13:37 -0400
Received: from [37.120.72.79] (helo=mattotaupa)
	by mail.gw90.de with esmtpsa (TLS1.2:RSA_AES_128_CBC_SHA1:128)
	(Exim 4.80) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1YfEKj-0002AR-SN; Mon, 06 Apr 2015 21:13:26 +0000
Message-ID: <1428354795.3395.421.camel@users.sourceforge.net>
Subject: Read and publish firmware time stamps and boot time (was:
	[systemd-devel] bootloader time on a non-EFI bootloader)
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: Kay Sievers <kay@vrfy.org>
Date: Mon, 06 Apr 2015 23:13:15 +0200
In-Reply-To: <CAPXgP13ppfQ2CoO0PchDCN6JttUUJ5eqSEHuShw+JTr+mFR17w@mail.gmail.com>
References: <CAFKnvs4Wd3jT0Pd2kHaBv+2QdSPGKwBCPQ1p9zaw_fXhQ16kKw@mail.gmail.com>
	<CAPXgP13ppfQ2CoO0PchDCN6JttUUJ5eqSEHuShw+JTr+mFR17w@mail.gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-ueEqMnst1Zx+T9bGqEXN"
X-Mailer: Evolution 3.12.10-1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 188.40.100.199
Cc: grub-devel@gnu.org, systemd-devel@lists.freedesktop.org,
	coreboot@coreboot.org, seabios@seabios.org,
	linux-kernel@vger.kernel.org, syslinux@zytor.com,
	Umut Tezduyar Lindskog <umut@tezduyar.com>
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
X-List-Received-Date: Mon, 06 Apr 2015 21:13:41 -0000


--=-ueEqMnst1Zx+T9bGqEXN
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[CC=E2=80=99ing coreboot, GRUB, SeaBIOS, Syslinux project and Linux kernel]

Am Montag, den 16.03.2015, 11:38 +0100 schrieb Kay Sievers:
> On Mon, Mar 16, 2015 at 11:29 AM, Umut Tezduyar Lindskog wrote:
> > I would like to pass the time it was spent in bootloader to systemd.
> > Is there a kernel command line to pass this information on non EFI
> > bootloader? Or is there an another way?
>=20
> No, there isn't anything I know of.
>=20
> The kernel boot protocol should probably be extended to accept a block
> of values to be passed from the loader to the OS, and be exported
> somewhere by the kernel itself to userspace.
>=20
> Overloading the kernel command line with that does not sound like the
> right approach. We should not support anything like that from systemd.

Could that approach please be discussed with all firmware, payload and
firmware projects? For example, coreboot (and the depthcharge payload
used on Chromebooks and Chromeboxes) already store the time stamps in
its CBMEM, which can be read with the utility `cbmem` with `cbmem -t`
[1] or with GRUB=E2=80=99s `coreboot_boottime` command.

        10 entries total:

          10:start of ramstage             9
          30:device enumeration            441 (432)
          40:device configuration          95,357 (94,915)
          50:device enable                 99,275 (3,918)
          60:device initialization         109,246 (9,971)
          70:device setup done             181,906 (72,659)
          75:cbmem post                    182,274 (368)
          80:write tables                  182,276 (2)
          90:load payload                  183,873 (1,597)
          99:selfboot jump                 283,779 (99,905)

GRUB also has a `boottime` command outputting times like how long a
module needed to load.

One approach would be, that the Linux kernel has drivers to read the
different implementations on how to store the boot time and then exports
those to userspace.

The other approach, and probably more feasible one, is that all firmware
projects use the same standard/specification.

What is actually needed? Are pairs of

        project, stage name, time in milliseconds since start of program

where each project gets assigned a unique ID. Do you need more data?


Thanks,

Paul


[1] http://review.coreboot.org/gitweb?p=3Dcoreboot.git;a=3Dblob;f=3Dutil/cb=
mem/cbmem.c;h=3D4314d3077f2f657190d9afd63234d9621c59eb91;hb=3DHEAD

--=-ueEqMnst1Zx+T9bGqEXN
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEABECAAYFAlUi9vIACgkQPX1aK2wOHVh2ZwCgh96dPIDoITWOlw54KLgdwR6y
3HYAni8tLQ9+sHP0VcKdvW2jFfrp6tO4
=je8T
-----END PGP SIGNATURE-----

--=-ueEqMnst1Zx+T9bGqEXN--


