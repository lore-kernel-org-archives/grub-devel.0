Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pmTmn-0006Ag-8g
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2023 02:16:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pmTmj-00069E-TC
 for grub-devel@gnu.org; Wed, 12 Apr 2023 02:16:50 -0400
Received: from mail-ve1eur01on2081.outbound.protection.outlook.com
 ([40.107.14.81] helo=EUR01-VE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pmTmh-0006U1-UO
 for grub-devel@gnu.org; Wed, 12 Apr 2023 02:16:49 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KH7bG5PdWroVFGSl8+fv2Jrcgs0IwWAE7I1cg3st6Fn7aEDsnWJyqzyWfPw8yexBQFandPChz3OZ7qI5CutH5VWpVp5+kuM9MXqThJyr/f8EfObyJMNIc3mEcl/Llz/Y9/LqSjx+8z/DFRcEj35hkAw8z7VhblYbaONe3LXBL4iuxnrBWRyuaLvy2OHBwKYI6VQYuxRztQirA31a1FIUPIkIbVlC8puI9NVDKBkUT7JGPev0QzOO/tvG+1EvkF9ylbeOj0nCXUoV+dzL80rVxFUvmpM3JH4iECu2GP8sFQOzoBYk9jofonJl8RgvCUsu8M3ma7jT2uN7kPcV3jFTLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0z0pVMJC9LkTopKtVhgAjr4rBAdW5kgoBEuiaNb3dnA=;
 b=Y4e658r9uPerSWSb7YWe6x7bsSko7qFjLROcvTHhXK8r5f1H7m/bWHPgJTnzH6ixKb4jeHyX2FTFeqzTJxogaUqSqJD2NEi1G9B3E2m9GyCTOMEk8YPjIMLZhx+jBjzEBuVyW/MsP4B7FS3lqi+29HCLPk31hVL4B5EnLOCa2gt1i7/XATZltOmyvcs0g5K+P65AZVr94KL33rsGH8XtK2GtlvWsz/2Sdf+96Tro0RDIWiOUkobf9gKw047QdKypA7cOwUF+zMY0B/UjuAbBqZ/jJ6rHvXRaxxjl86dYScuxclVRWpeAeO4s5L27Srm1Xz2oE00+FxDk8dJLhfyQNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0z0pVMJC9LkTopKtVhgAjr4rBAdW5kgoBEuiaNb3dnA=;
 b=XUTxOGLk8B376VPmnvb06zrJ3tORDLmjrs1OrpUdqn1JCWGUNZL0huKVp2OX235+R3F5FwtT8IIDw8ttO9fmCzaBy9umeBsFpsHrLYU4Hdc1dZteLzv1E0I0xWs0SGCSn2ZMnLXJyOp4LqEt1erYs92UuJ6MTDuMU2xRyXWTLNdlcqHIytPzUFCqNNHJ3U2oJ/wmBVmqo4uWpt0CfZqtbkU9DeW1KT5/JjauVczdSlQ59lm/J+aCfURuG2HSJ8xEbhIEj0tUTyhl8aFAW1yzg97cgz4G9CHSIgcPT1ClNQ1ESkM8WkWworLudTG6VRhzE8xo6rLsdqAPAClvus9XKQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by DU0PR04MB9297.eurprd04.prod.outlook.com (2603:10a6:10:354::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6298.30; Wed, 12 Apr
 2023 06:16:10 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::8e45:fffd:c1eb:3ebd]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::8e45:fffd:c1eb:3ebd%4]) with mapi id 15.20.6277.038; Wed, 12 Apr 2023
 06:16:10 +0000
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Subject: [PATCH v3 03/12] libtasn1: disable code not needed in grub
Date: Wed, 12 Apr 2023 14:15:44 +0800
Message-Id: <20230412061553.7597-4-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230412061553.7597-1-glin@suse.com>
References: <20230412061553.7597-1-glin@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR0P281CA0253.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:af::8) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|DU0PR04MB9297:EE_
X-MS-Office365-Filtering-Correlation-Id: a39ffee6-d8a1-49b6-b75e-08db3b1d68e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: GdRK640vXH5FAGRp7YpFUC/mzf+Z6XLiVreKwzC83azJPKvsNSqvzRwnktaKBgizTlrJgDPBtlzgTdkp/owUikvSe16a3qyKOhbPrA+3+9kR8dngFwzFycR1qBCMNo9iSv8lOyqoTIHxXGCQuY+hfRUXz6pUuOrO904iay5/JsDxuwkjErYILDZ20HsZpM+BMkTGK48xgFvuiPV7y39UyMDBapiMTgOhSO3DO+fyP1ww40Jq2nkIzRCvjjaraYJ8D2tzRO+QXrbplFZXnYOdpUWk2ZO75AqAY2k9r8uY4bVdepfCFMJSbiyjCSE1UNHzTKqrV0f9HLKh52Y0OtA1T/daHQ61ryS+MR7hs9iirnYIkSOr+Of66u7f8OpeRJS3JshKytB5ZbOHP22wT8H0vfU6iZDaxxzJTKcLWS2hoxPIKCr43j/dWHdPHvMkvcl69LX1MJexOY/IqCuW6oyd9Kgei2aoRh+UQ9s2casRnWHoA5txGT8TkTzYotep4y7/sTW6/lEXHz0xJ8mWPLiUNJlTFoNRRy7JfokVG6WY6GNqpRJ4Zga0UsH5AHDO+Ejo
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39860400002)(346002)(366004)(376002)(136003)(396003)(451199021)(478600001)(6916009)(4326008)(66556008)(66946007)(66476007)(5660300002)(54906003)(316002)(8936002)(8676002)(41300700001)(7416002)(38100700002)(83380400001)(186003)(2616005)(6666004)(107886003)(26005)(6512007)(1076003)(6486002)(6506007)(36756003)(86362001)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?f0RvC5z2bRB3lijJnOxqdmQlJdFCfID8ZkKvSDJN4htwgIoxkbiSiO1iOxEf?=
 =?us-ascii?Q?sMvWAkP/aEfvmLfPZFOBDl+52OxVqEE4vx06yzm4zaX40kqlbVrG4TYCpOok?=
 =?us-ascii?Q?bURn+DaQ73Pn/CxBF/qfe18gDKNqchkJBffAnt5LQHGO/5g7c41BytGmjwi6?=
 =?us-ascii?Q?3Pmn4SBFerWx5SaWQps/1K3bujgbVe7jbzW3mqCdOjbdc8fedZsdjEBsFxz5?=
 =?us-ascii?Q?w4zhndomr5LMrArSeE79rtoxTjFzRdyBmztglYS5Ff+sbculkT76nYh3aD3l?=
 =?us-ascii?Q?XJOzNtDnuLRB10LEqLCyXEf53XCMlDndtfhHudjrPwqcApkFZCTdsNEowBoK?=
 =?us-ascii?Q?fiaBEycnZNaRsDjihU4U6QzMisj5Gkrp++zZi9ZFvr+tGmpU/c1ZrO3ZKU13?=
 =?us-ascii?Q?YVrkFqxktLJCLkyr0h41dEDW8Bm4/s5szGRnbp9fexPvczGibQPs7MtXRPYz?=
 =?us-ascii?Q?9KL3IbBMgE0B6KNVnpEsg2uZ7l+f+o693+PLnOg2fIOX6TmvPAElLujEBp7Q?=
 =?us-ascii?Q?3kylJPBh6kiNPdJn5CZpBeEr8ybmFbk5EF/wNyAVyL1uTAU3N9beHn/uMee7?=
 =?us-ascii?Q?q04TIJbHaB1Dx/WpIE/uFY2EaUkEoC29oaAQLrVXpsETAkssyeD+U08wXOgj?=
 =?us-ascii?Q?cjtcgI91q3U1CuQyK4IegdAdxBJJ2BuLffM7oNjS1UUaFQY3Kltp9myq2gH1?=
 =?us-ascii?Q?TQTIrvdpBK8HMwa+d/vbFTDIMSzYyPjt0bf8qtyIUkAD12g/d1M3sYPQku2N?=
 =?us-ascii?Q?kruQRSGXeetFpv8bMZ0pGnwuaLl/tDbW9NkQnNQ0ypNNsu65jPK/NHc4Eb18?=
 =?us-ascii?Q?OZ6pMmBkGJsdLjNowbhc9S3DDYD501V5phxrCINSkA5vB6Wrhl1P2DONFmyi?=
 =?us-ascii?Q?QZt+6V8C9rXnTGjVOCBsS1BCs+XbuDmxO8mRv+S0XBpArsdw/Qq4CMsGn0QL?=
 =?us-ascii?Q?hcEZjvPWgB6Rh9Cs1vTYu5OVsd0Ipb1gNS4j3VhXAv4OBNOTTICdKmyegGzf?=
 =?us-ascii?Q?UM8tdUJ/BcDp5F6okrtUs5H17MZsf+Ng6EyD5F5lBm4pBduAxRlBICPhPuxr?=
 =?us-ascii?Q?ts66skCB4BIP6GVC/sRsQ1YYuf45egL4beX6NaZZdQsVJJj0/W9kwBrYv9WS?=
 =?us-ascii?Q?HRKiFsm8CUoE8jchiYmImwp1GURxgS7u87jPhNPN5UXQcZJysNeIJTZMkZEC?=
 =?us-ascii?Q?vO7c1Z6Cg94XnMCeIlW4FkJCagrWhg66bZIudDqu/Gr6j2J+ZnzroalWZInT?=
 =?us-ascii?Q?wis6p4zu6mBhqTUVRoTeFmEAk9oWur13H4CXWrKdKCdZEFlYLtG+RgymdJ+z?=
 =?us-ascii?Q?1m2ORQ6jGbqEnJaOX+Q1xJSX8MKSSFitbTVVPegj/d3ZAx4uJxXJSJAhJmCV?=
 =?us-ascii?Q?anMjgbFfbHeKitlcYFxy6TJHCJVGmDfaYYM/scWIFNKhAg7SsW3cA2I5H8C9?=
 =?us-ascii?Q?6rZKTUohOuM9jKt5QftMYkFue7vJ3B14deZ/v3qVfUC8a1tZlZOaV5XTLPkh?=
 =?us-ascii?Q?99nnBHguQc53aQ0UgZILY5Jh/AHt41zIKmTqEf7q6Oomr/rWVsodPHcG7pzj?=
 =?us-ascii?Q?81inl4UKnxvWWW3HW/U=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a39ffee6-d8a1-49b6-b75e-08db3b1d68e2
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Apr 2023 06:16:10.6258 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eDgs4UuUvXUDkL4PZTVplObB6W/z/+JZnLceDq6M0u7n3AyGGs9PUw0arBwVvF/w
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9297
Received-SPF: pass client-ip=40.107.14.81; envelope-from=GLin@suse.com;
 helo=EUR01-VE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 RCVD_IN_VALIDITY_RPBL=1.31, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 12 Apr 2023 06:16:51 -0000

