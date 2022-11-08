Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osSiq-0000DB-ND
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2022 12:49:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arsen@aarsen.me>) id 1osSip-0000D1-G7
 for grub-devel@gnu.org; Tue, 08 Nov 2022 12:49:15 -0500
Received: from mout-p-201.mailbox.org ([2001:67c:2050:0:465::201])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <arsen@aarsen.me>) id 1osSin-0006Mt-VM
 for grub-devel@gnu.org; Tue, 08 Nov 2022 12:49:15 -0500
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4N6Fw173mTz9skw;
 Tue,  8 Nov 2022 18:49:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aarsen.me; s=MBO0001; 
 t=1667929746;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ypCsWrZ72ghihPSqoO1WP8sZexg1shOdDVJ/yajc55g=;
 b=Y9ESVN7jeWCCMSVI2eMO0cTeRoJ0pRkweGF+AJwhLYR4mtL0XKtOmrRDJGlV4DnrJGIzA1
 NU/GMOuzGAHbqSO/yrTJGU15bct5gs6xLWHsI+onEAuTlTAiYNhUTn/CSZcg8qw8HkiFnE
 n+CHKXeNsIux7J9f5Cv2v8q9yo2q9zl4C/ThXmQN7cxLctNhRNTr9CCI7blsOD2biC6fEM
 8JZU+3FYiPlpdpEfOodqSVEekgzOWSE2RS8O4vEFpBEaiJZyZOhpsIoYMuPoRv8bjGnIlv
 ByChl9epl4o1xd6KGZa2YaX6bArnBkt3382HHhF4s8w86lWAblA6dBtOo2pefA==
References: <20221107232236.3693358-1-arsen@aarsen.me>
 <20221108163004.dgoampntz2vqgedz@tomti.i.net-space.pl>
From: Arsen =?utf-8?Q?Arsenovi=C4=87?= <arsen@aarsen.me>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] grub-core: Pass -P to zpool status
Date: Tue, 08 Nov 2022 18:42:54 +0100
In-reply-to: <20221108163004.dgoampntz2vqgedz@tomti.i.net-space.pl>
Message-ID: <86bkph49rk.fsf@aarsen.me>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
X-Rspamd-Queue-Id: 4N6Fw173mTz9skw
Received-SPF: pass client-ip=2001:67c:2050:0:465::201;
 envelope-from=arsen@aarsen.me; helo=mout-p-201.mailbox.org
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
X-List-Received-Date: Tue, 08 Nov 2022 17:49:15 -0000

--=-=-=
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


Daniel Kiper <dkiper@net-space.pl> writes:
> Missing "Signed-off-by: Arsen Arsenovi=C4=87 <arsen@aarsen.me>" line.
> I can add it on your behalf if you are OK with it.

Ah, apologies, I didn't know GRUB collects signoffs.  I'll keep that in
mind for the future, and yes, go ahead and add it.

Thanks, and have a great evening!  :)
=2D-=20
Arsen Arsenovi=C4=87

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iOYEARYKAI4WIQT+4rPRE/wAoxYtYGFSwpQwHqLEkwUCY2qWj18UgAAAAAAuAChp
c3N1ZXItZnByQG5vdGF0aW9ucy5vcGVucGdwLmZpZnRoaG9yc2VtYW4ubmV0RkVF
MkIzRDExM0ZDMDBBMzE2MkQ2MDYxNTJDMjk0MzAxRUEyQzQ5MxAcYXJzZW5AYWFy
c2VuLm1lAAoJEFLClDAeosSTMLMA/2etPP7UcfXP4RCCM6rDxtPS+GIldfNpSML4
yObjfsCkAQDh2YsGG8Ts5zlbSWbcQ772PQJBU+hnu40gpo+QEJ9uCw==
=8yyN
-----END PGP SIGNATURE-----
--=-=-=--

