Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VZliJ-0005D5-4B
	for mharc-grub-devel@gnu.org; Fri, 25 Oct 2013 14:02:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54702)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VZliC-0005Cq-Nr
	for grub-devel@gnu.org; Fri, 25 Oct 2013 14:02:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VZli7-00037g-DD
	for grub-devel@gnu.org; Fri, 25 Oct 2013 14:02:16 -0400
Received: from mail-wg0-x236.google.com ([2a00:1450:400c:c00::236]:47845)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VZli7-00037b-5x
	for grub-devel@gnu.org; Fri, 25 Oct 2013 14:02:11 -0400
Received: by mail-wg0-f54.google.com with SMTP id c11so4110677wgh.21
	for <grub-devel@gnu.org>; Fri, 25 Oct 2013 11:02:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=+yXcTXQbYizzgSJmcpgY0GVNl75ay25HIKvgRt5Vmwg=;
	b=Kx3pJ3VxGeoXCOu721siqIFuXWpui0khlQNxfTJx7GqL1o8DUh4Y+F0kffIYfTJCfP
	/2XjMZlg04cSHBswWelQFItmVBAJLXhk0U2gdno3ZCJt7rYjpHN5YWfdDFpD0tlpe+tC
	Qt8OSFlsMCxh5siGUf0ZwadR4XR8I4Hg8g/zzq+b/x7g29K2eOl0gzP0WJzdZZyVZTZe
	sg6vcalGRILYc9Q5EVoXskyNgVHKtD1RwxWDUXge0mBtysux4OBmH/wipzV/5hUruKL/
	QtiQD9DBSmqO6vFROJRaf1ZlSz6lNaBhphkbT6tz8eEDrGcuHM736PE4XIR7vdPQOwJY
	JeAg==
X-Received: by 10.194.104.66 with SMTP id gc2mr1404602wjb.75.1382724130332;
	Fri, 25 Oct 2013 11:02:10 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id fr4sm8381675wib.0.2013.10.25.11.02.09
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 25 Oct 2013 11:02:09 -0700 (PDT)
Message-ID: <526AB221.1000604@gmail.com>
Date: Fri, 25 Oct 2013 20:02:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Experiments with git. Hold your commits for today
References: <5266467F.2060508@gmail.com> <5266C2CB.3000202@gmail.com>
	<526A96C4.8030700@isaac.cedarswampstudios.org>
	<20131025202012.23a6d6e3@opensuse.site>
In-Reply-To: <20131025202012.23a6d6e3@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2QEEVLRJSNHICCIVKSWVV"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::236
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
X-List-Received-Date: Fri, 25 Oct 2013 18:02:22 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2QEEVLRJSNHICCIVKSWVV
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.10.2013 18:20, Andrey Borzenkov wrote:
> git remote -v
phcoder@debian:20:01:34:~/grub2/git$ git remote -v
origin	phcoder@git.sv.gnu.org:/srv/git/grub.git (fetch)
origin	phcoder@git.sv.gnu.org:/srv/git/grub.git (push)



------enig2QEEVLRJSNHICCIVKSWVV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJqsiEACgkQNak7dOguQglDaAD/SB7gL9hAR5LxMd5XhjEU6jOd
SvhcnA7h3w/GVO4DvtwBAKK1r3nbzob+z3QgVLwC4CEPAvppRZsg36hGZDSKadzG
=tPBh
-----END PGP SIGNATURE-----

------enig2QEEVLRJSNHICCIVKSWVV--

