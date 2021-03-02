Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PT-0006w8-D8
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34734)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P7-0006fd-6A
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:53 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41888)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oy-0000Jm-1A
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:52 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hwu68176916
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=iwWGDV//76vJDdc/Ec2N8yq/pRWqEmmzwAOxZT/cdl0=;
 b=YCrewmtXjruzf4ipSvCS4iqc+Uq1SeM7OzY8qwllF3eCMNNdoGvF7KVCoGi5Iki6ohlg
 jO3VltLflecAyHDUtWLETz1pyyWqxL5ShNl7GzJCKF9CqCm2UAEG4shlT92VL+oYFdBy
 3TachkBHwma54uu4P6noI0vtNBIbq8evJbOFloyM43anhJR8gZkmaxiUgmbeGGsLIGzR
 EzqhLSN2iy5l9EdXIH6CWoBIQwlzrSeOnlrCh9AmaP3qBSWyM4DtGFtOVOIlCwNlzqEg
 KJaqrQe0WpjvwvU1KITQDJVaoWtNcezZhjtcaSkw+N2NAgVQO8i8INVij/fk9f6Q+9/H Vw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 36yeqn0k23-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:41 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zie067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:41 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Hr1z9W1JLpltYuB7SEpfD+FX96/bUx74FHDZCvaDhR7m4zT0jI5oT4XwyEfq54TUH/0CsuyY7UEjNN3hS5vaR7IxRPH0TSfFwd0PG6k/J19CrQjpXPQcJtXpU/dBgje0Ohj096J+yKXi4bEhX+G4b0AQ/kF9xMzWbnYfwO7hE48vRPAu3c/IN4oatwFJtjL/lL/N2JQHKGEqicFjQC9UbtY/21eIMTgeUYMqxRwMRuhYg5sMDQw7eGf0VehBTmk95OyhG9XvTfshhcIamFK5O/ZAKRZprlZz5t3phQf7aKIRwft0MicbMZ6BP/FfTSN9Mc0Aq/V8AbjTXsaLpuWVdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iwWGDV//76vJDdc/Ec2N8yq/pRWqEmmzwAOxZT/cdl0=;
 b=D2nhIcI+FcBFER3gwxo8u//VIz2RYqmH9IIdb9pnz4SkB8L95kvD9qD9Tl0kBt+gz2dizMvScHVL0/aZlZhXPBE0snBPOPow+zvKdVWEFfcHOgvvHXIQbeCk8QWcI/MEeSlpvc4NFcLx72kVPgnTRM2nkiwaPIOK5CkVSdr7Ex8twWJoJaBaCjOiU5N8nQHYsOA6KtNXmVHGzCmrjqwkcZvqgcPcnC2WVjlrF9+uBl1v1KGR43jc4DQAbvT2XpeHvAJUfzEx0DEROeOhW+iqLsAkwCNGWuONOyJbOTQIPm47Cjblz9pRpApZ/iRgqYMRp6tKsDlrA0gJDeB5HZXYxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iwWGDV//76vJDdc/Ec2N8yq/pRWqEmmzwAOxZT/cdl0=;
 b=mf8nCOzvQjHdCugoeNb2/d5xwZAPEfNbdF8lhv1LrMlaitcPBA+SKDNV6jAqK+iKvdykaqi6pldkJJMN8e2fo06RhwpwOYGt7BS1YamcMhNWEUpKY1t7KuB/hrFPJOdWzw4RgxgvV4rSvbMwRkBeRzd/XM+Jl+eg6wJMjJOKaNM=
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
Subject: [SECURITY PATCH 103/117] util/mkimage: Use grub_host_to_target32()
 instead of grub_cpu_to_le32()
