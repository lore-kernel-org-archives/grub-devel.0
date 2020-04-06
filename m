Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLM28-0000XT-UK
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2020 03:19:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55164)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jLM26-0000Uk-1J
 for grub-devel@gnu.org; Mon, 06 Apr 2020 03:18:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jLM25-0006lm-1W
 for grub-devel@gnu.org; Mon, 06 Apr 2020 03:18:57 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::9]:13296)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jLM24-0006jk-Ce
 for grub-devel@gnu.org; Mon, 06 Apr 2020 03:18:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1586157532;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=p06Sbj9QWJkjMxdMHanf1lGgAQI5ylrJB3Op9NytCiI=;
 b=PMOB+4pOaQjY3EF28ulqA9eRjgutde03abnYrFsc7E4Nxo6wcXz/mkpRDd45sywDSb
 YffhviQ5Qpq4NPrEN9SY/lVN1DJY8XLH6pifBTxagVL8ZNCn9wKZq5QtI93bdFYt4ya3
 XHMl/shAqJd8QCdR5tBVbQwxoR+Z7nCTZeY+sKfB+49IIfUbhboqsD9o7ls7lKFzgo1q
 cxBjXqOeAKhABKUE5t2V421ORxZJKb16tiFyVKQoGG6xAV/M2C6ZRUZnz/vSlI58pSGJ
 oxBJucv6VSGAUVcQIi+O7aVUayjKSOjczh3LIxKgyXFR0S5oNMYblvivoeq0eS2oQV3q
 Hl3Q==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4AUztn93FPS2dyuYMluXQ=="
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.1 DYNA|AUTH)
 with ESMTPSA id 204e5fw367IbZz5
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Mon, 6 Apr 2020 09:18:37 +0200 (CEST)
Date: Mon, 6 Apr 2020 09:18:26 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Michael Chang <mchang@suse.com>
Cc: <grub-devel@gnu.org>, <phcoder@gmail.com>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] cmdline: pass kernel command line as verbatim
Message-ID: <20200406091826.33f65f92.olaf@aepfle.de>
In-Reply-To: <20200404053140.10296-1-mchang@suse.com>
References: <20200404053140.10296-1-mchang@suse.com>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/P+_ZO4VTJvtghQsVQfamEf3"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::9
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
X-List-Received-Date: Mon, 06 Apr 2020 07:18:59 -0000

--Sig_/P+_ZO4VTJvtghQsVQfamEf3
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Sat, 4 Apr 2020 13:31:40 +0800
schrieb Michael Chang <mchang@suse.com>:

>  7 files changed, 229 insertions(+), 2 deletions(-)

A lot of churn. It is called 'verbatim', yet it inserts extra characters in=
 the output buffer.

I'm still stunned why there is an argument about the obvious bugfix.

Good luck.

Olaf

--Sig_/P+_ZO4VTJvtghQsVQfamEf3
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl6K18IACgkQ86SN7mm1
DoBpbQ/+LnvV1G4a9pIqt//+STEHv3J6UapTyDEFzg3iFZGTdGKSq+leTwxHOr1G
EWo7ELKEqDSah/8DLYriSqjtdS0i/gFcRoDlnfZE/3DlI+0FozUwsvOk9C8leLZN
2sNRq9z3NM2FtzcBkHsB5igWYD5uzPoOmLLwm/AkR3O/7+yWQJ781OJ9ZoqkQEP6
41FRgm37J7psHstjm7ZpgLdoEt9c4WFLOpUCiFnYoUI2JDUg52/De//+6gWkxyBc
a8FyuRR+akpcbmg8CJ768EDmUhcgvokrH7MZvr+HfZ+bw3d6JOW2hULetGijgf1g
SlU+75aiX4jOJAEfnhRozHkxFrR3Pj6TKI/aQ8F/JemeXqPpEHaJmNgnVoE6iG5J
cbDCi1yGBiG+ZqnVTwpBENd9Sc0ChMpPt2CogpabdBDAf/Cc5yRuGy/ywEGqFoB2
84BpKF5vilQSpNcScO4pRBkWqnK/Jul9N1JUdk2c7jtTI415FTV546+Z0J7+Wzm4
crOMNuNTuBK92rXlxGyFF8muW5QInGyt7A7Kl1JgLfRiaQYsplgSNLtiOnEnaCi+
ZAg6Ziasi2GhG52JxVMnFQH+7Zkciln2e+cZPc7rhZ0M+m/vhiDvYDnFXZm9k6fD
9Mjo2Un0F5T6/WDgXn0W9He624dgRDVZw0CoBun0GqIW0W8RynE=
=95n3
-----END PGP SIGNATURE-----

--Sig_/P+_ZO4VTJvtghQsVQfamEf3--

