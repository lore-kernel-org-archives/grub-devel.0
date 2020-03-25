Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHBjr-0000CD-AW
	for mharc-grub-devel@gnu.org; Wed, 25 Mar 2020 15:30:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55645)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jHBjo-00009C-D5
 for grub-devel@gnu.org; Wed, 25 Mar 2020 15:30:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jHBjm-0005rN-5U
 for grub-devel@gnu.org; Wed, 25 Mar 2020 15:30:52 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::7]:24245)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jHBjl-0005pD-GZ
 for grub-devel@gnu.org; Wed, 25 Mar 2020 15:30:50 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1585164646;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=v9A76dTMC2yd0hnl/cfGmo7Oq3CpPwb6XsEnpnY7Tkc=;
 b=e17Gi5D8nTBfThQ06Ag8d/oDFYYx/eDTTz0pob/hWdl5Qmw4yqYXwAaVZpDx4XcYA8
 DVt7somer100edLyJohvhKQhk8mXjBKoyIDeBdwlppOAQnmEsSnsJk7J0Z0ABeTXPELQ
 CYQ3WlU2HxEFOjvXwJBZY07Rq5hLGvrvDOOS3qha65S/s9/+bdUtyXPFvi/OA0oT+8JM
 Vi7ERcv1RVwz387lBE7AQkT5EX6jlEoi3aIGBlU1cpG3RuT7gnj073/AGKmnDQAv/B+A
 UI2SfDkM5xZnb4DBao76A/YE4FwMPYhBKyFIImtPGmGAugdu7kHErcDn77ai/jnJmCY+
 bw/g==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC44eztn93Z9OGdNZlAhh"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.1 DYNA|AUTH)
 with ESMTPSA id k0b757w2PJUjRr7
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 25 Mar 2020 20:30:45 +0100 (CET)
Date: Wed, 25 Mar 2020 20:30:38 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v1] http: return error on unhandled HTTP error responses
Message-ID: <20200325203038.0eb13c46.olaf@aepfle.de>
In-Reply-To: <20200325185547.2pknd54rlihbrf3v@tomti.i.net-space.pl>
References: <20200317185614.7506-1-olaf@aepfle.de>
 <20200325185547.2pknd54rlihbrf3v@tomti.i.net-space.pl>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/uhi9m/9r7hiWS9K93VjXpXI"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::7
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Mar 2020 19:30:53 -0000

--Sig_/uhi9m/9r7hiWS9K93VjXpXI
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Wed, 25 Mar 2020 19:55:47 +0100
schrieb Daniel Kiper <dkiper@net-space.pl>:

> Should not we do the same for 404, file not found, a few lines above?

Maybe. For some reason a 404 returns quickly, while a 400 will request the =
file 4 times. With this patch there is still some delay, but the request is=
 sent just once. I wonder what the author had in mind, where the error/stat=
e is actually supposed to be checked.

Olaf

--Sig_/uhi9m/9r7hiWS9K93VjXpXI
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl57sV4ACgkQ86SN7mm1
DoCPpQ//a8NlDu6WD6+99yY2MwbcQ4eW+E2GsZ0MNoW5ErgAbuSXoccX929LhllI
qoXwjF23w1k1yWAR+I19nyMcrqbdV70TUVoHL3o7bq0m7UNvUtgKOUwn0VtxprjG
+SgS9Ke60E5QVAx4xdOlAJTil2bnS7zfvGCVOYF/cadi5DlSFVAyjNg326bt/P/V
Buia0sMQxJ4m1wn3Nqu9kYihH+b/C0ZtgU35yL2Pf3Y7rnAEq8VivDfVjHW+dbYZ
YUuxxpENLSEI3UymdDTgX7fRtRywWIs9zHb56JYTfZrvPZFWhec0d8uYk/EUeOpE
R7nT7ftj5kzGYhwswkiYjY6NEfl+LDmCrP816YeFdnNP0Lx5x86Nsr25w+kwoUAv
EJUOrYbjQl5u3CgGmH3Jx23WbcB3ZHy1gHcHH0FQy7boGx6vMMwYCdTNGf7xMkPS
00iIaMeLZwhL6tgS50Qd8Zs+6OZSXTj+a0TwRSZiZI6/I79uINCAsa/htms0EFTm
YamNDIR/gLzlgWdkQSqUh+m7ccdWfBarPmi1NFHtk0o7Atk9XNR1U3WuAjFmENom
pr/9f4J6LERtRVDepwrIAzJ/wEAmlPCM6KL9sbIOpW9jleT9tJPerqsreznxddgg
RfcfxTLptrS4eWbZ7qOl4c5J7YsxdkuQ9rpONljDIYrq9tSvy9o=
=tsvv
-----END PGP SIGNATURE-----

--Sig_/uhi9m/9r7hiWS9K93VjXpXI--

