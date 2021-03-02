Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9No-0004yF-SM
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33918)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Nn-0004to-8y
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:31 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53744)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NY-00008B-J8
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:30 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx8eC041314
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=vD8Ic/l6tzZWehTsEzRg2G1HIbvxB38RA9epedEVNbY=;
 b=yZy5hXV028RsLsw7AVZ9jy9o116vLE2mr0c6V+n99JFeGpPq3ZNVWhdvR+KLVywUdak5
 SCr8svrZmqYComv+0fFtD1kd1Ez1naA63ORcwCM5y5E1Q84VAgBel0LEZZwFVht57Zow
 GlgNv2T9ovuYvXuWXsVWkbPiSBs64URqrdJ+tiTcRpDbUbljch2gaCcXTwrI86+HK+QM
 AFUqxrHPgOeCF9HELz1MQfSkK1HtUk72v944OGbSyzf+qaUjGBdAVfjj1SOLUjpcJ+9P
 B5/xq44P/eBG/0gDdKzJ0eS1Kw4w9s7NZKXJAAZ/4ro08fZkvISt9lxwPf7ZAZVdR8Bv OQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r11-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:12 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0XUp067511
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:11 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2056.outbound.protection.outlook.com [104.47.38.56])
 by userp3020.oracle.com with ESMTP id 36yyuscdwv-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gHZ1EbhvxoTlTMhgtLsv03oYNs4ky5n5hFCCAfJKgq3c3T5MJIk75iAAHJSkb7oPFqepaJqtcGPMNuzN2xhag4vJlqeseHqb4/rYgYbeMgY3k6LdLMh+1P1BHS9bMa8fUAbsZxl/Xb6/N9Zlur99e9wXPo5sLTfvYwrLZA+GSzgj3Pr9F4nT11dLOeExEwrA/m/O5qhEqjYyse3acM1g+/aDfVlt7ie6u+EcySM+TCgEOfCt4TpWDHpHNVMPNSuJ+wE1djR1YuBwaCH+cV8+xMcy2gcsavsfSRos9S7eKv4d/nOMrY5UELLAlj7XaxXqm4+sZAJtfosRfqo05Zl4ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vD8Ic/l6tzZWehTsEzRg2G1HIbvxB38RA9epedEVNbY=;
 b=FP7YTvFL3yEsn5unFbcc7BzTCYnLsqtDuAG2qU8xPB8n1wgr5wzjlgz7W9Yx3Ld+AhKHOpcpakIV0JKWFwapbKlj3jLT013jOP54hYkQRFWHf9yoUpxZIVrsyCBt8KMfdxQatf6/NHl1lK5f6geq8SYxfZIZfjUX3il7tYzasw65LXo20R+D4bBTPBhgsA9sgX0X/f8VC+qZJ4aj3KXiTCiXIxg/++ofxn7X4iJgDxR2fPOlXCr+rzJcCh8frkuKXg9Dlggo9Ow1gExy4g8boa6h77+0T2lVHRv0aVMd70ax2x0Z96cY0dMOzLXiZDYTXvLVqwjWVB7cabOB4zirhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vD8Ic/l6tzZWehTsEzRg2G1HIbvxB38RA9epedEVNbY=;
 b=T7mQwbQxFBOrfCjrhT3SCfB2OOtru4qUotVY/HsFCKdBHh7gH4/5N9JQkWkcQ53B9Fz6UEZN5zG8lzMooVnRqKwV2w/aKM5/JqrgMUDqvhjwWV5lrbrSkemc0mvUGTT6Y2EB/ilOla5YI9Za4v8WOHTFx5GdYIYbFhPMMRv5JE4=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1937.namprd10.prod.outlook.com
 (2603:10b6:404:102::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:10 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:10 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 069/117] video/readers/jpeg: Don't decode data before
 start of stream