Date: Tue,  2 Mar 2021 19:01:50 +0100
Message-Id: <20210302180204.23887-103-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:08 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a3889c96-46ff-46c2-5c1f-08d8dda593ab
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB488720C164C9A3C60B688AC9E3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: m/NKNLTvOJiDBjHgdQln55xiR00O4Ru9VWgAW1c8H35eAUg/7cnkYRyti07w2DCb1aFsDDAmwl5LABIewazFY7V/gqcXG8mD0PUZs/y3P5uQaPGGSB859xq/br98FmeKntHozgwR8sTTO4ce6Kwd5/TAumw+E7aHxjsigDZ9oSDa8aqEkCCtC8xMf36ys8U1KqG+WM4WHcQ1LYHM+7WSr1Q2eNZ+9UfkDFz4Y6QSrZR0p/vggWcKGjAKJG3IVXwK/DvOv9FGPGWx3jGA2qWYvNBTZEJer2iP8zB9wx4lH86MJcCBQXutGkQ9/gZdovbd3FG3zXgKeMhXIabSgmXVx+0jFtBwNjucdKW3CNIWO+S7EMSsFAmSjGxgivYzEz4lXY9ZA1LaLtd7OTebaHyLpS3eJLJXkPL3bmNA3eyuG2vBtGM55BPiwcQL3o8Z92IamFfZBb6jOqL3YqmNhqYFXffWSP75odmVpbxyw3nflBca6d3QEWhJGO1iTLshfTeEj3z66OAMkU7hs2mQ7zRgxQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002)(15650500001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?HMEPPO43KJeBzP4MS8+CuuWnwxtc2fEplyjAXVk+1yPQLxxbBAxjOH6Gn0eT?=
 =?us-ascii?Q?laQ+kn6ygH3PwPlhqWaHAvpVYisYPbDPuQETCjJQ3pR8Qok3T5JyBoOqODGB?=
 =?us-ascii?Q?Nnjn3+Gl7PhVQpFmH2EdrmIGLPScNUGJzvb5KfwXG7Myzk2bUyXIoQuBwVWt?=
 =?us-ascii?Q?io554CuJMAK71+H8OK7BUhnwLTCJxvMM86FQfRNIAQU3cluAOgHxuuhWekoq?=
 =?us-ascii?Q?hwfk9Xxeck9ZcBWYA9zhbdW8zWZZcYVvZoh+Dj5Vk/9f51RXf9GWqlRfonyj?=
 =?us-ascii?Q?A5MpgkXFOspFXCIDXGtqpcz/AtLf43uUfx7NOcg/i4c+1wfvFPaWiwhNe7iY?=
 =?us-ascii?Q?Jwx0bwY1pqOBGKWAyK6VsrOWjFpjkKJDzJnXcX3AA8gYTJ2ZyVvs6YyQTJCe?=
 =?us-ascii?Q?dhB3VWLZ8CNWlV6bYWZwD8MfceSjW6lbyHAF6XmpE7m0oIyGNE7yEuPI0dzc?=
 =?us-ascii?Q?RXg82a0ocpmBNn8o4IzZFJILO0ppCNZJH+sYSNOyyRsSNi1QElNgf/gNSUzP?=
 =?us-ascii?Q?VvfexaJqwmWlGMfJ7IFwnc31a2J+bCmROpItiwXwnp1/pLMcqEG89f4GeCyp?=
 =?us-ascii?Q?DoieZnxnkYy82r206QbJy4mn30fh562zpDsYHeT5Uz/bKyiEbSVjTm/UJDjk?=
 =?us-ascii?Q?wUNLIu9Nn9htIMdfVS4XcTFhtM+RK+VDKBWCrVt+ChX9so3VNqKTBBo/B/JZ?=
 =?us-ascii?Q?zWdDeQMx3XDd69U/MjBOUXDiJAJn5DcBgvSK+mK6rPJgbU14k/aWjLSlAX9L?=
 =?us-ascii?Q?4ZbkwJBIysAm47+b5lUIfyodbMJ6bVVcu+b2RKcgBLwOcwGl2N2bUfEiqjmP?=
 =?us-ascii?Q?YQe7LES5/ZtURJ/RX600/HRpEXuu4PUVfwCSCIZicA6Q7B3/nok02kmuw0c/?=
 =?us-ascii?Q?KnSkOVgtXNzpyOfLwkr5EGAvUBbWAWwWTbF3PHAxjjlsdtmlWQLIJqFEdoQG?=
 =?us-ascii?Q?2RDeih/Q1wZoNeyNuGH6Pt+ab03+juEv50yb09GhuFQw+4eZQxF7/VdUgqXC?=
 =?us-ascii?Q?DpKyZXYyGlPAK1pQjr8z2IREoCICBbYJIvJQcukQWXgYo2nYQ8j5Cw2DzBrj?=
 =?us-ascii?Q?YzKwe4GJPC7v1T3sXJLVqE6PXXKudx+NWE3mTAeed9DP98/d25LSFy0NKIzX?=
 =?us-ascii?Q?8H3i2JShrKZkJtnwNWrd8Hs3WjTqbH7iWAibgalgLYzKP8xOAFyjSCqirgJF?=
 =?us-ascii?Q?FN+P3gySh92GIrQl6YRtkNQxy9+Gi4BjcuA98lUyih6CwaED2juvOfnRlI/G?=
 =?us-ascii?Q?yOde/BqCmH6yLAGKr3ZF8rFkf0nZZI8YPro1nfnGyQxlbY2Kzu3I+xXCle9Y?=
 =?us-ascii?Q?DgmE5O7nTUvlCyqrezP2HCRR?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3889c96-46ff-46c2-5c1f-08d8dda593ab
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:09.0927 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8R90t+6h+4l7hKYVs4WQpm2lRNhMyjdhmgG5dWBkF3h4+yu1ny90LgWaCsiNqfV9kfsu3n1ntqX3qwq0w5XM7w==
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:54 -0000

From: Peter Jones <pjones@redhat.com>

The latter doesn't take into account the target image endianness. There is
a grub_cpu_to_le32_compile_time() but no compile time variant for function
grub_host_to_target32(). So, let's keep using the other one for this case.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 util/mkimage.c | 44 ++++++++++++++++++++++----------------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/util/mkimage.c b/util/mkimage.c
index 32bb8ea68..02944f28e 100644
--- a/util/mkimage.c
+++ b/util/mkimage.c
@@ -1302,10 +1302,10 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	       + sizeof (struct grub_pe32_coff_header));
 	    o->magic = grub_host_to_target16 (GRUB_PE32_PE32_MAGIC);
 	    o->code_size = grub_host_to_target32 (layout.exec_size);
