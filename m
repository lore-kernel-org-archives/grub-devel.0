Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PF-0006pE-W3
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34758)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PA-0006iT-6w
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:56 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:47610)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oy-0000Jo-1O
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:55 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0JX5101955
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Jk0n1fnH5ryl6hXBlFjCEpGkI+GU8hyDc0D3TPQFOkE=;
 b=o8hTmhjnbuM2flOqYmjfN9s760+jryd3IQkYW4w8UplriBjf2l2Fzf9y2PUiE1BpOqMy
 0NfmyjZPNOKgd0eYjQC5LJ8YfmqrVfyiYxf3UEz79W3g2fzdGoQp7n7N32BdMQZm6Lo/
 OpRN+xC7JLvol+xtZsLhyzCDy/6pRwxBLH9rC1BUIPWQ6ol1H0sEWU2hDiC53XHQyFgE
 MJNMe2lyzdN7ofi8q550ykcj3IxG9l7SDTQ2CBmSHS1oIrP59B7bbIgCvi8CaPX4JKiX
 jq+5R3fs4Hrag0FRg3GFrpjil30WgQxOSzApX7f/vhksbA7ye9CPMa6lczd9Ji/DbwyD 2w== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8krj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:41 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zid067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:40 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=eidnPIYiIP0hkMzTtq3IHHMA4CGEanpcNJ2fcJGwU3mMQ+eoISIfNkYCyeGnjKeY2Xmr+YUtx0FVBWN6TGldUS2UBaJQhtIfk/fclYNHF8wTZmrRyTEmbK7RVp2p/3+UK9kzjm+z2+ZODvSF9j0x7SgPbQ9O3TNuvPwaWAZec4E28elHpethQpNtxxfdwN7aLKDnf5kEpBEaxok4MtITl8r73cOBNJt5DKNBKfR+Q8AZW+DDnLXNCzyYNNAQwZ748HoVlcXplLI5IA/C13u0+M731Rr9PEEEXs+EyDSgZ1uZsVm4Ulw6ZjNhfQJOg4ySV6vd6ZJcaGY48jnfMx2A7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jk0n1fnH5ryl6hXBlFjCEpGkI+GU8hyDc0D3TPQFOkE=;
 b=FiPPV3uB/zyYCBq5o8CRsghO8kTgESysw5eYNdSbTuH8kNfb7s9N3DvAuHtbZGwcfXGguvNFJfb+yy7l+nYVL25+22QFJkWnLaj810ERtRVwgUtWtbfQsDm0JbNhBAq+tzXf7l7Nxlr8CEKNCOQ0M6mzuub4EYTOWWEY7eWWzjbkamEOGZ44rc/Wdv34UFwLpmmYVu/vKPpdT+xI17WjQxqCWLZOyfQzRyD56S/8HBwrr8p9is9mnS1IHA5lglV90KVSMFZgWS3I/M89C7jTifgdVYRL7DDfrkEeMnH6T28cB9Z+L87CHnlDsL57aTDOjGkNFFrj50M2yGnwoJ8Shg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jk0n1fnH5ryl6hXBlFjCEpGkI+GU8hyDc0D3TPQFOkE=;
 b=M+WnsfTeQDFn8eFYs3KftgbWTmxQOA43DaxTNeGM325KBWOIQH8MMNF7dNhLu64QOn4H5ySSsM+kcwixBIwU7VG4+JV1mqFYfzjY8/JLx3qfI0B/AFMQEeA51cDDe7pv0D0RZ2+HRgH1LrrqexdXOmBX+Z7ZKcn8II3RfRuNzjk=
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
 18:05:38 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 102/117] util/mkimage: Remove unused code to add BSS
 section
