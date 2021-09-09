Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mOJhW-0004zG-W6
	for mharc-grub-devel@gnu.org; Thu, 09 Sep 2021 09:02:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34912)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mOJhT-0004yj-Ba
 for grub-devel@gnu.org; Thu, 09 Sep 2021 09:02:44 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:21602)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mOJhQ-0007Um-6H
 for grub-devel@gnu.org; Thu, 09 Sep 2021 09:02:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1631192555;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=G1QvRdbo8K0IxqoDQdxkSvGZuGrR4zuOBn1kHswjz8A=;
 b=NjAxJ/wepW5d0W1YVLlfUsyonXGf2uZ6tiOwXoQDQiwUdCuHmQqNYkjejqz3ra7FQ9iBXN
 pwyWJPv3DoYOYdDTgBQ+q9PgSrzOdjHNF+MxCYqAgQOgKJaq0y30QIcWdL7QQUU83YvC3G
 ua4SFY8vmHvbbBhw5TWEzAJI+VTPcZk=
Received: from EUR04-HE1-obe.outbound.protection.outlook.com
 (mail-he1eur04lp2051.outbound.protection.outlook.com [104.47.13.51]) (Using
 TLS) by relay.mimecast.com with ESMTP id
 de-mta-21-eKarjDObNC2uYNAtrCvQ-A-1; Thu, 09 Sep 2021 15:02:34 +0200
X-MC-Unique: eKarjDObNC2uYNAtrCvQ-A-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jOWunBu+LYbXfAip/khngsgMfi1xoWy5CAgxxKHj5TSGk9kB9wq4iHkBLNFd6IrQMsNiE9bU6T4S/DN8NtqtUQspvRRbv0Kl7pY/cELBaxqeqWYQDLK+GOOHfxl06bDotHowi/tkBVtgvcsYP0q6QsMYYIfzUuI37dYKnKfwYnY5nU4Jn58GKRmQRkhwZ63JamAxIf8qlhc0gwooDIgHZRH7pZ/WZzDHWIvTCdUMcnvKTIFb4rZ9cKqSsJv0CBQ7j5UceZv5MWe1aRK6d+hmVLMw1fQj5a2kdAQ1OyDH4U9l6P2Dm2tIXZHqnfeMrzzYGEbQ5E1am24rdfMeyVWOyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
 bh=al45UnawlvnHmqXBXad9Vf717THHcEOkUvp2UtobiQ4=;
 b=OQ4KkRxcmUtn36NV7HGnRYlXlK9tfggivBqkpgfmzALVkq4lgn74S1dWogCD/Nr/orTuppoubYmzwp4HOIU0E9sW0RzUxkz7j1WtM4ph1z2Ey2IlgGu1ZFUoa1VYSBRQ1qXaGRUcmF0tNx1ANAQ6M56mxqmN9RJEpcNb5WIFzq0uXTPTdV/cS4DbGE1wsWfYCdPHkBxbzz1wNUYVsvo6xAYQgA+6JXmef7QzB//6lZXwIjxmjogI0PqsxRQPWkBa5qdvKtp97O00iv9jlIhJmDvFr2I9P1a97ueYXZG4Eb2eOZN7ZANqnBlkcYgxPeP/NnNrChPXkA0dF0P4OqT25g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com (2603:10a6:10:2df::21)
 by DU2PR04MB8982.eurprd04.prod.outlook.com (2603:10a6:10:2e1::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4478.22; Thu, 9 Sep
 2021 13:02:33 +0000
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::5586:d75d:b656:b85]) by DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::5586:d75d:b656:b85%7]) with mapi id 15.20.4500.014; Thu, 9 Sep 2021
 13:02:33 +0000
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: Olav Reinert <seroton10@gmail.com>
Subject: [PATCH v2] diskfilter: use nodes in logical volume's segment as
 member device
Date: Thu,  9 Sep 2021 21:02:29 +0800
Message-ID: <20210909130229.24756-1-mchang@suse.com>
X-Mailer: git-send-email 2.31.1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: PR0P264CA0196.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:100:1f::16) To DU2PR04MB8648.eurprd04.prod.outlook.com
 (2603:10a6:10:2df::21)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from localhost (2001:b011:30d0:3945:6600:6aff:fe77:a7be) by
 PR0P264CA0196.FRAP264.PROD.OUTLOOK.COM (2603:10a6:100:1f::16) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4500.14 via Frontend Transport; Thu, 9 Sep 2021 13:02:32 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 42dbbd1f-969f-44a4-6f57-08d9739216c8
