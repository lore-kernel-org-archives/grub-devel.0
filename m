Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VuxVl-0001gj-VA
	for mharc-grub-devel@gnu.org; Sun, 22 Dec 2013 23:53:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52713)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VuxVc-0001gY-06
	for grub-devel@gnu.org; Sun, 22 Dec 2013 23:53:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VuxVP-0003Kv-Ep
	for grub-devel@gnu.org; Sun, 22 Dec 2013 23:52:51 -0500
Received: from mail-ee0-x233.google.com ([2a00:1450:4013:c00::233]:55714)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VuxVP-0003Kc-7k
	for grub-devel@gnu.org; Sun, 22 Dec 2013 23:52:39 -0500
Received: by mail-ee0-f51.google.com with SMTP id b15so2107745eek.38
	for <grub-devel@gnu.org>; Sun, 22 Dec 2013 20:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=D/AvMaaq+TivLoROm4zq/Vod7oIyYjDJv0D5+HblNHg=;
	b=x9k8Lxx9wjHpXEUhUaQl8WRnzy+aQCNg3dl+XbDOiaA0ZWeQ+NaZT482WIgdEfRN09
	T19GEZv8+O98Zwp2GZJamHc9iBChvQZKeuG1NUKTNQz2D8lszZRgQY0LVGy9WAvw06ra
	e5vy85ESm9js/CPoJMg1vDnpiBbIcBRNEdZ6hdDp9gkQasdO328GMIKy7mbuOEcIBUcu
	UFkPYpl6CK2/KatRgxL85PbYA7hcI3xfh5MbY4vNUsX4oIGD1AaueBdnKWp5wgJUKOTF
	k/4U6J6vvq144KJONMITvFsmZ9sVtfCVwogVsHLRGJoczAa6T3gl8HL9P/NSsYWlkNi6
	BJfg==
X-Received: by 10.14.203.6 with SMTP id e6mr17756066eeo.33.1387774358251;
	Sun, 22 Dec 2013 20:52:38 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id e43sm42053876eep.7.2013.12.22.20.52.36
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 22 Dec 2013 20:52:37 -0800 (PST)
Message-ID: <52B7C194.9030503@gmail.com>
Date: Mon, 23 Dec 2013 05:52:36 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: booting btrfs
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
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
	<20131221111833.41fca8f3@opensuse.site>
	<7F3426BB-5DD2-4EFA-811C-980BAB633797@colorremedies.com>
In-Reply-To: <7F3426BB-5DD2-4EFA-811C-980BAB633797@colorremedies.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="v73mVhv3AH38AxLqWrepXVHVGrFxKOrJP"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::233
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
X-List-Received-Date: Mon, 23 Dec 2013 04:53:00 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--v73mVhv3AH38AxLqWrepXVHVGrFxKOrJP
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.12.2013 05:45, Chris Murphy wrote:
> As for grub's part in the solution, it seems like it would need to unde=
rstand absolute paths to subvol 5, as well as relative paths to the defau=
lt subvol
> (set with the 'btrfs subvol set-default' command).
It doesn't seem to me at all that "relative" paths is a necessity and you=
 don't provide a usecase

> I think syntax wise it's simplest to use / for absolute and no-/ for re=
lative to default. What do you think?
>=20
> I still don't think it needs syntax of subvolids.=20
>=20
>=20
>> > except it is
>> > not that straightforward in current btrfs because path names are
>> > resolved relative to current root :)
> Navigation of a currently mounted subvolume, yes, I can only navigate b=
elow that point. It's no different than being in chroot, or mounting a pa=
rtition and being unable to navigate into other partitions.
This analogies all share a common crucial point: GRUB neither supports no=
r needs any of them.



--v73mVhv3AH38AxLqWrepXVHVGrFxKOrJP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlK3wZQACgkQmBXlbbo5nOvbiQEAnzRKIrEMti7xmFy6GLP7hVMb
vTMiSBod1DZv/61g5GUBAJiEQuWeS1hNCQYc27KERWypStYwRl2DhzDDpEBocvJA
=D71M
-----END PGP SIGNATURE-----

--v73mVhv3AH38AxLqWrepXVHVGrFxKOrJP--

