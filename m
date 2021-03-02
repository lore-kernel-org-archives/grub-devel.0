Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PT-0006wu-MI
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34770)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PB-0006ku-W2
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:58 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57554)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oy-0000KF-1r
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:57 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0LdC181662
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=v6sNUd3nXiRwrzvUEXtxhepytFRPvZaRPq1LIj3ou/w=;
 b=dVPui7Ic03Fa/y0YlXgYsJ4aaAZ/WNc6eoc7Ke4Pp1VB6ixEBYrbtmMTqw3prKpITu8U
 MwgbNPRFFWU0HyDMqcirGlkOMqQYPdGicw/W0heQlCy6TOe4o9zETzMeKYKpE/zCkg5H
 FMKDIh3bH6OI9alUhlm4yDHN71/HHXYwNb7SWaVwNLcCinWWCq40F5vX7Niyg21LCthP
 SQr1NGs4giF9S+Y4ppD+KnkwWdwNjkH0fe/jC7TmjvynZzPHoxu2L5eGEXFXO34VQoQ0
 2sz386UzR6W61uWrTD4ISrS7tAZ5bKKExXevUc5yJ725GeWUYSNQEaRH7JsvEGcEStkX 6w== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 371hhc21ur-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:42 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zig067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:42 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=g9mngc6zLBZES5914wqpVudy6CTTQzL+Ei+7lomQY25nYVAccHNlldxUPsTg54cm9yDyrRUZ6YoAwK9ckmEsiMvCsnmFk/F6ZLTH714D4F8Zp5JIbO26swqk2z1IVXgOpH88lkGLmE+qXvKyGQRDVt+Jari95g2pDblLDvl/fx7KcmKpOkhbsmgC3iFnFTg3Ifm7RG0IvSuUrrgCS0Xp/OmP8pCooVJniOXCJ28nJDSOr/hIpsIA+TXjnuaptuw+pM3PNAvgCRbgXauk3KP28VRZrC4vbOouc5m6xYaWf2m9lFhH9TF/RlAqynwaKBUJvEOZpi4LXabuSURMkUw9jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v6sNUd3nXiRwrzvUEXtxhepytFRPvZaRPq1LIj3ou/w=;
 b=QZyGIa5Rb25w8pIReDcwFeTZvlrJ6pBSlomzvFs+FNsmWzuCIE8N/BHxL5CxWuUpK0lEMKzhHQzrxrgRW6PwGC5J42280QYTaGJ6gAGwm45BlBuby+034G4ffcgJUpFNOjXFq02jAaJHD4aq45QuDpIkq2RvxryLuEOTu24TAS2++hGd0PpfwKtlnCCPI9UPeSxYuodmF6c6yTuDmy4WPUQAsrjEbsaqQT4VFLcjFXwqeX6K6S9aefoH/EvFJbIo4UQHSUu/uqR2i4+3cXdGgSmSwYB0+DkqDzvJEoLWUutEOQyPPGuQ9BW3yZup1evB/1GUHEa9SgXXmek9zNrKqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v6sNUd3nXiRwrzvUEXtxhepytFRPvZaRPq1LIj3ou/w=;
 b=zwCdCVaHrkPh3oOJKxl9TNhGysRIMe+J9cYvNakVSekvh1xExIFCDX9e0Bl/2G/trZfJqPJj4JG1ctTX+l9HnEb4wtCpTsQUxNHoUO1fX7jUJHZwE2Weo5dGog2bgWz11ZyzBk+2Mh6Cp7a8uQWOPedJYwCC5Kb6QY28Al5MwQs=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:39 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:39 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 105/117] util/mkimage: Unify more of the PE32 and
 PE32+ header set-up
