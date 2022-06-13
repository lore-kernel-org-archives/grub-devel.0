Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o0kk5-00086u-SP
	for mharc-grub-devel@gnu.org; Mon, 13 Jun 2022 10:08:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41346)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1o0kjz-00082L-Fz
 for grub-devel@gnu.org; Mon, 13 Jun 2022 10:08:28 -0400
Received: from mail.efficios.com ([167.114.26.124]:34658)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1o0kjx-0003V5-BA
 for grub-devel@gnu.org; Mon, 13 Jun 2022 10:08:26 -0400
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id B9F3C3B1BE0;
 Mon, 13 Jun 2022 10:08:24 -0400 (EDT)
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10032)
 with ESMTP id SmSyUciYojUd; Mon, 13 Jun 2022 10:08:24 -0400 (EDT)
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id 677F83B1936;
 Mon, 13 Jun 2022 10:08:24 -0400 (EDT)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.efficios.com 677F83B1936
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=default; t=1655129304;
 bh=afQyBY83iGXsJfO9ISE32fmDLMcL/6gqKAVumGa6KyU=;
 h=From:To:Date:Message-Id:MIME-Version;
 b=vPh6/02Eb0/5OZl8OuYH/DJ8UE9GADYFNg+mfLWZlVoTIilZKByEqaHK/UgXLTyO1
 Q2O5f2cREC47OKJN0rTj+DBGdYuKCiaDIwFkG2hI23K7fo6lFhKCiTlfx7LEoEFmSV
 mZ6bW/7C441hg8oib3tedwiT7S2ff8qClL+0spmW0/Lzi8cGmjo95/C2CS9gGKgeVg
 PHm2L7DnFXRx1PokoSyfDy6eORSz9SRQOpbOzC+RUkBydEg9/TF1o0vJ1I4sYzM2RK
 mht5SdnN0q6vxnsm+IJ92KQbvcbq3CWWQXAJ5EhMvuO1LlUqho+3SN8fqocXm4V8Rr
 qIYv46bekWIoQ==
X-Virus-Scanned: amavisd-new at efficios.com
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10026)
 with ESMTP id VNQiZI2PElUc; Mon, 13 Jun 2022 10:08:24 -0400 (EDT)
Received: from thinkos.internal.efficios.com (192-222-180-24.qc.cable.ebox.net
 [192.222.180.24])
 by mail.efficios.com (Postfix) with ESMTPSA id 12FA43B15EC;
 Mon, 13 Jun 2022 10:08:22 -0400 (EDT)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v6 5/5] Cleanup: grub-mkconfig_lib: remove unused version
 comparison functions
Date: Mon, 13 Jun 2022 10:08:26 -0400
Message-Id: <20220613140826.571036-6-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20220613140826.571036-1-mathieu.desnoyers@efficios.com>
References: <20220613140826.571036-1-mathieu.desnoyers@efficios.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=167.114.26.124;
 envelope-from=mathieu.desnoyers@efficios.com; helo=mail.efficios.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 13 Jun 2022 14:08:28 -0000

There are no users left of version_find_latest(), version_test_gt(), and
version_test_numeric(). Remove those unused helper functions. Using
those helper functions is what caused the quadratic sorting performance
issues in the first place, so removing them is a net win.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Robbie Harwood <rharwood@redhat.com>
---
 util/grub-mkconfig_lib.in | 51 ---------------------------------------
 1 file changed, 51 deletions(-)

diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
index fa3de6008..634bc8a50 100644
--- a/util/grub-mkconfig_lib.in
+++ b/util/grub-mkconfig_lib.in
@@ -218,57 +218,6 @@ version_sort ()
    esac
 }
=20
-version_test_numeric ()
-{
-  version_test_numeric_a=3D"$1"
-  version_test_numeric_cmp=3D"$2"
-  version_test_numeric_b=3D"$3"
-  if [ "$version_test_numeric_a" =3D "$version_test_numeric_b" ] ; then
-    case "$version_test_numeric_cmp" in
-      ge|eq|le) return 0 ;;
-      gt|lt) return 1 ;;
-    esac
-  fi
-  if [ "$version_test_numeric_cmp" =3D "lt" ] ; then
-    version_test_numeric_c=3D"$version_test_numeric_a"
-    version_test_numeric_a=3D"$version_test_numeric_b"
-    version_test_numeric_b=3D"$version_test_numeric_c"
-  fi
-  if (echo "$version_test_numeric_a" ; echo "$version_test_numeric_b") |=
 version_sort | head -n 1 | grep -qx "$version_test_numeric_b" ; then
-    return 0
-  else
-    return 1
-  fi
-}
-
-version_test_gt ()
-{
-  version_test_gt_a=3D"`echo "$1" | sed -e "s/[^-]*-//"`"
-  version_test_gt_b=3D"`echo "$2" | sed -e "s/[^-]*-//"`"
-  version_test_gt_cmp=3Dgt
-  if [ "x$version_test_gt_b" =3D "x" ] ; then
-    return 0
-  fi
-  case "$version_test_gt_a:$version_test_gt_b" in
-    *.old:*.old) ;;
-    *.old:*) version_test_gt_a=3D"`echo "$version_test_gt_a" | sed -e 's=
/\.old$//'`" ; version_test_gt_cmp=3Dgt ;;
-    *:*.old) version_test_gt_b=3D"`echo "$version_test_gt_b" | sed -e 's=
/\.old$//'`" ; version_test_gt_cmp=3Dge ;;
-  esac
-  version_test_numeric "$version_test_gt_a" "$version_test_gt_cmp" "$ver=
sion_test_gt_b"
-  return "$?"
-}
-
-version_find_latest ()
-{
-  version_find_latest_a=3D""
-  for i in "$@" ; do
-    if version_test_gt "$i" "$version_find_latest_a" ; then
-      version_find_latest_a=3D"$i"
-    fi
-  done
-  echo "$version_find_latest_a"
-}
-
 # One layer of quotation is eaten by "" and the second by sed; so this t=
urns
 # ' into \'.
 grub_quote () {
--=20
2.30.2


