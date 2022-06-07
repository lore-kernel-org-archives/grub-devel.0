Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbh-0008Ic-C8
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:03:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37820)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbO-0007v5-26
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:47 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:32394)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbI-0005Sw-Ct
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:45 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F91GT005922
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=9dSCO3xnN8jQ0Dpor7xnAOVg7GLfnAVPRPwxqV2f1cY=;
 b=R1Ucgm4B3hhOtmWR6ZANwI0JOL5PR99nt2W9ZaxWePctI1duqW/NP0VGQtCY8RNWFhn3
 MPvzpIrOGkFJSYDBCLzd+1q6FlEQhgZ9pGfIRpm96m8WTzU/pn62kNWaP1IMVSrcyJge
 6C5WbLLSX5XBDA/xacPcBrsDdQro8Lrczx6y7yasMp9ZumI9BRkOB8uAScWRvLA/GYen
 wlpSE3lTaLblDbucqJpSQndw6pmD88RZDAsj9wm0NMbz9JlPz5jF0jtQrDmGLJPfYxj9
 LcUWRPa0X+Sim4gb5glWkWcbr/nkhfyi/eDbzynTYvflfEum/0OJg6UKkDk9/C+Fnyix 8Q== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ghexebrum-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:27 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0WYf035766
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:26 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2103.outbound.protection.outlook.com [104.47.55.103])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2qyfu-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=m5pnQ/UmYLDLjMx0N6SgEmK/QE+U8xtzIk7sHhCCP2CfCqJ3JB3OG8fd+bz45Dx+hvGTAoSeaFnxNbSKW9DEgFILIV+E3YucoTh9PD8p7dUoTeI9Tqho8uWhtMxrbb3CDMyha5u1imCIxzO8Pw8jIEC2kGNmjB9CH0Nff57Y0YhTcDBh7a6JEKfZH1rCxZ7vPy0JUen2ICqe/J9ybaSGC9MAhgT4OMYN8t5sCKwmq4TbG6rW+CaxuFoQOwOLDbhrqRSJHWd5h9MTQVcYYiNxW+x6K2sKpytPDwL/i1wmLTrO+0PKNpJ43N61LiRHaJ+aqXxS3DrYQjvrCupA33lPTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9dSCO3xnN8jQ0Dpor7xnAOVg7GLfnAVPRPwxqV2f1cY=;
 b=YFPK5STPyawwYSxVH9jhwiI7uP5DcdghH2sE3QjSZ17krs/pZG4Ftea8Y1lUotH8S0sGqVZMNteEVQyjDNsgWTIWoQkNRiYn2hU3wP1bcUh0NzEYKGw7fLfEGBaRRP9bC0I08jScdH2G+lj7tJ4Faa3mUxrYsgP7IKyBWeC/0Gzl9q4pIqVuFMG43ptSJ5FIdPKNQXXVWcqRX7wI342VRhzGxqAQ48CWhhdKzP+bhh3BaCFbN6mlcJ9rZKJRHtTaK9eyLy+Gdd1BvF2ujjqQgTzJDWPqmny1AcjZYetgcSNjPMsL0YNEUoNY/W7mDJzR6xtt688sXEhUjOGJAQNCRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9dSCO3xnN8jQ0Dpor7xnAOVg7GLfnAVPRPwxqV2f1cY=;
 b=cOnIMBfOCG6yFmqSkGpKgOsPvrHkJRNnQMo/kygKfPacKq3z+E2LQm/uorTLDmTfKRtx1K+3MSKb9on/lP69zmY9FQTDkbD5ipHAZH78Z9PGF/XjPnpFIET9f1jKBNiALPzrSgbN5Lf+vfaln7bIqlf9458wGCN/oEjpRnqh5mY=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:21 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:21 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 22/30] net/http: Do not tear down socket if it's
 already been torn down