Date: Tue,  2 Mar 2021 19:01:16 +0100
Message-Id: <20210302180204.23887-69-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:38 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 222e72c7-45b1-4239-bcac-08d8dda581ad
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB193733CE1552E612463224E5E3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5236;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: A568CR4iOFVW+TVMiNx4O4Rm+ZuSKywjtpv7R2Aq3B6ES1Q4u9TtiZdatEfSLm1aQPWPqy3yhGgAWiPAQG45Og/F6XXxz9iCiBZ7QwObKGRv2g64/Dn8sC685E6MJGrolTh7ahROCIfsM3ffJm7chIB7qRrrK7JzONlSrf36bziwOjKuz3/bFpOTrkHQ8+3BDwj/uNy+UdYUsow/lkF8hMYoPkedgfrUqzcR/SmUS6Ggz8CwbxErD9gsO+7z+HC/RlhKxO9nU6Bz9ZpgG2H3CIu2/SQeApS7RpQqc7WPgRIME8/2b0rS7ahC5Vwk8yR3asakVPnlRkAmAQj1dxrCY9kGXEFKhxGMaxF1pc5ooJ+9inJayeYrFzsRkwhiNtpRkFnKDyYiIJ8De99vHlQsx6D9j8wW1N4cNXwCMVF282DnTlUVB/j4Hprhxz8N/MAO6zk66vV86QjurLwpv+WdroBOuH8YzD86cB8HopelDO+cEpw+nFkeORmZ57w0mTDnl2YfbZVz3wwzcLZMzTAR/w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?41qgGO6WXpnLrbvGCCSbFWgpVfRc5XzuA4S75RDm50AOewwSsLf3oWONz+X7?=
 =?us-ascii?Q?LuG35Ty9WHyDoz9n3iDXLTAFmcKDDie/OqzNRBmBZiGh1DZdCNpp0BmKY/3E?=
 =?us-ascii?Q?QEW+CvxKZHFfLWYWJfsf4Pz0AIqwElfUdbx7sVD+PS/Ia9FSqyMGcy3V393P?=
 =?us-ascii?Q?0HqdJVSLOidcWlMycbfz0cuJWlwbPnEJuOePzWi8wA8rutaaL15B4CTfMhLn?=
 =?us-ascii?Q?t+cX4ypOJYX8P45sSMd8A/6IqecEWryZ8zerKs2OsVnuhdiuAUfRX8LBzO/B?=
 =?us-ascii?Q?p+Sy1tQvLojKMIHyf8QKOYj/TXU29PZyvRxULtEDptggV76p7ZhmjIw+B4i6?=
 =?us-ascii?Q?i1+DprhDR+DWodvZbE47wpz6/+CCkKzag9fEJ87DyzwVEEAee2dbEr39v7PR?=
 =?us-ascii?Q?Oif1qkrPkJ5cJ4h+Vewx5St23B0ghz9GVB3OUF+TeiBmYzYXk2Q4jz+Phcbs?=
 =?us-ascii?Q?tBAQJR8Yfq5ZS8lI5KtIivaFwQnSreYDdx73D5Ya+Uz93aA0iPgar8Ln8pFL?=
 =?us-ascii?Q?jDwvWS8krFnSFlQQ4hHbQFUwqpsa1LEcwAZxEX7ZwpUESQ9tEMZMzCF3sMv+?=
 =?us-ascii?Q?7+bT/w0/qGgJYNXhK9gEenO1rBZHbHKrGEENKZ9poRmA3loDNpPZ9R/WOWkx?=
 =?us-ascii?Q?G1vCJIw4QZJlEbZu9wpDVwYBq/7OsqAjD+u9IfhVif89EJpIjRrE1l6YCh5w?=
 =?us-ascii?Q?k1njdcB6d3cHYlAzZqPCFBLKftw/GMv4O4WYPkLOS5d+Topk9d8cqpyFyeuL?=
 =?us-ascii?Q?UYQ67I9kll5cz461RMi4c3Ga81v5Caq3bmKFUhiWOHGustKPT5u3J37QfFKz?=
 =?us-ascii?Q?Ro3WHfrFWz/UJWiEkQBc3+rWLsGWYbE6taunx/a7Vsho7Sg05Zg8RRykaPWl?=
 =?us-ascii?Q?Xtf/3E++7XtPCplNDxHVlRfSkZPBkqLfvg37VOCCUCt4wGNHCfEFj/vTnDqk?=
 =?us-ascii?Q?Js75i/7Kl70RH0qycqfzLXFu23jmlFn3xqt0ZFloO7we8bfOFbSn5PHRY7Hg?=
 =?us-ascii?Q?WfBfneRiM7B/45/Ov7+bKfHXz3O0iwW258iHQCwJtZg6CuT9itel2npQkE7e?=
 =?us-ascii?Q?3cKEiiJhdlZDnO6AcBN76OW1BM/dl4kkGpyq2RlfxwCl4g9OVaHgwPyNl9wf?=
 =?us-ascii?Q?51E8jzYxjKgyZWfTx48IVXydanP7zQVmcCr3INLSxl+splFd3tazVFL6MWZF?=
 =?us-ascii?Q?HpM1XPcd3jR9VqwvYxmVsg7rDixRfpdV0SBWkhB9nR7pBNt1AK3VDP+yTgWm?=
 =?us-ascii?Q?RK5r93hoehembr/TyNHCQu2CAObGUfnxP7PVQc37cBRkUNFYJwomy9CtLcGp?=
 =?us-ascii?Q?lJW/EJqJJ344D7X/wWMgXp0c?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 222e72c7-45b1-4239-bcac-08d8dda581ad
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:38.9933 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jh5T34/px/8Sf9ARwlByM53H0Vqbv0HJyor/VWy4+zwpfZywqbJ/qCXGe9yD6u+y8IK5tAsnrzvMJv4AUvF8/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1937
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:31 -0000

From: Daniel Axtens <dja@axtens.net>

When a start of stream marker is encountered, we call grub_jpeg_decode_sos()
which allocates space for a bitmap.

When a restart marker is encountered, we call grub_jpeg_decode_data() which
then fills in that bitmap.

If we get a restart marker before the start of stream marker, we will
attempt to write to a bitmap_ptr that hasn't been allocated. Catch this
and bail out. This fixes an attempt to write to NULL.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/jpeg.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/grub-core/video/readers/jpeg.c b/grub-core/video/readers/jpeg.c
index e5148120f..e31602f76 100644
--- a/grub-core/video/readers/jpeg.c
+++ b/grub-core/video/readers/jpeg.c
@@ -646,6 +646,10 @@ grub_jpeg_decode_data (struct grub_jpeg_data *data)
   nr1 = (data->image_height + vb - 1) >> (3 + data->log_vs);
   nc1 = (data->image_width + hb - 1)  >> (3 + data->log_hs);
 
+  if (data->bitmap_ptr == NULL)
+    return grub_error(GRUB_ERR_BAD_FILE_TYPE,
+		      "jpeg: attempted to decode data before start of stream");
+
   for (; data->r1 < nr1 && (!data->dri || rst);
        data->r1++, data->bitmap_ptr += (vb * data->image_width - hb * nc1) * 3)
     for (c1 = 0;  c1 < nc1 && (!data->dri || rst);
-- 
2.11.0


