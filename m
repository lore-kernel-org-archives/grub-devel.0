Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pZad2-0003dc-FE
	for mharc-grub-devel@gnu.org; Tue, 07 Mar 2023 11:57:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pZad1-0003bw-80
 for grub-devel@gnu.org; Tue, 07 Mar 2023 11:57:31 -0500
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pZacz-0001qC-Cq
 for grub-devel@gnu.org; Tue, 07 Mar 2023 11:57:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net; s=s31663417;
 t=1678208243; i=scdbackup@gmx.net;
 bh=NEMDMqQ9Iq7R4LI2PVGCLFSINF56MtsNZtnlG2SRu08=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:In-Reply-To:References;
 b=rnIfc0TMSLobqngZaPUJK0spcVVsmqL2C/KkrmauB+qI5b3Zy4jOQSnuUb5bXtSR/
 UcX0B8MJtSbejI9DpWYkpzJ6KOdBs5q5YK+7EW9R8KQIFRQwqSt1t1FSmX//5HGnDX
 MMs9YcILfCOsNPx6VBENdl8Xg+6HeMHqun7PPVpu3SPWENZSSilDBQA62urh7hhQa2
 o0srjzPHf9YZYjpb8T0E9+u5F8E3Ex3TD3MPb8ILNbEQofN+WPVeM29e9qD5HRc7un
 3xuYoYuUtjLBfj8iXqYTgD38YG7dkvEkigksu7M3Q/yRcGN4cZviOqt068Hyek2szF
 LS6yWoT+QWd8A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from ts7.local ([84.179.243.254]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MD9XF-1pi54M29Gj-0096hM; Tue, 07
 Mar 2023 17:57:23 +0100
From: Thomas Schmitt <scdbackup@gmx.net>
To: grub-devel@gnu.org,
	development@efficientek.com,
	lidong.chen@oracle.com
Cc: Thomas Schmitt <scdbackup@gmx.net>
Subject: [PATCH 2/2] tests: Add test for iso9660 delayed CE hop
Date: Tue,  7 Mar 2023 17:56:51 +0100
Message-Id: <20230307165651.733429-3-scdbackup@gmx.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20230307165651.733429-1-scdbackup@gmx.net>
References: <20230307165651.733429-1-scdbackup@gmx.net>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:cM/ug6IIKcvJc3LRMAW/afjUKiCulytPmp4Iu2CRxgLhl+2vtAO
 J5by7nsQ7EbMUXYm8FqShI68gMSr/3k20TyY84u8j3MHeTNSCeRh2emH2qzBX908kRbGxN/
 SWxqF5zqTt6hlpcQlxMbcB80cezLwy3NW682ZhLjQ8zPcd9/6F0qQ1XeidZe3XrCy8RdrIZ
 sjva5Smv7IwcGFQLjEHqA==
UI-OutboundReport: notjunk:1;M01:P0:xwjYVhcuxvA=;pHU/vWy3PoO0X256KjptNwmqhlL
 Lt/NbxRvFj/xJt+hKw2gitCzZBTOoO82sq76iLQzcBJSs8lG4Pk8Fj+09Wv0izzPe3IaTQfzj
 Ys2yRkA6aBYXGzZsa1qU37K5k/uzl+P3jtzTd/mQAuccd4ZWI2aboz09jV6CAj0ddc0zWZ+OG
 flkPr1bWzLlHxQHihFitcEFEgkeIbXQF87jGtxzNs2ILmuukZ+yz/5YLuFsSO2eXjBR4bdQ1X
 cQEoiKvhP8hESUomiHGiS7AIA0PhLXhYNcNfdhA1oEsiTEgaBR0oumu8VbsKejo3+crc2tPcC
 bfoUnNy6SPfKkpXh4MPg3bZ2LqXCzlwIF0RMlBzFNf/EDDgFJBehBxrR96ODK71GYZM/lADeE
 BPX1S/fvQctZM5DI2d4JrtLygLRnjOoDNsMdhYRZrwhsEx/Za/niXqa81D6+htrHjmi7wqEd2
 CruS9UYJdj4RJGq/ErucCKHGq2O9o7pCJDA/m/8tK5Nc/agu5rOIVjxESCVSi3x2MvymEPIYa
 UGnENvPeKfpQ3e8dNEVSMsWGq2wZk4bYVzrOKsf4IPo/aY/nLLU/u/YULr5mR7RuFkNsmH8Cj
 1829HjIarhcXmx8bKNTNv04kidr0geS8lw7Rq9V0eOiqWor6rkc2bapanrxx5nFRBFF6BB+Im
 aGPx7hiKIS30s1Fwd305VYu6xzWJY/Hh3+oeTxg6AUogQn3JcUlDo6lvg1rohNAo6VcbrLoup
 oiU6sji7gm+LoETHMOU8yZ8xsFJsUKFEIB1qewRg3RKwQYH1pgCM4JG/sEy5OQIRu/YLVm9Nb
 7O9KNIvG3NJLeGrcgLJgrTLFfXKP0C475vJsaOhw+CExj0LDFBgUDhPo4Nk3tI2b2R5tuR5Dq
 zh9Tj3nzV+XMh1hF3B4KY6RENvfeUkKRfalyqNxQzEfz1TUY2FgRPlFaHx8/MFIxytmnYyFvl
 byMi5w==
Received-SPF: pass client-ip=212.227.17.20; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 07 Mar 2023 16:57:31 -0000

The ISO filesystem image iso9660_early_ce.iso exposes the unusual
situation that the Rock Ridge name entry of its only file is located
after a CE entry which points to the next continuation area.

The correct behavior is to read the Rock Ridge name and to only then
load the next continuation area. If GRUB performs this correctly, then
the name "RockRidgeName:x" will be read and reported by grub-fstest.
If GRUB wrongly performs the CE hop immediatly when encountering the CE
entry, then the dull ISO 9660 name "rockridg" will not be overridden and
be put out by grub-fstest.

Signed-off-by: Thomas Schmitt <scdbackup@gmx.net>
=2D--
 tests/iso9660_early_ce.iso.gz | Bin 0 -> 709 bytes
 tests/iso9660_test.in         |  24 ++++++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 tests/iso9660_early_ce.iso.gz

diff --git a/tests/iso9660_early_ce.iso.gz b/tests/iso9660_early_ce.iso.gz
new file mode 100644
index 0000000000000000000000000000000000000000..df4ef5fb276944c41a8e355b96=
423ce7e935d585
GIT binary patch
literal 709
zcmb2|=3D3wyXVNPLSetW~$U)WLNz(+~1E!S8$9vm%@xUx8Jo9<Ir|I<dTowx6veKYNV
zXRkmqPt`@1!<|QtynitB{KMxDo%YO@xbwD**<%a)1gW3@FQvtOpE)z{^31gY45R^v
zU)t-Ur#tZ`Ogd4rC-m>`Z$|g_8lRLub~f&3bja#OVIfzS`OkVU;;7brX~~Lbo}q6-
z-PF_Gbx-{C%W?C+`?)UH(#oF&-p#bsy;>mcdpy^o*LC^5BJn#v+qDc%NB%Cl-sU=3Dg
z)3Uj9wC0=3DeSKI#I@rSu=3D_PdzceH(A&>|AFN{_x+UnpTm+ajb2xjq0{FdKccg|DTcJ
zz}JtN4~)x%?oWx|-&ygv(dN@9y?cTGcNDz4GGW{MQyc$%O&5+oe`4jL%ON*^yU(<d
zH({^bcyNEm%|)l*cueejb29qsD<AuwJ-N#NSDI?CJ~z3_?$W`!dz<P5`br{BPCk`5
zQ%qS@ag*Y)yPOyG=3Df<V&+_N!G!cwek+0qT~<MwS_zdbIuUB7Ib{CmEA_6!VvcyGy_
zjQSNBmHjCF>(ZsWrmxGKn%|*yUvR5Y;;Oa#pS4EXZ3~q888{*R+Sx9@kW0OfPb^y{
z8!77Ec{3naIAdy#+RAq;T*~(tnAQog-}2t_X|ciAKOt*p90@Nhw=3D_68Yun!L$q~Po
z<<{t%2CkU2BD?nO3Y{jqtA^4>+}F)2&CaMLTFtu~@;dOs+l;Bc$IpvRbaOpWq$8ZR
z)K7oSV^-mtX)%(uzvFt+mUkuVTb$#wFxQHfFDtX_dY`xV;+*WW`Z{{C{d2^7ybFV5
xzJ&`i6tt$izd8FqFqn7vRayU6VJ9ZN=3Dp}78dn3uf(6IWO@akK61q=3Dd=3D3;-EpKr#RT

literal 0
HcmV?d00001

diff --git a/tests/iso9660_test.in b/tests/iso9660_test.in
index 44bc08c6d..d7022e061 100644
=2D-- a/tests/iso9660_test.in
+++ b/tests/iso9660_test.in
@@ -28,3 +28,27 @@ for fs in iso9660_ce_loop iso9660_ce_loop2; do
   fi
 done
 echo "PASS"
+
+echo "Testing for proper handling of early CE ... "
+fs=3Diso9660_early_ce
+tempdir=3D`mktemp -d "${TMPDIR:-/tmp}/${0##*/}.$(date '+%Y%m%d%H%M%S%N').=
${fs}.XXX"` ||
+  { echo "Failed to make temporary directory"; exit 99; }
+gunzip <"$srcdir"/tests/${fs}.iso.gz >"${tempdir}/${fs}.iso" || exit 99
+ret=3D0
+output=3D$(LC_ALL=3DC timeout -s KILL "60" \
+  "@builddir@/grub-fstest" "${tempdir}/${fs}.iso" ls / ) || ret=3D$?
+rm -rf "$tempdir"
+if [ "${ret:-0}" -ne 0 ]; then
+  echo "... grub-fstest returns $ret"
+  echo "FAIL ($fs)"
+  exit 1
+fi
+# Before comparing: remove trailing blank added by grub-fstest
+output=3D$(echo -n $output)
+if [ x"$output" !=3D x"RockRidgeName:x" ]; then
+  echo "... found: '$output' , expected: 'RockRidgeName:x'"
+  echo "FAIL ($fs)"
+  exit 1
+fi
+echo "PASS"
+
=2D-
2.30.2


