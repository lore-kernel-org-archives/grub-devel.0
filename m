Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PW-00075E-LE
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34856)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PG-0006qa-Oc
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:03 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:47666)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P3-0000Qf-Sm
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:02 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Toj102175
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Sjh59NdnET75YlupAU7hcfB7sRGp7oP9Yh9muSCcNtQ=;
 b=Q2Siht4mRyZMXBv6qad1d3ktNpKQIO8vwpX05cD8jG+MNAElRVkVMlhsohOXmimNGe84
 Of39rBZqsohZ/KkLCu0Lp44klJgPCd9ardR/YbC0HBlMXAx+daU02gV8xQI7uKBkMNJT
 IhaiYXalDCOY0IBm1YUcWAzQIN4kNJXPlcXYtNs+HQFkTKYAdTg9ddnsO+3EDwx/ibZr
 OnMuN68AxSk2UjKFUJgTcBPIW10xjUvYnBsgZSBS2EPSXov9yTDDd1jCsVo2EnNs3v7J
 dhJWPe5/bvJWLUCIW7pn99Z7z4HnpkQ1ZiMCfvu/bhhAQ+9juynu4Dqv0XIC8iBfwNOH pg== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kru-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:48 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zip067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:47 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-14
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Huo3SkHZ7E1qi6iUaM5oqKq1y5oYbgDXobOngZ7aqie5Go7tkfKFRWTFSVrpXC/bT/XoqjF/5rJTZH4Td5SdOPRJnBTH5B2C7Qwk4kBMBphRqoQQqwjNSXD5x0cB5Hl1eJvEoGq/KUi3SYvxWFIX1ugy1FjFYilpL+igA57VXQv/TCCp8i5sYzvwWSjToE69B8jNg5wrDNud4EB2ZLBg5UoSr3OJCSLBQIx2SuZk3hmEOFAXgfzPwc9JfBry+2J4nHV5b/CZM013d6du6C3Zc/yCOZgd6egPadVHPzQ83C7jQlvUHQ1LCFSk+xtFbD1VqnTwGTYiSdEcxvsxfoZy7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sjh59NdnET75YlupAU7hcfB7sRGp7oP9Yh9muSCcNtQ=;
 b=Io7gqBoPA7uI31J3Y/WRyG6cXzNTWqCqheW+dn5+GIuW1LlD2pyhXx6xPBy2X+N4ZdKf36Ts16OW+pC8AUeS5Of0xS6q2yQoDjbtsSN5nOweku36tD8SQ3YoS25Za6R8+YyTjpJfrCFZsZBRwfhg4GVl/DwySc9l5B+j6/S+LO0WjJWCh50lHJFIMYTlurfOgvBQWqbsmI2+o8Z+P59laols9KpM4BCGx6wo2egMTrt6PZ0ZWPUFStRbiIcaN1MfRYsRfh+Jmpi1JAAANY0b4yKGVmrW6WRewiJyXKZXW1e01spdEU2+PolVfWvDKo2+4A7lHZ5+tcCQ78INaa9uNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sjh59NdnET75YlupAU7hcfB7sRGp7oP9Yh9muSCcNtQ=;
 b=d3+Oov83YP32izZaXequcytSR5E0DVQZ3dc+5PYy0zA3iUelzSg4dsof17YUx0BaUNobvhx3MW3XnfB/wy3grKwvdVTudZbB/Dnv2q+pukn0CgzXvVONXvxvIZ2yG1ZmEVr2X7BmjJmWvr6/u61dKGI2sEShHN0CwB9LJufIlwA=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:44 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:44 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 115/117] gfxmenu/gui: Check printf() format in the
 gui_progress_bar and gui_label
