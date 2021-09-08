Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mNvUC-0000kH-6u
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2021 07:11:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53264)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1mNvUA-0000k5-Mx
 for grub-devel@gnu.org; Wed, 08 Sep 2021 07:11:22 -0400
Received: from mout.gmx.net ([212.227.17.22]:55853)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1mNvU6-0007ac-8o
 for grub-devel@gnu.org; Wed, 08 Sep 2021 07:11:19 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1631099468;
 bh=g2cnJSRoQEHQ4UWH4aeDms3AP4PUG6mxtnDRavJcbI0=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date;
 b=OSBpSo0TPbLYNQLZxKgpQutMeCMwyn0xwAP3wOYPISyl3zYTd0F06Bc4S+XwR+Vyi
 kANm5PuG6zonbXzeSAx/oYKxfkru9Ph/e4o9kUrOkJOTIsL+SlQ7XnjKJIttpDSpT5
 gUfC04bkgKgCA3R4kBcsVjtJCLXLvMY2hAjFkY3U=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from ts7.local ([79.222.32.79]) by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MHXBp-1mB1KP2KSf-00DXux; Wed, 08
 Sep 2021 13:11:08 +0200
From: Thomas Schmitt <scdbackup@gmx.net>
To: grub-devel@gnu.org, daniel.kiper@oracle.com, development@efficientek.com
Cc: Thomas Schmitt <scdbackup@gmx.net>
Subject: [PATCH] [PATCH] tests: Keep grub-fs-tester ziso9660 from failing for
 wrong reasons
Date: Wed,  8 Sep 2021 13:10:55 +0200
Message-Id: <20210908111055.28915-1-scdbackup@gmx.net>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ci5O7p7qjIO0p6YmTPMFbZ8LcnOGvADJSLPAb0QJXlLn3vwRAI/
 K4zF6Gqq9vHxJJnrxf7fBH/88AJ8XzCpeAiXIdI27CPUfzQ3s4zX8pyiuaNOCcUUYjzZ3iP
 iQSPv2dyv3LvbuzceNFqRkDl+Q6qVg4HMygGlqB2Jva0PhTi1jT6XdTTxkQahhMAiBjeiWZ
 AQnnQFj9efFbjfloRoTqg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:37khZEExIbg=:LhWnE1EmAjMr4XC3CFt5Cs
 a0khtWONhzZNesMtknwwfeOggrZtxb9D4inu4k/JycutqhhOsldgzMekhE7u/tO3aRELF9txL
 IizfvblwXVyDtaQGgDZrm+Pn+cMudljh7pjYelOUKlTJS4sloCp1QDRuHVTi2uPJdKz1BT9e2
 9mZk2/Kpq2uNDZXTlwJU0egABcCWiZeNmtrRc4G5IBu+mJasD72Jlt3bqiIlMNCcCo5OVazxV
 pfcuyZoRY5OHqd1w1QygN68xedZ4BpVPcjHt+A0B0h7G/3PqGXc/4EECa7SQo1N2U6D2LmWRQ
 sRWCuIW2QQ33Nm7yyaLJDYVJoEGQjupOpmWNp1AsO5riQV6nM9gE51duvC4p2jmFQ6iOF1lhO
 M9G+tldd29XQrzKEijemLlHqbP/y8vV5kExaAZBLI4RvpM0eao1eusWZElvAIhPInO1uh875U
 B8Atd/ocRiiLc5j1qqYPe+9OO+MlwleEeDAlGn3bAouKX23pdVJtszuaqf4if12XZ5MlyeEZ5
 rbdC0PQTTbzTq3m2sGZ8Yhgh7TWfRoKazOGrJ+wa8FSk51p9VWofVNAkyA63IGkFIY0fe8pQh
 dWWWva0hXYXTyNgxFhVAu6579xvCtIA9gUmyVzNkB2G/IlsnUlzUe50thYo+glCRnppkk+YEk
 28uOhc8jP9ep2WkCrDXIQBIBdI08a3b83oIEIG0fGEuKDmTuG1pNPRSuaF1mi1H9BFJ95l8gg
 9XJcxymvWR9hTb6E5LyXWhtIl0gZeQRAmIf1/3RQNW+QlAZblAlwBBIRPvmdgtcAtRDxy8xDW
 nn1SSqSkQC62u8So4OTsGiIFaHAb9W7FK1NXTtWMCvzyi4EcVJyEZrIORGfWtCS3UamHa0gOS
 hQR+f9d086aFwaP2WFEHB7Ztqy8QAYZ/u6tC3iVd77xwaSjzqI4/9eU8fYNMZDr/gjmU7ghW+
 u8ddasjAhIYgd+T48+M9nC6xo37Kin3z2zyZs+dYsVh4eQZOYW33scvqwXkwiv49vyYBLscKD
 eFLWToTf2cHBfIhyK2Ver0PgvKQE/zYkxMNKUrc/Fy2dUUxcI8YPJbsiu81rQ0kq1ITlXEbfI
 CPEMtRPBf6xgBmaMsswM7X+LM1sVu/GGzgwrn/BjimM0qgFTXDAbyFaaQ==
