Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NJ-0004F1-7Z
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33516)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NI-0004CE-2p
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:00 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46666)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N8-0008Uh-GI
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:59 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YDx102230
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Fx/METojFLMOt/ZwhAkkjWVr/xvgYlHjiccHPvTJU4E=;
 b=bHzxv0aFS809L6kpQd/57RqouKDb6CoG2oRw6FNSCoDPWlbe6bSeUScBuHis66wksaRw
 3w5zIMzS/AB3TIVhppE0X4byVPZD5qPh5418Q+dg4NOhfmAi7pdild/CIndgBJYSSX3H
 1NbOmWs6UJF8HXqRGRCnxOB1RAZX1a4L4cehqj7xgJ/k0Y1ObEgX7aoztIVFZ89n/b9t
 vuftox4yBcKEnWJBrGr42UNjYLA4nyuRUk9ydpxDDgRShMDTW3o5YqQbt8sMNnCYLfBQ
 V+leA/qjErWaxk1rfjGemQCh11a3jvpXnvAB71LnHq1C+54D3Dgk5htpxQwrZVZP4XIK XQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kjx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:49 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I140r135404
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:48 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2055.outbound.protection.outlook.com [104.47.38.55])
 by aserp3030.oracle.com with ESMTP id 36yynpgnvr-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=isGi0GrooJVRbsOVFN0rx5zLtIbXFcOuVmd5+r634qojOsspXhJyYvhzS5iMHzHIMN0XRMrq5FeqNWNhB1+Whqihi1Q7kmorGZVWfQ8dVuE3dUg90reeJdDN5V8ad/WMp5AiBgM1YLmspz6utgeP5DzIddSdlVINNCtNU2XmwiTA3KDraVdvByaYxEvtS5e8uQlicJrJmcYidhITHSRPxHDCYva18/NWLOBIyvaqfmbX7WvmWUTzARdETKsNZ87nn9HK++yAxloX0CpSXo11pkWh8SSwAI2vwlNRaSQtUX/rg+X0v4RrHNlMsg5gbuZGPWoGVyHVf6ACn9AbflWnKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fx/METojFLMOt/ZwhAkkjWVr/xvgYlHjiccHPvTJU4E=;
 b=O9ZXfWGYhfJqwAVyW7zgcOYaA552SFzKtEt0LXVXS/YvDRP8iQtJKSc2k8Buj9QtTqnWv84I0Fqi1nCFJPnL94olO0OuSze+6n41pTIl9BVUKBxhIinZJmxPJZGkiM9ObcpZPsbV/K67tyZVXRaCP4YgR3fdCZXFBWSiDaxwXSGCeJKiWVnugnyJlLHnDyKdKgh3CEcWPTGoZPFokS7tngOwIqjvLIQ2DojKk1eE80I8TGvju6QirrHRa5E+oyJJQW064kQ+LHFJEyzFfYvKMa901DEY46YpxSvTj1q5oTkiNroypfejV2wrH7bQWlmKxdLXzuM8EM3VXbn4g8rqmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fx/METojFLMOt/ZwhAkkjWVr/xvgYlHjiccHPvTJU4E=;
 b=B0XyH1G5DhPpPxSfrCsrwSEsn60CgUKQM++/tX3RtDf626AP9v6PQdnAZq/YOuhOmYZQsvQHTs/4Akng0iaQObgVbPugWRDEFHowBQ6/3Gf5Jx9s325RbDSvunj1VsLmtI98iV+1ybT1qmJMsCEO/u159BbucmvEZVzSnwXrJB8=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1937.namprd10.prod.outlook.com
 (2603:10b6:404:102::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:46 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:46 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 050/117] video/fb/video_fb: Fix possible integer
 overflow
