Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PG-0006pV-8Y
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34800)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PD-0006my-H6
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:59 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54448)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P3-0000NW-MN
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:59 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxLC7041384
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=kAq1ZmjG/NeZHg0DKN+YkXdbkJ+RdRLvjzioHY5Yox0=;
 b=SwrTFhvG7jFbe5MvWsaQAj8KoOMMFvIn2vbSRs1GqR+0Czgx/o2vuvljrSaoVaBygapa
 3wg2jSgM5bJS45lP/zVYlYj5zpcaeJhgfzErBw5ykWSwDxmDZs9pdben+TriPUAJ4JzC
 b0DBoFgDvYxzQViHqnW6kTsag45AFYgAtFHwp3gV0CVihhygps8dPSSSlHs95YlVYuXa
 Jxf4eUE8FaDnQOI3+WJsdDmQqWdHdrZB8FJawXGZPYqbXWaELoOUtc35Hagrdiytbr4q
 7HcEgIRQZCVr1LhxH8H5bCnKJcgkSczUfAZh1F0I4Kxx8mMU2NV39wLg/jAgijf7v7Eq Aw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r5k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:44 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zij067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:44 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-8
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=BJUP1n+alogCStqEkCBCkSb//gzDHKq6Ym3ldQw4QhGia1G3SS0qcRPA0X3AE5mywA6sSKWpTqygIDDonlI1aiePWUt7ndUnC4vdOlvAENkckaOOiZcgT0HA2aGlu4JNiYge2q4L3XQ7KQ0puj+YyjZieLHyY7HG2QZsDt2V42dSMl9xyHZv//kQEvWQ3pYoglbcqVG6kqXy9Voy8PJeuYrls70gX4P/c7Q183gpYdbh7iBuCK4dBTCdkypFZm3DXROOpYCQsg8EqvUcBj/AWkhsay3Tw0VFI+jvN/0DqL6dwHUzFKHQKxXPkEJZHfAvD0cb9j4O+RMafU/FBZX0+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kAq1ZmjG/NeZHg0DKN+YkXdbkJ+RdRLvjzioHY5Yox0=;
 b=ekt64gbVYC/6EwCf8mHAQexXz4v4cGUlONS0uJlfbUchf7vRMKPMa55yYfTvec1FCTWLDipRKP3o7UhdYqsi+DTpFBYyW2wg2tuZJFRAVHY7ervZPPx2qhKEs8BbWciD/azgiD/14E6hGKM5jCbM9fHr1UDAf/UPZsNAc+sP2F2O9k5zBswFIzfvmdZaGLYTxsxKG1Fm0SJ+QjTxz3l48LyaFwNpij973w1zsdL6NaKl7n4hnfO+JLDVD4W+bmCKkL4KTP4s2kL2EPQnfkMw+HCUVfHjhUWqVqdvHvMdZeEQtZsrotuGOIKKa2dUmjmyc3vTpayINIwF5OxHR0MDBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kAq1ZmjG/NeZHg0DKN+YkXdbkJ+RdRLvjzioHY5Yox0=;
 b=DfqUPKBGndFH7iTBl4cwfeg23fgg88k2twvqkgm530zF9dhoF0IKoOI8+1UeVcpkCYRLiEw4Tcj8qZuI1Ef2ND3/CopWy1nTupfSBFIrLcVZy6toZN4Oqcu8D9iOXOgFryWkZoAOSHirM5/dEGJSPrRaO3ug/+5euJztQFcHOHA=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:41 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:41 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 108/117] util/mkimage: Refactor section setup to use
 a helper
