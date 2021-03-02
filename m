Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MM-0001jQ-Jj
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60930)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9M9-0001d3-Py
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:50 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46064)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lz-0008I2-8x
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:49 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0PeE101996
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=oMj+2dGZoiXGJ9bscBWQ1z/6bnJwTzWHu8wNnQH3tvU=;
 b=yyA7FQ//b3eMHyvBQiPz3dXxd2c1FAbanIhirDxLyPSdjejj7IMli+V78ah4Smr8FFua
 4V6K+BaVr0A0hGGicujIcju+AVBd+/mr+zllAhbPU1FGqB4pFtiD8O5vl/crrkpaoejp
 V07A7rYW8DYUorWWqNjaw4v1mQGaTOXEuz7JqxGOglGyczlQqt6Fw02sGdi6j/l+Xm2u
 X2WOPCb9yobT0U3aCnUP1FRGMDvQmpnfEfigKkqLJCC7JNei24wDGqQ+/LtcZHV1cxlw
 2AArf1bNz9SXQg1y/B5NC/veGMo2wGXuDg0yx1ZnNAvEqKWsQphtI8uHi8MLWXwkBdUz oQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kf9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:37 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11Yw173072
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:37 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2168.outbound.protection.outlook.com [104.47.57.168])
 by userp3030.oracle.com with ESMTP id 37000xby8s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=k99qvVaAVpJwOwyUqX19uz5TQAZtl2QlaIxhiGztQjPHP6qMytwV2bF2kDoQYsPNhxxvRFYDhbX1fxtsA/zax9QSVVo0y/SIVoNTBaHfHtSnnESkQXeKLeXkUfPgWAhOIYaWnca/GWNBn777BNVM29NT9cUOTWfP9YXebbS+DrSiBD2nANGBTbwUw8+IOAGMETEI/wq5UIVGdlPq9+17Oyw0if5/OPTXf6AR+xAQMvmH4pbM4pMlg4WYo5td46k9911BcvNpbRE0qvayh0XL1TfjxbZv7OlLTP8rtvS3dVHTxoVrnlUG4VegezMDr2exYmbh90nIcKa8Gp2HNFvJMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oMj+2dGZoiXGJ9bscBWQ1z/6bnJwTzWHu8wNnQH3tvU=;
 b=JDWlXsqayyD7847nuNvJPWT+pIfiB+iyIlmov4eVyBKP/2zdzmMXcuxvHBmKJoH4s4rRoXX/Kbz1xuSM4th68gKMszjzYsodiIgd633tvxBkX8SXFyzHIN+E1/6vAzfydXQD3X1Ddz9771TrAlPIhhjwcrLgNHaflziNYTMx78hfBv1yVXoWKp4bNUU7KvtYUVv1ptWD+z64h3PrIT9pTPS1WZRXfq+pFRsfJwPVHLPNZrLhjU5DHYEmqGDxPaeV1lMwscR+epKHU2lBz5gcGTj0h4srdSvXU3QmkYHySH556VQprumOQQZwpAXZdGLNjrc/Chj9D+hJxRfT4+9Msg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oMj+2dGZoiXGJ9bscBWQ1z/6bnJwTzWHu8wNnQH3tvU=;
 b=VO+ASOA4u47qLUk+IcJjY6iKU/v8pqlLgs4XcQjum7bJl+S9XjNfwJkph2Ut9arDr9q5c3oILTYylAW29lxQS+Ld/vq3E5OHRqfDfxIWPeiCPh1zU3mIjnl2U6Ul+eK/jHwoAGV904DRZ0wZZvk6OiJ9pwNl06z0UMVlG6KC5rU=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3282.namprd10.prod.outlook.com
 (2603:10b6:408:d2::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.26; Tue, 2 Mar
 2021 18:02:34 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:34 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 013/117] loader/xnu: Don't allow loading extension
 and packages when locked down
