Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbf-0008EB-7c
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:03:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37724)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbJ-0007tE-PL
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:42 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:12542)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbA-0005Tg-6d
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:40 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F9TZQ027448
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=7n0O836yyfWCSgQUu1y/hdlfN0sJKwPO9KyNs75og3g=;
 b=sAHewsZiYCczqPAZSmGAeUY9OZhSN1qDt/H8W2l1lsm9niRYo2s6ZCyXffhQFnY3VYx+
 YEMWsG2Sd/M0WU5inoORheG4XIo1ywJPaKdZj9PwErPxHn+nHZOIQmxSRa1EpWN7r5My
 8SaauKVKxfBZwrd2TDSn/M4Tzj5GHoIrz7sgAFPsRkw2SGfGHn6Tes8kU0BriC2zDJLS
 4Obtm/ACVV67e3fQQpwn2dXlC1Uri0aQsPKMsf23kiWhAcSk0n3xHP7s/o4BzD9zFH47
 eKr/X3haEqYeZWlzmWUdcuzQeIWP0retfg7IPEyszHtu6Xfqwy22d9INOoHq4/Ng+IU6 wg== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfydqpb6x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:30 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1BQf026510
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:29 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2105.outbound.protection.outlook.com [104.47.55.105])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gfwu9vvgf-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=H2czUvx3kY8Dtbd5wVwQHi+OrXhR/iM7IXjIQUjEdc7WADx3BfHrl7XPIeQK6mbCN3PqJatGyBVtpG6qIkwX1Mdf3Ukmw7vvq6ze15I1U2Yz5HYsbyXRJRQRg9mLlU+JAdv8iKerlOvH+mNTC+ilPRnEdRrFID4hNtq7ciec7lNHpCeLAEvZjNGO/0NPUJLJnn49QWJy4umKcG0mBOXcgJnKkIyK+zGs5V/I4pO2vp/NwVRhtHS8DYz+bz3WyOEbF0NpZ3WDONPWX5R1x1JJPgQzIAbXGTYTjwPsfjvqu9aUnCjtZAn/KkDfjUS64dzQvQi3xVVhnbxpmYc8kkEAgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7n0O836yyfWCSgQUu1y/hdlfN0sJKwPO9KyNs75og3g=;
 b=Kxl1rGVj7v4kEAsLDAIKVUjAWRp8aFOniHLrCfhaRXo0j040Qh5Qh1mNRtswOv7cXwdwXv0O8BmZTIUImRSF0LKS25ngmJ/GCan+l2TWp98TM5jRsynYScRVM4MRGxwdfyblgNaChOSKc6sP+vero6L4L5j8qKwOjGfc6+OM0kjXg4P4TSkcwQZO4sUsHgpVYpIA1bFjFMUq1rBG0eVhU+Ld0nKZx5HjJNeH+tKjv/qsf6lRJOlNnRlY0xupj28sJh7nJz6J7p3nP8DFGZR6zDyBc7duz+04o8W3C9qZ4D7hmN6odWBM0+uV8V31tIinu3kPkohcFvYXDESGgHnFCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7n0O836yyfWCSgQUu1y/hdlfN0sJKwPO9KyNs75og3g=;
 b=p7FxTJw9QOSUiyCdDD+5vz5nIaUIdFtYHS7GhcHnQ5rft6Tnag6ex58bLSbJx5Hz5vyAAMz29h4+OyuWIMZiZM8XOfggvNKNtYVLgztRkeVp0qfSe2RnHoYfhIFf5NtT7gX7XgIjIp2xnqQAMeMW9ml+gZ1uYbr3NlU3IhtI8FY=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:25 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:25 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 27/30] fs/f2fs: Do not copy file names that are too
 long