Date: Tue,  7 Jun 2022 19:01:31 +0200
Message-Id: <20220607170139.19968-22-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a944afd2-4517-4ffc-4812-08da48a77c66
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB218039DEF3216B6102A8930AE3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: gfEGzyDux13MXzm+mqs79pKu+1q6tsw1nvst05sMJekl4k0MfZ+e2ZZjUFN6WvI4Y/8FV2keEBEToXd1gbLte+oQQ/bFwTLTv959v8KrxY228LhzuqvXehjiFFZWj+PbUYIyBFx9JdWVVdTRweOaXGQZ7UWx8be2rrBc0T9FizckHSGpWKIT8yjJDh6pwR0PGX8JYlD6PDGidHU9jB7AuM2D3wOwjhnBzV51KHm7VKrvQ1YmxLT9S8J+owaix3VXH+xZpbmIVpV/U2SJuGIrrAtgJ6I1bn4qSSSnIxjBBqVe7+EjmBtvJQGdmh8UiLge8yDqNrgpaeihKTzDT1uPbTgosUu/Bk6xD5lZVql5fdUCU1eUfhae7FgKuNENpZxaSkTH4OE0SBx42JwUZ6yM9IsAXh5DQyN0BHPgIIzmsGQCpjAqdRfIy65m08UjRcJpP/PAa55VDQo31YOlhIaFEVw6XOY95J0eSxBF+co6HY2bvKpjIG/2Qy0k9ZG8LG9KzTe1IwzbPEmvUpazfZO0MhSFrO7Xc/zz3sA0ptETODPmN89rM1qypend6iObOS1eZUTuPj7gMe3kjWX/AOhyiQGrMW1IDgjmuH6F7TQaQ56VwhiOXdNkaylNIOgLVGGRxam46T7nleUqemFI0vWpQ2vpDTS15KNeLPQq2NDVe8DtAyFPW6tE9aoMwADeot0Z
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?py6OzwWbnnmszE8Oi+Ym7OSfMglundTPPSkPjrgSmvPoqt81UZtsFhpU4m8Z?=
 =?us-ascii?Q?cDBXj8aTULJOGb5NRvsU1klwORopZ71UyBEJE/LHThm7+/3iU/KNTzu7na4A?=
 =?us-ascii?Q?CWJmBX0GxMc/Z3P1kz+uhdOVe2s2+2Xssx9KQKBBZmlxHeKFd7sFaxVh6tzR?=
 =?us-ascii?Q?SosYXWz9VWgO/Bh23/fGEn33JJUSH38qhfTh/8VfdmdzqwlcBlpxdj0CaLp4?=
 =?us-ascii?Q?+N83kWifYzxxir/UR7gxdKFlyfzAiJADz1YuE/UEajWJLpY/DQu48u1Hpc04?=
 =?us-ascii?Q?sAnsXfVQ7McL0F7CDcQtp1K8CwD/KBa4YZdu32KURx8cN43xHAd47eGeP6DX?=
 =?us-ascii?Q?Y1YrZPVunzg+S8kTrlXr/zXTAq5LdxNICCScGCunliU8MSObQztzIi6/gHMp?=
 =?us-ascii?Q?1BOowAPRUMDjNQ1SdTHweKkTU41yeo4XIw5jC9hBWmi8H/X7HOjrEBKtFFoE?=
 =?us-ascii?Q?SUQ+4c/Mxy/PKNsqv0Ci3tNtHlsiGbAoQDcwt+tB3wn9sA3yRtsFDGJ+VtRU?=
 =?us-ascii?Q?19EUvMNMZH57stUUt9bz6lXb7Hhcf5V3gZRc8hefcztO2jE7PsYp55EB9k0J?=
 =?us-ascii?Q?0hP+/MSEV22DEwwQ4E5dNC+Z68CuNW2FzUovziBzrDC6kypqaGaodD4V3MpZ?=
 =?us-ascii?Q?egNwQRdMBzRMZ2AXL0wRUNDog+mQvAyK10adI8dwDjpMV0zfhbzp4zf/36rO?=
 =?us-ascii?Q?khsnZwABecuUtoeqQEN3IvIVXve1T/BzAGLlQuLHfGgkZ2odj2jUiIuP9erR?=
 =?us-ascii?Q?Zlj2JZpZ80LiIQmr65eTvw5xY9x5jMNsdBzn41xR368B+9h4/HnJwOgG0egu?=
 =?us-ascii?Q?1fHc/RIulDX3Lc4/aCRRrYrolkPeXSe62j6lrIFtg2viTT/X1JKZPfoypWZi?=
 =?us-ascii?Q?b82uBBm+ym+yD0LHUYjxnqKbRBnONfj1p5+DBtkzlL2bjUViFFBRkopDHjEL?=
 =?us-ascii?Q?I51KywCPcTyt5O/3l7Rxxj7V/5VntVLo7X5yALMzQTBpu0hNJv+tsWYYlZ+3?=
 =?us-ascii?Q?/ylScZjtB1ZKW0QYqQQCmw7ctyKR8qPdKr75mBkFs9/Ja1uCcDZ8xy9lAdJB?=
 =?us-ascii?Q?fYXKBU4MyQ29aZlyLzRxGudo5N4MIgT6gHcHQeBqcdBZINGnsFDrLn4DdXkE?=
 =?us-ascii?Q?e5Np1F7S0CeU5sP3qG+aIhrSAyvVW7Rg5NDXfeOfI93KL3VwVGt2LD3XS7kF?=
 =?us-ascii?Q?zFdYUSFAvyxZlFO9ea8KD2EBwbj7ruiwbIbh0jARGdmkNE59w1vUg2pTUcNN?=
 =?us-ascii?Q?xImcJmYyg6QnVEiysa7ljT8VxqU6LzVd7An7Oa7o7evfDQI6uni5JJwfIOyE?=
 =?us-ascii?Q?WpLO7Ai+5r0grmT2W9gKRYEySbGg19ALJjYA8Jd5PlAnUgpcr8HX1ICSnUdV?=
 =?us-ascii?Q?aWzcLg/dTdIn/CgpdY9BVYVPLkZ2Gpf/tGf+jTDdmqY74ts9669/vsmGrHey?=
 =?us-ascii?Q?Zh0bAqxFs4dAWtePBosC6c8VLE9Ufwk614DxXzs2CvqpP3+UGoqQDqqgP/8z?=
 =?us-ascii?Q?A8z9wb/KLNGQBWv3uAoAfIitW3Pzq2kB1HMZzTO8gosQJxWXgD5U+OavInRi?=
 =?us-ascii?Q?MR4kMcccwKTpe5W1ICUjox1IGBLkJTD+W/PAqxGuYNCSLy+BcnrWcLNy19Nq?=
 =?us-ascii?Q?/7vIKrOmC5Cz93k7DOfvbgA41anmU5iSqZEVAowCg8yVVjiMfbqKlmlcTWSf?=
 =?us-ascii?Q?gyzYcr+mSOR65EUJRqygM+zOr2XP0co4uioF/rBH3fLB9N/g93LcqVet5ISq?=
 =?us-ascii?Q?QvWDEMgXMnlZ+cu0o+si+XNGy6X/Kbk=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a944afd2-4517-4ffc-4812-08da48a77c66
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:21.2674 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nuyoFyBJxT2E7nXEsqzo/tNWdxaaLO03g8HU+Nm6ACoZ1RrmqFTL6ono/NnY8C4r1xYmGIy2jPcR4aNe9d26oA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=677
 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 phishscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-GUID: u6dUGm9qkoa_tDJqEwMiEg5YuSgK0DeM