Date: Tue,  2 Mar 2021 19:00:57 +0100
Message-Id: <20210302180204.23887-50-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:20 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: e5237576-a938-42e2-281f-08d8dda57741
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1937EB8EA44996056F007E79E3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3276;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 1A9/KdBZMKarwiYGdMhhAPATwNvnWEbmlF9xibLhFVOwTp6Tm+BDZyaVMDvEHxgfmJLxdZHkQ6vnoPZqOlW1hzq0beSsJaVi5Wn/9SLZq+rkAytkNloTal2LTovR79/8ImXAkcTNpHF9qG+EwrtLTO36xrKR5lkFOSV1nt7dl/WE53FLoVsNO/c2kMF4xTU+gakJATy0S4jj4kn8Nov/Isk8bybmiTS/de0135J7kqPw2XbGXc6sUj36Vrcewnx1KcumwUHqoHsYPm3itA7qFASPK1tmGzhAdjHKMQ3JGDlolZZLw5ZSJbw5hikxSweWgmL7KjytBijawXzC/SsEK1d5XilRN3npQqiZctpDCQapTABNf78zQeVlUsPFtLVCjWLLTgCNF4hsMNZXWOko6/UuytejVJCueyUjaEjuZg/L2AftbH00cBkarPWzo+cFF2zqZPavAyEJxa7Rml7vvTyL9nqGgefAAu6KeNNJZoYRilyis+AdyUNQUUdBeUDtNlx6j2heCBy5vx1Ktby18w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(83380400001)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?3CtpKasJ7wuTkNzrcz2hSpZU9RRld2Bhhye3/dN4xWhsAxHTNgX6bzcf+sjF?=
 =?us-ascii?Q?nOvWNQ2RZBHDxdIV+jSuV+rEs0dRhg6o+JukUFHwcPk2NPNeTfv7gbH9L1sj?=
 =?us-ascii?Q?CRttFUKsgiB3tKIYzUat6ahMK0PlFn3IPEV9+z6dyEYvU+MDeZcSyCJBRRze?=
 =?us-ascii?Q?bSUqLxh8mR+GVFToGWjSJRwiiGWMHLuJJx9y+mqkii1Sgod1fL3UJ1PaYwUK?=
 =?us-ascii?Q?xvw7zIj1oDygy/PmuS3PIQHiXt6Ph0z6V4k0QB2UAOtQVNLP8NGt49RIRZhS?=
 =?us-ascii?Q?kY8fkVYNwViImSUICMI71/hoCYh5Nj+nmzntHBx0bu9uPzVvdVQwRwc+zZhy?=
 =?us-ascii?Q?M4XUlhdtoQHLOvddhxP3I3nPvyCHBDrj8KQP31H0FiAwmAz4xW9bw2GqRc/h?=
 =?us-ascii?Q?ebSJMlDXMQQKmKHQe4DxgNaQc9v3c9wiaqCGxQKWkLPnynOSd72mCHGexDGZ?=
 =?us-ascii?Q?IdU9RC1zY7bUqzSnVJqP3G1hn2M2RDXnEui3QW7MxtTa6jR0UpcgcwLoxZwv?=
 =?us-ascii?Q?PKI19f9pK3LzNtSI3bRK8eRduKE4u+kwc7BrzgYPBUxpMEdkksIoZiK0AH7/?=
 =?us-ascii?Q?HRYFxd0EHpAKFx9hAugFz0h75IZDYL25tgAPilPtY+GOLtigwI+AwI++X3wx?=
 =?us-ascii?Q?jDPrfoNPjtqeT4MdPp0WlUj72LapmgvE3S+p2oBP5XwdORQKLeOcTmsVE2Bi?=
 =?us-ascii?Q?HUANMVDdoNeoUGSwcYi6H/fivV/t9yX7mfdCSHJslQUf41rZTcycPZq7OLpH?=
 =?us-ascii?Q?fjCvupNq12ybf1tor6NEnexwzBeymljyhILCOgTAhSHTOGBnSWCS9kPTUPsB?=
 =?us-ascii?Q?wKC6vJyInsG3APali/90Tai+VE0dIvNmjry9p9bULHTeGWRYfaKT1Wld95zV?=
 =?us-ascii?Q?vJqNIdH6JakP9D6sfdNsZaTiToeZLfsqnAG/P1WPNevu8UBgPMZp9rVtAp1E?=
 =?us-ascii?Q?N/yJev//Pokhl1Lxp4Rcm5BA26rFDnl2fPZnERxSv5FbhZNpBm2pEwHR2a2U?=
 =?us-ascii?Q?voT5Wbo3m0dAmB7SwDnARZb36hn4AwIbwQ1TQA6FleZkEhELBdu/ACQGjgQ+?=
 =?us-ascii?Q?LIFV7Igf7IMS3HYfGapK6BJXhMATiwTySxcTC2gtLbLn9ltvcYrzCJgQwOfr?=
 =?us-ascii?Q?2Z+W0MEQmXsFdRWTj2JgAlMOG/004fXKdg6lRMeScRacZdyl/RjQrmi3hJ2X?=
 =?us-ascii?Q?c1AI//QY6s5GNAk37oABL2W1CnLshdv9NRdwXfBXIHSCXFPDLOp/79m6FwGv?=
 =?us-ascii?Q?w1FEcbXW1IvPI61rc8c9PR0TF6A4pVD4p055WbI26Jcxu/+bGtiJNY1mW3M4?=
 =?us-ascii?Q?i/r1Km9AjhnT9t1wNURfaVA1?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e5237576-a938-42e2-281f-08d8dda57741
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:21.5005 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /YjQja1m4NUks4e6Vql4EFCkScNTVj87z5O7u/1GheOVjFkdY2kHFjzA2oTrlLLu25Ql90RUTRgM2mRoXk8NjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1937
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:00 -0000

From: Darren Kenny <darren.kenny@oracle.com>

It is minimal possibility that the values being used here will overflow.
So, change the code to use the safemath function grub_mul() to ensure
that doesn't happen.

Fixes: CID 73761

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/fb/video_fb.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/grub-core/video/fb/video_fb.c b/grub-core/video/fb/video_fb.c
index 1c9a138dc..ae6b89f9a 100644
--- a/grub-core/video/fb/video_fb.c
+++ b/grub-core/video/fb/video_fb.c
@@ -1537,7 +1537,13 @@ doublebuf_pageflipping_init (struct grub_video_mode_info *mode_info,
 			     volatile void *page1_ptr)
 {
   grub_err_t err;
-  grub_size_t page_size = mode_info->pitch * mode_info->height;
+  grub_size_t page_size = 0;
+
+  if (grub_mul (mode_info->pitch, mode_info->height, &page_size))
+    {
+      /* Shouldn't happen, but if it does we've a bug. */
+      return GRUB_ERR_BUG;
+    }
 
   framebuffer.offscreen_buffer = grub_malloc (page_size);
   if (! framebuffer.offscreen_buffer)
-- 
2.11.0


