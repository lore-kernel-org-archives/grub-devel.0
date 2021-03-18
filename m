Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lMmsH-0001e5-F2
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2021 03:15:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40130)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lMmsE-0001dq-JJ
 for grub-devel@gnu.org; Thu, 18 Mar 2021 03:15:14 -0400
Received: from de-smtp-delivery-102.mimecast.com ([62.140.7.102]:29324)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lMmsA-0007Sb-3a
 for grub-devel@gnu.org; Thu, 18 Mar 2021 03:15:13 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1616051707;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=clgPovH4IXhHTH1dkApX1yDtwMgrOpTgKsrqKOQkN0I=;
 b=IXrxctfkMl9kPCYvy6v1j682FedH3ktutGVIm5RBd4WUVMJ/UUQOtHyY/ev3blFZPcvelW
 gd58MxSJsbd4NwkupoyUgwRkXEPRDXA0pVLsGyQd7vP4QeixYTeg+Xy9l2zghk+EN8jOx1
 jG5rCJMr2qcID3ZX8aCF8S/9tCXyFTs=
Received: from EUR05-VI1-obe.outbound.protection.outlook.com
 (mail-vi1eur05lp2168.outbound.protection.outlook.com [104.47.17.168])
 (Using TLS) by relay.mimecast.com with ESMTP id
 de-mta-26-AMflzBN1Ozeou2DivxM_3g-1; Thu, 18 Mar 2021 08:15:03 +0100