Date: Tue,  2 Mar 2021 19:01:52 +0100
Message-Id: <20210302180204.23887-105-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:04:10 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: cef85f4a-ed8d-44dc-d402-08d8dda594af
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB48871CDB46D931D9CE4D448EE3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:551;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: roDx65+Fbqlw9vgwf0Om4XgQaW1YPTJquE60ASmm/sWPkXlwJ8/lwZlgq0L8GKOhPSS8xvNX7Fkg4VYj8YuHLXqyIo/G4KNnF7DK264MnrXzbwz5BcUWnt0ZAGoTO+fU7vNi/LswQEhi6LnthHwpcIDAy7DkmnP82DuHaSj73XYQP9h/T+d3PuHHC1LJeihAcI7Pmdg2OzESHK3x6bNHHnIO2f+q7dxKxstOcE0wXogB7YRlxKmtOdKgb9+V8Vs7czqjkEihXFpSB3oTXf3SBhrayYM1T/MtWz629+vKh0scGCbrdYvtZaDL0pQs8M1Lr39YbD9VFnhYdD066IeqipO+qn9zbS4UpJYygZFi3KgzfcNjf4eQOKgSDFyUm5QlyGA/VpjX7sAZKJKoQ2zxQwhbcbKo2lPgZb5MdGqhsb2JR8HeyvEWyK2oHU/aSBqaF9XLV1N+QK5Pleolf0JDi1snDWxfDCGu7B0Xodltc2YE8GVJny2Z9f+wQZAdioEFAYelFCvDqY1wN8JEsT52Kg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?u5URtljrQVjaMBVFtL+XJWaJHL6QAYxvzppYxBFb4dQ9fad3OhQfN329pV7y?=
 =?us-ascii?Q?jU5iDEXcsMRkTeHFmryEUtPlXwlT/nrmTkyKuVYOefgmWHxV3lpL671KQVwm?=
 =?us-ascii?Q?8Hn3lm6Meia5idlNev61N/zv+TVrKSYh2UGUD1LfYqcTGl4uii/Wu5r/HEaz?=
 =?us-ascii?Q?F38l6imVvDXSODYh0lFctMV390HKnId8qN27cUQbcEOQB+WH0GutEfBuiy1E?=
 =?us-ascii?Q?8R1P3A+YYA0a7boB4Wrue6kg8fptvP+ErcgLO2m8fmkGTGaqlAV3C1FhkIE+?=
 =?us-ascii?Q?Nk1CjQvd/Px6vjTFOaZ93jb3Sudh3fhoJ55GnUNq8Sh35D1uZ68Y0cdPRZzs?=
 =?us-ascii?Q?+w/I6EokFKw4XAiZ16WlA1DRXYUvVyyGUTZ7eDqeF3malyydJbGiuSO2wVrT?=
 =?us-ascii?Q?UQjRgLzpslfeG5fu2vA5QsCRQPsR2SIzC6W70X0rubrKTflZxY6SlpWbr/L5?=
 =?us-ascii?Q?NQmxEJxrIu1OHckYzxXXm1A03hujrTfg+XK5k5x+w/dSnPM6+rEa5Lc2RZz0?=
 =?us-ascii?Q?jyCqELTzxiPlvcj8gndKD+eLRZkIjbds4mPbCmcQRTV6WDSgBO3E6BGLnsuM?=
 =?us-ascii?Q?agNYmFLlZz2gc43Rhmh+p+cXuRB/DI4vVt3vxZshHoH/Xp9oHgBe8wnLVuVh?=
 =?us-ascii?Q?TedsSn8i71necSQK79Z1wUKEyW1c8ZB3E4PSpJBaXEN6j92DBeTTnktsAmcK?=
 =?us-ascii?Q?l85WhTIiLEc8zQEFaFJX5UY5wugR1+LkxTyKDLFAL5OQ/8MM7yvjIc4k3+4V?=
 =?us-ascii?Q?8+oo3++iTzM1Cz3i8fqk4YKO+jpooeXmUFYzPSSoowhpwYo1rJ1stxZ46A7B?=
 =?us-ascii?Q?g1fanc688WfAxLd24GCTlame1vO2whOR3cObgS60sDG7dYb9NjMvZwuGqSJu?=
 =?us-ascii?Q?Ge8ssdauQSRuBy+J91LtFr7ic4mfQ84oOy2nbDl+0uDwbocyVJEl1pJZ9xUk?=
 =?us-ascii?Q?69rIbTJ3B18JpyVDwwrcSTGS8jrQeCkW8bDIdccToDcJ07Fn0r1P2/YnyV/d?=
 =?us-ascii?Q?W8H2yfDeMtBLPFwPzdkL4bSkRMqltooS+T8+FJ6EKShlb0dlxXN0dVpOQgRs?=
 =?us-ascii?Q?ASBQQ+RHhJRXQpNJUj4wSjTVyRtf7v+rN1I3Jti9UisHqIZNZ179ZPm2g//7?=
 =?us-ascii?Q?Xggp0T6HchokjCOhXh37cm0yfKR5s31Vya2BnMZqKsP8BZSMfeuht0ic7Jyc?=
 =?us-ascii?Q?yXzObc2EcfGog+XKpPab+8/HzZ1sZNuKMDEOO22+eDwYEAetQmZYWbqC1ecC?=
 =?us-ascii?Q?UaF0QnafOOZr8s/FiuvI2ndzQKCaoqD+qrNwH8GPd4VEJRMzNkfFCYLQzvgI?=
 =?us-ascii?Q?R3veQ2yxCb1COiXTmjctJIV6?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cef85f4a-ed8d-44dc-d402-08d8dda594af
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:10.8157 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rfPriyQdPFPjy3AapjIJ1mlXCMVWmU/yjoWjNb2oK3m1A33rkfJ6essz/CPGnaDZhJdE+hmTxCQnjqBKuxRMaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4887
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1015
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:59 -0000