From: Daniel Axtens <dja@axtens.net>

We don't expect to be able to write ASN.1, only read it,
so we can disable some code.

Do that with #if 0/#endif, rather than deletion. This means
that the difference between upstream and grub is smaller,
which should make updating libtasn1 easier in the future.

With these exclusions we also avoid the need for minmax.h,
which is convenient because it means we don't have to
import it from gnulib.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Signed-off-by: Gary Lin <glin@suse.com>
---
 grub-core/lib/libtasn1/lib/coding.c    | 12 ++++++++++--
 grub-core/lib/libtasn1/lib/decoding.c  |  2 ++
 grub-core/lib/libtasn1/lib/element.c   |  4 ++--
 grub-core/lib/libtasn1/lib/errors.c    |  3 +++
 grub-core/lib/libtasn1/lib/structure.c | 10 ++++++----
 include/grub/libtasn1.h                | 15 +++++++++++++++
 6 files changed, 38 insertions(+), 8 deletions(-)

diff --git a/grub-core/lib/libtasn1/lib/coding.c b/grub-core/lib/libtasn1/lib/coding.c
index ea5bc370e..841fe47a9 100644
--- a/grub-core/lib/libtasn1/lib/coding.c
+++ b/grub-core/lib/libtasn1/lib/coding.c
@@ -30,11 +30,11 @@
 #include "parser_aux.h"
 #include <gstr.h>
 #include "element.h"