-	    o->data_size = grub_cpu_to_le32 (reloc_addr - layout.exec_size
+	    o->data_size = grub_host_to_target32 (reloc_addr - layout.exec_size
 					     - header_size);
-	    o->entry_addr = grub_cpu_to_le32 (layout.start_address);
-	    o->code_base = grub_cpu_to_le32 (header_size);
+	    o->entry_addr = grub_host_to_target32 (layout.start_address);
+	    o->code_base = grub_host_to_target32 (header_size);
 
 	    o->data_base = grub_host_to_target32 (header_size + layout.exec_size);
 
@@ -1339,10 +1339,10 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	       + sizeof (struct grub_pe32_coff_header));
 	    o->magic = grub_host_to_target16 (GRUB_PE32_PE64_MAGIC);
 	    o->code_size = grub_host_to_target32 (layout.exec_size);
-	    o->data_size = grub_cpu_to_le32 (reloc_addr - layout.exec_size
+	    o->data_size = grub_host_to_target32 (reloc_addr - layout.exec_size
 					     - header_size);
-	    o->entry_addr = grub_cpu_to_le32 (layout.start_address);
-	    o->code_base = grub_cpu_to_le32 (header_size);
+	    o->entry_addr = grub_host_to_target32 (layout.start_address);
+	    o->code_base = grub_host_to_target32 (header_size);
 	    o->image_base = 0;
 	    o->section_alignment = grub_host_to_target32 (image_target->section_align);
 	    o->file_alignment = grub_host_to_target32 (GRUB_PE32_FILE_ALIGNMENT);
@@ -1366,10 +1366,10 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	/* The sections.  */
 	text_section = sections;
 	strcpy (text_section->name, ".text");
-	text_section->virtual_size = grub_cpu_to_le32 (layout.exec_size);
-	text_section->virtual_address = grub_cpu_to_le32 (header_size);
-	text_section->raw_data_size = grub_cpu_to_le32 (layout.exec_size);
-	text_section->raw_data_offset = grub_cpu_to_le32 (header_size);
+	text_section->virtual_size = grub_host_to_target32 (layout.exec_size);
+	text_section->virtual_address = grub_host_to_target32 (header_size);
+	text_section->raw_data_size = grub_host_to_target32 (layout.exec_size);
+	text_section->raw_data_offset = grub_host_to_target32 (header_size);
 	text_section->characteristics = grub_cpu_to_le32_compile_time (
 						  GRUB_PE32_SCN_CNT_CODE
 						| GRUB_PE32_SCN_MEM_EXECUTE
@@ -1377,10 +1377,10 @@ grub_install_generate_image (const char *dir, const char *prefix,
 
 	data_section = text_section + 1;
 	strcpy (data_section->name, ".data");
-	data_section->virtual_size = grub_cpu_to_le32 (layout.kernel_size - layout.exec_size);
-	data_section->virtual_address = grub_cpu_to_le32 (header_size + layout.exec_size);
-	data_section->raw_data_size = grub_cpu_to_le32 (layout.kernel_size - layout.exec_size);
-	data_section->raw_data_offset = grub_cpu_to_le32 (header_size + layout.exec_size);
+	data_section->virtual_size = grub_host_to_target32 (layout.kernel_size - layout.exec_size);
+	data_section->virtual_address = grub_host_to_target32 (header_size + layout.exec_size);
+	data_section->raw_data_size = grub_host_to_target32 (layout.kernel_size - layout.exec_size);
+	data_section->raw_data_offset = grub_host_to_target32 (header_size + layout.exec_size);
 	data_section->characteristics
 	  = grub_cpu_to_le32_compile_time (GRUB_PE32_SCN_CNT_INITIALIZED_DATA
 			      | GRUB_PE32_SCN_MEM_READ
@@ -1388,10 +1388,10 @@ grub_install_generate_image (const char *dir, const char *prefix,
     
 	mods_section = data_section + 1;
 	strcpy (mods_section->name, "mods");
-	mods_section->virtual_size = grub_cpu_to_le32 (reloc_addr - layout.kernel_size - header_size);
-	mods_section->virtual_address = grub_cpu_to_le32 (header_size + layout.kernel_size + layout.bss_size);
-	mods_section->raw_data_size = grub_cpu_to_le32 (reloc_addr - layout.kernel_size - header_size);
-	mods_section->raw_data_offset = grub_cpu_to_le32 (header_size + layout.kernel_size);
+	mods_section->virtual_size = grub_host_to_target32 (reloc_addr - layout.kernel_size - header_size);
+	mods_section->virtual_address = grub_host_to_target32 (header_size + layout.kernel_size + layout.bss_size);
+	mods_section->raw_data_size = grub_host_to_target32 (reloc_addr - layout.kernel_size - header_size);
+	mods_section->raw_data_offset = grub_host_to_target32 (header_size + layout.kernel_size);
 	mods_section->characteristics
 	  = grub_cpu_to_le32_compile_time (GRUB_PE32_SCN_CNT_INITIALIZED_DATA
 			      | GRUB_PE32_SCN_MEM_READ
@@ -1399,10 +1399,10 @@ grub_install_generate_image (const char *dir, const char *prefix,
 
 	reloc_section = mods_section + 1;
 	strcpy (reloc_section->name, ".reloc");
-	reloc_section->virtual_size = grub_cpu_to_le32 (layout.reloc_size);
-	reloc_section->virtual_address = grub_cpu_to_le32 (reloc_addr + layout.bss_size);
-	reloc_section->raw_data_size = grub_cpu_to_le32 (layout.reloc_size);
-	reloc_section->raw_data_offset = grub_cpu_to_le32 (reloc_addr);
+	reloc_section->virtual_size = grub_host_to_target32 (layout.reloc_size);
+	reloc_section->virtual_address = grub_host_to_target32 (reloc_addr + layout.bss_size);
+	reloc_section->raw_data_size = grub_host_to_target32 (layout.reloc_size);
+	reloc_section->raw_data_offset = grub_host_to_target32 (reloc_addr);
 	reloc_section->characteristics
 	  = grub_cpu_to_le32_compile_time (GRUB_PE32_SCN_CNT_INITIALIZED_DATA
 			      | GRUB_PE32_SCN_MEM_DISCARDABLE
-- 
2.11.0


