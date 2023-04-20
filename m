Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ppOXO-0002mh-1Z
	for mharc-grub-devel@gnu.org; Thu, 20 Apr 2023 03:17:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1ppOXM-0002mP-N8
 for grub-devel@gnu.org; Thu, 20 Apr 2023 03:17:00 -0400
Received: from mail-he1eur04on2053.outbound.protection.outlook.com
 ([40.107.7.53] helo=EUR04-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1ppOXK-00028Q-Jo
 for grub-devel@gnu.org; Thu, 20 Apr 2023 03:17:00 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bR9gCypQRfmLrLJdtybbIo+EY9Wu6dv6nc3GW72xBmBoMhayqyJ9zVqWPIZn1iBlxZ31HW5ZrnIP/ibpbbht9/8INlarQFHsFk19DldNaHxq2c/fp6n8vN33g7cv7OJmLsqcnJnFQBbh8fFvWqnc9fBa/tJWHylk2IsaRYki58Gjgr8UEWvB/XSUcUFH7Dn+1laAEQvxzvnD1qq/1bDIclpMdZoMQKKPfBqLdAchqr+SaamX7TulDoPvDF2Cv5W8HaxTDPeb0fVZ6MIHzvzAJcw5b7Hxq4ggCWswV1YLMOwUveIPXGdkaiaxNuL71i5N2yIyK5fFErYEaEzW1lIKsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0z0pVMJC9LkTopKtVhgAjr4rBAdW5kgoBEuiaNb3dnA=;
 b=Vcq5JfbvuGYRepAFBsGSVfdiFyWGLz4yhcgScRizY6zqGEgu0BQSiZuWn06ioQEiH8iSbCOYcbfpflTV4u4+H2JZRZu0lrk+RZhL2KvU4QsZYOKs0Q9HBFyHFEeKik4IgAKkxrV5xf2PpfbKPDv2KGCROeRDBjPch67X2JA2P/0Mb8UlAQ024S0lDIj3KdV/ntkdDq9BIOR6R4sdY2WV4u3nwGs5Hmjy4OWroW12gK6AUZL1M+xL8gM7hUa9NxfUmCoHMUNiNUaTpYRzd/FoxnJ7q90GNTEt3KDkWCdkSieBNewCcWPK4TXlSs+Db4YPu5Bkl1+ZhnBl6vdjWpUX2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0z0pVMJC9LkTopKtVhgAjr4rBAdW5kgoBEuiaNb3dnA=;
 b=IfTqHHMp/v1B3t35AgAlIdA2BBuveIvior+pIEmQtyVI/0TS4osY8Rhid/nKBccgb6IMPvYWXfgt7fZDDwzwcfQBnwfF/u2xEuAUz9IxLowSafcErpvv4ayLP1LNCPO4id3wBCCygwwIqIbN9ZRmouIz4TK0+r5uV/czjJTMmPKJaaL6F+jg8gbkydzw1KPDgtZ99CA9mP1AZAOiWEj72OBaIMvE3An/c4W37ANdIfOTRNpG50smwnL/NMXHU3AesLMc/+dQ+1XH1eF1BhQKRYQ320bM50wiZiMbVunDLwb9pXeByuxDPaDX+MtrXNhgZDvpQHyMflN0y619DxsFrw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PAXPR04MB8094.eurprd04.prod.outlook.com (2603:10a6:102:1c1::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6319.22; Thu, 20 Apr
 2023 07:16:31 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::dc0f:b8e1:84c9:2906]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::dc0f:b8e1:84c9:2906%6]) with mapi id 15.20.6298.045; Thu, 20 Apr 2023
 07:16:31 +0000
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Subject: [PATCH v4 03/12] libtasn1: disable code not needed in grub
Date: Thu, 20 Apr 2023 15:15:39 +0800
Message-Id: <20230420071548.28286-4-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230420071548.28286-1-glin@suse.com>
References: <20230420071548.28286-1-glin@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0160.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:383::7) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|PAXPR04MB8094:EE_
X-MS-Office365-Filtering-Correlation-Id: bd99594a-2f2d-448d-c8fc-08db416f2a4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: WaKxzALeWmXyUCie4uRhe8BXvc/UlwLoXQmU1Zn5kbBIYz3R9fWgj6BK11xhyZ9HhT6AgEmYFnDc0k49FbKWyBdQCaiERTwLlGDGBzCXhjD/PnpA1pYAL05Kh41J3f0TFdzayHbX3I7n8X6kLxgKPVvbE3260bvK2it1z4KE3QYr/RiysMt3E3pX6S1m+tgJGsKIg92be7fc9/J3t7tpgYA9kE8P5pAcE3ndksJg7hrbxN3KcGbDGyua3qp7lZNOVDJhZwmRb/KFKxPSe64qBIO5EayDHYyXWxsnXk7ovMkK17uxVXQYYG+KdppBt0urV2YY4Pa3qVQPLgJsCseDN2CZFuKC0vEDgohmQyh2cCwiFy5JfWe/lZ0kTOVTYgi0XAeT8YhqijunDYMWV4R7+d5dNX8vMcgB1uGV1RsBS2uucd+RsKVa9VQ9W1i3nGEZ9kjnId2Ixz/D168UA9I4LHFGdLl30FCW7R7hOzZZq382nkqPB52E6VssONmDKYEdzdgmOnz6fLz83IFSuLKxGkdWzPNslaeT1PKg7NDYMFR9fzghdvdZb2wsj+9lYcy/
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(136003)(39860400002)(366004)(396003)(346002)(376002)(451199021)(6916009)(26005)(6512007)(186003)(4326008)(316002)(6506007)(1076003)(8676002)(8936002)(2906002)(36756003)(86362001)(5660300002)(7416002)(478600001)(54906003)(83380400001)(41300700001)(2616005)(38100700002)(6486002)(66556008)(107886003)(66476007)(66946007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Z9k1G3CglY256CciZOm7cVJzWZfAvln3T+iRVvZunT3Q7vhTqc5mlsrKIYk7?=
 =?us-ascii?Q?qj2rHkeFNxSMNDdo6hVFWjNK4kOyDqc+IPsoPd6neUcLy3gbMhvhnES1Rbtl?=
 =?us-ascii?Q?KJOL8owtC2yXkaZmIBbFIon6gwfcphvBKAUSF+BJVQ51LlhaMDXzhWzOfGEC?=
 =?us-ascii?Q?TesbZjZche0JLVkm8zoqIOFjmS5N7pXal2E5pP/9+UkdHS6gUJbcG1VKeewW?=
 =?us-ascii?Q?jf9dzE6jBa2ncmJ31TO78rzLTjusejRf8Us7IkSyBWTJP/VwLB2h7peOhfKy?=
 =?us-ascii?Q?13opzspmF72vSt79SbwwBnJkGwfdmtXhVbA6p86DhbTBG79PnLW0JU3CHLu7?=
 =?us-ascii?Q?Dq1zJHgfdQVjLmqr+Tl4BSH0+1dScymMnDxsCGQu5NEVAv3GvW7kEYVJsJEd?=
 =?us-ascii?Q?sxa4vJrQabyuXK8y43ww2gNxtYZMPTXoJXBcMU0ArAYto6UCSs8f+jkyZxcB?=
 =?us-ascii?Q?F9v0/1YCrDsDQrmyZSpXERUdvnr8XjtOPCdpYo3U28ylAJfEg8wI3PHL4r2Q?=
 =?us-ascii?Q?w8IUlG94K/5fJK1/GdgxfPctgQFHD+kuJcV7Odn2IK7deuoWna33pKhczMyg?=
 =?us-ascii?Q?BaHL2kV/RtacR0s4TWC0U0377vXqDcU4tkVrf/cbfyFdGtn5QO01Kc35s/9w?=
 =?us-ascii?Q?FpQGr5qOs7qIpxidFDTOjpp6waZTM38EKQfSgnqJggkjVl/5MdTtpXHp+tyl?=
 =?us-ascii?Q?8XOURTNaFALKrZe9MmxgfS5fiqgBqD/F5XvI/JpWYAyPNgR9vqvRFDZcKDQS?=
 =?us-ascii?Q?5ghZhvBihJ3TQQG2LUSeu7Ox/gzWDvpGC1q3790J1l7cAnBTqH51adAxfSOs?=
 =?us-ascii?Q?QgHQe5YFhGCtrQ6lac+PvYDDZ3F6h3DNbhRCLzUgNJpOdT7mlPITNrR4ayxu?=
 =?us-ascii?Q?0Q4UpPpeWj/8C15AUDX4O3hAbjUN7jr3HTVlvQrkcZUzRqThqXqgH/DuaJPG?=
 =?us-ascii?Q?RK8yN68jCl6YJeqQBaJyw/h85rkoTQUB31u6TrByof5cNfayHSm/2kgTyD6c?=
 =?us-ascii?Q?tD6EpvAXBQWTrtou1Mruj2N9ei95GHx6JNUWR6TLRRZYu6zorphtFOtNalWO?=
 =?us-ascii?Q?NWAtidhwbBCT8gpTfbc/4HjUjylpQPA4b78nvyaqrIVulNx8sMQ8/KdwoJg/?=
 =?us-ascii?Q?oxZLfmc4b0hedSJ5D6Wqi9O/tUesmQkArmrPA23I2pxjpzEvuv9vLmZnXfL9?=
 =?us-ascii?Q?YJ0MrM1Enbl8I5IZB/y9BmleO9c0WkQIqMkKyVwzgtIFDktx/r8amln+jh7/?=
 =?us-ascii?Q?+c+CmWIpq30Jls0bZJ7a25WVUiE1CIO+XrfCErIszAaDwYOcfPIDwdAF6eex?=
 =?us-ascii?Q?Ri8COBEAZvtXVwTRCIRbJKoUNynDWe3jqpQFW1Fn+9HCzoQa9j+tTx5s7kLt?=
 =?us-ascii?Q?tvCAEhjM6FnCnZAqouR1WAt3eAQPy1QlTCgb0hTr1O19Lom2xx36xH6jQhAf?=
 =?us-ascii?Q?+e22W4uoquPgPPNG2/gXds0JuXquJ9hBeiqBMYG+Vd3oMsBax3MnX0hPfy7d?=
 =?us-ascii?Q?yfcrQ1HDxA4+/aM6YY+O3Fuzg3SnUoTXbdY2otDFfCU5LoromoUQKEkVmv3M?=
 =?us-ascii?Q?HljiHVJkox9oUxIvhDz2loNvjPQu/biXXqfSe0Od?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd99594a-2f2d-448d-c8fc-08db416f2a4c
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Apr 2023 07:16:31.1180 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OvaAHBxtOrX4lKSngXs8u1n71uFmPS+sE8klxlN+FHSrmxmegPtqjT2egcULqnjl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8094
Received-SPF: pass client-ip=40.107.7.53; envelope-from=GLin@suse.com;
 helo=EUR04-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 20 Apr 2023 07:17:00 -0000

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


