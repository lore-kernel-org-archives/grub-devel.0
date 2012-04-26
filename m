Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNKsF-0007Z0-WE
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2012 05:20:28 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41163)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SNKs8-0007Yq-Fw
	for grub-devel@gnu.org; Thu, 26 Apr 2012 05:20:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SNKs1-0000wh-TD
	for grub-devel@gnu.org; Thu, 26 Apr 2012 05:20:20 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:43399)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SNKs1-0000tQ-JX
	for grub-devel@gnu.org; Thu, 26 Apr 2012 05:20:13 -0400
Received: by wgbds1 with SMTP id ds1so196500wgb.30
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 02:20:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=GuGaHoBR96hMQCO54WNFzZk6F/gD4I8SMalVZ08XBNI=;
	b=EVO+BSpr2A88J2Q2fylx0UqaXRGVmzzAu4+6+OWeKUzcq9Hnlr1fWawm1ZXlwYLjD9
	GOM4RR1nTenm14C6FUobBSXPOADe5DRAwZYHEOVzm2w041tWa/cHpHv0x4VcXRPnz7r8
	wTmB4Aa4XUC3ECFOQs8IBK6A5SYBO/TNP0D0BMCr9jFPRdnimuehNOLSQKCwVS7BFP5N
	/E2iIFv2aRNmpURIMXLLa10GB3r1dwWyxmtOgxppMaszQD6tFkSnT8dUn/5Ka4XlU+XT
	+J6R5EJXPEtMva3KH90pz8CQl2FOvGvrhwl9mnWCNK4IiHjRYSogtNuLUtfl9TmEfirb
	rFeg==
Received: by 10.216.138.38 with SMTP id z38mr3707809wei.63.1335432011221;
	Thu, 26 Apr 2012 02:20:11 -0700 (PDT)
Received: from debian.x201.phnet (13-233.197-178.cust.bluewin.ch.
	[178.197.233.13])
	by mx.google.com with ESMTPS id o2sm9126683wiv.11.2012.04.26.02.20.09
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 26 Apr 2012 02:20:09 -0700 (PDT)
Message-ID: <4F99133D.9080009@gmail.com>
Date: Thu, 26 Apr 2012 11:19:57 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: Jiro SEKIBA <jir@unicus.jp>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: NILFS2 in GRUB with blocksize=1024
References: <4F984C87.8050506@gmail.com> <4F989876.2090600@gmail.com>
In-Reply-To: <4F989876.2090600@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE526738471304901E752FC53"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Thu, 26 Apr 2012 09:20:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE526738471304901E752FC53
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.04.2012 02:36, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 25.04.2012 21:12, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> Hello, with the attached script grub-fstest fails completely with
>> blocksize=3D1024 and partially with 2048. Do you have any idea why? I
>> tried to debug and my finding is that grub_nilfs2_read_checkpoint read=
s
>> garbage. pptr makes sense but it points inside a file instead of to th=
e
>> metadata. If I load the other superblock I'm able to read empty disk
>> (what's there before script starts putting files).
Image is available on request (19KiB compressed)


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE526738471304901E752FC53
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+ZE0QACgkQNak7dOguQgmx9QD/QGWZ3YfU2wfSQ9iIsEBtQEPB
/sEYvv62XRCV9Ho00nUA/1BfB3gGfCTX46fws4nmH1cbNal7nDWbxoVrVitIozCR
=EzXq
-----END PGP SIGNATURE-----

--------------enigE526738471304901E752FC53--

