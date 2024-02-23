Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7B6C6C54798
	for <grub-devel@archiver.kernel.org>; Fri, 23 Feb 2024 22:31:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rde4H-0007NE-06; Fri, 23 Feb 2024 17:30:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rdd7E-0006mt-NW
 for grub-devel@gnu.org; Fri, 23 Feb 2024 16:29:58 -0500
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rdd79-0005YB-R0
 for grub-devel@gnu.org; Fri, 23 Feb 2024 16:29:55 -0500
ARC-Seal: i=1; a=rsa-sha256; t=1708723775; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=Hh8MdGWuHoBzILPH8eytzW327rVSXeno+HV92KMACxdnj6d2MGdGRH17jxe1aUNRdF
 vF0F/MEblsKD+46sqQMcMb9mzFdfRObRvCKMsbqKL72I3pKCGhO0Ew1TprkfAaFqI6CO
 gNPjP8Y4Ocum3bsz8jxWkav5tGMV+63LW8ccoy/nmuHrdGpqDFD4IfS0M8arzuPaRHa5
 telWH18VE5hZrb2uMRIDBbPzqLqlaQDY/XyxlUi4M6HVKLp8gFIat5Ezd0krnabNWMwz
 6/3AE8hiV7kLtyzeI1UccENjXBVsslGiq+z7UBbIwdIS0lLu6TBH5wzDUEx0WqwAtmll
 B7Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1708723775;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=7j7k6HObkysB0CvUoV5aAxEI/fbIY7M6NudAnbBXRUY=;
 b=fTeGB3WGiHuLkjK7kkB4ykCc0116h3XbI9Sn6dzAnYNiZ/qU/L3A8tFhrLt9xD6VF/
 44LtcSbV6F6cwwa/f8mM0H4Pc3sRP2QHLpGzASwa6KCNATZg15DaJxSE0Na2HVN5YS1s
 KkdL7fH4XYmsVTO05+v0SCveW9BKF6kf9NjVgKijvCY51qlwpWD0HnxonbzffPcElKDU
 Id4tz1EdpBh5y8MwVTa/B3+/wfC4JWaZiK2piVLRGE6MSP/n34UQsI7XUaKKNb13YOaG
 uWrJUXJU14stdXQqYNCwCAbtA5+hxuD1PT5jKYTemUdAoAl0QcTwDmuRsow2CpNWUWmI
 cPAg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1708723775;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=7j7k6HObkysB0CvUoV5aAxEI/fbIY7M6NudAnbBXRUY=;
 b=YXC/MpjcjmGybVqrz9+c+73b+X1KQehd71Nvdcud5bmeoo42ZiveOWqpW3ewbW2EvS
 1eptVqhcWzfad/AHBbpsCHtaUjJYpQdj0d9RteWhRE6YaKGC/Hb1tA8OtgwbsMtUdWPT
 iGSX3XPrkvU9JqqkMm1vGC/mq8hzgz3qhJKuVt3O5591JdA0BHRArM6tbn+rmtGDXxis
 Xg6UJmWWuuCPdTGJtKCa9inNhJrK6TsMZcLACV1w6wC7Etl/dYmyIrBKJxKWQsntUqYR
 ywJLBqB8GBBy/9MGrVvUHamcodNnJyFI1aVyX5fANHJJyJJBFwyHTdPg5QIC5yeWQXyi
 5NlA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1708723775;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=7j7k6HObkysB0CvUoV5aAxEI/fbIY7M6NudAnbBXRUY=;
 b=Ds1vQjHPy3oA/0elgPWaoV1V3KTFNt6nxxaSdTOr7CEAphVDH09ch+R3Nw8TB0fQdw
 DkpeguTNgKLlzU+JDQDw==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR5B0GIOR3sVV7O9CNMudHTkv9gywkxX9QhB6i+AQ=="
Received: from sender by smtp.strato.de (RZmta 50.0.4 AUTH)
 with ESMTPSA id Q60eb001NLTY0iQ
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Fri, 23 Feb 2024 22:29:34 +0100 (CET)
Date: Fri, 23 Feb 2024 22:29:23 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, David F
 <davidf@terabyteunlimited.com>
Subject: Re: [PATCH] efidisk: Breakup large reads into batches
Message-ID: <20240223222923.2142d980.olaf@aepfle.de>
In-Reply-To: <20240223165336.252125-1-mate.kukri@canonical.com>
References: <20240223165336.252125-1-mate.kukri@canonical.com>
X-Mailer: Claws Mail (olh) 20240213T072151.4501d00e hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.21; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5886985418833312071=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5886985418833312071==
Content-Type: multipart/signed; boundary="Sig_/AfVtukfbu8cyEpub+2uZqiT";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/AfVtukfbu8cyEpub+2uZqiT
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Fri, 23 Feb 2024 16:53:37 +0000 Mate Kukri <mate.kukri@canonical.com>:

> some UEFI envrionments

Please spell them out explicitly.


Olaf

--Sig_/AfVtukfbu8cyEpub+2uZqiT
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmXZDjMACgkQ86SN7mm1
DoD+yxAAkjoh1eoKIWzyLu30EiwP9FvMG/8jydVsm8NGKwKSppuWCnWRYPFD1+ds
pUhi4SE5fewY6wto4QuOkGEOM+f7kMXW8ErhJwifLgsK/tEem37ro04yOu2F7ZK8
aMI7N51NhC3LW5NEHEx9VaCsgB45Pxvi+S3n3u5b0ujraUzjlj+X+HYiM6/ZWNpa
ApFf/Ml+zxjnRKFuVzuI7x/tpLsjPYRIEoL24Spl+KjGjK34kT/8FZo/uqmjY18T
ieV454hgn/RvncUc5e7dT5F2MZDq6N+KuCGyNNcxIwRxtQd0PKN+0qEu972LIJus
FXSpfK1c9yFFaFaPfhRTwCr9x0Qx6P+wiTN5mRJjLHA/NkLQJ0fk3rN2yNXVhHO5
eNUpQsZEIdIBqpom1qgD0/uvGEaHffR3mQNQrY+pUooML6SBVKvVenME93qYihwj
lNiknWsAZo0CXxmDws3AkU6TSeaWHXo9F6o1duRChQET2bmojbzw/npPIYUAg2D6
VXjDqdubAtHiqDujbQh8qRhFugFDwMwagFdjuDaRF0//lADwDMIvwAwTLCAj/Jl1
DJr25Y6Is+cC6S7DFymxrS66fQqjiYa00wLTq2xJ9lBTNJNfcZIMazT9jQrcNu5C
BCVwc7lz5r1CJwgFQ6sAklJ+YGw5lxSh2F0JdTYdPT4m+ltMu0E=
=KijI
-----END PGP SIGNATURE-----

--Sig_/AfVtukfbu8cyEpub+2uZqiT--


--===============5886985418833312071==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5886985418833312071==--

