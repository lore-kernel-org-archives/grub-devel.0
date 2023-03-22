Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1petZ5-00033K-6Z
	for mharc-grub-devel@gnu.org; Wed, 22 Mar 2023 04:11:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1petZ4-000338-3Z
 for grub-devel@gnu.org; Wed, 22 Mar 2023 04:11:22 -0400
Received: from mail-ve1eur01on2044.outbound.protection.outlook.com
 ([40.107.14.44] helo=EUR01-VE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1petZ2-0002y4-6e
 for grub-devel@gnu.org; Wed, 22 Mar 2023 04:11:21 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jedO1pDqe2OOLsH4uqX/19kmoiSJrUI4EUoTzXuHUviff1t/4fk0hgCHcwdPL8E8L87DeRs9TrZ5OvHsFYepWRVo9E2Gzi6FagwK69jsC5ZJm1f7ibvqBXspUWni5FhbLvp0sA+vb9O6sYxAnxKNf72/+vsRIzyAADioSyPFHYZxR/hq1U2iPC86cGF+wJXflei2Nzy8YRfYGZOO891SE1e/9A/Osp85h4grcKVjJApS9erwBIxq61i7xq4ZK28oAR7r5Ryu9nbkfdq8UqqawDw6P+O92yqlikEzUGnx7DnW6cs0otgU/iByFq+/46mACsOFOq9rbVf2KQJT81ctOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0z0pVMJC9LkTopKtVhgAjr4rBAdW5kgoBEuiaNb3dnA=;
 b=eF3dNx+mxAgLnkKOYb5EE3LFkquc1zsXjn+xP+N0zTWc8X2TUM9jDaDLbL0lOzOx8ZTAlXDDlDmtPf4yC6mtJGELFxj8Z1/MvDSJgrO6ExKmXhJCXReqT5eK5Ty4ueBUTNgo2Jlpun1hnbu6PCRTttr8F3pREtdmJJIFEqbaMVkSfKYYhU4SfNtcpQ1zTKdFJOTlXabpdu+chZKp7pmFTK9j+uQb6CpuPlzYhKGpvFbZYqBhjbPnEbFjDuxoA+w2LOeoJxHxhB0sv4tcJGyAi/IwYfHgLin91SSMd1R71xw/gQktGmPHGXtt/kuyiY0Wr7NA6a87cAq8VRLkfmIs/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0z0pVMJC9LkTopKtVhgAjr4rBAdW5kgoBEuiaNb3dnA=;
 b=bcJs6uUM4BzjMQvmKqSc5LrCG8m621CkbtaiezgVlyMbXBVuX5HyMsWul4xHn6Yi81oXwSVA+boCr+EJuiiVgSpaMZhL50Yb56VVRzDQ16miTLbkfPfSf9qWTGQlGgJorOvp30a/2WeL2kK1aC38vInlwcebFKavPWE/an6QVDBkzlUGpNbF2jehpX3Ih+KB2ohqxn8psMzL3srK7aFDAuVFMPQPCyTjWa+visd3Wy+YYXOrw1mhHy6BOxHLFI7d2bunPjdKb1Vn9wCswWR4Qg7tW9ppvTB7VlPPo/oE/KIMCtiaZuQ1YBhNqXM5sS6K3Ft9aB90Y7Y78P6+rg/KrQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by VE1PR04MB7360.eurprd04.prod.outlook.com (2603:10a6:800:1a3::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6178.37; Wed, 22 Mar
 2023 08:10:53 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a%6]) with mapi id 15.20.6178.037; Wed, 22 Mar 2023
 08:10:53 +0000
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Subject: [PATCH v2 03/11] libtasn1: disable code not needed in grub
Date: Wed, 22 Mar 2023 16:10:08 +0800
Message-Id: <20230322081016.12075-4-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230322081016.12075-1-glin@suse.com>
References: <20230322081016.12075-1-glin@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCPR01CA0187.jpnprd01.prod.outlook.com
 (2603:1096:400:2b0::8) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|VE1PR04MB7360:EE_