Date: Tue,  7 Jun 2022 19:01:36 +0200
Message-Id: <20220607170139.19968-27-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 74228639-89d2-4880-5dde-08da48a77ee0
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2180DD7C9239121F6BDE4D48E3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Rzg0aN3dvUdeqnpLqJWtJqRBWsFPT36cl2Ea8o3+90HsZ4VUk4ryWXwOo+tLHstcjBPxfx5Gnic4hvJoKK9BB7sLtVVtBXuiZgf4p3yD3vfSFkKiQLODOIBd385KMNGl/809Z7KgK+VwZL1wicVacAXbWYik5VmaczvEQ0q7mh5MRaKkfcGIWJzaK6c+PzREL0G8d6gGyWbm0a0RDTWflpsmJVn3gETBwrx85yL50munP444sJqIvfiatzbsbXu66eONHdJ2cYP0clPro/dOIF7jkD7aVemeYkabQwPOTuwb8OjZrcJkONqrKSLGd8gfrx0VYaRKHn45fPuZLGi/NlAxJBWcOBXGzik93XSxCZ7T3bqks+JNXfljMeEltA0rR/QTcC192ZOt0HeeG6Ano5M4fnnyyk2sgSasSRlal0RxpLrxHp+MRYcL3caEPPHveVMh5XtbBlO5GKscdW9MF4igwdUuljil/5b9YdqLXEd98ZaqGZzc747ZQzElME98yOuEVWpE07//Ok0VZbC7NvBpDfHQtpYDlDNIeiQwct2jdCJkKqtdG/NaOVUC5+QHBJnD1Gkz5ftkQo6oPAB9RQa83YXkKV6mTPbXC5w4cibwVu2hj9PnFcnCkyU/DlSIT2IIdR8Ux0XNZQ9zmqOCqFKJF7CKqI+hs0sPNuK9iJ97umIXqpChtFhnuJ7wJbFtv4A2M8+fShVzg3c8qbGVdg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hqy6IJ876ubz76hc1rXsTXtM0QTw+PQmRhvMuIsE0MU3U98GYp1kpog9kXkL?=
 =?us-ascii?Q?6Iqqad82590NZXpWZG3AimlEgQb5pmkNbMdJLo3cC0bhv58rPNUC7Fb0F/6P?=
 =?us-ascii?Q?II2abe40nNswggz6vvlHGSS6sJej4D52A6P86K2cUASAr7OFhUatE0uBSATd?=
 =?us-ascii?Q?EplL5VDy6b8/X2P3wcwKqfyMJfd8YTMGkezuEuQXKDlEU5TR7yithU6caW6x?=
 =?us-ascii?Q?HbPXAYIGCEUgE1YoyRcc/b0zcZ/MG5tFOFeyK5V1GjN4bKqEPtBpfaO+UDoD?=
 =?us-ascii?Q?m2D483AhHGtUZjJqqjO6qH2KdpIZHvjn9umUfWZt9rc4H6BJkJbkEgHcsqGN?=
 =?us-ascii?Q?AnLZHk2C/pNqPH8QA+sr1BNepHXlJlC/aJqVUod57rJcmGKg6r1jdajJSZ1w?=
 =?us-ascii?Q?wkG0hsxuBh5ll4OeiP72mEbcILWOO4zo1FVRScUYQ5d6Y2Ijt0Lo6Oq/1LLM?=
 =?us-ascii?Q?ku3DUDnkPXFttWdCPdahs8RVIEKda2bSPwgxALhCqFMZbcVZUvynX8RVEO52?=
 =?us-ascii?Q?LxKw9BP9Vdz5ta/arlxygjN7npPtqacnu186qnf31cHygdG7Z/Ky/rxgQRNz?=
 =?us-ascii?Q?sUB9rfZNzZWumDxh0dJvKjs7Zuv92ypC/hfVlXWG2lwhW4ar10moe+mYEyFH?=
 =?us-ascii?Q?kP8SDfrslpf9BUX/P7j2XijVWZEg0bk7VKihPE8qU9EnVaYU+b0eQWWhYKnI?=
 =?us-ascii?Q?e4xyqKJ/ePAbaMZnMwIfPJVAQ2a4xt/yhtL8YbwfczPrSPGfhXFkKg+T+yn6?=
 =?us-ascii?Q?x9XlLIS8eoX/BjeYWUKGX0f3kMGtajMhj9SSyteTIpqP7pNXGlR/jLh7ur1l?=
 =?us-ascii?Q?nLs7oYxKwmISFNgAHdgxLw7ugF5/Zaxt8CbxovV7jEt2nYhwPcqgjtuZ/2rs?=
 =?us-ascii?Q?izv+XVV7+o3IwgsoW/dpjIefn/89USyP2S6jpMDkw9P9FZb+37zuHszJJKxp?=
 =?us-ascii?Q?QhaKNPkUqGAMfzc0mdly4gU/w9KEb63fqVuDgps/WfVMnu6EpMoz4pptQo0Z?=
 =?us-ascii?Q?tYOu0Ym/VSsp1LqoF1L0DlW/t83/DqQGupu+HrUuyENhTeKoBeAb9ZMt5Ml1?=
 =?us-ascii?Q?8U1dUo8XIQ0jPg2FXSf1FrQ/dQ0Yz9IyvLm7OSPV0/n1swL3fRF6ATuzDxSl?=
 =?us-ascii?Q?dvFZoJqPSVpjzPtra18qFjjvEQUx3vR7XvdMOvXZQz3Mw51i+0UZ6OD6dSLQ?=
 =?us-ascii?Q?x58VsWX92IMRlxx1JMS/Yu5WFJk+QY0ufchF3RnIJcxXqJI236eLaO/M1EMU?=
 =?us-ascii?Q?RREBBK/s+yZj7r1rUmymhaAAD/10xHK13X2QA98G1xOyI+ZfLKzybB5mr5WH?=
 =?us-ascii?Q?J2b7SjPVRbof6zoAEwP6WPj/YkKPmmw9sK3rfPeEDfsLWxUPRp4j+8+3bISk?=
 =?us-ascii?Q?+cB6fcSjLakoYfLlaXpKeqMcic/7qMim2MNIOi/zym5n7SFgRukbUxgWLVhy?=
 =?us-ascii?Q?3W1hMOShooTsqFdmyletLish2e0N11os4FYKW0UCpvcXfCgfpRBa2dkKGQpG?=
 =?us-ascii?Q?leOLNsyeLG0p06J+tKFhaHAVF77pGXqYq4UVB1DNEV99S4f54mxtGd1N5K0E?=
 =?us-ascii?Q?uykDAbTbpVWDdJ7YYy2oJxQSOMz0Ofl1k6zjs9U5m1x52ug/YJvmPvcM1pvo?=
 =?us-ascii?Q?l6q1WeJya3lN8r65j7Yyxj3KHnXXk7wKSYkKfTXhLWeCO9R+UOTA2DHQWYuJ?=
 =?us-ascii?Q?XK7+KXmnsWUPUIDPHMUfKwCeYYouV7WBVFTIlynhRCkqr+QLoVK+gE4W4l6/?=
 =?us-ascii?Q?q6DXnKKR8j4GGgPN3s5AP5WYHJxMW7A=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74228639-89d2-4880-5dde-08da48a77ee0
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:25.4302 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tTBltnD7wLIyc+bvZWCJ0JkalTO9EPQGL47MQTUkYooMtLjmW45Smjtx9kOIpSPs2YRpfoavBxzDjrQpzkpnjg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 bulkscore=0
 malwarescore=0 mlxlogscore=999 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-GUID: mXuuTkpGcYf2m8p6EbLgyUhM2Ezf6OUK
X-Proofpoint-ORIG-GUID: mXuuTkpGcYf2m8p6EbLgyUhM2Ezf6OUK
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:43 -0000

From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>

A corrupt f2fs file system might specify a name length which is greater
than the maximum name length supported by the GRUB f2fs driver.

We will allocate enough memory to store the overly long name, but there
are only F2FS_NAME_LEN bytes in the source, so we would read past the end
of the source.

While checking directory entries, do not copy a file name with an invalid
length.

Signed-off-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/f2fs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
index 8898b235e..df6beb544 100644
--- a/grub-core/fs/f2fs.c
+++ b/grub-core/fs/f2fs.c
@@ -1003,6 +1003,10 @@ grub_f2fs_check_dentries (struct grub_f2fs_dir_iter_ctx *ctx)
 
       ftype = ctx->dentry[i].file_type;
       name_len = grub_le_to_cpu16 (ctx->dentry[i].name_len);
+
+      if (name_len >= F2FS_NAME_LEN)
+        return 0;
+
       filename = grub_malloc (name_len + 1);
       if (!filename)
         return 0;
-- 
2.11.0


