Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kphB8-0003pY-K6
	for mharc-grub-devel@gnu.org; Wed, 16 Dec 2020 19:29:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33378)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1kphB6-0003pD-VZ
 for grub-devel@gnu.org; Wed, 16 Dec 2020 19:29:56 -0500
Received: from cyberdimension.org ([80.67.179.20]:42352
 helo=gnutoo.cyberdimension.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1kphB4-0004rH-TT
 for grub-devel@gnu.org; Wed, 16 Dec 2020 19:29:56 -0500
Received: from gnutoo.cyberdimension.org (localhost [127.0.0.1])
 by cyberdimension.org (OpenSMTPD) with ESMTP id 4340e509;
 Thu, 17 Dec 2020 00:25:27 +0000 (UTC)
Received: from primarylaptop.localdomain (localhost.localdomain [::1])
 by gnutoo.cyberdimension.org (OpenSMTPD) with ESMTP id e87a7535;
 Thu, 17 Dec 2020 00:25:26 +0000 (UTC)
Date: Thu, 17 Dec 2020 01:27:35 +0100
From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
To: Glenn Washburn <development@efficientek.com>
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: v7 for detached headers and key files
Message-ID: <20201217012735.63f6b5b6@primarylaptop.localdomain>
In-Reply-To: <20201216123513.1a60315d@crass-HP-ZBook-15-G2>
References: <20201210091459.11154-1-GNUtoo@cyberdimension.org>
 <20201216123513.1a60315d@crass-HP-ZBook-15-G2>
X-Mailer: Claws Mail 3.17.8 (GTK+ 2.24.32; i686-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/l8W1iHUF7h+sxUe8XsdAiZb";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Received-SPF: pass client-ip=80.67.179.20;
 envelope-from=GNUtoo@cyberdimension.org; helo=gnutoo.cyberdimension.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 17 Dec 2020 00:29:57 -0000

--Sig_/l8W1iHUF7h+sxUe8XsdAiZb
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2020 12:35:13 -0600
Glenn Washburn <development@efficientek.com> wrote:
> Great, thanks for the update. Since Grub is currently in a feature
> freeze until the release, this won't get accepted until after.
At least, it makes it easier for someone else to pickup the patch set,
rebase it and push it if for a reason or another I don't find the time
anymore to do it.

> Also, when updating a patch series, its nice to use the
> "--cover-letter" and "--range-diff" options to git format-patch to
> show quickly what has changed since the last patch series version.
Oh nice, thanks a lot!

I didn't know "--cover-letter" for git-format-patch and I never heard
of --range-diff.=20

I was using meld and a very manual process for that that was also error
prone as you can't store individual patch files in git (the ChangeLog
is lost in that case).

I'll try to remember to check that out next time I send a new revision
of a patchset.

Denis.

--Sig_/l8W1iHUF7h+sxUe8XsdAiZb
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEeC+d2+Nrp/PU3kkGX138wUF34mMFAl/apfcACgkQX138wUF3
4mP0fw/+PoXf5pzyZQZP2BBZq/ClxSH4IBKbYHWZo5jsBd6HLAf1kaOa7m0FPK32
Z1weGzKdlR4L7jpzbjpdhLUhsGW+oiV3Za0xGQkoSCdgYfINkZR2o55i2kWANLKM
B226e8KJE83eNWab0fT8r5auNagufGKnQg/OfcpBTj9cDRUUiP0kblynVfQkK+SP
dwyTJTZ7zMoIg900wkFITdhc64usIDhwYaO7DIcuPp8GC4olTRFQJHE8Vlp8wTVP
f6vAwdjj+SdQGC2B1EssgzWjEW0VrosXrw9ZZfFq1/8Pga8B8/Y8P9oby0LiY00e
7VWghA8p6AV48n9YNuvPEvDE5dUy9cjRMdt3g1G9NQB+cb88w3qrWq+JbvElBZSr
eOyLDDjQygELk2MiDiy/mI4S7oXgOS5CyhRDAkfowu3AjIdtsF5EwGzABAuFZq8x
kj7LCvcR2ShWYzJdhkGtcsR0t1sE8AUU0s1X2h5+pXYz63Mh8AvpjFs0rMtqMUXr
adnkDEfNaKa2ntPPiaQUSFLRRL1dLX9syKJR9isrLD77AQ5/9IGQgihzEwdVcdD5
EkFIvWUVHu+B/WJFwrgETnz6htutMj1gtJHsHBBu75CpMmTdZUaCrMycNVv0biY1
iOpm5aDjH7oLn08aprNA9gjVZuXuz/AoEGVUE7hzkJ2VsQq2iJE=
=PTmn
-----END PGP SIGNATURE-----

--Sig_/l8W1iHUF7h+sxUe8XsdAiZb--

