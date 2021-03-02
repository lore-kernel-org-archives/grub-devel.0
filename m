Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Or-0006Uh-Cf
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34512)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9On-0006Q8-8t
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:33 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54088)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oa-0000Eo-34
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:32 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxFKA041373
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Slpn7ANcfr6pbM3LGOW0FfzjpjeJBKPbJ4v+5hRqkps=;
 b=CBUvHKIW5b1hu4DuO242IbGJtwV04oPNqVfuScAKnLTrXTUnU8z65Oo9hIC1HTAkbZqc
 7DlL9I6yK67NIUCrUoLcTvaUVQYNPJ53uryUSBt3fAi1jOoZ41bp50BuRahRy3Ihe1QS
 GOn70pTyK1sTZwXZmSdk0yFv40ywCN5pG5wYwKztCeDSZah+07dCTm3ylMV7O9bGmQFn
 9M0IuYMacNX5i980L4lsHaDLJgOPt2Y7gQ8nlmXwi+SJCOpgVqQGNOzPyrJ7cOGcZJXo
 c7nZzaIsTsbJPTohs6RBeSIy3UHJ2QWVuHDE6cfV5uKIgLwM32NtZ7KDD/RcgTPac1qQ Xg== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r2s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:04 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I50JB189474
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:04 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2054.outbound.protection.outlook.com [104.47.37.54])
 by userp3030.oracle.com with ESMTP id 37000xc1ka-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=WM/ZhWaP6kI4w4J9JvZ4nrDFRjK+U/fMQHbTKa0vfb3q+LW4cY6y33ccKM48SSQRpLxqep4/VhEU3r4wSQy/l9ZXBo2sdBiLBOxOxq6zj6W0BWLPlPEon44GPpIDFqi7COHR9w6eWkdk+0UxSZIha7BMtBsEXfCaqzFhhnpEYXe2WTf5jWerRVKCQMsjv6lG2BxDl/Hrz+FljTiALkrzHvk9jVQITeSYsqyuBLoX8six+88jj5CjtPYb57Ssltd5tBYynPxqyvcJSZMnrPP6nh3UU+M4qlgHgGZnt8XqKfkHeSv0P+pJbZ/hTTnLQRoJaezEWfh8wOSEO2LouqFr3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Slpn7ANcfr6pbM3LGOW0FfzjpjeJBKPbJ4v+5hRqkps=;
 b=VrqOsvGSvvrOQCUgazLZ2PrbMP9Qlxphny1LGP/mo9rCuPCdNbh9k+QQD0agl/vRgaA3fNlhaJIUFgKwkcle6SX9ThfyiF4YLqsw67xDtONCX61QPRHSmi3IuAPMSTLHU0tfSM/vDdi6cnRkdUZt46uoHZ5w0RMTOQoAyOBFAG2ksv0vYZ6s9CKlvvXpad3VsK8rR47MW8VDLQ14AVsFtiOuFtGKFZIuV5vCrGvC5j4Ecm5NMsbpzDnGbQ4OIEwH4lKIQ6gYczwxFZqYL5WrluS6UDzii9bJ3dKc86OnYj2pW2+YpWYbgMpJz41xKZUoqP/46TpF80tlH25IqmBIlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Slpn7ANcfr6pbM3LGOW0FfzjpjeJBKPbJ4v+5hRqkps=;
 b=WzFYJn4CbtCwJJsght0X/Bzd1Futj7pXvoqoh+aaJ0sAyDdSdXq8CYz1WOh8ylSWiB/NOujHrd8ZLIkG7XFbhQOApqXa+jnK7SN9an5k5zHYSnVxAe/ookTxzsXxIvNIr4KOA1yrzWLoElMzszQcKfc6FvrFdU0vxmKP2/m74Kw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2225.namprd10.prod.outlook.com
 (2603:10b6:405:2d::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:53 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:53 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 076/117] fs/jfs: Do not move to leaf level if name
 length is negative
