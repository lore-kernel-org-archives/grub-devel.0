Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYvuS-00050Z-BE
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2013 06:43:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38418)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYvuL-0004zY-1j
	for grub-devel@gnu.org; Wed, 23 Oct 2013 06:43:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYvuF-0004ZS-NF
	for grub-devel@gnu.org; Wed, 23 Oct 2013 06:43:20 -0400
Received: from mail-ee0-x22c.google.com ([2a00:1450:4013:c00::22c]:58115)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYvuF-0004ZN-Fo
	for grub-devel@gnu.org; Wed, 23 Oct 2013 06:43:15 -0400
Received: by mail-ee0-f44.google.com with SMTP id b47so368209eek.3
	for <grub-devel@gnu.org>; Wed, 23 Oct 2013 03:43:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=r9untRTkSJAxWQbtTo2I4m2nho2OkzQuiMcEv5y4iJ0=;
	b=AQdaS/2URVNC+6+a1aMxXrl3f9ju6u+NoGohzxFb0yajOJjMuk76c836NQ2LWpYxxc
	zGpgV87kbrI5yv3JLHPsydE1mc9lCgit6ltowZJRwBkLVMsxaWeZRyLNqvfyvbn5xFJL
	ncwtZxufSqqnqUZDhHPp4BfAqRAFmxgO2aWqETTVEB+I5urM68LXxpeYObpzLe0w+0lI
	3NR0J/zPQmrPYqgflzqJOXPxJN+51viUWvrY/8B5ux7GfeKhdNBPD3SQw6XiJJHdNoP7
	vkn+m33euHsfYI+z+rbuMPLOoS9Dsrf1Ogp6htx5fEUdRvtyRkf/AO5iQHh79Ba3Y9qt
	V1fQ==
X-Received: by 10.14.48.14 with SMTP id u14mr1125411eeb.74.1382524994643;
	Wed, 23 Oct 2013 03:43:14 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id i1sm68548633eeg.0.2013.10.23.03.43.13
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 23 Oct 2013 03:43:14 -0700 (PDT)
Message-ID: <5267A840.60007@gmail.com>
Date: Wed, 23 Oct 2013 12:43:12 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: EFI and multiboot2 devlopment work for Xen
References: <20131021125756.GA3626@debian70-amd64.local.net-space.pl>
	<526599A8.9090501@gmail.com> <52663D54.2020800@gmail.com>
	<20131023070528.GQ3626@debian70-amd64.local.net-space.pl>
In-Reply-To: <20131023070528.GQ3626@debian70-amd64.local.net-space.pl>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2WBDAXFMQIRGMUUXUAEEX"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22c
Cc: The development of GNU GRUB <grub-devel@gnu.org>, keir@xen.org,
	david.woodhouse@intel.com, stefano.stabellini@eu.citrix.com,
	linux-kernel@vger.kernel.org, ross.philipson@citrix.com,
	jbeulich@suse.com, boris.ostrovsky@oracle.com,
	xen-devel@lists.xen.org, richard.l.maliszewski@intel.com,
	ian.campbell@citrix.com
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
X-List-Received-Date: Wed, 23 Oct 2013 10:43:26 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2WBDAXFMQIRGMUUXUAEEX
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.10.2013 09:05, Daniel Kiper wrote:
> Thanks. Could you send me a pointer to current multiboot2 protocol docs=
?
It's managed as "multiboot2" branch in our repo:
http://git.savannah.gnu.org/cgit/grub.git
Note: we're in process of moving from bzr to git which may cause the
link to change.


------enig2WBDAXFMQIRGMUUXUAEEX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJnqEAACgkQNak7dOguQgk5sQD/QKDCaebNrSyXzxWvkl8g0UHz
x6sOOs+liV7cmYz+34kA/0Ro4oL9hLUe9ccwgQSaf6M/Q79OEl4xfYa68ElOEgD3
=yg1b
-----END PGP SIGNATURE-----

------enig2WBDAXFMQIRGMUUXUAEEX--