Date: Tue,  2 Mar 2021 19:02:02 +0100
Message-Id: <20210302180204.23887-115-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:19 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: b8145738-30ed-45fb-359f-08d8dda599ed
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB48875C1D43871725843621B4E3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: bCVP89yAWQbHOy8jnnoiju/W+q4vq+JEMZdbh2adhyLWHvGM6ta9uK/g5PPOPBz3esbJGta3OMJ+eghbPC35Ctm0p0Wsgpr+iKxP38+Cap9xbNrIYGh2nIojaHMQgr6cIXPH1YFWU/5CwoXijPWei0c57JorBcI058ORkRAkZZtGhMrHQmmMPyx7SEGCYl1BR5frF7MOCpGaIywzjd/EjNh4yIDbgm+OjG6LSdZNmZZKSRYRT/RKpm5u9CkE19kVP6BTxPqTCuSn35JkG28nV3sbvcA+4BFl651RDrP01JmmP6h9fvYZdQ8QCf6zX65Bvtk93Hz4yjuKkuL29tH7dKxA3R8j3im6y7qmDJGFKgG2yg7BxnM2+EgKi/t00Qi6/sDxX1cV+SkbZvL2I5zq8z1iey5o9XAkgFlAxxtYTGxTfkEuwYTs/Eie879wqPSWGDXF3EvAF+4n2rSQEk/VZf6B3OfReir986Xj6RNktBWYqdBpGunk4taDxC1Os9gQuI0t6dWUY7UyY1srEdu+2g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?ISSWoXHWB/rxtdX5kZauwSFJ+L/AtM4NktkEX6CYB+nTyNu/Q36hnDXLwRfC?=
 =?us-ascii?Q?uNUqdowUnYEtfjr/IVkEo+WyQQNXIoSgvogT6oXYzmvsD/Ys9QSSawbzq1Ny?=
 =?us-ascii?Q?wgBR/IPVxw01LK3TMVb8P5jtX8siZyQ9ZW9BxizPIQphZkyGMpTg3Qg/yfyO?=
 =?us-ascii?Q?x9upDpL9G+mTXemAVqjTVh+XpyerMzNE5137dbLYvtCp7qGRfkp5J9tx0oKV?=
 =?us-ascii?Q?vweIe51Ty4DdN3nGgpEcEEqceCSzpLtQXEZRmRUxAgQujIjc2VcHJTSrch6n?=
 =?us-ascii?Q?j+IiLKShtQMyuEE0yjOx3GeMRXUkCw4WrggZvGR1dfk8Dias01hmpTGM678E?=
 =?us-ascii?Q?x99mQ0HjXUDC0Z9D0sWSm6wsuufDoeJDslUAtS4UkAwhKg4ksdHZodgCqK52?=
 =?us-ascii?Q?jjSnGQkv4vhutqnaifgNi6eotrDbiLyow6dDhXWYFuZ6uBWcdR0gjOqDjIdy?=
 =?us-ascii?Q?monxFg3uyh1tEVboc89nbGgAckb5UIA5GXlzpJBmo19WGSYL2D66nnVy9F+6?=
 =?us-ascii?Q?DQHDwSy1ilCIaADd0xkkGEQvnTIk+Gj3k76y/UfLrkEJOJOdi129hb4e8bw/?=
 =?us-ascii?Q?rt2uSk9M4b7KKEzx3k4wD0psuXfLqjO3YIAzg8NTlhjW5s6M35nEhYUA651P?=
 =?us-ascii?Q?7QzqpNJIt/Ci5IHhd8uIVQRgJOFuKbyE4UOrdL+6+z/mbzXNYnayJmN+C2hJ?=
 =?us-ascii?Q?MuJEjY6bJ/DzHlts+XzdnP5r8+CXT3uLTBCFUhsNazazfynROdPtWsHzHCZV?=
 =?us-ascii?Q?qSna3ePVVmsv1byUPOhqEl4ZWXeAbqJXrsm9JSq+3SovprOHvEbQ2zsJ/+Qg?=
 =?us-ascii?Q?IsGvN3G2sKgrm7mq9eZrHCoj2QvVTfRZVaNQWhKeKgrJbij4SyAXruMB/4sF?=
 =?us-ascii?Q?HR2ILdtaXUeLcZUBQ7jzEF7gFzRx71r/ObmHDgp82FEMo5iQILd8ICWc03vz?=
 =?us-ascii?Q?pwAYTbtnMyYKLFncWvMaN386Dabon5Cj485H07KXVGs5g0kSD/sv+5ta44qs?=
 =?us-ascii?Q?zgU0XwhHG9KcQnezGCdNLzO2qoZ82WZmncHtD0uEuE4eCZ1SVdyVz/nol+P3?=
 =?us-ascii?Q?+X7YVH3tH1fSMCmxhR1RJAL+rCG84eC0bRsjI5rdmJb34SG/1XUFs6MCq8qC?=
 =?us-ascii?Q?Z9cKIZJorQYLySU7BnhKf8Vm/raJBUmkEiBCJwP6haxA9gNqoiUyWYjmpev2?=
 =?us-ascii?Q?f4+0G//EOCQdaIjob/jeeUCLPBM756dw4tx0esTT4ccP91R4/CKkSZOrB+ik?=
 =?us-ascii?Q?cGrVFMJvuuLGqJmeUGPP8LpphNIeQZPlOiFkQa6EUip3v/msfKTpsylrdghg?=
 =?us-ascii?Q?5nhs62sPv86EvB/jluw+LjIP?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8145738-30ed-45fb-359f-08d8dda599ed
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:19.6026 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mb/wm5eVnUFHXDKx4oT+NIMYKjTEkMep7YqsqTIWXvgfnKGLBSYeXq6/zxe3urve7IBXuHuFpEPng2yZw2NOaw==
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 priorityscore=1501
 mlxlogscore=999 impostorscore=0 suspectscore=0 adultscore=0 malwarescore=0
 mlxscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:06:03 -0000