Received-SPF: pass client-ip=212.227.17.22; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 08 Sep 2021 11:11:23 -0000

The test for the ability to decompress zisofs encoded files is supposed
to fail due to the lack of this ability in GRUB. But it fails early with
  xorriso : FAILURE : -volid: Text too long (1650 > 32)
because "ziso9660" is not in the list of filesystems which accept at most
32 bytes in their FSLABEL. If this is fixed, the test returns false succes=
s
because the xorriso run does not produce any zisofs compressed files. A bu=
g
in xorriso causes a distracting warning about FSLABEL being too long for
Joliet. Shortcommings of Joliet cause warnings about symbolic links.

So add "ziso9660" to the 32-byte FSLABEL list. Fix the xorriso run to
produce compressed files which for now cause righteous failure of the test=
.
Remove the option to produce a Joliet filesystem tree in order to
concentrate on testing zisofs decompression.

Signed-off-by: Thomas Schmitt <scdbackup@gmx.net>
=2D--
 tests/util/grub-fs-tester.in | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
index 4f581b638..a28e07295 100644
=2D-- a/tests/util/grub-fs-tester.in
+++ b/tests/util/grub-fs-tester.in
@@ -318,7 +318,8 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSEC=
SIZE" 1); do
 		    FSLABEL=3D"grub_;/test=C3=A9=D1=82i u=F0=9F=98=81=F0=AF=A6=9D=F0=AF=
=A6=99=D0=BA=D0=B8=D1=80=D0=B8rewfceniuewruevrewnuuireurevueurnievrewfne";=
;
  	            # FS LIMITATION: afs and iso9660 label is at most 32 UTF-8 =
characters
 		x"afs" | xiso9660 | xrockridge | xrockridge_joliet\
-                     | xiso9660_1999 | xrockridge_1999 | xrockridge_jolie=
t_1999)
+		     | xiso9660_1999 | xrockridge_1999\
+		     | xrockridge_joliet_1999 | xziso9660)
 		     FSLABEL=3D"gr_;/=C3=A9=F0=AF=A6=9B=F0=AF=A6=9D=F0=9F=98=81=D0=BA=
=D0=B8=D1=80=D0=B8=D1=82 u";;
  	            # FS LIMITATION: bfs label is at most 32 UTF-8 characters
  	            # OS LIMITATION: bfs label can't contain ; or /
@@ -1024,7 +1025,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGS=
ECSIZE" 1); do
 		    (cd "$MASTER"; find . | cpio -o -H "$(echo ${fs} | sed 's@^cpio_@@'=
)" > "${FSIMAGEP}0.img" ) ;;
 		x"ziso9660")
 		    FSUUID=3D$(date -u +%Y-%m-%d-%H-%M-%S-00);
-		    xorriso -compliance rec_mtime -set_filter_r --zisofs -- -zisofs def=
ault -as mkisofs $XORRISOFS_CHARSET -iso-level 3 -graft-points -R -J -joli=
et-long -V "$FSLABEL" --modification-date=3D$(echo ${FSUUID} | sed 's/-//g=
;') -o "${FSIMAGEP}0.img"  -- -set_filter_r --zisofs -- -zisofs default -a=
dd /=3D"$MASTER" ;;
+		    xorriso -compliance rec_mtime -as mkisofs $XORRISOFS_CHARSET -iso-l=
evel 3 -graft-points -R -V "$FSLABEL" --modification-date=3D$(echo ${FSUUI=
D} | sed 's/-//g;') -o "${FSIMAGEP}0.img" -- -add /=3D"$MASTER" -- -zisofs=
 default -set_filter_r --zisofs / -- ;;
 		x"iso9660")
 		    FSUUID=3D$(date -u +%Y-%m-%d-%H-%M-%S-00);
 		    xorriso --rockridge off -compliance rec_mtime -as mkisofs $XORRISOF=
S_CHARSET -iso-level 3 -graft-points -V "$FSLABEL" --modification-date=3D$=
(echo ${FSUUID} | sed 's/-//g;') -o "${FSIMAGEP}0.img" /=3D"$MASTER"  ;;
=2D-
2.20.1