X-MS-TrafficTypeDiagnostic: DU2PR04MB8982:
X-Microsoft-Antispam-PRVS: <DU2PR04MB89828419151A6C6E694EFE39ABD59@DU2PR04MB8982.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4125;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Gf4zrBSLWVy+jLU5ew9iGl7Q2JwOWX8VbElXHxwaK2e8p/NA/wzec+eQnHrV6Dugl6VmPONkfTu2fMSQ90+qbN8P9ja60kRJhDDYmtf0BqtqEFr+vZGFTDuaLNfwvXWCXLk50gaDcWyIWRrsZXCCSvcIFvPvJYi2j9q4lQmiaH89I4HRpfJ/uiMPZKDt5somhDg+l97Bz+tl6dEiFp+O8GsXD+w9rLB2FkHZsGES4ecbuLBIRkx+iP7xcmPGKpOj6Q4KVpIDhLIapR6OzcRfMro0mY/ghuIWptd7eldzfBN/jKdSnsPjkj3yhDreGJH0n8aNk4QlHV0p/uzvxqqiO9zA78mIZCsxqPo6R/22AkA+zvIcTDNv+AOdgakzAcTOS8MYB2ljlhyjG8QjGtKAd8vjKoF9l007M04Ap+bfLrM6Ymy35p1Bp8i3mVkCQezYnJxkXpxnP5JuU0mXlAhBUvHHMDnGIhJqVi10x7+u/jV8IsCztcJVfctI7YtNWxqmbvZCyfNPHuxiDUNAhpkjXssadKuG+tjkmOs7FpXiFbBYnfmeUe3UcGjl3CZbgmpNZptuJ2ph7+zaBjrvyyHcNgHIqDzqX62mgqsWq5Sdy5PuX+2eQnUFoMu/w49vJOnXcTZGqKgr4YVyedCyo4bk0A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB8648.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(6666004)(508600001)(6916009)(5660300002)(316002)(6496006)(2906002)(86362001)(6486002)(186003)(66476007)(38100700002)(66946007)(36756003)(1076003)(8936002)(83380400001)(4326008)(2616005)(8676002)(66556008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dPMVuW7pt67Uw3L1BmxLWcee1FesjiABt9U+xbl/S63r4ipMqN18Ypc+91V9?=
 =?us-ascii?Q?jIBSVjJb3DFdcpxMvmueTSIaAIuW8dQgLtcNxGf6WK+owwUwQZFDXK/+sr6q?=
 =?us-ascii?Q?gqTsoQu7YGeeIKZG3bln7gZTc/izLI2avPNQDmHxgroB7oca4qKxdI7hmo9c?=
 =?us-ascii?Q?rg9gnVgsoit2yJYOSIxI5xxU3daF+xMbqPljd2jaBV8uBigBsurZHXsuncur?=
 =?us-ascii?Q?j0PULF5oCw91Hhi168SCOha7BszKpa4X2013uGW6E6OpGLTk+ZBCimN9Fe/Z?=
 =?us-ascii?Q?pKIB8JmWBpU7k35Kj/tRk8Wo0gHMtlWSxLg8VbCdg8dou++D9zetDh1xOxfK?=
 =?us-ascii?Q?lcxk6vyfK0H7xm+B3LCG3UbrJJ5r7+HypcPkceCSY7G6ssJ+xHzCfZfnADtg?=
 =?us-ascii?Q?XdQ4NxaqIn49/jvd0Mbigc+UQfTGMn/Eg+4yeAjBlNs0JRFxp2/GdqnAp3so?=
 =?us-ascii?Q?hlf6YG5YmQfoEQG8LzMdgpwUYlX7+uOZXTwYsgj9C6Y78g73fVIetDGGyGoy?=
 =?us-ascii?Q?AVzlWZTfFye/K55wUogUVKaAtv0k9OOEH7deqS2AjWxSk8KcWYCI5QjcnpQX?=
 =?us-ascii?Q?Bwfi6vWL+H/8MBMdVLh8Z3U7eFXSQ31p/yVGrh1nnnGcguO9yluasjEHgo9z?=
 =?us-ascii?Q?++LIoJ4hDFc+wAYVOB23aeO0jM422RK43X8F0N1ItHHYpQ8rcNVYYWxFkgYK?=
 =?us-ascii?Q?vn8e46kBu5ei4+iwZQ2cgah7ookbvG5lVIGg6UGVT5cW06EoCvW17FYQZUlu?=
 =?us-ascii?Q?QrjKMoXCkhfzK8aXk6/uMJRQcADwn3rPrr6aq7OKFCSlppVPb/UgUxWV8EF4?=
 =?us-ascii?Q?Ol1SC7gyMsqH+9D7g2ajwIqO2SfAiCSfR3x+lXqXXY659weJF0mshqjReEhX?=
 =?us-ascii?Q?dK/ly5Dfvs63AtFFpzXrlpH8OmoCh5Mg+lsL9EMWtEJvW6VuGYT3C84MY3nT?=
 =?us-ascii?Q?AWiPwXV65XkiXD5d5A3JOUZZb7MPZYKNaNxvo8Nr5WRjDQBXbgQPqfix+Xfz?=
 =?us-ascii?Q?d0twxDcGV5mxVArIs2KwGFGdPFTTi6mDuFxnf/U2zervZSKHx7IShY/OKQoZ?=
 =?us-ascii?Q?e2DoNpuIiJZcFstm6KmDsEuAHPVA5DUxooL080pDVfGoOXAwzjDzO1HI0m0w?=
 =?us-ascii?Q?B/pfpqrT0k1M6nrsnqDcEqBgcUbSYERLmEekIkdtYZi8URS0+ZxO9xbnGCxT?=
 =?us-ascii?Q?nnawZQtg/Clgc0n+zargAT9PUn7vSVPEjhYc0AkA7t3o9LFH2tNX8sHLG1D2?=
 =?us-ascii?Q?aUchQ252bcuUl0mXU0K6ysZYwFu54jSFWIly/fL5RltYbLUCaM0m09aCHJBf?=
 =?us-ascii?Q?baZdSB7JZXl9P19FXK+bhl+iXhcu8TKw672OTpRwkCpS1ulnu51iHT7AYz+H?=
 =?us-ascii?Q?5rflltT3fv0LmyBlqPQYqNOhY48s?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42dbbd1f-969f-44a4-6f57-08d9739216c8
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB8648.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Sep 2021 13:02:33.5574 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y8m2DyjZHRzDG1pewl1g2Taewg/NGG3y+Y6or3gKtrH069bLLIFw5ThPtX8yzDp4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8982
Received-SPF: pass client-ip=194.104.109.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 09 Sep 2021 13:02:46 -0000

Currently the grub_diskfilter_memberlist function returns all physical
volumes added to a volume group to which a logical volume (LV) belongs.
However this is suboptimal as it doesn't fit the intended behavior of
returning underlying devices that make up the LV. To give a clear
picture, the result should be identical to running commands below to
display the logical volumes with underlying physical volumes in use.

  localhost:~ # lvs -o lv_name,vg_name,devices /dev/system/root
    LV   VG     Devices
    root system /dev/vda2(512)

  localhost:~ # lvdisplay --maps /dev/system/root
    --- Logical volume ---
      ...
    --- Segments ---
    Logical extents 0 to 4604:
      Type                linear
      Physical volume     /dev/vda2
      Physical extents    512 to 5116

As shown above, we can know system-root lv uses only /dev/vda2 to
allocate it's extents, or we can say that /dev/vda2 is the member device
comprising the system-root lv.

It is important to be precise on the member devices, because that helps
to avoid pulling in excessive dependency. Let's use an example to
demonstrate why it is needed.

  localhost:~ # findmnt /
  TARGET SOURCE                  FSTYPE OPTIONS
  /      /dev/mapper/system-root ext4   rw,relatime

  localhost:~ # pvs
    PV               VG     Fmt  Attr PSize    PFree
    /dev/mapper/data system lvm2 a--  1020.00m    0
    /dev/vda2        system lvm2 a--    19.99g    0

  localhost:~ # cryptsetup status /dev/mapper/data
  /dev/mapper/data is active and is in use.
    type:    LUKS1
    cipher:  aes-xts-plain64
    keysize: 512 bits
    key location: dm-crypt
    device:  /dev/vdb
    sector size:  512
    offset:  4096 sectors
    size:    2093056 sectors
    mode:    read/write

  localhost:~ # vgs
    VG     #PV #LV #SN Attr   VSize  VFree
    system   2   3   0 wz--n- 20.98g    0

  localhost:~ # lvs -o lv_name,vg_name,devices
    LV   VG     Devices
    data system /dev/mapper/data(0)
    root system /dev/vda2(512)
    swap system /dev/vda2(0)

We can learn from above that /dev/mapper/data is an encrypted volume and
also gets assigned to volume group 'system' as one of it's physical
volumes. And also it is not used by root device,
/dev/mapper/system-root, for allocating extents, so it shouldn't be
taking part in the process of setting up grub to access root device.

However running grub-install reports error as volume group 'system'
contains encrypted volume.

  error: attempt to install to encrypted disk without cryptodisk
  enabled. Set `GRUB_ENABLE_CRYPTODISK=3Dy' in file `/etc/default/grub'.

Certainly we can enable GRUB_ENABLE_CRYPTODISK=3Dy and move on, but that
is not always acceptable since the server may need to be booted
unattended. Additionally, typing passphase for every system startup can
be a big hassle of which most users would like to avoid.

This patch solves the problem by returning exact physical volume,
/dev/vda2, rightly used by system-root from the example above, thus
grub-install will not error out because the excessive encrypted device
to boot the root device is not configured.

Signed-off-by: Michael Chang <mchang@suse.com>
Tested-by: Olav Reinert <seroton10@gmail.com>
---
 grub-core/disk/diskfilter.c | 60 ++++++++++++++++++++++++++-----------
 1 file changed, 43 insertions(+), 17 deletions(-)

diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c
index 6eb2349a6..3d02d56ec 100644
--- a/grub-core/disk/diskfilter.c
+++ b/grub-core/disk/diskfilter.c
@@ -300,6 +300,8 @@ grub_diskfilter_memberlist (grub_disk_t disk)
   grub_disk_dev_t p;
   struct grub_diskfilter_vg *vg;
   struct grub_diskfilter_lv *lv2 =3D NULL;
+  struct grub_diskfilter_segment *seg;
+  unsigned int i, j;
=20
   if (!lv->vg->pvs)
     return NULL;
@@ -331,27 +333,51 @@ grub_diskfilter_memberlist (grub_disk_t disk)
 	    }
     }
