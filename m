Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o8Jqg-0001Oh-LM
	for mharc-grub-devel@gnu.org; Mon, 04 Jul 2022 07:02:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34068)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1o8Jqf-0001KZ-F3
 for grub-devel@gnu.org; Mon, 04 Jul 2022 07:02:37 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:2180)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1o8Jqb-0002QZ-In
 for grub-devel@gnu.org; Mon, 04 Jul 2022 07:02:37 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 2648a9ad026803
 for <grub-devel@gnu.org>; Mon, 4 Jul 2022 11:02:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-transfer-encoding : content-type :
 mime-version; s=corp-2021-07-09;
 bh=5Kv0moD1OKlWK2YqBWzr6PuGYIvP04jGvotZTiWh/ig=;
 b=LUTQWJ50n4dMD9CeGMuQxBt3BSHlHdbqPYURAxz/c15nFBb45QE1dOJal0qJsmsCB+e4
 O/JbHm82+RvUTLdxoI/wgKF+oPo0cnMTGjVUYIC6Qykp/2ZVIBhLazWPDOHeTu7zhwPt
 1Vfx6dQtqJ9cKN+be4lhjO589MXsFU6mGpMUnPVCHUHQ2el7tYnmGPDspL1tiyKFsCw3
 X/8dLw5Y5rnk2Zh8exhQ1F2Vxeh/HuQvxS4OYtBH2wlBxhzZPmcsT1hQSVZiNB3FaWqh
 yhSlfjTJTPb5ti3RBi72h21IPh1b9kVCSdZcCVoj7teCBmvUppVMsP2Zg8eidm2PNVp/ CA== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3h2dwak5k3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 04 Jul 2022 11:02:27 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 264At8uq020019
 for <grub-devel@gnu.org>; Mon, 4 Jul 2022 11:02:26 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2105.outbound.protection.outlook.com [104.47.70.105])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3h2cf19cwp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 04 Jul 2022 11:02:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jwVW5n+nbwRS+9dxEGtdacPTkKpu9ody5If+baAhvRAnCFPUUAkEVg6jfJFu9ExKebEgEo13wipjBzyUIAt+nhkwM7EPnh7yNJlDyWELru9awMzhyP2EStQo2oLbPcxdpA6pHPzwQb4ywiUn9U+tN9MmHYnBFUenw9u8bhjjaW0SPSwYYJxXw0dv97bDwDT53zrk5/bNOajbuhRYtmhQ35S8loNjwwfSONacAnFpuPqbYAYkn/XnNDCbhgPIa+Ow/wK2/vHdu5+dYryJKWrNqPB4NEQqWwsPcnAk5b6cqtreePRIVpbUSFw56PZYaqLzhe/G+VJ4WTAd9/Pabsy95A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5Kv0moD1OKlWK2YqBWzr6PuGYIvP04jGvotZTiWh/ig=;
 b=e3hpR3mX8Ud+Dn/KToN+ytMrWd16XUeqs9dF+7oLXcW86xLmeAz7ethSiEWTN1qAAvjbbOdFAuYnqmD1XLwc8pb837cwTYIWLMIq4UMeUQtB0zWogalBNjZfTO3Jl1+k26uuQsl8KuA2DTnMmjs0dDwXWn6sUrgIKjcspYUpAWu+jdalhJhgC8X2JN4NwHRQxaneGoLg/QltXaH0rENYkCTArw8U+R2qXwAdEGYD+TX5h+GevfeLFDpjuCN+NWCozPLe1Ns/AIgc/9DldQdhUHf366Ltb8+BbKQ54mq3YnpLdx7MsBpzGZCShsr/5ywHUQ8Wx0oJK9JDsa2mzy6vfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5Kv0moD1OKlWK2YqBWzr6PuGYIvP04jGvotZTiWh/ig=;
 b=aJWbblfj5dLQfC6pNxqUXndq7qeC7FKPiUCAFfAWOC/gKMsNtoTDRh7aMCyP2pCjxin+4RuZYht1oeqJYE4xDLTsns6/g2Vokzhee3GzXsTokkJfjRBbWFYmbET11OXDR+1NIx9lXo8unm8WWqPvvmg4LD5Ce4FEUphHVJyw6oM=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by BLAPR10MB4915.namprd10.prod.outlook.com (2603:10b6:208:330::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5395.15; Mon, 4 Jul
 2022 11:02:24 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0%7]) with mapi id 15.20.5395.020; Mon, 4 Jul 2022
 11:02:24 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 1/1] mkfont: Fix tainted loop boundary issues with
 substitutions