Date: Tue,  2 Mar 2021 19:01:55 +0100
Message-Id: <20210302180204.23887-108-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:12 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 9fe0303c-5980-45db-5b06-08d8dda5964a
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB4887840B8BD3CDCCC4AA931EE3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:849;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: whH65uCXkHk/p5EHfZdJJ99IJcqGxs6SFlz8XJEMeivheL3CvXC2icVxouhbvdljpLyT9PeNfk2iCnT2+zpx0gWsX7J5WSQXw20frsF9FM7431wXlM+8Kmd7j3IoFnC5+htT7M2TzxZe5HGv7u9vxamLEsJW5MYYxwnUuJUnx3q9Oy9P77wuryiaW1QYaqSlJjEcIEtAxQC39RiSG1ocRA+qVWaGPo58054vmM8akTAnQm+/THhoe+BhzPlFrrK9kFJgu47Otjebj3SEj6bxffKiG3DEEZkKXtGpl8SpMBSSEgs2Mnl9MFO5f9s6pZH16lhdO4E2ouj1uEtf4QCJ+1816kZXSqPR0UgVK3MMiSYT0e+drm6NQEknPvWsy8XsOBQ6j/Ua/lmhokqhJDtdEdWn8NBaeoFJrKHTCJEQSISSndgfs8z02MRIgJ1R6arBKwYhD5Gj0bEekB22hR1CtMpAW+ieDLhQGuOGjmag1B94X8v88vEhaUQeVLYl0GKwhz5Xkxd6ZSfo+MWXgBcQoQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?yGate+SWbF07tnrRnWFzQJi8RnEOTGmayXf89AdKymUIw7jJnKUIBh2Kp5lG?=
 =?us-ascii?Q?iWDfwqsWOGcGQWC4eqBjbYFIhQBFJKflrsuLd0O63X7xbdy94FLgFESCFd5x?=
 =?us-ascii?Q?TwrMhnYirYdCQygOPAal6bUN/WWTyBk4f61wJ9kGI62xj8lb2lXBgCh2T173?=
 =?us-ascii?Q?meMR4kWY6UHbHDuduC0od2Co0uT/JERUd2xsPsqHSreCrSMD9E2tvd6y0y/J?=
 =?us-ascii?Q?5PGFuehdl5HnciQRgHOF6OiQrRgD/YdBU+GLPvol5qox5GaPBAJ3fU1k9MAN?=
 =?us-ascii?Q?egYz301RBnWH/49qi26wUytCmb8f0qKgt0/OAdJqimGvC7cTIuJDjaOvjBWL?=
 =?us-ascii?Q?mfCkBqqH9jrkKWN5gCKWVXmZDV5DnR5xdBc/Ne9mxPljIKVsLE2QwmE4tvgT?=
 =?us-ascii?Q?LnGoR8BcZBHzK67wf2UW9tqo+oySfK8D5eOeALZUyG3zr2i5KHy8yUp3Q0Vr?=
 =?us-ascii?Q?hM68IbzQ0CYAeiLD2XXlZpZPawZlX+prFFIWEmRw8r8D60zjd0aApCylXEMd?=
 =?us-ascii?Q?m/5Le1xPqbHom+ykDVDdbZgEAjkZ768+vBlaOVKmNOFtaEwjTI46TndYz0oj?=
 =?us-ascii?Q?utRJTVyQ7+2l0zNtPlYyP8qSeQyxqBX1c66oK0VJNSLfqKpGaEecavkeuzK3?=
 =?us-ascii?Q?l9/Nl5K6GB2uyhq/qFwlQpdu9oYa6DFoaNGVwWaIwIvKRqNaeqT10LJHTLjj?=
 =?us-ascii?Q?MMPiTV+TlRr3ZdxrN/jXjtplDvofNredXWpvo89HRCAX0tior8SI8xMireoz?=
 =?us-ascii?Q?OEDRAnJb9c/XgtgfRYYvPo65VQH8DVyj2h8bppuveCBXT+AB4x3+TURrOVQi?=
 =?us-ascii?Q?uoO/JRg++ommGPtLNZmuX9dtkXVZDYaDjrdYNsfTIK1bxhS+sNZAAwFH9zIt?=
 =?us-ascii?Q?4/LbzKK7Fh4vnSXvYhiO0tg73kRVKE0vm7vBE+oipZqWMiWn8lGrije/koXp?=
 =?us-ascii?Q?zJ14DQnHv5XtvEK6+Eeow07AGE0uVUqMXg50ztplxtqrcs98b0laPGKLgBAg?=
 =?us-ascii?Q?1jpZnDIzatWo2NWvC5Yi53cdHDxMZHg4P9PG5g7PsvpZ5AaKEWkt0PxE82sy?=
 =?us-ascii?Q?AZIOHaJ65KmWm/cniESzQQQ+2R7W4+IzAmb/F6gL2cxULdBVLPQKqkTuzqJd?=
 =?us-ascii?Q?/dzPTOJJbHh8K6CdoLn5qpj5tGKSNnsJgIfG3VcPeWIUM/ZtRcCSWN3MJ34C?=
 =?us-ascii?Q?kIpZZaMYdKvR91ohgACBg4k8FUQw2FlPe4ER6G8SjteHvxG2sIl46OX6LqF8?=
 =?us-ascii?Q?D9wh5utqizmXXfwjINRfgbYZCAh2rtnNloH5g5vFQUYqgGk/W/viyR4AkvOQ?=
 =?us-ascii?Q?AEbYLGCdFllss0eLY336WvG1?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fe0303c-5980-45db-5b06-08d8dda5964a
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:13.4832 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HaeeY8TFIWxNFZ54LIrLPsk6etPDoKV7I+4cY8LsYVFlzulwT3fdh0XLZQOaJElpKBawxOBuqQ0gBA5onhC5FQ==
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 mlxscore=0 lowpriorityscore=0
 clxscore=1015 mlxlogscore=999 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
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

