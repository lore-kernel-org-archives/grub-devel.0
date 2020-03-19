Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jEqH1-0006rg-Tu
	for mharc-grub-devel@gnu.org; Thu, 19 Mar 2020 04:11:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42338)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jEqGx-0006nq-PT
 for grub-devel@gnu.org; Thu, 19 Mar 2020 04:11:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jEqGw-0003Z6-DO
 for grub-devel@gnu.org; Thu, 19 Mar 2020 04:11:23 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::4]:13570)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jEqGv-0003Ws-O8
 for grub-devel@gnu.org; Thu, 19 Mar 2020 04:11:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1584605476;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=CdncLBzwOj7xDEdyBKNILdX+qpmZzaxz6dLnW1ubPiQ=;
 b=L0O9th1dzPr5J6Krv2Afex8CXN3YvQmc7KqHa3f5NI+JiFgkNGUExZgrt3Oejy2Kae
 CGRINlyP+5aCA86SH655f5jBnC9owscLpSXKgLC5GfrFNBeuPR3Kkgo3BfVC7Fc+SBxM
 d1UY4es7OjZi3AwuNJf4kvyTeaEwxEA2nevANZdDZrh9PE7LJ9rTfAHvhUFfEd6CoKw1
 Y6K9cova18rh6QbPPEs/xZqtfk30R4y2/S1c7PrA0F4pgKpJZsX2v3CuBbJIs29r19st
 Qtwmq4KSm/klGGUbHl4EMoop5Mfvg+YQdjl+CjFvXDyly7LfMtTwMiBMrwXqkk0XFQ6e
 NcHg==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4AUztn93FPS2dyuY8lkTg=="
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.0 DYNA|AUTH)
 with ESMTPSA id u021a0w2J8BGKhU
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Thu, 19 Mar 2020 09:11:16 +0100 (CET)
Date: Thu, 19 Mar 2020 09:11:09 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v1] fix kernel cmdline corruption
Message-ID: <20200319091109.2060c54d.olaf@aepfle.de>
In-Reply-To: <20200319074828.GA3325@mazu>
References: <20200318111312.21684-1-olaf@aepfle.de>
 <20200319074828.GA3325@mazu>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/_jd/DNRXSZV6Vr.XRIqnYfC"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::4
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
X-List-Received-Date: Thu, 19 Mar 2020 08:11:25 -0000

--Sig_/_jd/DNRXSZV6Vr.XRIqnYfC
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Thu, 19 Mar 2020 15:48:28 +0800
schrieb Michael Chang <mchang@suse.com>:

> compatibilty issue.

There can not possibly be any compat issue.
Please go ahead and fix this bug.


Olaf

--Sig_/_jd/DNRXSZV6Vr.XRIqnYfC
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl5zKR0ACgkQ86SN7mm1
DoAmIA/+LVd4MWfHdvl9YUyieI0yU2Rf+rwU+P35QmNgl4C4pGnj6jHNXefxsp2Z
2HTYgYXSmCvHTysh/gUpFFGaywpeef7W/1IxCTNG4mjI3hLoUmxjZDb/Ck7QB+WW
uac5fYx5da83hTngb3oM+hgo+gwHGjPxuPaLnVSj/9m4mxgK5/t9FWLooLdchecn
hBnrUxlVzPsbCm3rfhh6U4BqIOIl6g7gDV+JEnnBwa6tZKyhwqdElcMoy2ShBOq3
0myFE4A8B5nOZXQuTCVPjBhLCAyeYAvuwhLqHiON4HbsUCJgJC0YcYIEHyavdlDc
M7Pw7ZlZ3hYOg/e6S1k96lm4IBTYRsx5IfIJnouGoUTOLeOiaCSK50oa6VUOFzOr
dq2SGgS/AcUTeMGiE/J8CzEA2mtCvojWGRkwBR1Z7kq2SVXB4DnhteRhxEND2KbR
ZeN8Mxl725WmK9Y8ZLiel5d7I61Cz5Tg3IMJkiTIHqtLfylXvHfvILznwhHAJqHL
ZsDMn+2IYRiOVSrocm5PGjxluFc7IKfYYZrtbn2Vo7fBeAc+iMUjRxORd5eaxWAI
96We+hh6qdWl8BfFlmxYPCGbRcBgHcPRSwfYr726UPskhr818XEd5DrnsfCCAMY2
sGBRsXMh4URjYRtnYfze2Az34bU8UxI81MXIm4bE8g9e+JbI86g=
=VCtG
-----END PGP SIGNATURE-----

--Sig_/_jd/DNRXSZV6Vr.XRIqnYfC--