Date: Tue,  2 Mar 2021 19:00:20 +0100
Message-Id: <20210302180204.23887-13-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:34 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: bb3020db-436c-4962-648b-08d8dda55b53
X-MS-TrafficTypeDiagnostic: BN8PR10MB3282:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB328247F600202093401AA651E3999@BN8PR10MB3282.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7691;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 7ivr2R+glOL3+M/ZuM76oxlwB8Ogpf9wWM/pCURHcQcRGPlnhI/8ZPOrYwq5/k3VNS23ts1RBwcOb3EoGd9RMOgr/hiqGuf9lyhBbSpKy2KWHZ0UN8vC76tFknuuiMZsogQAFcpZF/8tIoLD9d9QFz2j5bR09h+3C2mLZo7Z9Ksb6CNvfFIeoUaYaVtJpXLsmZwfLaLCEvs+8k5wccq8vcHSwlQn8PmzgQKdRfPX46Y2wRBxu7aidZ1zVsIfx6mch5EGH3WxRY9hZl90/R9XrcCLNVi5Rx0cbcMR3JsXq5fX2M+50DnG0mbOvhJsiDi9wymCcAtTYRH1pxaItmKgTHxm5CBJumH+VfCuIgxEACbZRB/hka6ZaJgUJv3MFWSzRjjU6TpO1UynpdnSXvd3reDm2b/yaJm8Mfxq/fD888RV9W+8kfMVv1GmVKA/+lQOfmglEsK5WPmndJocV8+8meXuEIpaSJ9jUfWq3wv7vwkAVBhNPDl9EYshZua/ZOe8lotvGodw4eUFffqAfcgRwA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(136003)(346002)(396003)(39860400002)(2906002)(6512007)(52116002)(36756003)(6506007)(86362001)(15650500001)(6486002)(8676002)(66946007)(6666004)(66476007)(2616005)(26005)(316002)(186003)(1076003)(8936002)(66556008)(83380400001)(16526019)(5660300002)(44832011)(956004)(6916009)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?EmWGsqOCNoTzuZlDpwTgir1St3UfNl5X2NMwp3T+oEFJbJgPIIrfUtvDJrlV?=
 =?us-ascii?Q?MUxV/IjdEgKrhbsZvcnbnIa33Usm3YPc6UdkFKPr92XHNuid/eX0LdNn0Zoi?=
 =?us-ascii?Q?+Hbev26YtFOkSLwhQad2Cist4faY/I/gFlo/aYA4O9AjXddiLLZwXUSYwcWx?=
 =?us-ascii?Q?dDH6S1ZUsm/w1dkDBfghBE0L37qs4crIEuugJmei0N7I3bMMwc3bWmA5GNql?=
 =?us-ascii?Q?Zn6qoQ6hfhLHg4RewimH45oFLt8vtsofr6Nbovvsnw0kNk5nIAzT1BsAP+Ei?=
 =?us-ascii?Q?LtAghcmX6L+aMI/pbi/0FAzFlOaTyS9Mzs1YdpdalDG3s4cADWhWtfVt8f9C?=
 =?us-ascii?Q?rQ++P+XQau2Jmfg9SWdShEFyCxXvujaojWremxJ7WVITDToheA1fyzPIBqiT?=
 =?us-ascii?Q?691yD81urRi1eqJGqiuKHi9AbiYuxqpbR9USDBAO/U9bKQiuRalgcIXr0B9+?=
 =?us-ascii?Q?W2rSeslzyIy8R0gkqsL+sH+dj3kha45ga1lcLSa6ozAemxUMVvfukdFcJol9?=
 =?us-ascii?Q?IqOBHbNgTm9853tJ4BHFp9h8gm2Bq7wo0zoS6aVpQqlfNEKF9TsNz49GPzLw?=
 =?us-ascii?Q?wamjEbqJAD5mnLzMFcNl4KrPax9GG4x8BX8/pkwAetkxaUwEYfZhh3hTePvr?=
 =?us-ascii?Q?FJfXSXokRlMj8um1KdSAH5jBYYUjOc5VrzcBzd7WS+HahoPORGX3mwYdx+rn?=
 =?us-ascii?Q?sp2FnD7ope5nTmS+H5NrcURhEOTMt/UIWMDp5HbT0cCPmGPqETWOAfGfGjLh?=
 =?us-ascii?Q?94pD/6Z/XNAsvQkBi2hLwtDfma2p/TKUBdmo3VqoRMbc3WEesRC0HOaYdW8j?=
 =?us-ascii?Q?WgyGw7/sd7J4crRcCMHIzd/XZ0ZylXvX8v+B7haH2GHlaRhNDnLjaoHSaR17?=
 =?us-ascii?Q?D4ChaOMBClnOX7GKR1aErmsLqyKfUrXrMyAtC8ISPWehqQFe9GOSPNxYeIfo?=
 =?us-ascii?Q?ec5NqnG9aYN60esYAwz0ZnzkDKN3hQEceJzHL6TB+o8ro84AN55vNW84IVDX?=
 =?us-ascii?Q?35dZxvAndU+1vrAuX532l7XWLk++w9bweGNmUz/uxjX8R+7/H+NKSDxf+E4N?=
 =?us-ascii?Q?zkbd/0iZglcREhmzKGQJ25n0oXY22h0sEWP0Z5nMVFxrtODl4aSh6DazlLPF?=
 =?us-ascii?Q?oliye/VGVfN0UGLcQS5OzBI6Ybg8AbvKXP+0pE+Mtt8uJcQyXWx1K+erHlQ2?=
 =?us-ascii?Q?GwO+T+E5DLkq75CqDGW+ywkqH6PdwOfW6y/boW8uOP1Q9eCHJAtIHcydxZL3?=
 =?us-ascii?Q?nVaQUeBimASi6/bByosBlp/zlOfxDlxccF6SgidO0ZUSb8XUlcPmlIWcuZVL?=
 =?us-ascii?Q?3DC3LwI4ZD4kF08WBtU3/lYy?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb3020db-436c-4962-648b-08d8dda55b53
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:34.6398 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LMnRGrg2Dm//M8kqzqJNqt/2T+nfvU1hsXyK0cwRqLRRjA8vejJqfI8HeZircY20nXBdDtyEQVzA8Ku/OvlGyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3282
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:52 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

