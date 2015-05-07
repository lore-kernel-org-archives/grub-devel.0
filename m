Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YqOEp-0008Mq-Mz
	for mharc-grub-devel@gnu.org; Thu, 07 May 2015 12:01:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37517)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqOEm-0008Ha-UP
	for grub-devel@gnu.org; Thu, 07 May 2015 12:01:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqOEl-0006Bm-F5
	for grub-devel@gnu.org; Thu, 07 May 2015 12:01:24 -0400
Received: from mail-wi0-x232.google.com ([2a00:1450:400c:c05::232]:37173)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqOEl-0006BG-9g
	for grub-devel@gnu.org; Thu, 07 May 2015 12:01:23 -0400
Received: by widdi4 with SMTP id di4so65538535wid.0
	for <grub-devel@gnu.org>; Thu, 07 May 2015 09:01:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=85+rH4ysnXTHxqEoAFqtBigCUwj4HiO86pHnjxKagFo=;
	b=V4qxN3eyhzq1q55BhkbUFgi6gd4TQFVxJ6jrcTuaulYdZra6GR/HkendAYuvP9qXOP
	edEPUe1zT3JaXp3R763co0czh1SWv1FSpd7DT7mmk+/sU3wZhWXEKhzUlzuh9K9vBbPi
	YM4zcD8J3oe5ehaTuCL0Z0D6yZI8o9h0JkoBEyE/lDlytW+XVPfSYHcgocrL5mQbOqWE
	Xqi97HarxkeD9XlNzY7JrCOhlFpxxVoIoxOo3TiYU4iR5Wa8gYT6CFYfUeqXpyo4Kte1
	FYkWZE8qf/f5rBdfDMdZjz7sW6v7CiWMwcmW8KjQqVQmPPsNdNyUvxNBGAPQVS4Ny2LB
	Ndqg==
X-Received: by 10.180.93.7 with SMTP id cq7mr8229762wib.24.1431014482550;
	Thu, 07 May 2015 09:01:22 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id um5sm4123621wjc.1.2015.05.07.09.01.20
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 07 May 2015 09:01:21 -0700 (PDT)
Message-ID: <554B8C51.9050207@gmail.com>
Date: Thu, 07 May 2015 18:01:21 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.6.0
MIME-Version: 1.0
To: Daniel Kiper <daniel.kiper@oracle.com>, 
	xen-devel@lists.xenproject.org, grub-devel@gnu.org
Subject: Re: [PATCH 2/5] i386/relocator: Remove unused extern
	grub_relocator64_rip_addr
References: <1422640768-28181-1-git-send-email-daniel.kiper@oracle.com>
	<1422640768-28181-3-git-send-email-daniel.kiper@oracle.com>
In-Reply-To: <1422640768-28181-3-git-send-email-daniel.kiper@oracle.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="mEHQ3EK7Xo6ebnRhCt0eBnpVstLAjR1or"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::232
Cc: jgross@suse.com, keir@xen.org, ian.campbell@citrix.com,
	andrew.cooper3@citrix.com, stefano.stabellini@eu.citrix.com,
	roy.franz@linaro.org, ning.sun@intel.com,
	david.vrabel@citrix.com, jbeulich@suse.com,
	qiaowei.ren@intel.com, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Thu, 07 May 2015 16:01:25 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--mEHQ3EK7Xo6ebnRhCt0eBnpVstLAjR1or
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Committed, thanks.


--mEHQ3EK7Xo6ebnRhCt0eBnpVstLAjR1or
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlVLjFEACgkQmBXlbbo5nOvStwD/VMkW2mYCXj5/etg3s9DKzSd9
1qDSCV90kQQ4ULuHNPMA/j3DHYVlfpoqJRhyR3Ze+IPylCxzodj7qZMLsMg68BIC
=kcRv
-----END PGP SIGNATURE-----

--mEHQ3EK7Xo6ebnRhCt0eBnpVstLAjR1or--