From: Peter Jones <pjones@redhat.com>

There's quite a bit of code duplication in the code that sets the optional
header for PE32 and PE32+. The two are very similar with the exception of
a few fields that have type grub_uint64_t instead of grub_uint32_t.

Factor out the common code and add a PE_OHDR() macro that simplifies the
set-up and make the code more readable.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 util/mkimage.c | 111 ++++++++++++++++++++++++++-------------------------------
 1 file changed, 51 insertions(+), 60 deletions(-)

diff --git a/util/mkimage.c b/util/mkimage.c
index b94bfb781..a039039db 100644
--- a/util/mkimage.c
+++ b/util/mkimage.c
@@ -816,6 +816,21 @@ grub_install_get_image_targets_string (void)
   return formats;
 }
 
+/*
+ * tmp_ is just here so the compiler knows we'll never derefernce a NULL.
+ * It should get fully optimized away.
+ */
+#define PE_OHDR(o32, o64, field) (*(		\
+{						\
+  __typeof__((o64)->field) tmp_;		\
+  __typeof__((o64)->field) *ret_ = &tmp_;	\
+  if (o32)					\
+    ret_ = (void *)(&((o32)->field));		\
+  else if (o64)				\
+    ret_ = (void *)(&((o64)->field));		\
+  ret_;					\
+}))
+
 void
 grub_install_generate_image (const char *dir, const char *prefix,
 			     FILE *out, const char *outname, char *mods[],
@@ -1252,6 +1267,8 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	static const grub_uint8_t stub[] = GRUB_PE32_MSDOS_STUB;
 	int header_size;
 	int reloc_addr;
+	struct grub_pe32_optional_header *o32 = NULL;
+	struct grub_pe64_optional_header *o64 = NULL;
 
 	if (image_target->voidp_sizeof == 4)
 	  header_size = EFI32_HEADER_SIZE;
@@ -1293,76 +1310,50 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	/* The PE Optional header.  */
 	if (image_target->voidp_sizeof == 4)
 	  {
-	    struct grub_pe32_optional_header *o;
-
 	    c->optional_header_size = grub_host_to_target16 (sizeof (struct grub_pe32_optional_header));
 
-	    o = (struct grub_pe32_optional_header *)
-	      (header + GRUB_PE32_MSDOS_STUB_SIZE + GRUB_PE32_SIGNATURE_SIZE
-	       + sizeof (struct grub_pe32_coff_header));
-	    o->magic = grub_host_to_target16 (GRUB_PE32_PE32_MAGIC);
-	    o->code_size = grub_host_to_target32 (layout.exec_size);
-	    o->data_size = grub_host_to_target32 (reloc_addr - layout.exec_size
-					     - header_size);
-	    o->entry_addr = grub_host_to_target32 (layout.start_address);
-	    o->code_base = grub_host_to_target32 (header_size);
+	    o32 = (struct grub_pe32_optional_header *)
+              (header + GRUB_PE32_MSDOS_STUB_SIZE + GRUB_PE32_SIGNATURE_SIZE +
+               sizeof (struct grub_pe32_coff_header));
+	    o32->magic = grub_host_to_target16 (GRUB_PE32_PE32_MAGIC);
+	    o32->data_base = grub_host_to_target32 (header_size + layout.exec_size);
 
-	    o->data_base = grub_host_to_target32 (header_size + layout.exec_size);
-
-	    o->image_base = 0;
-	    o->section_alignment = grub_host_to_target32 (image_target->section_align);
-	    o->file_alignment = grub_host_to_target32 (GRUB_PE32_FILE_ALIGNMENT);
-	    o->image_size = grub_host_to_target32 (pe_size);
-	    o->header_size = grub_host_to_target32 (header_size);
-	    o->subsystem = grub_host_to_target16 (GRUB_PE32_SUBSYSTEM_EFI_APPLICATION);
-
-	    /* Do these really matter? */
-	    o->stack_reserve_size = grub_host_to_target32 (0x10000);
-	    o->stack_commit_size = grub_host_to_target32 (0x10000);
-	    o->heap_reserve_size = grub_host_to_target32 (0x10000);
-	    o->heap_commit_size = grub_host_to_target32 (0x10000);
-    
-	    o->num_data_directories = grub_host_to_target32 (GRUB_PE32_NUM_DATA_DIRECTORIES);
-
-	    o->base_relocation_table.rva = grub_host_to_target32 (reloc_addr);
-	    o->base_relocation_table.size = grub_host_to_target32 (layout.reloc_size);
-	    sections = o + 1;
+	    sections = o32 + 1;
 	  }
 	else
 	  {
-	    struct grub_pe64_optional_header *o;
-
 	    c->optional_header_size = grub_host_to_target16 (sizeof (struct grub_pe64_optional_header));
 
-	    o = (struct grub_pe64_optional_header *) 
-	      (header + GRUB_PE32_MSDOS_STUB_SIZE + GRUB_PE32_SIGNATURE_SIZE
-	       + sizeof (struct grub_pe32_coff_header));
-	    o->magic = grub_host_to_target16 (GRUB_PE32_PE64_MAGIC);
-	    o->code_size = grub_host_to_target32 (layout.exec_size);
-	    o->data_size = grub_host_to_target32 (reloc_addr - layout.exec_size
-					     - header_size);
-	    o->entry_addr = grub_host_to_target32 (layout.start_address);
-	    o->code_base = grub_host_to_target32 (header_size);
-	    o->image_base = 0;
-	    o->section_alignment = grub_host_to_target32 (image_target->section_align);
-	    o->file_alignment = grub_host_to_target32 (GRUB_PE32_FILE_ALIGNMENT);
-	    o->image_size = grub_host_to_target32 (pe_size);
-	    o->header_size = grub_host_to_target32 (header_size);
-	    o->subsystem = grub_host_to_target16 (GRUB_PE32_SUBSYSTEM_EFI_APPLICATION);
+	    o64 = (struct grub_pe64_optional_header *)
+		  (header + GRUB_PE32_MSDOS_STUB_SIZE + GRUB_PE32_SIGNATURE_SIZE +
+                   sizeof (struct grub_pe32_coff_header));
+	    o64->magic = grub_host_to_target16 (GRUB_PE32_PE64_MAGIC);
 
-	    /* Do these really matter? */
-	    o->stack_reserve_size = grub_host_to_target32 (0x10000);
-	    o->stack_commit_size = grub_host_to_target32 (0x10000);
-	    o->heap_reserve_size = grub_host_to_target32 (0x10000);
-	    o->heap_commit_size = grub_host_to_target32 (0x10000);
-    
-	    o->num_data_directories
-	      = grub_host_to_target32 (GRUB_PE32_NUM_DATA_DIRECTORIES);
-
-	    o->base_relocation_table.rva = grub_host_to_target32 (reloc_addr);
-	    o->base_relocation_table.size = grub_host_to_target32 (layout.reloc_size);
-	    sections = o + 1;
+	    sections = o64 + 1;
 	  }
+
+	PE_OHDR (o32, o64, code_size) = grub_host_to_target32 (layout.exec_size);
+	PE_OHDR (o32, o64, data_size) = grub_host_to_target32 (reloc_addr - layout.exec_size - header_size);
+	PE_OHDR (o32, o64, entry_addr) = grub_host_to_target32 (layout.start_address);
+	PE_OHDR (o32, o64, code_base) = grub_host_to_target32 (header_size);
+
+	PE_OHDR (o32, o64, image_base) = 0;
+	PE_OHDR (o32, o64, section_alignment) = grub_host_to_target32 (image_target->section_align);
+	PE_OHDR (o32, o64, file_alignment) = grub_host_to_target32 (GRUB_PE32_FILE_ALIGNMENT);
+	PE_OHDR (o32, o64, image_size) = grub_host_to_target32 (pe_size);
+	PE_OHDR (o32, o64, header_size) = grub_host_to_target32 (header_size);
+	PE_OHDR (o32, o64, subsystem) = grub_host_to_target16 (GRUB_PE32_SUBSYSTEM_EFI_APPLICATION);
+
+	/* Do these really matter? */
+	PE_OHDR (o32, o64, stack_reserve_size) = grub_host_to_target32 (0x10000);
+	PE_OHDR (o32, o64, stack_commit_size) = grub_host_to_target32 (0x10000);
+	PE_OHDR (o32, o64, heap_reserve_size) = grub_host_to_target32 (0x10000);
+	PE_OHDR (o32, o64, heap_commit_size) = grub_host_to_target32 (0x10000);
+
+	PE_OHDR (o32, o64, num_data_directories) = grub_host_to_target32 (GRUB_PE32_NUM_DATA_DIRECTORIES);
+	PE_OHDR (o32, o64, base_relocation_table.rva) = grub_host_to_target32 (reloc_addr);
+	PE_OHDR (o32, o64, base_relocation_table.size) = grub_host_to_target32 (layout.reloc_size);
+
 	/* The sections.  */
 	text_section = sections;
 	strcpy (text_section->name, ".text");
-- 
2.11.0