Date: Tue,  2 Mar 2021 19:01:49 +0100
Message-Id: <20210302180204.23887-102-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:07 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 17de494b-c822-4968-60ce-08d8dda5932f
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB4887DD8B1C19CED14681E7F0E3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2201;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: bylDend7qdKLnhUwfgGQk/dW/NW8Z6uKItKCd+CgMOJqvU+8WnfBamceTmuCWAcq+GvsNCUtvho3FMR2AMmpuDiYz4VQx5GI06E/K2iFGC2BOsXzmpvUlUCg3TU+4moKxd/L3swfN47/v3hdTa1GRC3W5f05HbW96+JflCtQXRO1sZB+bADdD45Bc25diKqncbvwCyJC4Pc6X6TnZKpbToAJ4ZDIeK4Rn60zhGN6Y2JV3L6jH5ofCKdjDhj8oddqDLQOSX4qbkppVg1OJlEyXoaNsNZSoNxPnEgaMSQEIRh5ZIoH+IC9DZdwsDv3xJ9CLVKh18tfZqV+ZbX3Yew8Lb45eanMkxmJnBcaQmf66e5cgK6E81a7JxhoQjPYXNbNj1F16lqp77Ha9eN9QyesIDzDlRpY8aGdpO7oFExiIWUauVWdNDeyqaEGVGcweWuMk2lk2yOd23Dyq56T92hObbt2TZGNb+RVzyS1rmrr9RJtniUaWQZgK7W/5RHzdfWNzkj3m3E1XbT4G2x80mTDUg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?cwAHci0lca6dZwirCMNZik7pIWPg0iyoH3wdV0sxCvvAFDP1ff7/TmAdbZ1D?=
 =?us-ascii?Q?MT1p5aGPC4hSTw+Fpfy3kf+7nF2YlzIbrMBRzbgBRHAH0/aSc/vQzedE+Dsl?=
 =?us-ascii?Q?xqbnVKRzJ7wXsYqtdOfqaBJhg1GHPE+5mQAS4F/lg2O9ENiOpBiSDPgqB1NS?=
 =?us-ascii?Q?prDKb2wj3gR76JV3EEOUGxm4zU5IHwb5nfpfmO0PhB7dIilzcgtnPJkZc86E?=
 =?us-ascii?Q?/59PWhyz8b2jNesJAUMOXdL7wrDy8X64KKwc3uWLBOaIU8sMX/uJiUjD4Gou?=
 =?us-ascii?Q?zr4e8q3aEW8Sdy9opC2KC6fNLvtOURNZBa0yQyFAIXBfBl3086R2WNxuVJwP?=
 =?us-ascii?Q?jkH2LwRcpicpvUDdrqpz6qOOO1V3BjtjP1Hs8D+rTq8ddGmYtjT997a6NNqT?=
 =?us-ascii?Q?UGpgfL3uRFqqI/q80i43YlmxxaY09NWXzqFlWUSEXo/xxQMHOlkGdOx2+umD?=
 =?us-ascii?Q?hWONvjB1rJEj53H8SClz0QEmlqDsamtcVHZvSNQlZCp0v8ih+4JsXqcE6eDk?=
 =?us-ascii?Q?X8nNalbOXQTng/uojegfnFvJW7e5ZaTHNTEq8v5+xVg3z4Z7qaxjEeI+o7U8?=
 =?us-ascii?Q?YojpR5aa0fgYaqnGgD4BvabIHwIbT1Jl62R9bpOdslriW+gLwCAxWO8nFDGl?=
 =?us-ascii?Q?SQAwNKp7gw9vL7wnZauAZE+/NzxvkOeaMM/ZxgKfmugvOIA17kKYBi0IYeLT?=
 =?us-ascii?Q?g38/Ap08H1uAz5HTXezpLaPK1zhhNSyOJ7iDWOfJNLOtDToCdDuamYtxJaS3?=
 =?us-ascii?Q?ilEXC75r5kz16+fXl+eFw2YOWsGAn+sJalLQ0TFqXiAMkM/eOtj5mjwvxHl0?=
 =?us-ascii?Q?gth6uP9h8zvihPeXwlNGiJhMy6aX6l82DrwKvI9gBBUbb3rRaC7n6/6Y+ol4?=
 =?us-ascii?Q?9f6zLauHqVrFrZotRmb8bL5OfuHfsja7NR+oQiRCLt7jEN5xIJQ3QLWUqTjr?=
 =?us-ascii?Q?mf8CwFkgQeZXrBV4gloJTVL2+dyZ8Nv6xaG26FcnhjAlxRh2snsVJPxtya/n?=
 =?us-ascii?Q?iAaoZXzfiR9MrT1T6S9do5K5OXEdfTn1djHvw052p219p2oZ22GaLVO9Auy5?=
 =?us-ascii?Q?Z2JDe+TfR3PaJ2huQ/93Td4/YiMbOdk2iaPdZcO16XlTuFCkDaRDQqDt/ITK?=
 =?us-ascii?Q?Jp2q4Q4w38lOnYpobi/fD6aPq41L0IYyaN7hDbb2MVANpf3dhA/99KRN7h5f?=
 =?us-ascii?Q?WyPcop0/NodzkMfFNeBPq65sBUO+jGYURXfu5hwVb8/lYIXL/FxSnCdwvZng?=
 =?us-ascii?Q?g34L39b/iP+9ML03gqGjhvZJDrkX+Y5l5hZq+M1Y+YS8fqlwJh0Q2XL93GDQ?=
 =?us-ascii?Q?Za6hvm7Jnu/hRhXp0MFHm9bM?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17de494b-c822-4968-60ce-08d8dda5932f
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:08.2772 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r4yDe+ZhZ0bDDXV4QEylCCFfuy79W205/ZYyNbrQ7UqGk30eW3XXt4lrkPYr67pFr0sB8pRYocMlZstdgq1V1Q==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:56 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