X-Proofpoint-ORIG-GUID: u6dUGm9qkoa_tDJqEwMiEg5YuSgK0DeM
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:49 -0000

From: Daniel Axtens <dja@axtens.net>

It's possible for data->sock to get torn down in tcp error handling.
If we unconditionally tear it down again we will end up doing writes
to an offset of the NULL pointer when we go to tear it down again.

Detect if it has been torn down and don't do it again.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/net/http.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/grub-core/net/http.c b/grub-core/net/http.c
index 8d6c62c76..f8d7bf0cd 100644
--- a/grub-core/net/http.c
+++ b/grub-core/net/http.c
@@ -445,7 +445,7 @@ http_establish (struct grub_file *file, grub_off_t offset, int initial)
       return err;
     }
 
-  for (i = 0; !data->headers_recv && i < 100; i++)
+  for (i = 0; data->sock && !data->headers_recv && i < 100; i++)
     {
       grub_net_tcp_retransmit ();
       grub_net_poll_cards (300, &data->headers_recv);
@@ -453,7 +453,8 @@ http_establish (struct grub_file *file, grub_off_t offset, int initial)
 
   if (!data->headers_recv)
     {
-      grub_net_tcp_close (data->sock, GRUB_NET_TCP_ABORT);
+      if (data->sock)
+        grub_net_tcp_close (data->sock, GRUB_NET_TCP_ABORT);
       if (data->err)
 	{
 	  char *str = data->errmsg;
-- 
2.11.0


