Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mNC9U-0000Nw-HE
	for mharc-grub-devel@gnu.org; Mon, 06 Sep 2021 06:47:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53752)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1mNC9Q-0000K7-RG
 for grub-devel@gnu.org; Mon, 06 Sep 2021 06:46:58 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([81.169.146.217]:25772)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1mNC9O-0008Qp-NJ
 for grub-devel@gnu.org; Mon, 06 Sep 2021 06:46:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1630925210;
 s=strato-dkim-0002; d=aepfle.de;
 h=Message-ID:Subject:To:From:Date:Cc:Date:From:Subject:Sender;
 bh=+fqqs/6bd3d3LHFC2BOSFrbU0VJIS/BhUr9Vhb0um54=;
 b=W7D/x+2fcWho69o2KNvT65CDtGFNzetEvNPFXk/sKHhywsc/VIi5e5Vl0sx7tb7JbB
 poxPbwTyO9Et12gfwG/dx03XJWFE9+dI9VIluNi82lbsFSNDhlPJxMP47BvS6XvQQKgw
 mdPRKiFraq0cr+TOSddSEdYAoiGLq7e4RyQcAUZRrUc8QoZu2HprVrrcLlJV0BTzhFak
 KFF1VRTSQkn/nKaOJmnaCqf00Z6IPIoqcauyNmWNu/4WG4NgQ3YRrK53s721wXF1EnT4
 xyGCSB9gXtqm2KaXyMM3tasehfGKQoK/X6sG79hsHM/UH1DgHrswl0G9TmLzhJac/3Km
 iwVA==
Authentication-Results: strato.com;
    dkim=none
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisF9VR6LP03sETycYLp9JiID7M/cel3Wgp97Gqyo"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 47.33.0 AUTH)
 with ESMTPSA id d02295x86AkoJcu
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate) for <grub-devel@gnu.org>;
 Mon, 6 Sep 2021 12:46:50 +0200 (CEST)
Date: Mon, 6 Sep 2021 12:46:43 +0200
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: submenu fails to see variables
Message-ID: <20210906124637.48eb8af5.olaf@aepfle.de>
X-Mailer: Claws Mail 2021.09.03 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/OCM6./_QMPWf9wI6zxvc27A";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Received-SPF: none client-ip=81.169.146.217; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Mon, 06 Sep 2021 10:46:58 -0000

--Sig_/OCM6./_QMPWf9wI6zxvc27A
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

For some reason global variables are not seen in a submenu {} section.
Does anyone happen to know why this behavior is useful?

Pseudocode:

set var=3Dval
menuentry "me" {
 set
 echo "var ${var}"
 sleep 3
}

submenu "sm" {
 set
 echo "var ${var}"
 sleep 3
}

Seen with grub 2.02 and 2.04.


Thanks,
Olaf

--Sig_/OCM6./_QMPWf9wI6zxvc27A
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmE18ZMACgkQ86SN7mm1
DoBS9A/+Mb+Ol9ZbHFaBF4OjQTfBkqyPoGgnyHlbRrHoRv+rww4L+Uzjo29UfGml
KNBMii03QxY6oXk2Nxv5eoyqgQGpnhlu79jssT+vYJX67k9UuOTmL/3geT/Kxp7r
lcYiCcSca4Io6iBu3a6xpRuQ7a8TWHNoF4eWhjUfIF/hMnl5R7ZMgQtIZPKuez2f
4Fr0ClY7qDMNEiMv2TuGhbNcWehJl7edP9lrwC5FeeohtuXgZW1r0WE3I1hB0Vqi
3iXAVnWsVYHpzkO9RgLnEhETMMVKVl7bFWv24T2CnlIugPjtruLGjbMsv4+hghrh
FuYZYFb+rdWZUoS6CQL19eveaVAzDe/HWmxNW84q53VLalSLNc9qMxwWDXPpCoGQ
enr8r/Q064up+O870zZuBjlqBe7iW/msUJRLen2EEl+WZj9DfKDN2T81eIw6BOK3
xv4McP8aga0ZT3AnaPe2WIkp5grmn+O3qCqbWeU66mymRLWwrr2rGVN8bVddN7jE
jQesCvZokdbhc8iDwQG+04s75MP1NLBfSEG0tFpH71UXOWYUxhbm4d5H+Q7RsRzt
V4yIA40f0BcbKQS4ON4EBpellZdct5McyX31pj0hAd65IrBS8xfzGqyhUiurvUud
yGIR4UclxjI7tGWSxrYFXZ2Wy5srtowjCWQL6NQFyT5w13I3PkQ=
=UtPq
-----END PGP SIGNATURE-----

--Sig_/OCM6./_QMPWf9wI6zxvc27A--

