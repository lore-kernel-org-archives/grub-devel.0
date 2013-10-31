Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VbxZt-0001Gw-E3
	for mharc-grub-devel@gnu.org; Thu, 31 Oct 2013 15:06:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35917)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VbxZj-0001Fs-Ku
	for grub-devel@gnu.org; Thu, 31 Oct 2013 15:06:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VbxZb-0002GJ-87
	for grub-devel@gnu.org; Thu, 31 Oct 2013 15:06:35 -0400
Received: from mail-ee0-x235.google.com ([2a00:1450:4013:c00::235]:35716)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VbxZa-0002GC-RJ
	for grub-devel@gnu.org; Thu, 31 Oct 2013 15:06:27 -0400
Received: by mail-ee0-f53.google.com with SMTP id e51so1559144eek.26
	for <grub-devel@gnu.org>; Thu, 31 Oct 2013 12:06:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=v8H4mtMeAiaN52BAusGuRIvyJuaEfJVw1leUFCTegFA=;
	b=l81nAwJwIzuj8//LlCMRWT8qo5JGy1cPC1kbK62kmDsA/bvxn6H8tJtHDiw6rTAbc9
	ehjVwmHvtb9f+S0FoyFayTODlpp5rpr2NUgdfsoZ+YhvCB4F5iTSMrGPhzaEG9zLMdFh
	a8QoMP05q2Z3cxFhLWO98NYIETSUr1ypsDoWfnEg9HlNoPOx2DjXRy3LZNIv5i9txD+k
	jV5QgMrw7ESlovRZcnvDkURknkHDuYT/30xYQVxNZ6jJr/qehhOinfwRyEdC/wz5Q6fm
	Heesdx/pYaXBX6DYtViDkEG6d5i92HV3dk8FDcY/Gjgl9no+JmSnRKvmnJQYn4El5Tjy
	WTkw==
X-Received: by 10.15.24.68 with SMTP id i44mr1608949eeu.87.1383246385541;
	Thu, 31 Oct 2013 12:06:25 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id b42sm12215279eem.9.2013.10.31.12.06.24
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 31 Oct 2013 12:06:24 -0700 (PDT)
Message-ID: <5272AA2F.9090307@gmail.com>
Date: Thu, 31 Oct 2013 20:06:23 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTskuvM_-jYXgr=Biu4VRApHmsaaAjeMo5ZR-XMdN4Qrge8Q@mail.gmail.com>
In-Reply-To: <CAPSTskuvM_-jYXgr=Biu4VRApHmsaaAjeMo5ZR-XMdN4Qrge8Q@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2DMLTRBRWAEGDSMUQJTQH"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::235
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
X-List-Received-Date: Thu, 31 Oct 2013 19:06:44 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2DMLTRBRWAEGDSMUQJTQH
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 31.10.2013 11:37, Beeblebrox wrote:
> cc1: warnings being treated as errors
> grub_script.yy.c: In function 'yy_scan_bytes':
> grub_script.yy.c:2298: warning: comparison between signed and unsigned
> gmake[2]: *** [libgrubmods_a-grub_script.yy.o] Error 1
Buggy flex needs --disable-werror.


------enig2DMLTRBRWAEGDSMUQJTQH
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJyqi8ACgkQNak7dOguQgkZ+QEArNOZaUJL8kfn/UEpkTXCTvXO
KUp4ylisozP9FbKvi8gA/3/C226OFGqTdmTJi993oSuXWfA0eGiay24D9a/+h4uw
=H2+p
-----END PGP SIGNATURE-----

------enig2DMLTRBRWAEGDSMUQJTQH--

