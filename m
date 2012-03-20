Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA06l-0002B9-CQ
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 10:32:19 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50125)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA06a-00028C-AF
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:32:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA06V-0008Ka-In
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:32:07 -0400
Received: from mail-ee0-f41.google.com ([74.125.83.41]:59781)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA06V-0008K3-9e
	for grub-devel@gnu.org; Tue, 20 Mar 2012 10:32:03 -0400
Received: by eeke53 with SMTP id e53so44782eek.0
	for <grub-devel@gnu.org>; Tue, 20 Mar 2012 07:32:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=pdrFjLkONee+NjRmLHpkppOQuYNNYM+YmF4T07StG/w=;
	b=OaZsJ3MZcNv1XamhDC6ErJ1PkJ4SR7TQJ8JNSM7n90Ft9jvMPPXPMwHvdNKXTQgX6g
	4GqFCp0jXxiIiISEJMzmU6k9T2knP06uDOkiKoS8mbg/cUEKHC/McyEdqRPshArDe+7Q
	o//TQNdxyqPDsYrAZyaMDAiEOHs674migw5zPs74rp+h+Oj5l/Ibh8t5d7a29SLz2yFi
	67EOrpUVF9Pcp3GXd3qP4vYVZh/EThGJCErYdRXi79yvST6YJxVcITXJjfpfKKdEktzE
	O9Ov90pLfB4/O8Wckj9iSNLIu8BAHJxqqTx8xnZSvhp5LPZ/vVtQzDSkuFBgm7AWeJtv
	3xxw==
Received: by 10.14.99.10 with SMTP id w10mr18834eef.51.1332253921048;
	Tue, 20 Mar 2012 07:32:01 -0700 (PDT)
Received: from fedora.x201.phnet (vpn-global-145-dhcp.ethz.ch.
	[129.132.211.145])
	by mx.google.com with ESMTPS id n55sm5808631eef.6.2012.03.20.07.31.59
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 20 Mar 2012 07:31:59 -0700 (PDT)
Message-ID: <4F6894D5.5060204@gmail.com>
Date: Tue, 20 Mar 2012 15:31:49 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.1) Gecko/20120216 Thunderbird/10.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Configure options questions
References: <1293880540.240707.1332252964638.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
In-Reply-To: <1293880540.240707.1332252964638.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8119F6AA2B5C7468014D6F9E"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Tue, 20 Mar 2012 14:32:17 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8119F6AA2B5C7468014D6F9E
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.03.2012 15:16, jlcenter@comcast.net wrote:
> Unfortunately, the messages scrolled by so quickly I wasn't able to see=
 which ones.  In /etc/default/grub, I had added:
>
> GRUB_PRELOAD_MODULES=3D"raid mdraid1x part_gpt btrfs"
Very unlikely.
> I think it was these.  They were added to grub.cfg by the 00_header whe=
n I ran grub-mkconfig.  Is there a way to get grub to pause on error, or =
to step through its execution at boot, so that I can capture which ones e=
xactly?
Do you have any real problem?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig8119F6AA2B5C7468014D6F9E
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9olN0ACgkQNak7dOguQglVcgEAksuDOeyq2t2HUgPiM2wgtHuR
aE7jqxW5GqqNf0haZEMA/0PfQGSpP6Dg1Gdsw50pkWMzNVU5ni8ZAtsymJ9V0+VG
=SyD1
-----END PGP SIGNATURE-----

--------------enig8119F6AA2B5C7468014D6F9E--