-#include "minmax.h"
 #include <structure.h>
 
 #define MAX_TAG_LEN 16
 
+#if 0
 /******************************************************/
 /* Function : _asn1_error_description_value_not_found */
 /* Description: creates the ErrorDescription string   */
@@ -58,6 +58,7 @@ _asn1_error_description_value_not_found (asn1_node node,
   Estrcat (ErrorDescription, "' not found");
 
 }
+#endif
 
 /**
  * asn1_length_der:
@@ -244,6 +245,7 @@ asn1_encode_simple_der (unsigned int etype, const unsigned char *str,
   return ASN1_SUCCESS;
 }
 
+#if 0
 /******************************************************/
 /* Function : _asn1_time_der                          */
 /* Description: creates the DER coding for a TIME     */
@@ -278,7 +280,7 @@ _asn1_time_der (unsigned char *str, int str_len, unsigned char *der,
 
   return ASN1_SUCCESS;
 }
-
+#endif
 
 /*
 void
@@ -519,6 +521,7 @@ asn1_bit_der (const unsigned char *str, int bit_len,
 }
 
 
+#if 0
 /******************************************************/
 /* Function : _asn1_complete_explicit_tag             */
 /* Description: add the length coding to the EXPLICIT */
@@ -595,6 +598,7 @@ _asn1_complete_explicit_tag (asn1_node node, unsigned char *der,
 
   return ASN1_SUCCESS;
 }
