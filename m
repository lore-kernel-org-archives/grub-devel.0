Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o9TWz-00026N-1R
	for mharc-grub-devel@gnu.org; Thu, 07 Jul 2022 11:35:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33394)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1o9TWx-00021l-Bn
 for grub-devel@gnu.org; Thu, 07 Jul 2022 11:35:03 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:9046)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1o9TWq-0000rI-2b
 for grub-devel@gnu.org; Thu, 07 Jul 2022 11:35:03 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 267EkcRG004505
 for <grub-devel@gnu.org>; Thu, 7 Jul 2022 15:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-transfer-encoding : content-type :
 mime-version; s=corp-2021-07-09;
 bh=NZ7miw51mZpL/1pG+WB3L2L7+Rw+jcAggNhNMchv4ko=;
 b=ZKsYoe7n88OQqP1bOpDPB88Lrlw/D9i3s7Wclc/ng/Z3fOs6gLLkpWEhcjeql+MWtVa2
 V0Q1yfjGNLqmjlpvPoTf99GZx63QwsEca54z7RHJrM82wAf3SrcoWsvbyYeFw/FeJls8
 MsOKVFf96UPja9KDNoTXbhFBEugZn2UlhDupQYMFN/rX3EQT13HgG8iNtpcAkanhsOCd
 q4jFSaESmr+HSn505W43Tt1/rHKiX26ck7EJ1WOCivBPUwbii5lQsSTK/r60u0dwwA3L
 SEYXu/OrBVidAvgUhjn5RpmA5rep9wufYja68+ha6hfkdaaD1eSRWaANYlSj1ntw3trw DA== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3h4ubynmag-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 07 Jul 2022 15:34:50 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 267FFKEc019982
 for <grub-devel@gnu.org>; Thu, 7 Jul 2022 15:34:49 GMT
Received: from nam02-bn1-obe.outbound.protection.outlook.com
 (mail-bn1nam07lp2044.outbound.protection.outlook.com [104.47.51.44])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3h4ud6srh8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 07 Jul 2022 15:34:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=fPe9dyuxVBzwgkEERq7egLDfwRR0ByQzyCAuX70VjQ0MsOG0X5YAVey3OvDdI5gXut/wiCvHLiVjoyXwu7gpPMhphuKdRaDzFmJww2rkXgBjnCRlY1BWLiEk+czeMPq88gXZnAsWAJC467fGBBN/YcCSKgCGpiltb1QyPd+ctj7/w4+I1oYpFRE68Y3OxUfYwQ9fiBqS8cLXuwNkYiKdOKrhH4YR0xgDU8eFDvZB0SLIS+rqqVJ66p9gcV8DJzgpEWKEhAw6JuEdfvsSIUCNNHs/656yy/LV6XCqPFuG0HhND8x2sns610mRlvh1MlmoLXDT+Qn9E6ZXqwTp9tn9aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NZ7miw51mZpL/1pG+WB3L2L7+Rw+jcAggNhNMchv4ko=;
 b=bj6nOqnG1N3BhouM/KntHL/3VeU0jDuIyBFh4DVGtmWpKnS0ZRA8Tgi4kdOKfeTW8ZX42POuRnokJ52sgxb0GVlWyPbyDq6BC6wJErEtLBk/Z7YcjqsyctCr2bFF3x64Y8RxGmOzuzyTygZ1jscvGBkvfeTqSvYxpOG+ZnxzmGJJ0Utwb+x+kMk1rCoN5T2CuXd84YccCFXzF/Ci1APslnHXPqRDFIFEqZjwRCv0AiXxERaT0OpwXmTP65NOcjIVOEpzdesaE2PVhwsYD/TGggBtzL9NGDH0WEzktZP9VT4e0GK5hAeCPaYFZzbU1d6NgvFrAsn8K4yZBtUShjZ3JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NZ7miw51mZpL/1pG+WB3L2L7+Rw+jcAggNhNMchv4ko=;
 b=lGRjaQ9T3jVQCv8nptxeXRCfJLbCqZzANArEB0YzrE6sXM67FLbHSixXRktFBWEG/aCKqRYq1H/kJDg7EQU9KRO5jXI+tv7Dh8N3S8DPHxUfJQGcDgRJGcYeOPCC642VRfvoIWdWYqlAlaGodg5kJvT3se9tfWh8LXbjIGYS+80=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by SA2PR10MB4556.namprd10.prod.outlook.com (2603:10b6:806:119::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5395.15; Thu, 7 Jul
 2022 15:34:48 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0%8]) with mapi id 15.20.5417.016; Thu, 7 Jul 2022
 15:34:48 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH v3 1/1] mkfont: Fix tainted loop boundary issues with
 substitutions