Add a init_pe_section() helper function to setup PE sections. This makes
the code simpler and easier to read.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 util/mkimage.c | 141 +++++++++++++++++++++++++++++++--------------------------
 1 file changed, 76 insertions(+), 65 deletions(-)

diff --git a/util/mkimage.c b/util/mkimage.c
index 853a52179..8b475a691 100644
--- a/util/mkimage.c
+++ b/util/mkimage.c
@@ -817,6 +817,38 @@ grub_install_get_image_targets_string (void)
 }
 
 /*
+ * The image_target parameter is used by the grub_host_to_target32() macro.
+ */
+static struct grub_pe32_section_table *
+init_pe_section(const struct grub_install_image_target_desc *image_target,
+		struct grub_pe32_section_table *section,
+		const char * const name,
+		grub_uint32_t *vma, grub_uint32_t vsz, grub_uint32_t valign,
+		grub_uint32_t *rda, grub_uint32_t rsz,
+		grub_uint32_t characteristics)
+{
+  size_t len = strlen (name);
+
+  if (len > sizeof (section->name))
+    grub_util_error (_("section name %s length is bigger than %lu"),
+		     name, (unsigned long) sizeof (section->name));
+
+  memcpy (section->name, name, len);
+
+  section->virtual_address = grub_host_to_target32 (*vma);
+  section->virtual_size = grub_host_to_target32 (vsz);
+  (*vma) = ALIGN_UP (*vma + vsz, valign);
+
+  section->raw_data_offset = grub_host_to_target32 (*rda);
+  section->raw_data_size = grub_host_to_target32 (rsz);
+  (*rda) = ALIGN_UP (*rda + rsz, GRUB_PE32_FILE_ALIGNMENT);
+
+  section->characteristics = grub_host_to_target32 (characteristics);
+
+  return section + 1;
+}
+
+/*
  * tmp_ is just here so the compiler knows we'll never derefernce a NULL.
  * It should get fully optimized away.
  */