X-MS-Office365-Filtering-Correlation-Id: f1b4f913-2a3b-463a-f057-08db2aacf4b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: zJxQXR/wGVh+DP4kMeXaM/hy2sDHLmg+IOx6A41kwiIdb0DVVwjgO+HONkjvPC5fKn6IjUVMSNIxGFj1PvJe3PmpNyQ87EFd3/duybcKtP0UIC9r0ZnAyIl8GgV4Bn4mQfuLnrjC03ctDHVUeziOqOx3S6/w9f9eb/y8s7F5FA/IEp9X5yh2FuEoNp0/PKLS9aYY8FCnZ5WPYUVhMNqJKh0AHMcQjlOEkMWr1093QeAqyCAsJ6MO+GzmVmXCA+hmd+3+IipiVKwAhpKBiFtRLduIyvEa5PWy/K1eLo2SNax0TvuPfEpY4fs9tzjVMX1EF+NfbwsOuIQ1AHOAXV7ZK7woJixrzNAG6EnyFljPXjFjER3gO5ta0fTYnfq1WO6cyHpxMjlYk7RMJ+Ggzia21WJ1rLT/XloOsm9o2ttiWDJkEq3iJPjuNFRbZua/cz2ZbitZqDilmqPX+qZcfrGQVxxJ1QtYMcz/6x20WG6lXCXPxhY9fePnQj/4mdbtrHGQT5kYSYU9c0E0SYKzOjCjsNtZ/zx0s3kBIFDn7a/EGS/8OHIdEkpXWPTB2M9bvooZYJP65TTEYi4m2+PMBCOV7VYRvmDdzYVAWdpBxsb9EJU2/ZPgkQd60BPY4FVcxYNhyV9tJEG1FvzfawbGcLfI6Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(366004)(39850400004)(346002)(396003)(136003)(376002)(451199018)(2616005)(6666004)(107886003)(6512007)(6486002)(186003)(1076003)(26005)(83380400001)(6506007)(54906003)(38100700002)(2906002)(478600001)(86362001)(4326008)(316002)(8676002)(66946007)(8936002)(7416002)(66556008)(66476007)(5660300002)(41300700001)(36756003)(6916009);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RsiHPRpfbbjWuV/AyX4IFdl7/pUCPB3i4K2RnrleiamzvdOZzv7wriMHUFWs?=
 =?us-ascii?Q?Wwkz7pdRN+MH689TF2b90hzmoTjm+sBphiIBnde45fJEmbZ6jbOP4+Wbjfo6?=
 =?us-ascii?Q?OtZTU4+aHHiMbxRlhsJcV6xEsPEJzyyqlmIer+NCMifkyPBYHymDMHonFY5z?=
 =?us-ascii?Q?H5fPMwq4ZWygYpLF9bpTzquEwpM6F9YwpXy4mIkPoCCAtLAsBPNOKwpbqW18?=
 =?us-ascii?Q?8MgfNc2mZmlb4N3PvHYnNqa+ldKddoZTrcy/LPui/QBk7aU4Xf7gzghryfFC?=
 =?us-ascii?Q?g4q4pThpQG0nrj+ilIrPiji2hb1+IPn18nggwHUfXFddjBqrK+tIpBl3GGN0?=
 =?us-ascii?Q?ToAcMLgd5iD2vEAxYpSbSi45KHpvJOonBUPIQBozGxXy0jLmZJ6+vxDTAWVY?=
 =?us-ascii?Q?9PScgENc1LEHmfauJImOag/KrCSqMGx5yFH2h/OnEM7hRKwCmLAyRGIVpixs?=
 =?us-ascii?Q?Ea3yG0i7TQHu3FZRSbe7tRY3771WG0TDwyDTiCKUBiWAq/rHiKHDJtVvcDsf?=
 =?us-ascii?Q?sI+azrAN0CJS3ygfESeV94dZFqnRedIosQT9MfOpZoPatSAfU/auVq9oz1DI?=
 =?us-ascii?Q?zGpBE55zSPMYgbzrTG3b/KOT3YdJJjYb2XQKDe6ktp04eZNnRv8XtDF/TyB7?=
 =?us-ascii?Q?yjs2pTSDFG57Hhm4+jEj6oMogwBOMqggVTjTp3129IJQnXb+AdWkna1DnN36?=
 =?us-ascii?Q?MtGHPenRr6tIM5hYpQgJsDtye/D5Zixku7OVL7Vv95mjzfFzrcP3jVMbjqPo?=
 =?us-ascii?Q?ucj11Ir7z66kUkadxZvz28hucOJliwnm1sBG+SmtbJ1Zut72yzYgGJJRAC3I?=
 =?us-ascii?Q?CHmmGYVZj2fXyuOd08WnGayPdysUQRqR0SMYV8jhcc6I1Z40/llsmhlkERBK?=
 =?us-ascii?Q?Q7gzTZbq4rhbPAneu6pOlg7A9Il/mIX4xjqfVBNfweDSq3jx4PsUrRNM+x5/?=
 =?us-ascii?Q?n291uUEgd0YIaG7HzmWrSDmzTBVObHU7WBrkKN695vI394+ycIgjGaDEIp05?=
 =?us-ascii?Q?/fJMcPagxmh645Q3RLYHsQT7cQFQDM5ubKFMaGd3v7NxxMrXXo76kHFd6lA9?=
 =?us-ascii?Q?rwJySII5JtfJUUli+vhNqDg6sAhB5twRSlGumjC/K6fNonxJYDM+K6J9ETKu?=
 =?us-ascii?Q?P//L6rxG1Xm1rsrupa4CxmKlMcPTJkBuxNicnXaCgmqM+EmQB1vVZ+VhzSl+?=
 =?us-ascii?Q?/R66RNiYHYwHpwV7X6fNr5iy6mpJLdNkxUddA8e9DmqmhOiWUPFhVzP90A9z?=
 =?us-ascii?Q?9+8N1kC+91+KKe7IfJDCVzW+SZ3GO5cnLAVbdkCqKaoxpIvTPTQirV/Xj29G?=
 =?us-ascii?Q?Hof+TnZDZ5Mw5tP5O+D83JuVM5lPpMTEYAgLXlo0zIy/OGI6cNFnoMfKEGv+?=
 =?us-ascii?Q?mcYOyzoH9d04oAgz8x77/e8989LAxnkNhObPzDUa7MoEuRfSXbtvaW9z0mbf?=
 =?us-ascii?Q?XVOjbO0B6BHYuBGDvX0bXRCA5xzmeXVaThKCo91lVI2KnQTvx9OZdYD0wWc0?=
 =?us-ascii?Q?iw3VNxAGcqUuthr9PC84C/5h6eoDxtRBH2oeRrgoTp+aPWkG2vOMNKhL9W8i?=
 =?us-ascii?Q?fAUFSVWlhoHLy5/Qdjv0Xer3lnwgU7h099QNqAP3?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1b4f913-2a3b-463a-f057-08db2aacf4b6
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Mar 2023 08:10:53.2990 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5KvlV0oDsm1evoXBtJw3Q8AoOs7q6FicyqMuKZhZQ5tBhRt46ztxm0IMToOCtBuR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR04MB7360
Received-SPF: pass client-ip=40.107.14.44; envelope-from=GLin@suse.com;
 helo=EUR01-VE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Wed, 22 Mar 2023 08:11:22 -0000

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