X-MC-Unique: AMflzBN1Ozeou2DivxM_3g-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JScJQzmACtlpEtQmLNP+9CK0UNC6riTuxyqKU277WiuHE7pHMuj4jT38R7As1CSMWMEq0WXJYFo7IwWwj8bU5cMy+EFy7F1/QRSwD+nWHnZXYS6Z7GwSxLdJ+8qkGWc0GwGiqXoFznEg1Lq6xxAkk+vcapvvU7qaS0SHm6gNfpCC/uUevVwfZe9MspmUatjwk8Qls2AwSHEYgEST/kG/aRn+NOCnskQqcV902mv5wfAOGEelnuXZKREIbSh9G3UyocCzpFws3BPFYQtHlyLoiAY/hDJHxqs9djcPCfl4Xwgx0TsjkbrQaoEHBc3mCKRPaBak9dI2n0gDCHc3qRddBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i4Wb9rOSFv883BiXIilqwV28LkKKpt20wphUzBaQ4KA=;
 b=DLpBX6AJQiogspQ/QV2Oc4/aC8H70BdjqKa28bCwp2dw10DWa6JJiHdczy4LlChWQfjFw5tbeRCzpoEeP1gz1AU0z2YEhaNyf7RfCoGc5BqfAZFKs6yDSwqcEXeKBDTfQdbgB29RwjIAsQjM7AUrh+6lV1yJE1qNzl237OwQlKT1wRqMlyhQByVxu9+G245xkZ4KNxgSKXqSQhz4Pqnzqf/e2eSJKQjdEF3B4mo2UbYPVG8NgnaVcZEFPCqXT54nUetuR5t6ZSR5K0ZoHQDRHAJbWR83zL25pAFkwlIM6XNq1wyFyMLBi5vyFp2MxjYKnm3rfSrS0q2W/p+oFLxpzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com (2603:10a6:803:57::28)
 by VI1PR04MB5440.eurprd04.prod.outlook.com (2603:10a6:803:ce::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3955.18; Thu, 18 Mar
 2021 07:15:01 +0000
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf]) by VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf%6]) with mapi id 15.20.3933.032; Thu, 18 Mar 2021
 07:15:01 +0000
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: Colin Watson <cjwatson@debian.org>, Marco A Benatto <mbenatto@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH] i386-pc: build verifiers API as module
Date: Thu, 18 Mar 2021 15:14:34 +0800
Message-ID: <20210318071434.2814-1-mchang@suse.com>
X-Mailer: git-send-email 2.26.2
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Originating-IP: [2001:b011:30d0:14af:cb28:3a0c:91f:362b]
X-ClientProxiedBy: HKAPR03CA0001.apcprd03.prod.outlook.com
 (2603:1096:203:c8::6) To VI1PR04MB4991.eurprd04.prod.outlook.com
 (2603:10a6:803:57::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury.nue.suse.com (2001:b011:30d0:14af:cb28:3a0c:91f:362b)
 by HKAPR03CA0001.apcprd03.prod.outlook.com (2603:1096:203:c8::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3977.10 via Frontend
 Transport; Thu, 18 Mar 2021 07:15:00 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 4b8663f3-e079-4aa4-4cef-08d8e9dd8bc7
X-MS-TrafficTypeDiagnostic: VI1PR04MB5440:
X-Microsoft-Antispam-PRVS: <VI1PR04MB5440E376C6AED41A2A08A684AB699@VI1PR04MB5440.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Gyxp1xZXefdle38xqMY7r4yxK2CBtCxRBz86C72iNbSDUueJYVQYZxApyoaQ4TMcRkT/JEoMDHuantRH8/yV0r4hVPABbxwNzx/TtndIidmFeOs6XRlNsmmJsmb/sG3OxxPrXI705O1fIAaDQ4AJFvy3I2ViQ+s/Ty4xgIUI0YbytD4/Jon7MLIuU7z0Y7BKd1jI/HekxbC1EeeACEFh7CYSv7u1JZnwQKDpVuPad0nRk9xDbX16ftg8YxcNZ2wshj8lC2cEDSfVBuoZFzU4OMqE74mZVAU0frYp787kOcyLnUMSn5DvCtSokWu4ftzu3hJ/3Pzk1MIs7yc527HLPsQIoOBWIOdg3/h+pvG6+En7DG2IzOR5vvJJgz5hphEzRceEPwZxIFfftvP5zN9gO7GOUH89yZBMMC9X/6I81WirZ36IaVqzzGGd6kjhwkhO8zakObxqhWevhVE8ryR21f12nihOXnKPrkohuhfmwUMbK+wX4365SSY9XYQ3Pc3KBAKFemDZ0WIID+iiYCRB4WL8656tk3ypKK9Vc+0uxo2lKWX9lUHyctniQlLvaQqCC/6MsSushLCqOOj59Zp68hmz8YSgMjGywU25J7T7AiuRIYQE9vzOSnRGcH3FQB22e5jCfcbQ4hAw3lN5MCtrB3mQHqwz6RhQQEUaRwjkqdVyUyPgWACxtu/iYVLAtVvT5DV9xgVkMQYmjNcA7UTEKQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VI1PR04MB4991.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(39860400002)(136003)(346002)(366004)(396003)(186003)(8676002)(83380400001)(66476007)(66946007)(86362001)(66556008)(16526019)(2616005)(6916009)(1076003)(52116002)(7696005)(5660300002)(4326008)(6486002)(478600001)(966005)(38100700001)(6666004)(2906002)(36756003)(316002)(54906003)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?ptNP5Qou6uuT5mfsZiPa7frAt+Zl+p0mCN1wQpXVVnfeNNg1f6aYNDWR5UYj?=
 =?us-ascii?Q?LRjzo1nENpdoJys9ZpoZeQSMIN8vdlXzK68nontA7XWnJ1ivFE2Jq9tH5+GX?=
 =?us-ascii?Q?VDMEndjOxXpUYauQdrez/whd6XQgr/sx40MDdQ1moL1GxhdhuYSeAn2uO55o?=
 =?us-ascii?Q?qoMPE+mZklXHvyPj8Sc+yOaHNn/tPTBZr84VCFdAmZXPuxfAK94xbryFRrGh?=
 =?us-ascii?Q?oirZIEo4pCMCST4X3SHBTvyBYtOWH1t+gfY9qYSiQFtQbRQ5r4vKjlAwIhuS?=
 =?us-ascii?Q?ZqA1ytSFwZOdfQ/0ozhNQ3MN6Zze5ycl3mZE98V4/vGGVgq+h0RbzfTv5RUa?=
 =?us-ascii?Q?eOaA2jHTansH8sOmBU+vq3OzRDaorvSjZOZDwjfGcZCScU8P+JsZT00hZ0OW?=
 =?us-ascii?Q?FrxbfzsXnV8zySlbXAyEn946sBgxRWIQsi7NXsxYSFy/Gu8lyGVilu67KAzt?=
 =?us-ascii?Q?SSXV5a3dVVxZPZReUWiWgf71JCTWSq1IdeNmBYejFlja0sn6twJbTPaks3Yv?=
 =?us-ascii?Q?O/cMQndz4xJxMlzVWpCg8CUhDrfApu5Hvfc7FrtaNcnRzIqLKfFC5nt7ldQE?=
 =?us-ascii?Q?rWQtM1pTbdpumQohEVrAmkifpdqCBKGfTtxVVXTB6ZZ3eV5DPZIwqaDwUNqg?=
 =?us-ascii?Q?C4CjJLoDWOYj1b+gti8yeNuJWpHQAlU0YX0XHC9eKFazHXIDeoFSGjGtmbjz?=
 =?us-ascii?Q?MYLoeCa9QhX8M9o9Wu2pRQB+38jUAPUC+gIZA35R3DKHVLpCAbAMMXWva6ad?=
 =?us-ascii?Q?wgxFsU4p+k33VnMB2C+Rh4YxX4WxlacAqlhZj0RQP55/qLB5u6BfLALwwZQ6?=
 =?us-ascii?Q?7ul239GRw1q4+zdVBOGEtAz7EYZQJU1LInXeQUouXGG5vplwfB66DYH6eTmU?=
 =?us-ascii?Q?Giccv8gslRCmirH7Tbktf3kGS8+wxl7cBif2yOKjT9PpX5f69ZHV8upIxmmX?=
 =?us-ascii?Q?dZfp+XJJ/5cNP9ptIB/v5sVVrlLcEZ0365QWUMclcQ3xPKTxuB4EykYr8J6f?=
 =?us-ascii?Q?qOv7vYcqnivYcmk+ZCPFgB3iSj1KCaOjfZ3kbJ/ehjHxXPELm6d+lEj1HoFQ?=
 =?us-ascii?Q?olnUXccJNwZ/JQ3lawzQvXtI/E4rB0chmfUWCpRhSK0mZ1MtJ39uL/+1FjKS?=
 =?us-ascii?Q?BbYgXVMNDAX/hFsegoYNa/0XlEUMc9x8TTtofKrtp8bYzEQSDiazzqLWR2oW?=
 =?us-ascii?Q?86LGl87Fh0fU6mzp+eyItj5YKouepNcBgrPVNbT9k4WSA7ewllMbEeuD+jsp?=
 =?us-ascii?Q?RFHb6CLAqEoGlmfdoTHF4U5shgi1BJzPpjgLvkdgNeNilArgSjais5nOFcxY?=
 =?us-ascii?Q?mrLMc5wBruIlNoG4iZeUM+OOesB4mjGuI9gecO/c/ApJzAxJS07h6lzCJuLZ?=
 =?us-ascii?Q?m1IMplPlMZtMdgfRWwGApuKLTQwX?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b8663f3-e079-4aa4-4cef-08d8e9dd8bc7
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB4991.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Mar 2021 07:15:01.6363 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DoMhqGub4n9H3sSWX7q5Z8ngqTRMUOLQ9wXxvTUtO/saNezSxmR/o/o/JkPKSmZw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB5440
Received-SPF: pass client-ip=62.140.7.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 18 Mar 2021 07:15:15 -0000

Given no core functions on i386-pc would require verifiers to work and
the only consumer of the verifier API is the pgp module, it looks good
to me that we can move the verifiers out of the kernel image and let
moddep.lst to auto-load it when pgp is loaded on i386-pc platform.

This helps to reduce the size of core image and thus can relax the
tension of exploading on some i386-pc system with very short MBR gap
size. See also a very comprehensive summary from Colin [1] about the
details.

[1] https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00240.html

Reported-by: Colin Watson <cjwatson@debian.org>
Signed-off-by: Michael Chang <mchang@suse.com>
---
 configure.ac                |  1 +
 grub-core/Makefile.am       |  2 ++
 grub-core/Makefile.core.def |  8 +++++++-
 grub-core/kern/main.c       |  4 ++++
 grub-core/kern/verifiers.c  | 11 +++++++++++
 include/grub/verify.h       |  9 +++++++++
 6 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 74719416c..bbb91e80b 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1970,6 +1970,7 @@ AC_SUBST(BUILD_LIBM)
 AM_CONDITIONAL([COND_real_platform], [test x$platform !=3D xnone])
 AM_CONDITIONAL([COND_emu], [test x$platform =3D xemu])
 AM_CONDITIONAL([COND_i386_pc], [test x$target_cpu =3D xi386 -a x$platform =
=3D xpc])
+AM_CONDITIONAL([COND_NOT_i386_pc], [test x$target_cpu !=3D xi386 -o x$plat=
form !=3D xpc])
 AM_CONDITIONAL([COND_i386_efi], [test x$target_cpu =3D xi386 -a x$platform=
 =3D xefi])
 AM_CONDITIONAL([COND_ia64_efi], [test x$target_cpu =3D xia64 -a x$platform=
 =3D xefi])
 AM_CONDITIONAL([COND_i386_qemu], [test x$target_cpu =3D xi386 -a x$platfor=
m =3D xqemu])
diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
index ee88e44e9..fca0df9de 100644
--- a/grub-core/Makefile.am
+++ b/grub-core/Makefile.am
@@ -93,7 +93,9 @@ KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/parti=
tion.h
 KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/stack_protector.h
 KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/term.h
 KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/time.h
+if COND_NOT_i386_pc
 KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/verify.h
+endif
 KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/mm_private.h
 KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/net.h
 KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/memory.h
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 8022e1c0a..77fdccdb1 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -141,7 +141,7 @@ kernel =3D {
   common =3D kern/rescue_parser.c;
   common =3D kern/rescue_reader.c;
   common =3D kern/term.c;
-  common =3D kern/verifiers.c;
+  nopc =3D kern/verifiers.c;
=20
   noemu =3D kern/compiler-rt.c;
   noemu =3D kern/mm.c;
@@ -946,6 +946,12 @@ module =3D {
   cppflags =3D '-I$(srcdir)/lib/posix_wrap';
 };
=20
+module =3D {
+  name =3D verifiers;
+  common =3D kern/verifiers.c;
+  enable =3D i386_pc;
+};
+
 module =3D {
   name =3D hdparm;
   common =3D commands/hdparm.c;
diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c
index 73967e2f5..c7c6d2d0b 100644
--- a/grub-core/kern/main.c
+++ b/grub-core/kern/main.c
@@ -29,7 +29,9 @@
 #include <grub/command.h>
 #include <grub/reader.h>
 #include <grub/parser.h>
+#ifndef GRUB_MACHINE_PCBIOS
 #include <grub/verify.h>
+#endif
=20
 #ifdef GRUB_MACHINE_PCBIOS
 #include <grub/machine/memory.h>
@@ -275,8 +277,10 @@ grub_main (void)
   grub_printf ("Welcome to GRUB!\n\n");
   grub_setcolorstate (GRUB_TERM_COLOR_STANDARD);
=20
+#ifndef GRUB_MACHINE_PCBIOS
   /* Init verifiers API. */
   grub_verifiers_init ();
+#endif
=20
   grub_load_config ();
=20
diff --git a/grub-core/kern/verifiers.c b/grub-core/kern/verifiers.c
index 75d7994cf..85887917d 100644
--- a/grub-core/kern/verifiers.c
+++ b/grub-core/kern/verifiers.c
@@ -221,8 +221,19 @@ grub_verify_string (char *str, enum grub_verify_string=
_type type)
   return GRUB_ERR_NONE;
 }
=20
+#ifdef GRUB_MACHINE_PCBIOS
+GRUB_MOD_INIT(verifiers)
+#else
 void
 grub_verifiers_init (void)
+#endif
 {
   grub_file_filter_register (GRUB_FILE_FILTER_VERIFY, grub_verifiers_open)=
;
 }
+
+#ifdef GRUB_MACHINE_PCBIOS
+GRUB_MOD_FINI(verifiers)
+{
+  grub_file_filter_unregister (GRUB_FILE_FILTER_VERIFY);
+}
+#endif
diff --git a/include/grub/verify.h b/include/grub/verify.h
index cd129c398..6fde244fc 100644
--- a/include/grub/verify.h
+++ b/include/grub/verify.h
@@ -64,10 +64,14 @@ struct grub_file_verifier
   grub_err_t (*verify_string) (char *str, enum grub_verify_string_type typ=
e);
 };
=20
+#ifdef GRUB_MACHINE_PCBIOS
+extern struct grub_file_verifier *grub_file_verifiers;
+#else
 extern struct grub_file_verifier *EXPORT_VAR (grub_file_verifiers);
=20
 extern void
 grub_verifiers_init (void);
+#endif
=20
 static inline void
 grub_verifier_register (struct grub_file_verifier *ver)
@@ -81,7 +85,12 @@ grub_verifier_unregister (struct grub_file_verifier *ver=
)
   grub_list_remove (GRUB_AS_LIST (ver));
 }
=20
+#ifdef GRUB_MACHINE_PCBIOS
+grub_err_t
+grub_verify_string (char *str, enum grub_verify_string_type type);
+#else
 extern grub_err_t
 EXPORT_FUNC (grub_verify_string) (char *str, enum grub_verify_string_type =
type);
+#endif
=20
 #endif /* ! GRUB_VERIFY_HEADER */
--=20
2.26.2