=20
-  for (pv =3D lv->vg->pvs; pv; pv =3D pv->next)
-    {
-      if (!pv->disk)
+  for (i =3D 0, seg =3D lv->segments; i < lv->segment_count; i++, seg++)
+    for (j =3D 0; j < seg->node_count; ++j)
+      if (seg->nodes[j].pv !=3D NULL)
 	{
-	  /* TRANSLATORS: This message kicks in during the detection of
-	     which modules needs to be included in core image. This happens
-	     in the case of degraded RAID and means that autodetection may
-	     fail to include some of modules. It's an installation time
-	     message, not runtime message.  */
-	  grub_util_warn (_("Couldn't find physical volume `%s'."
-			    " Some modules may be missing from core image."),
-			  pv->name);
-	  continue;
+	  pv =3D seg->nodes[j].pv;
+
+	  if (!pv->disk)
+	    {
+	      /* TRANSLATORS: This message kicks in during the detection of
+		 which modules needs to be included in core image. This happens
+		 in the case of degraded RAID and means that autodetection may
+		 fail to include some of modules. It's an installation time
+		 message, not runtime message.  */
+	      grub_util_warn (_("Couldn't find physical volume `%s'."
+				" Some modules may be missing from core image."),
+			      pv->name);
+	      continue;
+	    }
+
+	  for (tmp =3D list; tmp !=3D NULL; tmp =3D tmp->next)
+	    if (!grub_strcmp (tmp->disk->name, pv->disk->name))
+	      break;
+	  if (tmp !=3D NULL)
+	    continue;
+
+	  tmp =3D grub_malloc (sizeof (*tmp));
+	  if (!tmp)
+	    goto fail;
+	  tmp->disk =3D pv->disk;
+	  tmp->next =3D list;
+	  list =3D tmp;
 	}
-      tmp =3D grub_malloc (sizeof (*tmp));
-      tmp->disk =3D pv->disk;
-      tmp->next =3D list;
-      list =3D tmp;
-    }
=20
   return list;
+
+fail:
+
+  while (list !=3D NULL)
+    {
+      tmp =3D list;
+      list =3D list->next;
+      grub_free (tmp);
+    }
+
+  return NULL;
 }
=20
 void
--=20
2.31.1