Date: Thu,  7 Jul 2022 15:34:38 +0000
Message-Id: <6472e33b848b2f52a97400244d8098f035cc6f1c.1657204212.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.31.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA9PR10CA0014.namprd10.prod.outlook.com
 (2603:10b6:806:a7::19) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 1e8427d9-a566-4fb1-ab58-08da602e3994
X-MS-TrafficTypeDiagnostic: SA2PR10MB4556:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 4L/wV9eu7rUO5ZNEO2SrxLLCtqDosLlYR4tn2vxSpseqAqPXw2DEZYT9cGhmP1uZ0LEmV33XiBLHHHsMI1tVFg0nkd07jcI8XyDa4Gn8IclyV6FYKJVCm+8UjRVj8b6lNd7eIv7vGbWeMVqpdV+A2nGelZd/FBzvvrjKpoNYsDJPcT7vJpvZ7QJdN3CCoAocSmhyUH014oLT6DlnDyy3Kvu7DFXRQ+dX9hkCced8eKOXrYZCrCWLx/o2n0p7ghwnwUEe09hoEeGARrgluRcR5R2KfWivQguBW6786qv3JKW3sKwedvdkSt1KK2jclnMsBSj5F8KxNpVE/pDQ5IfdkUtc1CcBINdqv3uIU8DvKAsDfu2yGCIfFem74R216KMxgcGDNnQZ/V1o8GB0mDiBqYfNL1PCPmITjTSX093jetX9t+jy0cat/skhaGs4WakvDK/cqXqHVtXMDo0PQsa1adA92S/5rCAlhV3MXnRkDAp6lg8MKivJ4sSZclefHVQz2GcNhyujcoApqp9nTUGAsd+9sF796wmekucM+01pndMDec/k6z8lhiYqOzfsfp5H7XCEJtCPoxHLfIFKVU/++zXRe6N+Gui6TG/eKIxleqD1ZMbgKWkigZvIYMgYf2igfY3G873c5ucAeOFaVh1+cJg7tKIRuYVAycIo2SZ6zeSMPMuKbaawkfF3nqkJBA3fzTj8lFy7i4eh8iD9T2nKKlBQdU8fDZpZgVBZjmK+oqzJwU1IjVMmVfnJcNVq8MyFQdJkbRk6q6wlJT0FWxW0RvsCsZNmbrbgHh44lyJkiTtID+aNhtkp2MTDDLami3j7
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(39860400002)(396003)(366004)(346002)(376002)(136003)(8676002)(86362001)(6916009)(316002)(8936002)(44832011)(66946007)(83380400001)(66556008)(5660300002)(26005)(6512007)(38350700002)(36756003)(2616005)(4326008)(38100700002)(478600001)(107886003)(52116002)(6486002)(2906002)(41300700001)(66476007)(6506007)(186003)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LTBYGcfBBRMimsN+wyzal4ZPHIbhWJdE0txXbctKrHdEC15A4ZD0UaJ6vlZj?=
 =?us-ascii?Q?qWlBTm7iBjXo/XMyBy3xxsgE5wi+TVXWd/smAjI3m/j3V/XlnegNuGW8iq+r?=
 =?us-ascii?Q?sUkIEAQllycUu/CxrooK4jpOTOvoYJ8f11XWAnH5W4UkGTXDVf/IH8OdFCGf?=
 =?us-ascii?Q?x0wo8dFD/q6ws5b32CNIxn+6aXDSmrDdbnrDMFzTv6qBKfRISC9pAla4PZzR?=
 =?us-ascii?Q?H5zTv9xkSP3jcIF0oQer4w/6/G15o9+1bHrmfBaFNdJyd2/9ZkID/HoruRd1?=
 =?us-ascii?Q?DydPVGtTAY/wXWcpBqgagNEzb7T+ESBWum/5/N0sGP4/xKiuCRrg7FfQYosE?=
 =?us-ascii?Q?l9rsu2u9eTOD9pruQZB+hrlZqszYOy9LIOCTf+ho8xvMq/z1zuzOfwum1d7p?=
 =?us-ascii?Q?9240g7cfho9F0mbd5wkA8Wl6ia9jdSHU6J1GzVaz4z3G+KY0Rtvtc5DSHMAz?=
 =?us-ascii?Q?0n2PONXuvT5wRLYpPw82LixvPYZnD27tPEQVDrw3NnVLLKpKHV3Jo6qb+/1u?=
 =?us-ascii?Q?JOXPdH4450ZUTAH1NIKXmbsRM3Qx90+2u9RbYPbIcteCikaNAVYvEONXmCBF?=
 =?us-ascii?Q?zTkXKhN1gCq+GSOvBEvH7XhWDXCW0aHtl2JAcykxPvmmmEJE1iSgqpUZdMu7?=
 =?us-ascii?Q?nLmd91228h8iz5G6FY3bv0sZpr/hgQ8rRwe1z7MY6o6PO9yinECOIyS8spf1?=
 =?us-ascii?Q?O7HUzi5bm9hKxjTrlaprhPjEvRvkjSSvkKRolNtg3LokJ6PrR4MAahXIoJZP?=
 =?us-ascii?Q?y3ToNJzBYG8vayMJAaNOO+QDEouC7nyfX5Lb5Bx5r/vHYaRsZho2MF4SLic3?=
 =?us-ascii?Q?i3KDEq4Sx5UPmeQ54gpmRcyaQqwWHdNOceE+D5tebxiSZePtQXLmIiJUI4K/?=
 =?us-ascii?Q?F1EhcrAx/+z2gD+CITlDc1gU7aD9dJ0KQfKxDpUsp342g7n40xbV2jv31xub?=
 =?us-ascii?Q?6yDF2MbAM0fzEhYlvifaSPmKEOtdQPicgmLjLBjepDpTB6UChNwjROJ+o1j0?=
 =?us-ascii?Q?DETDpg8M+p3bmVloK/r7ibF9hniA+QJydIQDEUY6CeQNYd8IdvUaVf33PY9A?=
 =?us-ascii?Q?Tdz7NAhajRfgPeeIcyedd7FSEQjXGGqn3LAPqUkLpW0Az+yZZD2aBQXtryC6?=
 =?us-ascii?Q?Xa64M1s4+GM0K/p20Y12DPN7u9TcfejNg8MI/q5lFS4JH6BE5hmu4+wzj0Nq?=
 =?us-ascii?Q?oanNvY5F0H95OSRLR8L8b7G5KnxZDeqLwpCw8CF1OcUGN559b8oc63jIiZby?=
 =?us-ascii?Q?80SsJs71ZpGyZn/W0CpdsIWYpDf7xj/rohzHHbLVeqWwuVul6Zk+/ncS43oJ?=
 =?us-ascii?Q?0QqSSck7CDuPPM6MfQuOzKFCk5/COsfssdwwMNvJcMEOfr6FUAKjLyD0gO7m?=
 =?us-ascii?Q?AvtEvPW/NwWdWn55i6RrmN2GIl/qdWIWmQQC2wE7Ymzon9VSxHY3S8bHC2eV?=
 =?us-ascii?Q?V8QfI/OSlOE0IiTpFSASKB8fSwuz/dJkjO1mRyIBfslDype3zOdyyJX6aG63?=
 =?us-ascii?Q?WrwHJHS3+aU2SqHYXKY7XiNRpjuMDXLpuTTR7KBaZtEBQya5T8CMMH37D2ii?=
 =?us-ascii?Q?Jsj5uVLa+xOWXqWPuUh58/RLJbIrDvjcZ5YVTuqQ8HrtIYpQCGM+fcsz+IEM?=
 =?us-ascii?Q?4w=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e8427d9-a566-4fb1-ab58-08da602e3994
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jul 2022 15:34:47.9808 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LwtKcRj2QirZolrSJvKhAYBKKsZQNquJK52Q4YtxlafWNNXjqXUiUbXO3BQNhQHAZscK8cKH7J+1eajsQpwNBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4556
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.883
 definitions=2022-07-07_12:2022-06-28,
 2022-07-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 suspectscore=0 phishscore=0
 mlxlogscore=999 spamscore=0 adultscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2206140000
 definitions=main-2207070061
