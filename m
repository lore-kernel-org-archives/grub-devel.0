Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pZact-0003a8-VY
	for mharc-grub-devel@gnu.org; Tue, 07 Mar 2023 11:57:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pZacr-0003ZG-MJ
 for grub-devel@gnu.org; Tue, 07 Mar 2023 11:57:21 -0500
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pZacp-0001oA-Ip
 for grub-devel@gnu.org; Tue, 07 Mar 2023 11:57:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net; s=s31663417;
 t=1678208231; i=scdbackup@gmx.net;
 bh=L3ET3q6sJ8keWXHJGAPKB5wzFX0xT3OVWYUEGk0GpuM=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:In-Reply-To:References;
 b=CBHEmdB4jRASIBg+y1CdU3dpVREb9RIBpu/92BfSV5nkojZzLtcQfA90e4GOKJOB2
 AKhg84JMQb0i54iXBGPLG/S8lj6b3hX8ab9V/aT/ixhkxa18ZKoPK6GW/Z+rjmJ2dD
 TRFaQDmHcSF+Vea7/5kQJWur+tZLM3c/3jf/FS5JTN3N9j/+xKinrGGDhNw6x0YeoK
 PLEHGCdEwcqnRvmV2muaKEL7etue7bDGNjWaYzka/L014f2bl/zzfa68He/koK7Zih
 +xdcBypMtQDdX3IWYmHgnAacRwita4v8WjdsfdeANnehEMypTxpAzyWVnVuLjwtzed
 g1z5aFDmIZPDA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from ts7.local ([84.179.243.254]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MK3Rm-1preuH0VFm-00LZHz; Tue, 07
 Mar 2023 17:57:11 +0100
From: Thomas Schmitt <scdbackup@gmx.net>
To: grub-devel@gnu.org,
	development@efficientek.com,
	lidong.chen@oracle.com
Cc: Thomas Schmitt <scdbackup@gmx.net>
Subject: [PATCH 1/2] fs/iso9660: Delay CE hop until end of current SUSP area
Date: Tue,  7 Mar 2023 17:56:50 +0100
Message-Id: <20230307165651.733429-2-scdbackup@gmx.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20230307165651.733429-1-scdbackup@gmx.net>
References: <20230307165651.733429-1-scdbackup@gmx.net>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:4VwAKP82frxYnd17B185K3bwTdLKFjY6+cTBF114qHz8RlRpzLt
 IZ6QbiUbcVI+lqC/cbLGOdIrLofFSI1yc5Hf83ViBjgSdI03wINO+UBHcGbtfbr6YBACQab
 FszsjKs4tm2/4TMMAVSeRveCIAGUkCif78AV+VYcarjHSPe0J5e8GD3NE9PZKKwB3zr+uO2
 W8VGzF7EsjmD+sYYlJGqg==
UI-OutboundReport: notjunk:1;M01:P0:tTB+XZITcAk=;BcqWfw8yKZ/bgHDjgz8Abh7f0Lz
 RJhI+T0gbzsBBlvNkeyqwnvEIRaxOpVHRUtxbPrQBPF2yczeN/VncahHAqFh24hgS1sy7g0m7
 1NX43jLjrK13WBkoKZOtyLKvhDmoIxofW44Ot6sHmE6egsNdA/h7nIK1cPe5v6on4VqNqUd7q
 iRJIEOqRYhrufugVEOsRZELxmIrimQNVoD3nQb7tXQAwHfKwP/I7wHiK9595OxsVyl/EV6a0k
 y2Ehfj93lKBxAK6pYBjRbrSP32snDFnXIc2DWPSeGjlEDps4zlYPizw6E8piC2h1+fyA/zBAD
 IFx69gNWrikoxdbVYTKZ5hDQ75wNyz/InJxaBergbWieT33uGC2h6bBQQtSaowFGD10JD5z56
 CbAbbHWphKOF8/O0NxeQTjOaFcEqlO4xEqLvrmYoq4uEBKVtTF+GAQVqgEP+zsggLdmUVIRLO
 rfSK82bnB96QZSA8xtZTQfvmjaCOa6aNHXrN6/Tstkp+VujsKW2NrrXf8xf5gWqXUA9r/3amL
 G/ddeJ9WCaKNkREGBSoDilLfm17BsYSj6HHd4G/NmCWL/QsRiEyl4a03WTY/3OJhZfsXmXCFU
 8z/JDtkrwQlEAifeWP8Iz3PGQb3BdJUEVdm8v8Mm9y9D/Lh06sej8woW8wadI/E3DeaIt/JGZ
 q/xlIJ2QbcsX6a0aPLDztYOwNQtTt5gQRprMFmpQbNPROhqbJlLpENRG4OxBCoA+BZcOi9kbF
 v0AFFr2q+L8XtDyZa1sNaFHM5g+p4Ndhu+jR4C3B5lUnf2iyx2JXYnzJfdNOMuClMJr2dFvCG
 igeHnswHb7iwskO9TNlYR3LwA/p6IgC36dh+HvpQDe2iDRHfa6mUKWFADoWKQN9QWDI+2DtF2
 QdbNnsTHsGqhT8vyhOBQLIN4D1WaNJ9js5cTEc1fgKRmQAxCVXFx7Q32piTcUE1XuQKTuWevw
 CtiCRcovx3F+Cjoxt9Y0R45zSas=
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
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
X-List-Received-Date: Tue, 07 Mar 2023 16:57:21 -0000

The SUSP specs demand that the reading of the next SUSP area which is
depicted by a CE entry shall be delayed until reading of the current
SUSP area is completed.
Up to now GRUB immediately ends reading of the current area and loads the
new one.

So buffer the parameters of a found CE entry and perform checks and
reading of new data only after the reader loop has ended.

Signed-off-by: Thomas Schmitt <scdbackup@gmx.net>
=2D--
 grub-core/fs/iso9660.c | 84 ++++++++++++++++++++++--------------------
 1 file changed, 44 insertions(+), 40 deletions(-)

diff --git a/grub-core/fs/iso9660.c b/grub-core/fs/iso9660.c
index acccf5fc7..adf960771 100644
=2D-- a/grub-core/fs/iso9660.c
+++ b/grub-core/fs/iso9660.c
@@ -272,6 +272,9 @@ grub_iso9660_susp_iterate (grub_fshelp_node_t node, gr=
ub_off_t off,
   struct grub_iso9660_susp_entry *entry;
   grub_err_t err;
   int ce_counter =3D 0;
+  grub_ssize_t ce_sua_size =3D 0;
+  grub_off_t ce_off;
+  grub_disk_addr_t ce_block;

   if (sua_size <=3D 0)
     return GRUB_ERR_NONE;
@@ -293,6 +296,7 @@ grub_iso9660_susp_iterate (grub_fshelp_node_t node, gr=
ub_off_t off,

   entry =3D (struct grub_iso9660_susp_entry *) sua;

+ next_susp_area:
   while (entry->len > 0)
     {
       /* Ensure the entry is within System Use Area. */
@@ -307,55 +311,21 @@ grub_iso9660_susp_iterate (grub_fshelp_node_t node, =
grub_off_t off,
       if (grub_strncmp ((char *) entry->sig, "CE", 2) =3D=3D 0)
 	{
 	  struct grub_iso9660_susp_ce *ce;
-	  grub_disk_addr_t ce_block;

-	  if (++ce_counter > GRUB_ISO9660_MAX_CE_HOPS)
+	  if (ce_sua_size > 0)
 	    {
 	      grub_free (sua);
 	      return grub_error (GRUB_ERR_BAD_FS,
-	                         "suspecting endless CE loop");
+				 "more than one CE entry in SUSP area");
 	    }

+	  /* Buffer CE parameters for use after the end of this loop.  */
 	  ce =3D (struct grub_iso9660_susp_ce *) entry;
-	  sua_size =3D grub_le_to_cpu32 (ce->len);
-	  off =3D grub_le_to_cpu32 (ce->off);
+	  ce_sua_size =3D grub_le_to_cpu32 (ce->len);
+	  ce_off =3D grub_le_to_cpu32 (ce->off);
 	  ce_block =3D grub_le_to_cpu32 (ce->blk) << GRUB_ISO9660_LOG2_BLKSZ;
-
-	  if (sua_size <=3D 0)
-	    break;
-
-	  if (sua_size < GRUB_ISO9660_SUSP_HEADER_SZ)
-	    {
-	      grub_free (sua);
-	      return grub_error (GRUB_ERR_BAD_FS,
-			         "invalid continuation area in CE entry");
-	    }
-
-	  grub_free (sua);
-	  sua =3D grub_malloc (sua_size);
-	  if (!sua)
-	    return grub_errno;
-
-	  /* Load a part of the System Usage Area.  */
-	  err =3D grub_disk_read (node->data->disk, ce_block, off,
-				sua_size, sua);
-	  if (err)
-	    {
-	      grub_free (sua);
-	      return err;
-	    }
-
-	  entry =3D (struct grub_iso9660_susp_entry *) sua;
-	  /*
-	   * The hook function will not process CE or ST.
-	   * Advancing to the next entry would skip them.
-	   */
-	  if (grub_strncmp ((char *) entry->sig, "CE", 2) =3D=3D 0
-	      || grub_strncmp ((char *) entry->sig, "ST", 2) =3D=3D 0)
-	    continue;
 	}
-
-      if (hook (entry, hook_arg))
+      else if (hook (entry, hook_arg))
 	{
 	  grub_free (sua);
 	  return 0;
@@ -367,6 +337,40 @@ grub_iso9660_susp_iterate (grub_fshelp_node_t node, g=
rub_off_t off,
         break;
     }

+  if (ce_sua_size > 0)
+    {
+      /* Load the next System Use Area by buffered CE entry parameters.  =
*/
+      if (++ce_counter > GRUB_ISO9660_MAX_CE_HOPS)
+	{
+	  grub_free (sua);
+	  return grub_error (GRUB_ERR_BAD_FS, "suspecting endless CE loop");
+	}
+      if (ce_sua_size < GRUB_ISO9660_SUSP_HEADER_SZ)
+	{
+	  grub_free (sua);
+	  return grub_error (GRUB_ERR_BAD_FS,
+			     "invalid continuation area in CE entry");
+	}
+
+      grub_free (sua);
+      sua =3D grub_malloc (ce_sua_size);
+      if (!sua)
+	return grub_errno;
+
+      err =3D grub_disk_read (node->data->disk, ce_block, ce_off, ce_sua_=
size,
+			    sua);
+      if (err)
+	{
+	  grub_free (sua);
+	  return err;
+	}
+      entry =3D (struct grub_iso9660_susp_entry *) sua;
+      sua_size =3D ce_sua_size;
+      ce_sua_size =3D 0;
+
+      goto next_susp_area;
+    }
+
   grub_free (sua);
   return 0;
 }
=2D-
2.30.2


