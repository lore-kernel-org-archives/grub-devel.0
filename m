Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VarCp-0006tb-Vf
	for mharc-grub-devel@gnu.org; Mon, 28 Oct 2013 14:06:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33005)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VarCg-0006sP-6B
	for grub-devel@gnu.org; Mon, 28 Oct 2013 14:06:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VarCX-00029M-8g
	for grub-devel@gnu.org; Mon, 28 Oct 2013 14:06:14 -0400
Received: from mail-we0-x235.google.com ([2a00:1450:400c:c03::235]:37261)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VarCX-00029G-1K
	for grub-devel@gnu.org; Mon, 28 Oct 2013 14:06:05 -0400
Received: by mail-we0-f181.google.com with SMTP id t60so6924232wes.40
	for <grub-devel@gnu.org>; Mon, 28 Oct 2013 11:06:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=H6041KOJDqeIXAsjeEi1xPY7DzoC4PDUaFbbStu75DU=;
	b=b/X9UiMUQN7RlBqI8Lg7QZQarGNujNWQXtpPdAxo5ui3rbCVZiUC7xv1qCfDpftMdo
	k4ypDgJ4/zRznDoajb7c0UFTzf5Qne0Cu64PnDWCZ+lI0wpR67NhVYrSIpjhN0zOQsqy
	oobE0bHE6cVCbS7Qg192is+hI9rOgmHfZHBpH+ZWSR1++B5gKUla26xaAh3dJeJAdkS1
	zJW8yp6BMcjXOGvao+5n3Ia/Xh4OKPqMPHHrTCmSpr24aZ25b1fXFNWSgJ2H0a6KIrm0
	auCo6x4BCwbLWq99PHnJz9MAczvhuTEOBxBfe6vlPwLtnaU9bggb8omrndi+zk4n3rTM
	zFow==
X-Received: by 10.180.37.227 with SMTP id b3mr10174493wik.24.1382983564280;
	Mon, 28 Oct 2013 11:06:04 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id ft19sm975284wic.5.2013.10.28.11.06.03
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 28 Oct 2013 11:06:03 -0700 (PDT)
Message-ID: <526EA78A.6020104@gmail.com>
Date: Mon, 28 Oct 2013 19:06:02 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: "xen-devel@lists.xen.org" <xen-devel@lists.xen.org>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: Grant table version
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2OARLNJNWCHBSXIOACVDF"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::235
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
X-List-Received-Date: Mon, 28 Oct 2013 18:06:22 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2OARLNJNWCHBSXIOACVDF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I'm working on pvgrub2 and my problem is following:
When you first use grant tables you commit yourself to a particular
grant table version. GRUB has to read from disk and hence use grant
tables. By doing so it commits anything that it loads to the same version=
=2E
Would it be possible to have a hypercall to reset grant table version?
Of course, before doing such a call one would need to revoke all grants
or this call would discard all current grants.


------enig2OARLNJNWCHBSXIOACVDF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJup4oACgkQNak7dOguQgnIuAEAiDhZ1ahXIUxusyLsv3GPScbM
t0JyclgjYkAcVlrN5hoA/i5swXimOaYq8PVPrOr3uiQHZhdLlgiDr20NHYjJf4vb
=27LG
-----END PGP SIGNATURE-----

------enig2OARLNJNWCHBSXIOACVDF--

