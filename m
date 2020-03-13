Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jClAn-0002RE-EC
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 10:20:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42777)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jClAk-0002R3-4S
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:20:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jClAj-0003o8-3f
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:20:21 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::10]:11849)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jClAi-0003bV-ER
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:20:21 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1584109218;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=W1rTaPtAxqYnAgIbvcm1bC1tFlXwANwkPZa6dwh+xAk=;
 b=U63Cwwk/8tBLqsomJiZzxKkeFLnUbcQaYJq6N8TcLjiozgTg5kfQl09vghsX9/WtPm
 F1QGJqTM1cgaLWT4OhfBrPUBkPKxa3lPiCF7pJbPHlVNDQZIQuK04E83p/TXabWrXayJ
 mEdSNnfkMH1OBKm6K332zoDkWGlH9nfqs/ozooCmvQMpax+DFY+dkHj2RpUQkYOaZjNf
 MlDpOgglBBh+cXfHtLLST1of527shDPhqdu5h8WikPvC6//qpTD8N6u2VS2G8b1VbYu0
 Vwvt/mjVgfw8PHAYWxv7qMamR9SodcyQqg+446MuUb3rvT1OkTk/JVHeRNJyvSfZMacL
 Vfaw==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC44eztn93Z9OGdNZlwIP8Q=="
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.0 SBL|AUTH)
 with ESMTPSA id u021a0w2DEKGyIG
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Fri, 13 Mar 2020 15:20:16 +0100 (CET)
Date: Fri, 13 Mar 2020 15:20:08 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: avoiding quotes in kernel cmdline
Message-ID: <20200313152008.52bd938c.olaf@aepfle.de>
In-Reply-To: <20200313140757.jsdm4c66ag6pozir@tomti.i.net-space.pl>
References: <20200313120250.7d0eb886.olaf@aepfle.de>
 <20200313115932.4dgu3plhwdovmy7r@tomti.i.net-space.pl>
 <20200313133212.0671603c.olaf@aepfle.de>
 <20200313140757.jsdm4c66ag6pozir@tomti.i.net-space.pl>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/fXVdt6gs2rZlaXkWQ6YKc7f"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::10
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
X-List-Received-Date: Fri, 13 Mar 2020 14:20:24 -0000

--Sig_/fXVdt6gs2rZlaXkWQ6YKc7f
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Fri, 13 Mar 2020 15:07:57 +0100
schrieb Daniel Kiper <dkiper@net-space.pl>:

>  Anyway, could you check what is going on and prepare a patch if needed?

Sure I can wipe the offending lines from grub_create_loader_cmdline().
The question is rather what the purpose of the new code added in =20
25953e10553dad2e378541a68686fc094603ec54 is.

Olaf

--Sig_/fXVdt6gs2rZlaXkWQ6YKc7f
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl5rlpgACgkQ86SN7mm1
DoAW6g/+Lh5DHakNlkDBRjTFrhLfgHwMnAOx5y9QDayA7RigOmG6n2Q6+szida2m
ajPW8cGqGHiviL3cBdPobmoWq8ro5X+i+7w4ZNNgv4FCA8OfjkW2CtxPZjoIraxK
FK6K6XOLRuczJnRDyHrOnj3sRNwq8oArGdxdeOh+7qOVuoJ797dAwVkaV1Y6LkX8
4TWgLRbCRlSkf0wG9m/3L1uPLgs4Fij2yVy5bLw04m/Ah+OsJ/ZuaVi73ZbEPqH7
1VSAjnOWX4kzS2ZeEeu3a64W9MfJYzf/TD2ZadO4bcMA0d/v+KD2755T/zojI6BP
LIoKLAcxvdrfJGnIEL5KJqja+doP0dsPJTk6GSw3kxbH9KFjmne/rYtNY/h0H+q+
d+NmwmnVRHCRHPLuaixRV4/oGn1uDAm3nA/5GZrkWqLrvFFt4FJz0vy+20SMNkN6
R2aJH1F9PfDtt0BuXg10XMRpdV6wDmw17QfN7NAKiS66EFJ+k+SsR0a+ZtdAW0hc
I/zU9CC7AeqNqdkyzV+D9WraNO5ZLzY6YHtwBgPxo9+ofjA9QBM+2aeZPBvVb7Lw
uEd9Y35XT67FhHTXGPjAZoi6Er26zTar0lZiUvc9HJbz1GA228VSHuxXgETQLfT/
lkmHsKKqhgTMrlO4M5VgJciBSSOk+nFpEcyICJMuTkw9WvhSjAA=
=X3Kf
-----END PGP SIGNATURE-----

--Sig_/fXVdt6gs2rZlaXkWQ6YKc7f--

