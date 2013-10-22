Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYemk-0003Cp-Se
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2013 12:26:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39574)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYema-00039r-Qr
	for grub-devel@gnu.org; Tue, 22 Oct 2013 12:26:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYemO-0006qG-Qu
	for grub-devel@gnu.org; Tue, 22 Oct 2013 12:26:12 -0400
Received: from mail-ee0-x22d.google.com ([2a00:1450:4013:c00::22d]:34821)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYemO-0006q9-K0
	for grub-devel@gnu.org; Tue, 22 Oct 2013 12:26:00 -0400
Received: by mail-ee0-f45.google.com with SMTP id c50so4598748eek.32
	for <grub-devel@gnu.org>; Tue, 22 Oct 2013 09:25:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=7eV0hF17FQRkAXXOgPgcfKk5zbZdCQX6OmnxurPMidA=;
	b=qzHyn1Jrz2+gltQF/W4f0OU63XRx2cLF4t/CnWuVMrA7twNZP5f1rEN6TKc+z4Bi4c
	pWuo/Jt23fN/gMHruJIWX394/F4B/qanlBTzw0LZ33V+oc5aPNfbgUwHWw0ggO9jlP7m
	3lO6GbGpYxKJgmQXmvwRABMqcgjSt7vA05/GDL0XbOuZ1r8I/VA4wpAEowd2TFd2jxZy
	rORE03w61nMgkoSjSdD0Hk2iXTgL5fKT+VKIqGdybCG3fF2P544NkzXbuVOLPEa1BCiF
	cU/9xJ36EUbkv9p8NzCnTBe1fe/5jIhWGWssiQFAdk/mTJYZP8ntdCVTnM+eIJRbpu6w
	IKkQ==
X-Received: by 10.14.98.194 with SMTP id v42mr3368978eef.76.1382459159844;
	Tue, 22 Oct 2013 09:25:59 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id s3sm58689243eeo.3.2013.10.22.09.25.58
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 22 Oct 2013 09:25:59 -0700 (PDT)
Message-ID: <5266A716.6030908@gmail.com>
Date: Tue, 22 Oct 2013 18:25:58 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: EFI and multiboot2 devlopment work for Xen
References: <5266620602000078000FCA48@nat28.tlf.novell.com>
	<1382435127.1657.70.camel@hastur.hellion.org.uk>
	<526668A502000078000FCA7B@nat28.tlf.novell.com>
	<20131022134252.GA27302@phenom.dumpdata.com>
	<20131022144309.GA18547@phenom.dumpdata.com>
	<1382455537.8512.11.camel@shinybook.infradead.org>
	<20131022153258.GA12260@srcf.ucam.org>
	<1382456560.8512.24.camel@shinybook.infradead.org>
	<20131022160146.GH3626@debian70-amd64.local.net-space.pl>
	<1382458083.18283.34.camel@hastur.hellion.org.uk>
	<20131022161444.GJ3626@debian70-amd64.local.net-space.pl>
In-Reply-To: <20131022161444.GJ3626@debian70-amd64.local.net-space.pl>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2RUPVQVHDRIAXQILGQVTU"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22d
Cc: Matthew Garrett <mjg59@srcf.ucam.org>, "keir@xen.org" <keir@xen.org>,
	Ian Campbell <ian.campbell@citrix.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	Jan Beulich <JBeulich@suse.com>,
	"ross.philipson@citrix.com" <ross.philipson@citrix.com>,
	"Maliszewski, Richard L" <richard.l.maliszewski@intel.com>,
	"boris.ostrovsky@oracle.com" <boris.ostrovsky@oracle.com>,
	"Woodhouse, David" <david.woodhouse@intel.com>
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
X-List-Received-Date: Tue, 22 Oct 2013 16:26:21 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2RUPVQVHDRIAXQILGQVTU
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 22.10.2013 18:14, Daniel Kiper wrote:
>> > Are you (going to be) in Edinburgh? Matthew was just explaining a bu=
nch
>> > of this stuff to me, it might be useful for you to get it from the
>> > horses mouth instead of laundered through my brain (which is a bit
>> > addled afterwards ;-)).
What and when happens in Edinburgh? It's close enough to me and I might
be able to free myself if it's for collaboration with xen. I'd also like
to discuss grant tables version issue for pvgrub2 (which is almost ready)=



------enig2RUPVQVHDRIAXQILGQVTU
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJmpxYACgkQNak7dOguQgkhLAD9GLxEfZDSCx4qU0+3CjUZZdNw
KQ18lS8BEFpwc53n7LYA/jzCyRQfTzW2Jrc+P24vlKq6bvRwiLgxrAK39W8iArhq
=YXoY
-----END PGP SIGNATURE-----

------enig2RUPVQVHDRIAXQILGQVTU--