The shim_lock verifier validates the XNU kernels but no its extensions
and packages. Prevent these to be loaded when the GRUB is locked down.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/loader/xnu.c | 31 +++++++++++++++++--------------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/grub-core/loader/xnu.c b/grub-core/loader/xnu.c
index 9ae4ceb35..44fd5a979 100644
--- a/grub-core/loader/xnu.c
+++ b/grub-core/loader/xnu.c
@@ -1485,20 +1485,23 @@ GRUB_MOD_INIT(xnu)
 				      N_("Load XNU image."));
   cmd_kernel64 = grub_register_command ("xnu_kernel64", grub_cmd_xnu_kernel64,
 					0, N_("Load 64-bit XNU image."));
-  cmd_mkext = grub_register_command ("xnu_mkext", grub_cmd_xnu_mkext, 0,
-				     N_("Load XNU extension package."));
-  cmd_kext = grub_register_command ("xnu_kext", grub_cmd_xnu_kext, 0,
-				    N_("Load XNU extension."));
-  cmd_kextdir = grub_register_command ("xnu_kextdir", grub_cmd_xnu_kextdir,
-				       /* TRANSLATORS: OSBundleRequired is a
-					  variable name in xnu extensions
-					  manifests. It behaves mostly like
-					  GNU/Linux runlevels.
-				       */
-				       N_("DIRECTORY [OSBundleRequired]"),
-				       /* TRANSLATORS: There are many extensions
-					  in extension directory.  */
-				       N_("Load XNU extension directory."));
+  cmd_mkext = grub_register_command_lockdown ("xnu_mkext", grub_cmd_xnu_mkext, 0,
+					      N_("Load XNU extension package."));
+  cmd_kext = grub_register_command_lockdown ("xnu_kext", grub_cmd_xnu_kext, 0,
+					     N_("Load XNU extension."));
+  cmd_kextdir = grub_register_command_lockdown ("xnu_kextdir", grub_cmd_xnu_kextdir,
+						/*
+						 * TRANSLATORS: OSBundleRequired is
+						 * a variable name in xnu extensions
+						 * manifests. It behaves mostly like
+						 * GNU/Linux runlevels.
+						 */
+						N_("DIRECTORY [OSBundleRequired]"),
+						/*
+						 * TRANSLATORS: There are many extensions
+						 * in extension directory.
+						 */
+						N_("Load XNU extension directory."));
   cmd_ramdisk = grub_register_command ("xnu_ramdisk", grub_cmd_xnu_ramdisk, 0,
    /* TRANSLATORS: ramdisk here isn't identifier. It can be translated.  */
 				       N_("Load XNU ramdisk. "
-- 
2.11.0