X-Proofpoint-GUID: oqmtelD7ThJwA7p4rNqzMfPTlyLRfPgM
X-Proofpoint-ORIG-GUID: oqmtelD7ThJwA7p4rNqzMfPTlyLRfPgM
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 07 Jul 2022 15:35:03 -0000

With gsub substitutions the offsets should be validated against the
the number of glyphs in a font face and the memory allocated for the gsub
substitution data.

Both the number of glyphs and the last address in the allocated data are
passed in to process_cursive(), where the number of glyphs validates the end
of the range.

Enabling memory allocation validation uses two macros, one to simply check the
address against the allocated space, and the other to check that the number of
items of a given size doesn't extend outside of the allocated space.

Fixes: CID 73770
Fixes: CID 314040

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
v2 -> v3:
  Updated to resolve style issues around the spacing when calling macros.

 util/grub-mkfont.c | 62 +++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 53 insertions(+), 9 deletions(-)

diff --git a/util/grub-mkfont.c b/util/grub-mkfont.c
index d0e5ec564f03..5f4130951eb1 100644
--- a/util/grub-mkfont.c
+++ b/util/grub-mkfont.c
@@ -67,6 +67,11 @@
 
 #define GRUB_FONT_RANGE_BLOCK		1024
 
+#define GSUB_PTR_VALID(x, end)	assert((grub_uint8_t*)(x) <= (end))
+
+#define GSUB_ARRAY_SIZE_VALID(a, sz, end) \
+    assert((sz) >= 0 && ((sz) <= ((end) - (grub_uint8_t*)(a)) / sizeof(*(a))))
+
 struct grub_glyph_info
 {
   struct grub_glyph_info *next;
@@ -487,16 +492,22 @@ subst (const struct gsub_substitution *sub, grub_uint32_t glyph,
 static void
 process_cursive (struct gsub_feature *feature,
 		 struct gsub_lookup_list *lookups,
-		 grub_uint32_t feattag)
+		 grub_uint32_t feattag,
+		 grub_uint32_t num_glyphs,
+		 grub_uint8_t *gsub_end)
 {
   int j, k;
   int i;
+  int lookup_count = grub_be_to_cpu16 (feature->lookupcount);
   struct glyph_replace **target = NULL;
   struct gsub_substitution *sub;
 
-  for (j = 0; j < grub_be_to_cpu16 (feature->lookupcount); j++)
+  GSUB_ARRAY_SIZE_VALID (feature->lookupindices, lookup_count, gsub_end);
+
+  for (j = 0; j < lookup_count; j++)
     {
       int lookup_index = grub_be_to_cpu16 (feature->lookupindices[j]);
+      int sub_count;
       struct gsub_lookup *lookup;
       if (lookup_index >= grub_be_to_cpu16 (lookups->count))
 	{
@@ -538,7 +549,12 @@ process_cursive (struct gsub_feature *feature,
 	  target = &subst_medijoin;
 	  break;
 	}
-      for (k = 0; k < grub_be_to_cpu16 (lookup->subtablecount); k++)
+
+      sub_count = grub_be_to_cpu16 (lookup->subtablecount);
+
+      GSUB_ARRAY_SIZE_VALID (lookup->subtables, sub_count, gsub_end);
+
+      for (k = 0; k < sub_count; k++)
 	{
 	  sub = (struct gsub_substitution *)
 	    ((grub_uint8_t *) lookup + grub_be_to_cpu16 (lookup->subtables[k]));
@@ -559,18 +575,33 @@ process_cursive (struct gsub_feature *feature,
 	  if (covertype == GSUB_COVERAGE_LIST)
 	    {
 	      struct gsub_coverage_list *cover = coverage;
+	      int count = grub_be_to_cpu16 (cover->count);
 	      int l;
-	      for (l = 0; l < grub_be_to_cpu16 (cover->count); l++)
+
+	      GSUB_ARRAY_SIZE_VALID (cover->glyphs, count, gsub_end);
+
+	      for (l = 0; l < count; l++)
 		subst (sub, grub_be_to_cpu16 (cover->glyphs[l]), target, &i);
 	    }
 	  else if (covertype == GSUB_COVERAGE_RANGE)
 	    {
 	      struct gsub_coverage_ranges *cover = coverage;
+	      int count = grub_be_to_cpu16 (cover->count);
 	      int l, m;
-	      for (l = 0; l < grub_be_to_cpu16 (cover->count); l++)
-		for (m = grub_be_to_cpu16 (cover->ranges[l].start);
-		     m <= grub_be_to_cpu16 (cover->ranges[l].end); m++)
-		  subst (sub, m, target, &i);
+
+	      GSUB_ARRAY_SIZE_VALID (cover->ranges, count, gsub_end);
+
+	      for (l = 0; l < count; l++)
+		{
+		  grub_uint16_t start = grub_be_to_cpu16 (cover->ranges[l].start);
+		  grub_uint16_t end = grub_be_to_cpu16 (cover->ranges[l].end);
+
+		  if (start > end || end > num_glyphs) 
+		    grub_util_error ("%s", _("invalid font range"));
+
+		  for (m = start; m <= end; m++)
+		    subst (sub, m, target, &i);
+		}
 	    }
 	  else
 	    /* TRANSLATORS: most font transformations apply only to
@@ -589,6 +620,7 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
 {
   struct gsub_header *gsub = NULL;
   FT_ULong gsub_len = 0;
+  grub_uint8_t *gsub_end = NULL;
 
   if (!FT_Load_Sfnt_Table (face, TTAG_GSUB, 0, NULL, &gsub_len))
     {
@@ -600,6 +632,9 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
 	  gsub_len = 0;
 	}
     }
+
+  gsub_end = (grub_uint8_t *) gsub + gsub_len;
+
   if (gsub)
     {
       struct gsub_features *features
@@ -610,6 +645,11 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
 				       + grub_be_to_cpu16 (gsub->lookups_off));
       int i;
       int nfeatures = grub_be_to_cpu16 (features->count);
+
+      GSUB_PTR_VALID (features, gsub_end);
+      GSUB_PTR_VALID (lookups, gsub_end);
+      GSUB_ARRAY_SIZE_VALID (features->features, nfeatures, gsub_end);
+
       for (i = 0; i < nfeatures; i++)
 	{
 	  struct gsub_feature *feature = (struct gsub_feature *)
@@ -617,6 +657,9 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
 	     + grub_be_to_cpu16 (features->features[i].offset));
 	  grub_uint32_t feattag
 	    = grub_be_to_cpu32 (features->features[i].feature_tag);
+
+	  GSUB_PTR_VALID (feature, gsub_end);
+
 	  if (feature->params)
 	    fprintf (stderr,
 		     _("WARNING: unsupported font feature parameters: %x\n"),
@@ -636,7 +679,8 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
 	    case FEATURE_FINA:
 	    case FEATURE_INIT:
 	    case FEATURE_MEDI:
-	      process_cursive (feature, lookups, feattag);
+	      process_cursive (feature, lookups, feattag,
+			       face->num_glyphs, gsub_end);
 	      break;
 
 	    default:
-- 
2.31.1