+#endif
 
 const tag_and_class_st _asn1_tags[] = {
   [ASN1_ETYPE_GENERALSTRING] =
@@ -647,6 +651,8 @@ const tag_and_class_st _asn1_tags[] = {
 
 unsigned int _asn1_tags_size = sizeof (_asn1_tags) / sizeof (_asn1_tags[0]);
 
+
+#if 0
 /******************************************************/
 /* Function : _asn1_insert_tag_der                    */
 /* Description: creates the DER coding of tags of one */
@@ -1423,3 +1429,5 @@ error:
   asn1_delete_structure (&node);
   return err;
 }
+
+#endif
\ No newline at end of file
diff --git a/grub-core/lib/libtasn1/lib/decoding.c b/grub-core/lib/libtasn1/lib/decoding.c
index b9245c486..92fc87c23 100644
--- a/grub-core/lib/libtasn1/lib/decoding.c
+++ b/grub-core/lib/libtasn1/lib/decoding.c
@@ -1620,6 +1620,7 @@ asn1_der_decoding (asn1_node * element, const void *ider, int ider_len,
   return asn1_der_decoding2 (element, ider, &ider_len, 0, errorDescription);
 }
 
+#if 0
 /**
  * asn1_der_decoding_element:
  * @structure: pointer to an ASN1 structure
@@ -1650,6 +1651,7 @@ asn1_der_decoding_element (asn1_node * structure, const char *elementName,
 {
   return asn1_der_decoding (structure, ider, len, errorDescription);
 }
+#endif
 
 /**
  * asn1_der_decoding_startEnd:
diff --git a/grub-core/lib/libtasn1/lib/element.c b/grub-core/lib/libtasn1/lib/element.c
index d4c558e10..5c7941e53 100644
--- a/grub-core/lib/libtasn1/lib/element.c
+++ b/grub-core/lib/libtasn1/lib/element.c
@@ -191,7 +191,7 @@ _asn1_append_sequence_set (asn1_node node, struct node_tail_cache_st *pcache)
   return ASN1_SUCCESS;
 }
 
-
+#if 0
 /**
  * asn1_write_value:
  * @node_root: pointer to a structure
@@ -646,7 +646,7 @@ asn1_write_value (asn1_node node_root, const char *name,
 
   return ASN1_SUCCESS;
 }
-
+#endif
 
 #define PUT_VALUE( ptr, ptr_size, data, data_size) \
 	*len = data_size; \
diff --git a/grub-core/lib/libtasn1/lib/errors.c b/grub-core/lib/libtasn1/lib/errors.c
index aef5dfe6f..0175ddedb 100644
--- a/grub-core/lib/libtasn1/lib/errors.c
+++ b/grub-core/lib/libtasn1/lib/errors.c
@@ -57,6 +57,8 @@ static const libtasn1_error_entry error_algorithms[] = {
   {0, 0}
 };
 
+
+#if 0
 /**
  * asn1_perror:
  * @error: is an error returned by a libtasn1 function.
@@ -73,6 +75,7 @@ asn1_perror (int error)
   const char *str = asn1_strerror (error);
   fprintf (stderr, "LIBTASN1 ERROR: %s\n", str ? str : "(null)");
 }
+#endif
 
 /**
  * asn1_strerror:
diff --git a/grub-core/lib/libtasn1/lib/structure.c b/grub-core/lib/libtasn1/lib/structure.c
index 512dd601f..3e1e35ba5 100644
--- a/grub-core/lib/libtasn1/lib/structure.c
+++ b/grub-core/lib/libtasn1/lib/structure.c
@@ -76,7 +76,7 @@ _asn1_find_left (asn1_node_const node)
   return node->left;
 }
 
-
+#if 0
 int
 _asn1_create_static_structure (asn1_node_const pointer,
 			       char *output_file_name, char *vector_name)
@@ -155,7 +155,7 @@ _asn1_create_static_structure (asn1_node_const pointer,
 
   return ASN1_SUCCESS;
 }
-
+#endif
 
 /**
  * asn1_array2tree:
@@ -721,7 +721,7 @@ asn1_create_element (asn1_node_const definitions, const char *source_name,
   return res;
 }
 
-
+#if 0
 /**
  * asn1_print_structure:
  * @out: pointer to the output file (e.g. stdout).
@@ -1062,7 +1062,7 @@ asn1_print_structure (FILE * out, asn1_node_const structure, const char *name,
 	}
     }
 }
-
+#endif
 
 
 /**
@@ -1158,6 +1158,7 @@ asn1_find_structure_from_oid (asn1_node_const definitions,
   return NULL;			/* ASN1_ELEMENT_NOT_FOUND; */
 }
 