From: Thomas Frauendorfer | Miray Software <tf@miray.de>

The gui_progress_bar and gui_label components can display the timeout
value. The format string can be set through a theme file. This patch
adds a validation step to the format string.

If a user loads a theme file into the GRUB without this patch then
a GUI label with the following settings

  + label {
  ...
  id = "__timeout__"
  text = "%s"
  }

will interpret the current timeout value as string pointer and print the
memory at that position on the screen. It is not desired behavior.

Signed-off-by: Thomas Frauendorfer | Miray Software <tf@miray.de>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/gfxmenu/gui_label.c        | 4 ++++
 grub-core/gfxmenu/gui_progress_bar.c | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/grub-core/gfxmenu/gui_label.c b/grub-core/gfxmenu/gui_label.c
index a4c817891..1c190542a 100644
--- a/grub-core/gfxmenu/gui_label.c
+++ b/grub-core/gfxmenu/gui_label.c
@@ -193,6 +193,10 @@ label_set_property (void *vself, const char *name, const char *value)
 	   else if (grub_strcmp (value, "@KEYMAP_SHORT@") == 0)
 	    value = _("enter: boot, `e': options, `c': cmd-line");
 	   /* FIXME: Add more templates here if needed.  */
+
+	  if (grub_printf_fmt_check(value, "%d") != GRUB_ERR_NONE)
+	    value = ""; /* Unsupported format. */
+
 	  self->template = grub_strdup (value);
 	  self->text = grub_xasprintf (value, self->value);
 	}
diff --git a/grub-core/gfxmenu/gui_progress_bar.c b/grub-core/gfxmenu/gui_progress_bar.c
index b128f0866..ace85a125 100644
--- a/grub-core/gfxmenu/gui_progress_bar.c
+++ b/grub-core/gfxmenu/gui_progress_bar.c
@@ -348,6 +348,9 @@ progress_bar_set_property (void *vself, const char *name, const char *value)
 	   Please use the shortest form available in you language.  */
 	value = _("%ds");
 
+      if (grub_printf_fmt_check(value, "%d") != GRUB_ERR_NONE)
+	value = ""; /* Unsupported format. */
+
       self->template = grub_strdup (value);
     }
   else if (grub_strcmp (name, "font") == 0)
-- 
2.11.0


