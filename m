Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nvrol-00028D-Jo
	for mharc-grub-devel@gnu.org; Sun, 28 Mar 2010 08:42:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nvroi-00026E-JC
	for grub-devel@gnu.org; Sun, 28 Mar 2010 08:42:12 -0400
Received: from [140.186.70.92] (port=36478 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nvrog-00024M-Qg
	for grub-devel@gnu.org; Sun, 28 Mar 2010 08:42:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nvrof-0004aQ-J5
	for grub-devel@gnu.org; Sun, 28 Mar 2010 08:42:10 -0400
Received: from mail-fx0-f224.google.com ([209.85.220.224]:35889)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nvrof-0004a6-EC
	for grub-devel@gnu.org; Sun, 28 Mar 2010 08:42:09 -0400
Received: by fxm24 with SMTP id 24so68791fxm.26
	for <grub-devel@gnu.org>; Sun, 28 Mar 2010 05:42:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=RRYbCRPdULXko6qRej4/InpweFeqcXFF56aX1nL2CIQ=;
	b=AZXmKp9kklHT0PFwCPaIxuTfKNMVmSF3lkrm+rYzn4d6BcQXsbr5qaVVDvJaVLtMQp
	4S92Mq2r4vBRG5PyS6fgP+6/VXfA958WjMSEoaEay7p8ZsnmjhGKJH/oMmiZfcHQOQui
	A5mFWjvf39ZUahXgT9BQBcvE0lJftjwdnWYxw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=ozRijP1omU6BpkQqB9LMzGx0wO2S+vG+//6ULC2h9xYxVTXo2QY5ffd74WdAtV1JpO
	+SgXt6t0bOMUzkSdNvS3xo12/PM3UNOSeyQZI0yrdeKtwCNypG3ZzYvQNRPHGue6ioYM
	xTL3+33jB9jbZT3xZlsnJqm7YGg+UbZbpSHPA=
Received: by 10.223.63.203 with SMTP id c11mr3497133fai.94.1269780127757;
	Sun, 28 Mar 2010 05:42:07 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.10.50])
	by mx.google.com with ESMTPS id z10sm6943657fka.1.2010.03.28.05.42.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 28 Mar 2010 05:42:06 -0700 (PDT)
Message-ID: <4BAF4E95.5080501@gmail.com>
Date: Sun, 28 Mar 2010 14:41:57 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA4C86E76AEBF7A33E0B9E7B8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Switching multiboot2 to tagged
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 28 Mar 2010 12:42:13 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA4C86E76AEBF7A33E0B9E7B8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. As nobody voiced any opposition to moving to tagged
multiboot it's done. Spec is available at
http://bzr.savannah.gnu.org/r/grub/branches/multiboot2/
and implementation is already in grub2 mainline (as multiboot2 command).
To the best of my knowledge all fields are properly aligned and the
whole is quite portable except "machine state" section which will have
to be rewritten for every architecture. If you're interested in seeing
multiboot2 spec on your favorite (or non-fvorite) ISA feel free to
propose ammendments.
Some of information which seems deprecated in multiboot1 wasn't carried
over to tagged version. If you disagree about their deprecation feel
free to propose ammendments. They weren't removed because of being
considered harmful but because updating them seemed like a waste of time.=

Also I'm aware that at least some people want more tags. Feel free to
propose new ones.
In short all ammendment ideas are welcome.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA4C86E76AEBF7A33E0B9E7B8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuvTp0ACgkQNak7dOguQglOyQD/UhpkNFQyyz+1Musht1Z4WbBU
lUBOi/SgToJQGwpjq0oA/1QAivlOia1UawkBeS2HBNgYKe0mPovVLJgkgsz9r8p8
=nyBI
-----END PGP SIGNATURE-----

--------------enigA4C86E76AEBF7A33E0B9E7B8--