+#if 0
 /**
  * asn1_copy_node:
  * @dst: Destination asn1 node.
@@ -1207,6 +1208,7 @@ asn1_copy_node (asn1_node dst, const char *dst_name,
 
   return result;
 }
+#endif
 
 /**
  * asn1_dup_node:
diff --git a/include/grub/libtasn1.h b/include/grub/libtasn1.h
index 51cc7879f..507e0679e 100644
--- a/include/grub/libtasn1.h
+++ b/include/grub/libtasn1.h
@@ -318,6 +318,8 @@ extern "C"
 /*  Functions definitions          */
 /***********************************/
 
+/* These functions are not used in grub and should not be referenced. */
+# if 0
   extern ASN1_API int
     asn1_parser2tree (const char *file,
 		      asn1_node * definitions, char *error_desc);
@@ -326,14 +328,17 @@ extern "C"
     asn1_parser2array (const char *inputFileName,
 		       const char *outputFileName,
 		       const char *vectorName, char *error_desc);
+# endif
 
   extern ASN1_API int
     asn1_array2tree (const asn1_static_node * array,
 		     asn1_node * definitions, char *errorDescription);
 
+# if 0
   extern ASN1_API void
     asn1_print_structure (FILE * out, asn1_node_const structure,
 			  const char *name, int mode);
+# endif
 
   extern ASN1_API int
     asn1_create_element (asn1_node_const definitions,
@@ -347,9 +352,11 @@ extern "C"
   extern ASN1_API int
     asn1_delete_element (asn1_node structure, const char *element_name);
 
+# if 0
   extern ASN1_API int
     asn1_write_value (asn1_node node_root, const char *name,
 		      const void *ivalue, int len);
+# endif
 
   extern ASN1_API int
     asn1_read_value (asn1_node_const root, const char *name,
@@ -366,9 +373,11 @@ extern "C"
     asn1_number_of_elements (asn1_node_const element, const char *name,
 			     int *num);
 
+# if 0
   extern ASN1_API int
     asn1_der_coding (asn1_node_const element, const char *name,
 		     void *ider, int *len, char *ErrorDescription);
+# endif
 
   extern ASN1_API int
     asn1_der_decoding2 (asn1_node * element, const void *ider,
@@ -379,6 +388,7 @@ extern "C"
     asn1_der_decoding (asn1_node * element, const void *ider,
 		       int ider_len, char *errorDescription);
 
+# if 0
 /* Do not use. Use asn1_der_decoding() instead. */
   extern ASN1_API int
     asn1_der_decoding_element (asn1_node * structure,
@@ -386,6 +396,7 @@ extern "C"
 			       const void *ider, int len,
 			       char *errorDescription)
     _ASN1_GCC_ATTR_DEPRECATED;
+# endif
 
   extern ASN1_API int
     asn1_der_decoding_startEnd (asn1_node element,
@@ -411,12 +422,16 @@ extern "C"
 							    const char
 							    *oidValue);
 
+# if 0
     __LIBTASN1_PURE__
     extern ASN1_API const char *asn1_check_version (const char *req_version);
+# endif
 
   __LIBTASN1_PURE__ extern ASN1_API const char *asn1_strerror (int error);
 
+# if 0
   extern ASN1_API void asn1_perror (int error);
+# endif
 
 # define ASN1_MAX_TAG_SIZE 4
 # define ASN1_MAX_LENGTH_SIZE 9
-- 
2.35.3