The code is compiled out so there is no reason to keep it.

Additionally, don't set bss_size field since we do not add a BSS section.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 util/mkimage.c | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/util/mkimage.c b/util/mkimage.c
index 37d6249f1..32bb8ea68 100644
--- a/util/mkimage.c
+++ b/util/mkimage.c
@@ -1304,7 +1304,6 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	    o->code_size = grub_host_to_target32 (layout.exec_size);
 	    o->data_size = grub_cpu_to_le32 (reloc_addr - layout.exec_size
 					     - header_size);
-	    o->bss_size = grub_cpu_to_le32 (layout.bss_size);
 	    o->entry_addr = grub_cpu_to_le32 (layout.start_address);
 	    o->code_base = grub_cpu_to_le32 (header_size);
 
@@ -1342,7 +1341,6 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	    o->code_size = grub_host_to_target32 (layout.exec_size);
 	    o->data_size = grub_cpu_to_le32 (reloc_addr - layout.exec_size
 					     - header_size);
-	    o->bss_size = grub_cpu_to_le32 (layout.bss_size);
 	    o->entry_addr = grub_cpu_to_le32 (layout.start_address);
 	    o->code_base = grub_cpu_to_le32 (header_size);
 	    o->image_base = 0;
@@ -1387,21 +1385,6 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	  = grub_cpu_to_le32_compile_time (GRUB_PE32_SCN_CNT_INITIALIZED_DATA
 			      | GRUB_PE32_SCN_MEM_READ
 			      | GRUB_PE32_SCN_MEM_WRITE);
-
-#if 0
-	bss_section = data_section + 1;
-	strcpy (bss_section->name, ".bss");
-	bss_section->virtual_size = grub_cpu_to_le32 (layout.bss_size);
-	bss_section->virtual_address = grub_cpu_to_le32 (header_size + layout.kernel_size);
-	bss_section->raw_data_size = 0;
-	bss_section->raw_data_offset = 0;
-	bss_section->characteristics
-	  = grub_cpu_to_le32_compile_time (GRUB_PE32_SCN_MEM_READ
-			      | GRUB_PE32_SCN_MEM_WRITE
-			      | GRUB_PE32_SCN_ALIGN_64BYTES
-			      | GRUB_PE32_SCN_CNT_INITIALIZED_DATA
-			      | 0x80);
-#endif
     
 	mods_section = data_section + 1;
 	strcpy (mods_section->name, "mods");
-- 
2.11.0