@@ -1257,17 +1289,13 @@ grub_install_generate_image (const char *dir, const char *prefix,
       break;
     case IMAGE_EFI:
       {
-	void *pe_img;
-	grub_uint8_t *header;
-	void *sections;
+	char *pe_img, *header;
+	struct grub_pe32_section_table *section;
 	size_t scn_size;
-	size_t pe_size;
+	grub_uint32_t vma, raw_data;
+	size_t pe_size, header_size;
 	struct grub_pe32_coff_header *c;
-	struct grub_pe32_section_table *text_section, *data_section;
-	struct grub_pe32_section_table *mods_section, *reloc_section;
 	static const grub_uint8_t stub[] = GRUB_PE32_MSDOS_STUB;
-	int header_size;
-	int reloc_addr;
 	struct grub_pe32_optional_header *o32 = NULL;
 	struct grub_pe64_optional_header *o64 = NULL;
 
@@ -1276,17 +1304,12 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	else
 	  header_size = EFI64_HEADER_SIZE;
 
-	reloc_addr = ALIGN_UP (header_size + core_size,
-			       GRUB_PE32_FILE_ALIGNMENT);
+	vma = raw_data = header_size;
+	pe_size = ALIGN_UP (header_size + core_size, GRUB_PE32_FILE_ALIGNMENT) +
+          ALIGN_UP (layout.reloc_size, GRUB_PE32_FILE_ALIGNMENT);
+	header = pe_img = xcalloc (1, pe_size);
 
-	pe_size = ALIGN_UP (reloc_addr + layout.reloc_size,
-			    GRUB_PE32_FILE_ALIGNMENT);
-	pe_img = xmalloc (reloc_addr + layout.reloc_size);
-	memset (pe_img, 0, header_size);
-	memcpy ((char *) pe_img + header_size, core_img, core_size);
-	memset ((char *) pe_img + header_size + core_size, 0, reloc_addr - (header_size + core_size));
-	memcpy ((char *) pe_img + reloc_addr, layout.reloc_section, layout.reloc_size);
-	header = pe_img;
+	memcpy (pe_img + raw_data, core_img, core_size);
 
 	/* The magic.  */
 	memcpy (header, stub, GRUB_PE32_MSDOS_STUB_SIZE);
@@ -1319,18 +1342,17 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	    o32->magic = grub_host_to_target16 (GRUB_PE32_PE32_MAGIC);
 	    o32->data_base = grub_host_to_target32 (header_size + layout.exec_size);
 
-	    sections = o32 + 1;
+	    section = (struct grub_pe32_section_table *)(o32 + 1);
 	  }
 	else
 	  {
 	    c->optional_header_size = grub_host_to_target16 (sizeof (struct grub_pe64_optional_header));
-
 	    o64 = (struct grub_pe64_optional_header *)
 		  (header + GRUB_PE32_MSDOS_STUB_SIZE + GRUB_PE32_SIGNATURE_SIZE +
                    sizeof (struct grub_pe32_coff_header));
 	    o64->magic = grub_host_to_target16 (GRUB_PE32_PE64_MAGIC);
 
-	    sections = o64 + 1;
+	    section = (struct grub_pe32_section_table *)(o64 + 1);
 	  }
 
 	PE_OHDR (o32, o64, header_size) = grub_host_to_target32 (header_size);
@@ -1350,58 +1372,47 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	PE_OHDR (o32, o64, num_data_directories) = grub_host_to_target32 (GRUB_PE32_NUM_DATA_DIRECTORIES);
 
 	/* The sections.  */
-	PE_OHDR (o32, o64, code_base) = grub_host_to_target32 (header_size);
+	PE_OHDR (o32, o64, code_base) = grub_host_to_target32 (vma);
 	PE_OHDR (o32, o64, code_size) = grub_host_to_target32 (layout.exec_size);
-	text_section = sections;
-	strcpy (text_section->name, ".text");
-	text_section->virtual_size = grub_host_to_target32 (layout.exec_size);
-	text_section->virtual_address = grub_host_to_target32 (header_size);
-	text_section->raw_data_size = grub_host_to_target32 (layout.exec_size);
-	text_section->raw_data_offset = grub_host_to_target32 (header_size);
-	text_section->characteristics = grub_cpu_to_le32_compile_time (
-						  GRUB_PE32_SCN_CNT_CODE
-						| GRUB_PE32_SCN_MEM_EXECUTE
-						| GRUB_PE32_SCN_MEM_READ);
+	section = init_pe_section (image_target, section, ".text",
+				   &vma, layout.exec_size,
+				   image_target->section_align,
+				   &raw_data, layout.exec_size,
+				   GRUB_PE32_SCN_CNT_CODE |
+				   GRUB_PE32_SCN_MEM_EXECUTE |
+				   GRUB_PE32_SCN_MEM_READ);
 
 	scn_size = ALIGN_UP (layout.kernel_size - layout.exec_size, GRUB_PE32_FILE_ALIGNMENT);
 	PE_OHDR (o32, o64, data_size) = grub_host_to_target32 (scn_size +
 							       ALIGN_UP (total_module_size,
 									 GRUB_PE32_FILE_ALIGNMENT));
 
-	data_section = text_section + 1;
-	strcpy (data_section->name, ".data");
-	data_section->virtual_size = grub_host_to_target32 (layout.kernel_size - layout.exec_size);
-	data_section->virtual_address = grub_host_to_target32 (header_size + layout.exec_size);
-	data_section->raw_data_size = grub_host_to_target32 (layout.kernel_size - layout.exec_size);
-	data_section->raw_data_offset = grub_host_to_target32 (header_size + layout.exec_size);
-	data_section->characteristics
-	  = grub_cpu_to_le32_compile_time (GRUB_PE32_SCN_CNT_INITIALIZED_DATA
-			      | GRUB_PE32_SCN_MEM_READ
-			      | GRUB_PE32_SCN_MEM_WRITE);
-    
-	mods_section = data_section + 1;
-	strcpy (mods_section->name, "mods");
-	mods_section->virtual_size = grub_host_to_target32 (reloc_addr - layout.kernel_size - header_size);
-	mods_section->virtual_address = grub_host_to_target32 (header_size + layout.kernel_size + layout.bss_size);
-	mods_section->raw_data_size = grub_host_to_target32 (reloc_addr - layout.kernel_size - header_size);
-	mods_section->raw_data_offset = grub_host_to_target32 (header_size + layout.kernel_size);
-	mods_section->characteristics
-	  = grub_cpu_to_le32_compile_time (GRUB_PE32_SCN_CNT_INITIALIZED_DATA
-			      | GRUB_PE32_SCN_MEM_READ
-			      | GRUB_PE32_SCN_MEM_WRITE);
+	section = init_pe_section (image_target, section, ".data",
+				   &vma, scn_size, image_target->section_align,
+				   &raw_data, scn_size,
+				   GRUB_PE32_SCN_CNT_INITIALIZED_DATA |
+				   GRUB_PE32_SCN_MEM_READ |
+				   GRUB_PE32_SCN_MEM_WRITE);
+
+	scn_size = pe_size - layout.reloc_size - raw_data;
+	section = init_pe_section (image_target, section, "mods",
+				   &vma, scn_size, image_target->section_align,
+				   &raw_data, scn_size,
+				   GRUB_PE32_SCN_CNT_INITIALIZED_DATA |
+				   GRUB_PE32_SCN_MEM_READ |
+				   GRUB_PE32_SCN_MEM_WRITE);
+
+	scn_size = layout.reloc_size;
+	PE_OHDR (o32, o64, base_relocation_table.rva) = grub_host_to_target32 (vma);
+	PE_OHDR (o32, o64, base_relocation_table.size) = grub_host_to_target32 (scn_size);
+	memcpy (pe_img + raw_data, layout.reloc_section, scn_size);
+	init_pe_section (image_target, section, ".reloc",
+			 &vma, scn_size, image_target->section_align,
+			 &raw_data, scn_size,
+			 GRUB_PE32_SCN_CNT_INITIALIZED_DATA |
+			 GRUB_PE32_SCN_MEM_DISCARDABLE |
+			 GRUB_PE32_SCN_MEM_READ);
 
-	PE_OHDR (o32, o64, base_relocation_table.rva) = grub_host_to_target32 (reloc_addr);
-	PE_OHDR (o32, o64, base_relocation_table.size) = grub_host_to_target32 (layout.reloc_size);
-	reloc_section = mods_section + 1;
-	strcpy (reloc_section->name, ".reloc");
-	reloc_section->virtual_size = grub_host_to_target32 (layout.reloc_size);
-	reloc_section->virtual_address = grub_host_to_target32 (reloc_addr + layout.bss_size);
-	reloc_section->raw_data_size = grub_host_to_target32 (layout.reloc_size);
-	reloc_section->raw_data_offset = grub_host_to_target32 (reloc_addr);
-	reloc_section->characteristics
-	  = grub_cpu_to_le32_compile_time (GRUB_PE32_SCN_CNT_INITIALIZED_DATA
-			      | GRUB_PE32_SCN_MEM_DISCARDABLE
-			      | GRUB_PE32_SCN_MEM_READ);
 	free (core_img);
 	core_img = pe_img;
 	core_size = pe_size;
-- 
2.11.0


