Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S4CFR-0007Db-Cw
	for mharc-grub-devel@gnu.org; Sun, 04 Mar 2012 09:17:17 -0500
Received: from eggs.gnu.org ([208.118.235.92]:50132)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <f1r31c3r@gmail.com>) id 1S4CFP-0007DQ-CW
	for grub-devel@gnu.org; Sun, 04 Mar 2012 09:17:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <f1r31c3r@gmail.com>) id 1S4CFN-00070L-LZ
	for grub-devel@gnu.org; Sun, 04 Mar 2012 09:17:14 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:50233)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <f1r31c3r@gmail.com>) id 1S4CFN-000708-Cu
	for grub-devel@gnu.org; Sun, 04 Mar 2012 09:17:13 -0500
Received: by wgbdr1 with SMTP id dr1so1118269wgb.30
	for <grub-devel@gnu.org>; Sun, 04 Mar 2012 06:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:organization:x-mailer:mime-version
	:content-type; bh=sOaAGC53ug3HM9V6hjdwsUDQ0nuynIceCSDxQVLO+H4=;
	b=VLoYLc4xEoPnpLU43RmoaX7HCqXixrcdLpTByrdf2cBPqQKkpwbdkzolDdq5sRinEa
	J0+iFxo25ZQ5Cu5+d4UpemVR3L2cTz7IRyuPqH31npQ5TK2ezoamAS+j6AlCuLnam+ho
	V8r7kX2TVB6n9H8/Rzv3OXK0kbBC2hDbXIxGcbp45b4w5ndjla0BInnOv9z9HSKsXai4
	w6v62kZ9O/3VM4DpJpVHUtuozE9Mr7avxqyZe3fCFXZIKH6DXEi9LRP9AdQa9gkcas+u
	EpinhptJj3bxsgt+dQzMUYEB5W3Sy5bjwBrfiMFihkwr0+t8uD5QzoQIbE2BsqeRZz6C
	9xvw==
Received: by 10.180.90.225 with SMTP id bz1mr7431051wib.5.1330870630877;
	Sun, 04 Mar 2012 06:17:10 -0800 (PST)
Received: from f1r31c3r.f1r3b0x.f1r3w0rk
	(cpc14-shep11-2-0-cust225.8-3.cable.virginmedia.com. [86.24.151.226])
	by mx.google.com with ESMTPS id s8sm15045927wiz.8.2012.03.04.06.17.10
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 04 Mar 2012 06:17:10 -0800 (PST)
Date: Sun, 4 Mar 2012 14:16:52 +0000
From: Chris C <f1r31c3r@gmail.com>
To: grub-devel@gnu.org
Subject: hey all
Message-ID: <20120304141652.3ca9870b@f1r31c3r.f1r3b0x.f1r3w0rk>
Organization: CooperTronix
X-Mailer: Claws Mail 3.7.10 (GTK+ 2.24.8; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/37HySi1mWloshXxUI5YxyEn";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Sun, 04 Mar 2012 14:17:16 -0000

--Sig_/37HySi1mWloshXxUI5YxyEn
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable


Hi

I is new here and thought it would be a good idea to contribute to the
project seen as i been using grub for so long.

Not sure what the current status or idea is for setting the install
environment, eg qemu, multiboot, pc etc. There is lots of junk info
floating around the net concerning Bios GPT partitions. Some say the
bios ef02 partition needs be setup at sector 1 or it wont work, some
soy there should be a space around this partition. Others say that
gparted blats the gpt table so it wont work with bios gpt boot.=20

I have tested it on a 2tb drive in every way shape or form and as long
as the partition is made and set to ef02 grub works on it.=20

Major problem for grub >=3DV1.99 is setting the platform its to be
installed on. I dont think it can be done automatically. I set it as a
parameter, moded the grub2-install script and made it so i add
grub2-install --platform=3Dpcgpt --no-floppy /dev/xxx

Not sure if thats the best way to do it. Unfortunately i only did it
for my platform so its the only option it works for, i was just
testing it really.

I see that grub2.0beta has the platform specified under the
transform=3D"s,grub,grub2,"=20
so that sends my idea out the window lol.=20

There is no user output telling the user in anyway that there
installing in i386-qemu platform etc.

I find most aspect generally very stable indeed. Some very good work on
this version of grub. Good job

--=20

--Sig_/37HySi1mWloshXxUI5YxyEn
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iEYEARECAAYFAk9TeWEACgkQj+uNvSvCjRGkJACffXW+woGu+rRI058C35Mhuc1q
jKYAoJVHzxtIB3wX0W7lyqymXXy0Ewb0
=+Peu
-----END PGP SIGNATURE-----

--Sig_/37HySi1mWloshXxUI5YxyEn--