Date: Mon,  4 Jul 2022 11:02:09 +0000
Message-Id: <21159f362c57a8b253659a090fd941022797685a.1656932477.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.31.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0117.namprd03.prod.outlook.com
 (2603:10b6:a03:333::32) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 449fd952-ced5-47ac-6f5f-08da5dacad1b
X-MS-TrafficTypeDiagnostic: BLAPR10MB4915:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: j50NxOMiZ23W3L76qEv4pyQHk5VjGtTZ1y+RkmWOwyvpP9RvEa7MrDaTGWwAOWMLvOPDwGRdrt1HcTu0iWyvWYllk3Q6pMBGxU7k2HTcM1hZ1Mpij+NbSSokQqxvtR42x3S8v2dno53IaeFwwJwJ4FfFd3+AvAH67CKKtvV4Gm8/CIEcrjmikOsX7HvTdemtpM9RdDtFwly9oPQC1APVB8l8OXT61vJNrrScVxah6FEQf0JnMLBe8u3DoUTxZlgcC4rHmIcn0Gu6cZmj0SCX4AR/imRu/cxhNplv1+TLxH1r/ITxht6B+b0GORbU/HaF9z8JTFB8sCSgOjZS6Qfrx+NvBOXuUUrllRpof/jrwLjlaqRW5hB8gqCSdJjEswzlLzHjHGTifND7xzrcYgrTr+5oS+2TiWQshmDuIjitxU8hzsSdIHsAMOM/yLrKM5q1rCARB2HjZS8ofQQer8OKenCcbTSBLXba0+NQvlmOYxFFW/1LFki1A958hQjIa1HgO4r0IBe5dhdxwb12Ly3Q2+4GaC4hCJ+FUlV79TUoS60vrrkX+0iwkjklLvvkj9pqKP8fxlIL75RKR2QRuNOBdk3aTzgVKqM/HZOt4o9L9llwt/C3ipd+yxNCKAxgf8lJi9MCmm4ozRGUuwYN7PrHaWcMUsGDcKH8fTbydyGJZw3Ncdp21f3Rw0WEnMGox4h2tBny3ZBdqYW1zUrNdSqLa0A/SyVUqEUC3DubutPV4dNMMORVKRv3i592WaK6KtBTp4iQDvva4+gOtNYcPZVgG9xJ+w5Gl3D89nGPd8eFit4IQSTzxhtzapW/zki6NMKU
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(346002)(39860400002)(396003)(366004)(136003)(376002)(186003)(8936002)(86362001)(2616005)(41300700001)(6486002)(6506007)(107886003)(478600001)(5660300002)(6666004)(52116002)(83380400001)(2906002)(6512007)(26005)(44832011)(6916009)(66946007)(4326008)(36756003)(66476007)(66556008)(8676002)(38100700002)(316002)(38350700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Vd0kRsmYrheE9aXCuoYfhd0ZWn2EG5S2SFp1HUKfwsk41KtRfGFV4I262apB?=
 =?us-ascii?Q?lyAJUj8ojFW+peKPgmFcSfnhi/aJnElBieyHbkLIUWsNHELkuZ3H3oLr7qO8?=
 =?us-ascii?Q?3LTiyaWNPyO/bw9ms/tuABQgYGXHA71+oyBVc7n7ae0B9kDxBSQh6JCZd9fj?=
 =?us-ascii?Q?wpoD46FrbwFdEzgb5xYGMBvGsG/kuMH2suYlWGKFmwecLYITV4cw62seGkUL?=
 =?us-ascii?Q?7dWAGTIW5rpdC0wMk+kCR1sRIY30PXt5+efspYXzHev+XHS+LLP5en2+D/m3?=
 =?us-ascii?Q?gRKXP3mgUlIAncLTqYpmlmmye6lrRIOAS5JLeli4oeHFpmpltLc6j7czZvDd?=
 =?us-ascii?Q?KtroQOiOjnJd9nkyic2+EvJJ3pyVM8TebjX/Zmlu3q0dRHgxFkLIn7BXb921?=
 =?us-ascii?Q?fziEY9yAmXv8YpMkJfSB/9ifbLWW7OJDKtJAi8XCjw3RHKVI1m4taALIr+eV?=
 =?us-ascii?Q?JLz5TlwX9GXhj/+jzQJsgyGfzjgc/S1kNq5xXVXA27hQ/WI2GmOlOJg7Ipr7?=
 =?us-ascii?Q?x5DXXfaNoP97+FDXkaJU3sZ4hAp2GleMk8ZIfilPdeCYRoHC1nk0l0TqH+sZ?=
 =?us-ascii?Q?5D8JHyNd8aeD0Gnwxcdxkk3dFsPwp0febM8rtCFPmu38GsLNFfraJrOlsgmP?=
 =?us-ascii?Q?e6rVxRa4dMoc58/Ua8ezcs8gFaSn3n03JoNDpRITs34kgQdwWN+E+XRKDnux?=
 =?us-ascii?Q?PSkAUG0RzKB1cKPWK0UNarIpneM34sjTuKC/+XuXbYKxDkowdDPITIBh3ZMS?=
 =?us-ascii?Q?qHYtnNbrFLj54I4YbKgK4ieSDrB90GImELanQZnCpJFqT3YLxdjBcXl3S+z6?=
 =?us-ascii?Q?rOzxyi+XFnABDvfG83Jwl/nTfMXZg/7RpwrZNfga+7P8mWaLDwbcpUmWW4dV?=
 =?us-ascii?Q?5SVB4wZuLc9yeQ0gWPk9wTlvmkNd1POUvCr0bJHYlfklI94mut3Qp2fiXcLN?=
 =?us-ascii?Q?2G8+MLC8yZyP2cHmcBmhz1pxazQ0+s4b6tp3ve+fb6X9JSQRd6reR9lCoa7E?=
 =?us-ascii?Q?Y88vxvvAFp4wyK5OI04AJrenYmz4xFSe5nG5Ixflrb8fWwVHAJEtLQa/Oihp?=
 =?us-ascii?Q?tHyZTDInMC2b5Fed1RYQE7dcXIxolRLxUb0m82gWGh18zY8ZLQT+X7/aCGx+?=
 =?us-ascii?Q?YmXo31A99JoZnssFrwKrvYqisLPfahuylLi+iv7bwvLuJ7WZYm6mSj+FtdcS?=
 =?us-ascii?Q?FNSZCNOMZVOMk+3xCMvPisbTdLoWAzFQdFdVrTKSUHQjvEgZyU9339mN5xEL?=
 =?us-ascii?Q?11NGybjH598q7lKTqb2dTDHiGS4Rofn+FKREBAk1co1m0sMxIatZ9vFZ/DNQ?=
 =?us-ascii?Q?+HGFdH2tNAjnEtEbwnaa0kM4X1lQkeuvnbLovPaOX74Z4pMs+Kd1qTkkAilo?=
 =?us-ascii?Q?C2a9vGj814wGMzZGsh+UJZXqepcbxbcEw4utZshjvs93BASQx7INbTVTEaJF?=
 =?us-ascii?Q?a+rFuGPbgklgano611aOr4ji95VG5wM5rd8oMUMfmSgFXqzmy5RHc262nvB1?=
 =?us-ascii?Q?bmAsLZ1NY0QpJOJf3jYLVRH2DvGrVMBXrKiA3DaVI3lHK5nF1o05u00NtErK?=
 =?us-ascii?Q?kcLScp17KZQGk1Ds1VSqOGF+0Fu3XnWa5251Hpm4fMAR9zisf3ZbM45t5YXS?=
 =?us-ascii?Q?bg=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 449fd952-ced5-47ac-6f5f-08da5dacad1b
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Jul 2022 11:02:24.8860 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3K65+U/RdgKd8hVazDz1b541Qs0BznOHqurzPv0n274PAIfZ104xtvBKjJ7fy5NQghbpwPVMD5wmOa69wrpdqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4915
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.883
 definitions=2022-07-04_09:2022-06-28,
 2022-07-04 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 adultscore=0 phishscore=0
 suspectscore=0 bulkscore=0 spamscore=0 mlxlogscore=946 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2207040047
X-Proofpoint-ORIG-GUID: 5OhRSthIwlR6l8V8oj9oEqtdMCY4ZlpF
X-Proofpoint-GUID: 5OhRSthIwlR6l8V8oj9oEqtdMCY4ZlpF
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 04 Jul 2022 11:02:37 -0000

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
 util/grub-mkfont.c | 62 +++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 53 insertions(+), 9 deletions(-)

diff --git a/util/grub-mkfont.c b/util/grub-mkfont.c
index d0e5ec564f03..0a5c232d981c 100644
--- a/util/grub-mkfont.c
+++ b/util/grub-mkfont.c
@@ -67,6 +67,11 @@
 
 #define GRUB_FONT_RANGE_BLOCK		1024
 
+#define GSUB_PTR_VALID(x, end)	assert((grub_uint8_t*)(x) <= end)
+
+#define GSUB_ARRAY_SIZE_VALID(a, sz, end) \
+    assert((sz) >= 0 && ((sz) <= (end - (grub_uint8_t*)(a)) / sizeof(*(a))))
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
+  GSUB_ARRAY_SIZE_VALID(feature->lookupindices, lookup_count, gsub_end);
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
+      GSUB_ARRAY_SIZE_VALID(lookup->subtables, sub_count, gsub_end);
+
+      for (k = 0; k < sub_count; k++)
 	{
 	  sub = (struct gsub_substitution *)
 	    ((grub_uint8_t *) lookup + grub_be_to_cpu16 (lookup->subtables[k]));
@@ -558,19 +574,34 @@ process_cursive (struct gsub_feature *feature,
 	  i = 0;
 	  if (covertype == GSUB_COVERAGE_LIST)
 	    {
+	      int count = grub_be_to_cpu16 (cover->count);
 	      struct gsub_coverage_list *cover = coverage;
 	      int l;
-	      for (l = 0; l < grub_be_to_cpu16 (cover->count); l++)
+
+	      GSUB_ARRAY_SIZE_VALID(cover->glyphs, count, gsub_end);
+
+	      for (l = 0; l < count; l++)
 		subst (sub, grub_be_to_cpu16 (cover->glyphs[l]), target, &i);
 	    }
 	  else if (covertype == GSUB_COVERAGE_RANGE)
 	    {
+	      int count = grub_be_to_cpu16 (cover->count);
 	      struct gsub_coverage_ranges *cover = coverage;
 	      int l, m;
-	      for (l = 0; l < grub_be_to_cpu16 (cover->count); l++)
-		for (m = grub_be_to_cpu16 (cover->ranges[l].start);
-		     m <= grub_be_to_cpu16 (cover->ranges[l].end); m++)
-		  subst (sub, m, target, &i);
+
+	      GSUB_ARRAY_SIZE_VALID(cover->ranges, count, gsub_end);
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
+      GSUB_PTR_VALID(features, gsub_end);
+      GSUB_PTR_VALID(lookups, gsub_end);
+      GSUB_ARRAY_SIZE_VALID(features->features, nfeatures, gsub_end);
+
       for (i = 0; i < nfeatures; i++)
 	{
 	  struct gsub_feature *feature = (struct gsub_feature *)
@@ -617,6 +657,9 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
 	     + grub_be_to_cpu16 (features->features[i].offset));
 	  grub_uint32_t feattag
 	    = grub_be_to_cpu32 (features->features[i].feature_tag);
+
+	  GSUB_PTR_VALID(feature, gsub_end);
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