Date: Tue,  2 Mar 2021 19:01:23 +0100
Message-Id: <20210302180204.23887-76-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:44 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 8f7747cb-fc23-4db9-5b23-08d8dda58548
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2225:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2225BC7F56BC2892A2E6FFC2E3999@BN6PR1001MB2225.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5516;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Bj5g1GeC6C8LzdqQfdACJ9iyJad0Aqn9tovHuWMjf07uxDzqvyh7NbLwPUaIDY8kUHG1RAbBkj7cPX8ZFOZFhygiQ31gChxtM2Bvm/fYN+GHxLK1vEWxMXhCYuwUiHnROS1miH01GdXFLKG9ufZ25Zyg+odPAmc1fINX9QklgdPYLnSqH6j9clt/ABFhWJ8XqwqkytTEUxmprkmUIUMpcAwvvP4A+EfAic7tDUW3FG9cr5sgD6xflblwCDO0C6f4OKqPeb5zCQokeSZWDYnMhstddiyblHVdwOUY3NVVYnxl72/s3egpHT8e3ATq7VhbqKujK+5o3jTlrgXeH1BqhEmc59BUmHCBYng1w1TmPUoSMPn73mftr3pGc1mstCCea+GHHvwnh2iA/HIAlpJDW681oNawbcUK2uTIm3eLkwJgOKYquUDiOAexMlrmYjroPHg3j4mx7rPXzaTWGIjDzzTu+/P6lprIAuipzZG63xGqQhlI5QwCKXzXq4VdS9MkDEiqCZ/H5Exi/ucyeAYLbQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(376002)(346002)(366004)(396003)(39860400002)(316002)(8936002)(6916009)(4744005)(5660300002)(36756003)(2906002)(6512007)(44832011)(8676002)(6666004)(26005)(186003)(478600001)(16526019)(2616005)(1076003)(52116002)(66946007)(86362001)(6486002)(66476007)(6506007)(66556008)(956004)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?LzGrYe2PJWPOoEMvSV3u6SLAhfxhWWG8b3pt6otn4mXWOxW4YPJeADKkJuF2?=
 =?us-ascii?Q?HsQUTzhwLBrv4xWcnCxbjfoPSqE0sNN7bLV50qY26QwX5+Q9cAyGLggRqQ91?=
 =?us-ascii?Q?zp2nOqoB03Dpp6PznmxMK1hqry+cNhrvcxXSQwDgZvRUYaKaO2O4jJcKg043?=
 =?us-ascii?Q?pHKdDhPRs6zVVPhSnwjV+VHXYGd0XxwNY7trBc+uaMuCD4KzXakaeyZM4DaY?=
 =?us-ascii?Q?tynOIW3dDV8OAmmfxoZkiLPiLa0LScKfdU+a4wA2JK9WZF/YGfA/5f/VqYLA?=
 =?us-ascii?Q?VsmTt9Up4QOqWq+AEDq5ONrGDehcQIUs0A7WJjO3qUcpZX7uCbGXX+xJRi24?=
 =?us-ascii?Q?fgeTOjLZ62OhYN7jwkcCdK3U+mPL/EyelMSAixXNt7H1uviViJkU51rriEDQ?=
 =?us-ascii?Q?dplI+iK73HLNBDqCChb1VhgBo3R447t33RE8Hy2tIYoeVJkrq4MqNDuJtGwW?=
 =?us-ascii?Q?lZgZcesPgyfFquprSx45YXpML9/m3BqThq+7n6fZhGEqyhlNt0Gh96xZ4/ez?=
 =?us-ascii?Q?g6J5ovVH1NJPBIIvrKj7UOVbl4g2KW+AdXZfS7J0cdxfAQlD1H/sbpdX7etf?=
 =?us-ascii?Q?8+hek5irRGhl/C2TcC5bVTp3DfsukTojww/LfjGD+URPWjrpwpo3ZR59bnMb?=
 =?us-ascii?Q?j3W0eRvnOe8plkmJkp7PBoxAH4qMYkTH4Y7ciw9es+I7TAPnVyAKFoEXlmV0?=
 =?us-ascii?Q?pGgDVlg9+B3PNxVdkNqWKmanEbF0AMR+5ZoNLUFr8Zse4BvfUtrR3Kewply3?=
 =?us-ascii?Q?7GD64Wrb1Jj3C3eIxfmD74y1GtivyA0Frg3wz9k/d0d5PoYRj4tvJTK9vnJy?=
 =?us-ascii?Q?u9ZfT8UsVmX6v2BIFgJVAB+8htlHBcn6SGWquhOo1v79caYZVBktgynVMjI1?=
 =?us-ascii?Q?lsSFYluvVWW5P+gDp4vGvdoRjbAGHibs6A9S5v+BgD8J4mj2lCaZFVjSdu+Q?=
 =?us-ascii?Q?Cg5pZRoPFmUsbXYL+b4WkUSVurmhZdIfNOKApgUZuAZS0Y3dQ8ST/6wvnyIG?=
 =?us-ascii?Q?usm/0LhOWQWFGrEA5M8fN2wublcv3gfrZPvmGWqC0PtMifjGWDqPo+Fzyini?=
 =?us-ascii?Q?Rqqu6vJ8e3BQulwnupJSU9RcFGJFL0Nr1FWjJRx63H3sLrZj74eZ0MQ3LlwM?=
 =?us-ascii?Q?8n4bWkpfQj2srvbcw5ePqNuaduf7/CsowA4X8/1HFWQ41wDZE5RWe9B6DffX?=
 =?us-ascii?Q?QCjHSAZX0RJu5QwX9daZrsPeK8TpZoTtE3ls5iZUqy5vKePHqdZtlwQZy69d?=
 =?us-ascii?Q?a2FB/mEaUvu/GK4Lw74aDTC23I8zSJYE9pLLu93jzefdUMXoAP/48YPzqEnF?=
 =?us-ascii?Q?I/eMViv6Ge8jkLdHXpIRw3fN?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f7747cb-fc23-4db9-5b23-08d8dda58548
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:45.0797 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QYOGdE7yu3yBC89gEJzBl2e3S6WsB/hT37gic6P+OHTAtAT/ppNqEx5A1VCzu+wLi0x3pRFMgR87BQWnhX17+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2225
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:33 -0000

From: Daniel Axtens <dja@axtens.net>

Fuzzing JFS revealed crashes where a negative number would be passed
to le_to_cpu16_copy(). There it would be cast to a large positive number
and the copy would read and write off the end of the respective buffers.

Catch this at the top as well as the bottom of the loop.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/jfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/fs/jfs.c b/grub-core/fs/jfs.c
index d5a6d6527..e5bbda61c 100644
--- a/grub-core/fs/jfs.c
+++ b/grub-core/fs/jfs.c
@@ -567,7 +567,7 @@ grub_jfs_getent (struct grub_jfs_diropen *diro)
 
   /* Move down to the leaf level.  */
   nextent = leaf->next;
-  if (leaf->next != 255)
+  if (leaf->next != 255 && len > 0)
     do
       {
  	next_leaf = &diro->next_leaf[nextent];
-- 
2.11.0


