Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jjcJA-00060Q-KK
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2020 01:32:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37600)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1jjcJ9-0005zP-Dy
 for grub-devel@gnu.org; Fri, 12 Jun 2020 01:32:51 -0400
Received: from cyberdimension.org ([2001:910:1314:ffff::1]:55750
 helo=gnutoo.cyberdimension.org)
 by eggs.gnu.org with esmtps (TLS1.3:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1jjcJ7-0004Dm-EZ
 for grub-devel@gnu.org; Fri, 12 Jun 2020 01:32:51 -0400
Received: from gnutoo.cyberdimension.org (localhost [127.0.0.1])
 by cyberdimension.org (OpenSMTPD) with ESMTP id a676926b;
 Fri, 12 Jun 2020 05:27:55 +0000 (UTC)
Received: from primarylaptop.localdomain (localhost.localdomain [::1])
 by gnutoo.cyberdimension.org (OpenSMTPD) with ESMTP id 2542a43f;
 Fri, 12 Jun 2020 05:27:55 +0000 (UTC)
Date: Fri, 12 Jun 2020 07:30:00 +0200
From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
To: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, GNUtoo@cyberdimension.org
Subject: [PATCH] forgotten in Subject, Was:  v5 for detached headers and key
 files
Message-ID: <20200612073000.77ca1ae5@primarylaptop.localdomain>
In-Reply-To: <20200611161807.4802-1-GNUtoo@cyberdimension.org>
References: <20200611161807.4802-1-GNUtoo@cyberdimension.org>
X-Mailer: Claws Mail 3.17.5 (GTK+ 2.24.32; i686-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/4NIwEn1aQDjA41.rF1hbl5w";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Received-SPF: pass client-ip=2001:910:1314:ffff::1;
 envelope-from=GNUtoo@cyberdimension.org; helo=gnutoo.cyberdimension.org
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Fri, 12 Jun 2020 05:32:51 -0000

--Sig_/4NIwEn1aQDjA41.rF1hbl5w
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Thu, 11 Jun 2020 18:18:01 +0200
Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org> wrote:

Hi,

The patches Subject ends up like that because I forgot the PATCH in
git format-patch --subject-prefix:
> Subject: [v5][ 1/6] cryptodisk: luks: unify grub_cryptodisk_dev
> function names

Do I have to do something about it? Or should I instead leave it like
that and hope that people don't filter it out because they don't
contain [PATCH].

I'm sorry for the inconvenience.

Denis.

--Sig_/4NIwEn1aQDjA41.rF1hbl5w
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEeC+d2+Nrp/PU3kkGX138wUF34mMFAl7jEtkACgkQX138wUF3
4mNIig/9HuLcYhtEan2zLaNSEKJvFEs5PZfZHcGxgG23/c+Sx2ODLvO+pIdHNyE+
le4BLWTmFc2fA1bWL1remgFYHBJn4fdtr3VGtAxnokqCuKd8KFUxj/V12+xzIn5d
G8Pz+UyqhQ6ht5F5PEEI6Q+miYGMbf0bfl5AuuJx24VO4cWHWAZRbNfbczwxhRPc
GzkL0YdDKt22hsCdL4gsV1CLtnssAHz5bCdUh1cnKOLOmG7OU1kUk9UII114T8Qa
PN7UamkR52ULKV9gSNJv9tsRmwuSdTt9AE/QiW9LXOS6Paa8c2XRbjLThABBC0Ou
4sw4xccWfihXZhQ3XH/mNS5Q0YFIAyeQTOIS0lpMGUIb5YCC5yypsYLMSoH8+YNt
+boNmSrhfpS1kPqs0teWt/FbXcW55IPwVD81MkCURbCEIvQA2EoXbcUK+9YD3+EU
1Ec4CiHEHq8jghV3EN4TFMvGXsFV6WqAIxS+NUPi5k4EV1XHgbfU8c9WRZAlREDU
RtSESy4voa/Coda75ic144i5+cVaUnWjdfjjf5xbXQXuwyWPgQw7Dch8aTHbZ4z3
yaeTGwH5kZPC0LcuWPIhzmK7zftx+m/Aye88kJSkViY+TxstDtc1vkshR4pk+6fu
DkurYedKcrGkkSYrLNAh/fDogvTUMrs15IWjECIE/sKFUNESVkQ=
=uklC
-----END PGP SIGNATURE-----

--Sig_/4NIwEn1aQDjA41.rF1hbl5w--

