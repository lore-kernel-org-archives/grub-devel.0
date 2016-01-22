Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aMbIJ-0007B4-BJ
	for mharc-grub-devel@gnu.org; Fri, 22 Jan 2016 07:58:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34799)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aMbIH-00078G-GA
	for grub-devel@gnu.org; Fri, 22 Jan 2016 07:58:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aMbIG-0002z6-5c
	for grub-devel@gnu.org; Fri, 22 Jan 2016 07:58:25 -0500
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:33249)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aMbIF-0002yz-R1
	for grub-devel@gnu.org; Fri, 22 Jan 2016 07:58:24 -0500
Received: by mail-wm0-x22e.google.com with SMTP id 123so13742892wmz.0
	for <grub-devel@gnu.org>; Fri, 22 Jan 2016 04:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=UKkiIEZe8zJiziRDHOURAyg5aDmsQbDOr7GCwnd4XVQ=;
	b=FnhQSNautXdjZi/AJ51KpeA5/+CWoebXdXvDjeZGIdgKcZfb558T5AEibqX7lquV7l
	x4Xo7I65FXIiIpMLnebnhYTgBWNJ9JCZS30BqwR2FuNup+66Z9KuE3HwBt4f3u31xcic
	7GV1D76VfTml1Pt5HWm2lrxVlgzgLtc8VOZQzGX4B8YGvCyE1wuZt3TppFz3V/JBPYYk
	cEWoiJKt3mgBpXJg4np0VGlgjBBZcMRE+qNTOtDsD9HWcBECFzTnNtQjFXFJTZowT66O
	sL1zfuGZjoyqy48Gpr01LX7FgMIKla+yJAfJqbNF8ngJCouTBJtin4oPoToIOSYTvaYY
	BtMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type;
	bh=UKkiIEZe8zJiziRDHOURAyg5aDmsQbDOr7GCwnd4XVQ=;
	b=kJrlee04GjqHiAQ/zQ1B2XDIG57+CkPCUesckCNvNsiXpcaLNoqQbdsQ/Oeq96zrKq
	+5BFwr71wdYKL0eTLj/fhALLRACyRdpJ4lEyx3Q0+CupoYtv0b82g0+kvFp1/d+W+Bpm
	mymVbiisIg82YAi3pqa/048DzNLctR69u5fpaUt3j8R6USO5ZeaN6xgKUhECIGh1k3Cy
	JuFA+qxWZ0BhO6BtFuWBpYvTOlo396HvjA5iO3LbZ7kP0hikreJ+maCH8dEPd6FAczuo
	0KGjbZCpChfL6M80X61Ea+11LiVGAPBw8r9i9HvfsMK6131bBp95MrHmd9svi0CUzNkE
	3tfg==
X-Gm-Message-State: AG10YOSdrFg4hS+4hh/BoZnVP43O/davooKYyZ2B0r60PrmLHwGAuzp6yNeug2D1f1YELg==
X-Received: by 10.28.11.77 with SMTP id 74mr3661549wml.36.1453467503139;
	Fri, 22 Jan 2016 04:58:23 -0800 (PST)
Received: from ?IPv6:2a02:120b:2c41:63f0:a2a8:cdff:fe64:b3b5?
	([2a02:120b:2c41:63f0:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	ei9sm5825954wjd.40.2016.01.22.04.58.21 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 22 Jan 2016 04:58:22 -0800 (PST)
Subject: Re: PV-Grub2 works here but doesnt work their...
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <em8035b73b-6c6b-4805-ae95-1c9f9ed4f944@ndc-wkst-2>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56A2276D.3020208@gmail.com>
Date: Fri, 22 Jan 2016 13:58:21 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.5.0
MIME-Version: 1.0
In-Reply-To: <em8035b73b-6c6b-4805-ae95-1c9f9ed4f944@ndc-wkst-2>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="wPeXJh8v2H4L72sVe7PmjnDqKxlORTohU"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Fri, 22 Jan 2016 12:58:26 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--wPeXJh8v2H4L72sVe7PmjnDqKxlORTohU
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 10.09.2015 20:46, Shaun Reitan wrote:
> I posted this to the Xen Mailing Lists too but figured i should post
> here as well.=20
> =20
> We are experiencing a odd issue after we built grub2 support.  The imag=
e
> we built works fine on some hosts and then just hangs on others.
> =20
> I built grub2 as follows...
> -------------
> git clone http://git.savannah.gnu.org/cgit/grub.git
> cd  grub
> wget http://prgmr.com/~srn/grub2/xen-linux16.patch
> patch -p1 < xen-linux16.patch
> ./autogen.sh
> ./configure --target=3Dx86_64 --with-platform=3Dxen --prefix=3D/opt/gru=
b2
> make
> make install
> export PATH=3D/opt/grub2/bin:/opt/grub2/sbin:$PATH
> =20
> Next I built the image as follows...
> ---------------
> cat > grub-bootstrap.cfg << EOF
> normal (memdisk)/grub.cfg
> EOF
> cat > grub.cfg << EOF
> for grubcfg in /boot/grub2/grub.cfg /boot/grub2/grub2.cfg
> /boot/grub/grub2.cfg /boot/grub/grub.cfg /grub2/grub2.cfg /grub/grub.cf=
g
> /etc/grub2.cfg /etc/grub.cfg ; do
>    if search -s -f $grubcfg ; then
>       echo "Reading (${root}$grubcfg"
>       configfile $grubcfg
>    fi
> done
> EOF
> tar cf memdisk.tar grub.cfg
> /opt/grub2/bin/grub-mkimage -O x86_64-xen -c grub-bootstrap.cfg -m
> memdisk.tar -o grub2-x86_64 /opt/grub2/lib/grub/x86_64-xen/*.mod
> =20
> This works fine on some of our hosts, but then just seams to hang on
> others.  When starting the guest i see the following...
> =20
> [root@devhostxxx ~]# xm create -c /home/username/vs.config
> Using config file "/home/username/vs.config".
> Started domain username (id=3D34)
>                                  [root@devhostxxx ~]#
> =20
> Then it just hangs from their.
> =20
Are you able to add echo's along the way and look at xen console?
> These hosts are CentOS 6 using the CentOS-Xen RPMS. Hosts are running
> Xen version 4.4.1-8el6 and still using xend with xm commands
> =20
> =20
> Any idea what may be going on here? Or how i should go about debugging
> this issue?
> =20
> --
> Shaun
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--wPeXJh8v2H4L72sVe7PmjnDqKxlORTohU
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlaiJ20ACgkQmBXlbbo5nOtMlAEAiQ8cwgMV92Ftd9dM7RQneqWo
7i00lc9a1iqYSFZVP5gA/Aid9Yt1eXqLYt6CGMkTWHVi3NvtfYzFcM1Opd2Fr4up
=irlS
-----END PGP SIGNATURE-----

--wPeXJh8v2H4L72sVe7PmjnDqKxlORTohU--

