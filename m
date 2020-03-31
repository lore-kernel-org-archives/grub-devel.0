Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jJHHN-0000ea-Jw
	for mharc-grub-devel@gnu.org; Tue, 31 Mar 2020 09:50:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45665)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jJHHJ-0000aR-Kx
 for grub-devel@gnu.org; Tue, 31 Mar 2020 09:50:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jJHHI-0002l7-Di
 for grub-devel@gnu.org; Tue, 31 Mar 2020 09:50:05 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::8]:15733)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jJHHH-0002hq-Nu
 for grub-devel@gnu.org; Tue, 31 Mar 2020 09:50:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1585662599;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=NBKDwDg9FbsFH8gzf5olmPiMTtTKgqfNsI5YNzGuHVQ=;
 b=f+B9DmoppbrCRlhox4UOs3aicl62CDbuN6I/wZm77evvmOf1Hpy76UFr4+XysZdCKu
 HMlSl7IwkdtThDfcuQy5iQrl9GH9JfMGnnEFzv+4QWRhGyWwQeZV5/d1uNzRegtMDHPA
 pT6jvF8O0LUOtpntUW17SkM/Zw6dkuW9iEV6Fp8FBX4UXVzrSc5PmQx/6+kfr6HMlvmU
 O1kGZszwWgJPevmWvPqGvm7IyfHOj8unxSWU1lH0gu+8Chu5lOn/NuUb+JfMsDRkdNO3
 CqzJs4CAhzb36UfJZ/lOtwT06UmQvSPn6C3lG98BP0Yb92t1fDHlv66PLmbD0+HJpWW8
 J0bw==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4AUztn93FPS2dyuZssK"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.1 DYNA|AUTH)
 with ESMTPSA id 204e5fw2VDnwHFn
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Tue, 31 Mar 2020 15:49:58 +0200 (CEST)
Date: Tue, 31 Mar 2020 15:49:44 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Michael Chang <mchang@suse.com>, The development of GNU GRUB
 <grub-devel@gnu.org>, phcoder@gmail.com
Subject: Re: [PATCH v1] fix kernel cmdline corruption
Message-ID: <20200331154944.5209ecb7.olaf@aepfle.de>
In-Reply-To: <20200331133354.m2sys2ozuc6uxwsg@tomti.i.net-space.pl>
References: <20200318111312.21684-1-olaf@aepfle.de>
 <20200319074828.GA3325@mazu>
 <20200326213301.rkjeb3ljdlaywgmd@tomti.i.net-space.pl>
 <20200330090442.GC6065@mercury>
 <20200331133354.m2sys2ozuc6uxwsg@tomti.i.net-space.pl>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_//MgF+3xx.WXF5vuhHK26fjz"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::8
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
X-List-Received-Date: Tue, 31 Mar 2020 13:50:07 -0000

--Sig_//MgF+3xx.WXF5vuhHK26fjz
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Tue, 31 Mar 2020 15:33:54 +0200
schrieb Daniel Kiper <dkiper@net-space.pl>:

> the patch cannot change the default

Come on, this is obvious data corruption.
Noone would want to opt-in into data corruption.
Noone has shown a usecase for that odd commit from 2011.

Apply the patch and be done with it.

Olaf

--Sig_//MgF+3xx.WXF5vuhHK26fjz
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl6DSngACgkQ86SN7mm1
DoBKsBAApc0TSifHAuh5AHY67cFm12MTp6XYP7PwmvwfTMQGJQTuXneAmoQtDAaN
nA9OXwyc3OgX1TZRlRCYOBokBSVKxwTyp3V9wGH7TgsfElwg/SF6ehIVEBlm9LBy
UncI9YQh+hV+6OA2c4N09dfyyEIZQCSw/aF7oOmMVIOn448AEiSqnf26BMO93nS1
thcD4tlG5YpyGHlObllgxnIl4SK5+FiCsr3nrqsj8CbNU+XcjuUtQoZEgL1M+bkg
/s9nMdl/GdzsXSw8dh3dt/YZaLC599o1dStNazYuJ4HmOl29/kIdrQ6yVvKJXvlH
yifX92noHK1bE+zSObf2525VwdDwSuF8DVLrSCwBvZF/3MYlGeXym3ycWQ2yJNbG
zo0vvcEEbtiBQrsURAW5977OQZdKmSC6M21iSAdtqFnejQTmQqkg18esgkbwcezh
i/8NIBNcelwqyY7RErr0mmrDrx15Sqf7Ff72z941aiodzQO2FJLbs7QlwOxo7cag
A/AvDPrNLOG/ltkgR7jg67ymKIk5SdcUoQjthl1d0nwG4nQjzxl07PZ3fycMHzSv
kH4jDt3fbZvwXtMHonmJSA13N5L7cDi/0cu8K5pcYtoInvI5ZCGojPB15TOUTFMy
Zuo9MyYnRBjs1XCMBfNxMMr9WmVsj82ibUn9V+f0bIj3fqHGQN4=
=FJ4L
-----END PGP SIGNATURE-----

--Sig_//MgF+3xx.WXF5vuhHK26fjz--

