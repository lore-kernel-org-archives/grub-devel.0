Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p1pJE-0001Vz-5o
	for mharc-grub-devel@gnu.org; Sun, 04 Dec 2022 08:45:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p1pJC-0001Vo-8v
 for grub-devel@gnu.org; Sun, 04 Dec 2022 08:45:30 -0500
Received: from mail-4317.proton.ch ([185.70.43.17])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p1pJA-0005Z8-HA
 for grub-devel@gnu.org; Sun, 04 Dec 2022 08:45:29 -0500
Date: Sun, 04 Dec 2022 13:45:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1670161524; x=1670420724;
 bh=lz7PfUnKu5BWpctlVjQAMuPDbF9anwaOAo/z55rY7c4=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=IumTpbD4mPBDpQxEbLQK31t1DjrcJCugs12jF/z9xAgGuiwdhGYq0VpZRawjx4gHX
 vBEd/nxjEF99He5dH9Z2Dw7PqQtkNdOxbHkGgvgucZV/HZomq4TG9UKVjNaP8/sUHi
 /dlafexUeU0oHFvt0PzMlZexgZE2q6cQaQk0UCXsdaGzceKz9jkPn+hQ7DRYZKmr/Z
 MiXX9C3LAsX6QsBLwzTmicbwrNvjkN/hgK/oI72EKfGHSHe8QCT0qjaAIbb7mhZmSS
 sl5FS47quMrH/SaKo9kyhgrIyH6YauUaQ0NO0G0tZFXhsRaBDa8YifhqNATqDg0LYf
 LhysbX5AJ/XQg==
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Cc: "development@efficientek.com" <development@efficientek.com>,
 "ps@pks.im" <ps@pks.im>, "dkiper@net-space.pl" <dkiper@net-space.pl>
Subject: Re: [PATCH v9] plainmount: Support plain encryption mode
Message-ID: <CewGRikGVXAMndu5RnvoxD41Z4tQgWPwXI8iDmyoOh0h2U9wn9YBpWB9W47yQyfXCTChc8PSx8ptI9sfg_ynfSOQtruelV4bwysZgdfnl3M=@fomin.one>
In-Reply-To: <Fs7VQnJKnEhx1z52eLtBjeBOIQgil1Wria8bePH95ymrmIax9O_kioKrwjTBVNvi334dGwYDQJVKNz2zCw0l1P0Cl9gEysFsJrVxVgE9IwE=@fomin.one>
References: <Fs7VQnJKnEhx1z52eLtBjeBOIQgil1Wria8bePH95ymrmIax9O_kioKrwjTBVNvi334dGwYDQJVKNz2zCw0l1P0Cl9gEysFsJrVxVgE9IwE=@fomin.one>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.17; envelope-from=maxim@fomin.one;
 helo=mail-4317.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Sun, 04 Dec 2022 13:45:30 -0000

------- Original Message -------
On Sunday, December 4th, 2022 at 1:15 PM, Maxim Fomin <maxim@fomin.one> wro=
te:
>=20
> From 1b3ff732fd6f5390e85373cf56ebccb61c60c259 Mon Sep 17 00:00:00 2001
> From: Maxim Fomin maxim@fomin.one
>=20
> Date: Sat, 3 Dec 2022 15:15:11 +0000
> Subject: [PATCH v9] plainmount: Support plain encryption mode
>=20
> This patch adds support for plain encryption mode (plain dm-crypt) via
> new module/command named 'plainmount'.
>=20
> Signed-off-by: Maxim Fomin maxim@fomin.one
>=20
> ---
> Interdiff against v8:

Is this correct format?

Best regards,
Maxim Fomin

