Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6C0DFCDB474
	for <grub-devel@archiver.kernel.org>; Thu, 12 Oct 2023 20:50:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qr2dH-0001XF-Dv; Thu, 12 Oct 2023 16:50:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arsen@aarsen.me>) id 1qr2dG-0001X3-2r
 for grub-devel@gnu.org; Thu, 12 Oct 2023 16:50:10 -0400
Received: from mout-p-103.mailbox.org ([80.241.56.161])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <arsen@aarsen.me>) id 1qr2dE-00066U-4j
 for grub-devel@gnu.org; Thu, 12 Oct 2023 16:50:09 -0400
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4S61wl5Tkjz9sWm
 for <grub-devel@gnu.org>; Thu, 12 Oct 2023 22:49:59 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aarsen.me; s=MBO0001; 
 t=1697143799;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=hvt9h++i/OFialMXZvpnBnLkLVj1iLRLjkbq/gKwiVs=;
 b=WSLxCNodHAEst/4DxFomuQJY6Q7AJff4axpzLKgUJXQZx7M6EzV3srLyU7b2FUyFdluQ3v
 ChRvjrlPT9zEW2UGb8orM+R9tSen7lh+u7FqMSI6ZBsDvXMdpOoaYcyTE05lbuV0Zwbhvl
 t0dTvAQ83hwDIMqIcWCDCHZSbFHbILP8/V6UTr30/QhMTpErLGvljwAr3eqolbVDmhl9kt
 WHY8BXUN0rND/NT3sRjyiuPBOfbI+XtS0fKY9K/1T9pcK/PnojnGoK7/3KR9r6pSOattr9
 pLxlzivJA7xVfCTiIj+CqHL+4EC/1odyRuXZmlq/2EivJYTZTmimMrmjYytFTA==
References: <ZShUZ3lDN7pitdAs@debian>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Form feed in source code
Date: Thu, 12 Oct 2023 22:49:22 +0200
In-reply-to: <ZShUZ3lDN7pitdAs@debian>
Message-ID: <86r0lzwop6.fsf@aarsen.me>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4S61wl5Tkjz9sWm
Received-SPF: pass client-ip=80.241.56.161; envelope-from=arsen@aarsen.me;
 helo=mout-p-103.mailbox.org
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: =?utf-8?q?Arsen_Arsenovi=C4=87_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Arsen =?utf-8?Q?Arsenovi=C4=87?= <arsen@aarsen.me>
Content-Type: multipart/mixed; boundary="===============0416790724365454004=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0416790724365454004==
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha512; protocol="application/pgp-signature"

--=-=-=
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Alex,

Alejandro Colomar <alx@kernel.org> writes:

> I've just downloaded to git repository, and found that there are form
> feeds ('\f') all around the code.  Are these on purpose, or are they
> accidental?  Would you want a patch for removing them?

See the tail paragraph of
https://www.gnu.org/prep/standards/html_node/Formatting.html

Hope that helps, have a most lovely evening :-)
=2D-=20
Arsen Arsenovi=C4=87

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iOYEARYKAI4WIQT+4rPRE/wAoxYtYGFSwpQwHqLEkwUCZShb9V8UgAAAAAAuAChp
c3N1ZXItZnByQG5vdGF0aW9ucy5vcGVucGdwLmZpZnRoaG9yc2VtYW4ubmV0RkVF
MkIzRDExM0ZDMDBBMzE2MkQ2MDYxNTJDMjk0MzAxRUEyQzQ5MxAcYXJzZW5AYWFy
c2VuLm1lAAoJEFLClDAeosSTuPQA/iZXmPjdMG17GfhH/9ospP2Y5udeNKhDFHDG
WiamL0eMAP9vJYAUTU4tqv8jN/DhZJa9NVXdvpDrEkFOnHoXpQjGBw==
=xAtZ
-----END PGP SIGNATURE-----
--=-=-=--


--===============0416790724365454004==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0416790724365454004==--

