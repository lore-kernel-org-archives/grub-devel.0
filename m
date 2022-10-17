Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1okQmA-0006TF-S0
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2022 10:07:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42016)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1okQm8-0006Ic-OO
 for grub-devel@gnu.org; Mon, 17 Oct 2022 10:07:28 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:33688)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1okQm5-0001Ep-Ti
 for grub-devel@gnu.org; Mon, 17 Oct 2022 10:07:28 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 29HE590M025383
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:07:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version; s=corp-2022-7-12;
 bh=FxRnHjC5vUq9dA4TP76D5w18a2o0CW64mUj9+NYZ1Gk=;
 b=xTr+GGnHTbqtLFl6RyD1zsjvyNEE4WoMBWPd7/LUgIGKQYHwtvboowQaFGF2J7rj8rt7
 /1v1wuh1YQ2ZIp6Z2pIchVwQgW+uzp3AkcX8EisQGpGOM+H5R3xR2gjpu3uKBDepPU1Q
 Hk8/XnPXwb6fPAxRObivLJEM6Nt6c1WG5HMVbLQCPRaiq9EjB0+75H44KGmpF7Ru9Hbz
 NjWoqjEUmjdRRUHTGES0nA2hV4UGaypTQIqVs/jiz7ra2LMGaYTdmpJaJytdcCE2pbiy
 Wk1lWdSk5i9IME1ZH7Aacp3aC6DIO9X3G9IfwfiJVdQjp8+CrrgCp4fPHzS913coWN4F TQ== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3k94s0rkkw-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:07:23 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 29HCXQdn017275
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:05:01 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2170.outbound.protection.outlook.com [104.47.57.170])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3k8hu5wnyw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:05:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JiriAkT5OmbmqUiDC7P74L4QJPMO6bLQdF7gJ3etw40i2IoaQTaf764XqoGbKhdxFspWFxsDCNZuEK9UTZU818s9fdnmB7v+JqTrvQz2mYn3qS6n2QwnBEqi0cJJHnpnucVj5ccIfYRYwJ+8syB4iuD0tcCDDHAXTPftIa7G6zrvkCZGdBjo5ixN9ivXQ0oT/5mpkhJK0OvoO9cQJxQ1pmoZBk/4MCDwSic4qN+CowJ0q8TzNFQnFQ72dYB9OL+nauj6lIs8D7zMOydNk3HJ+OQ98MlOB5TlpM7257nov4l0ry6vM/YkoJcAT2T8ko8/6YASvyP2Ab+B36jhrkSyVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FxRnHjC5vUq9dA4TP76D5w18a2o0CW64mUj9+NYZ1Gk=;
 b=EZtSgy5dqlMOwECdhJ1I3hmsHG1RLLLLuLBcvjVp6oK6A++0WsF/sC9NqpVfIr+UZBZzKIvdwyLu9F4cdBijpif6pmJshDDcb6CZOzH+Ga8nPTzvgvHIqTNDbNIPwvMBjoxqXxW3yL3yeiBFPaPPcKnNqRk7+//cWSspSMZQvTwkWqWXe0dS2TcT6sOxKC9tjjXDjIKS7DIMSMtPUQ7CnINBbbD+NhjuTDogaivQjsaUNMU/2xEhrs/gR/+Roql/DyCErSbopDfifeZokNSjaSdknO0mCb5aO39/NKiFVPvbXAILmsjgRvcTWbp5hlRGeBe0+Km0Uv0KEW1gSo2gqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FxRnHjC5vUq9dA4TP76D5w18a2o0CW64mUj9+NYZ1Gk=;
 b=GunO+4ZtE1wBU4O6V5pkRn/+fSJPCwslrbagZBTSKjLT1qldMmhKKpZlUHUIPz7PoZkppK/gQV7re9pChkBimFTjUQTiq4VIfQWc3//zuMqmJxchM3sCGqGoL8dtwDtf+mdKoqL+7MLxLTBMK4JBfCo1Arafmpt89Y+5CvkdpAg=
Received: from MN2PR10MB4013.namprd10.prod.outlook.com (2603:10b6:208:185::25)
 by BLAPR10MB4834.namprd10.prod.outlook.com (2603:10b6:208:307::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5723.30; Mon, 17 Oct
 2022 14:04:59 +0000
Received: from MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::fb75:60fd:c5d3:899c]) by MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::fb75:60fd:c5d3:899c%5]) with mapi id 15.20.5723.033; Mon, 17 Oct 2022
 14:04:59 +0000
From: Jagannathan Raman <jag.raman@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com,
 ross.philipson@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 2/2] kern/buffer: grub_buffer_free: handle NULL input pointer
Date: Mon, 17 Oct 2022 14:04:39 +0000
Message-Id: <e38a5dad0c8025bc1880e88b24d74fe2c06c42be.1666015159.git.jag.raman@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1666015159.git.jag.raman@oracle.com>
References: <cover.1666015159.git.jag.raman@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0257.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::22) To MN2PR10MB4013.namprd10.prod.outlook.com
 (2603:10b6:208:185::25)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR10MB4013:EE_|BLAPR10MB4834:EE_
X-MS-Office365-Filtering-Correlation-Id: 58266ec0-620c-4080-75e3-08dab04893f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: GNPQ3EqOjAx/G4M8rMWNHodLpaFyYDqYVyFGUp7JhlHukH/IDPB8IJX/puJEzCgvdk1LtSG8CP+1fZPHZ8x6liS50qBG48RD/asbipbpxbkOnZKW3qyxTpvVv/wrME22RFHUlQ/yd5hfCGP1Xt4yA9Xlrn5vxXQoN8G1iWyVansnzCtO8HWaTvdv/6YXR1wcTnyQDp+9vW0CKtcfdhoT5kIk6svOn/Zb4Rc+VM8hMGclJ+oY2sOA6qwkuk5SHAh187pmntuNNLZbIxhvM/fIRdBBhv0K1wlyhwXslFd/WUGlIEefo6AluJt3KZYS2CC7IuNSEEhSLaExzTL15Zeu+jCRS2fS8uzBB4d/tp0TvgQp0J7DZCKX92x7ggP6gubJy3Ov6bWX8+dVip0Tt2n/VFIcPweB++REaeN88MYmM/sMCtU3KhLiWFCILPB6nhFHbhWGvgSG/t7xcSc9sVfKzO8miXGR1hBMQahDp5DP/Ly3NAE5IOXwtxfgqMAx3pL0HG2jhntKWLO2E+ciqM8kxtJMC2AEjaRuDRfha8MvqRBPK1foGVo0CQqd5YjHsKE9o/KBxGInmi9gkyI7vqp8B89SZkhU+z5lJxYE/Aeq47Q8FSrOCo9aMnry1+7kQcazGUXTh2hWiu2xDq3IHXRXVLWPnx1xyWWQpc7PY7bzDo+JF+mofk3kRqbPFf+SCdJPJWts1gZh1cEiQ/dei8yPuQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR10MB4013.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(346002)(376002)(366004)(396003)(39860400002)(136003)(451199015)(316002)(6916009)(186003)(36756003)(2616005)(6506007)(4326008)(2906002)(8936002)(26005)(4744005)(41300700001)(83380400001)(86362001)(6512007)(107886003)(66556008)(66946007)(6666004)(66476007)(8676002)(5660300002)(38100700002)(6486002)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UbFVyNZGFYDFyOX2+N5GbaV7X5Zb7cAXar55t9AgRzBUZLHol7WV2G3Nq3C+?=
 =?us-ascii?Q?aZ/PN2Lsekcvc2QMeXMC4JmF2FVngkGCVQQ2+EUJhBYkCReziQ7czKAajgFD?=
 =?us-ascii?Q?8bmoWAPnfeDDgik3zvU72F8olSJy0xqGGR5DJfthwHlAfrCNZ4qlOpkWu3w7?=
 =?us-ascii?Q?Qjrz8wVC+stjomtiOFMGPoAW2NtBW1GPrnBGjnZHoB5O7AKzVjOGgEYNT29C?=
 =?us-ascii?Q?dWz9YtSaSB4og8xHyC9K0c+7cJIlUFJj5na/ipokpor3iS4Nudzf89KA9nh8?=
 =?us-ascii?Q?M1Cjqk5ahtbE7ezpeHP9BTyB6bY35GeJEWwdcv/GoOAp9pr2aimsbtWTIjwd?=
 =?us-ascii?Q?MrxPmDFy+MtSyOaEoRpra7vX/tU16+CRxEVLNWocQ76StEuEUEUggU1wAjWw?=
 =?us-ascii?Q?RMjb7OxrSi6gnkMBm8t0KolSBKtOQ2HLXYTDEXnPgXz51m3EH0NxjdZSn7mp?=
 =?us-ascii?Q?gk1HtV3VDaq0ELW2gP93wpTrcMxBx+AUpMu9EhAzoBxm7G3EeRPy+l7tze1W?=
 =?us-ascii?Q?/WINv5fpk4g4fuEKTWJlc9jS5/usdF7kVYKscbNKKsk559sudQ/NUqSpLTfT?=
 =?us-ascii?Q?++9C3dGkU0SazLXWU97Gwq6lEfXBAFiQE/bY6Fdqqr78td94DmOx42DEA9gd?=
 =?us-ascii?Q?mUHeKPEiBgnb2KrxPpDWCnEfl9EHui7zE9EslHwmztkFBzoEUL8MitQuyzjQ?=
 =?us-ascii?Q?QNZf0bV2rEkxFKhNczIh3rCeYDbIPPWu2uv57J3T6Qq3yS2hSwzfoq0j1kvb?=
 =?us-ascii?Q?9ZOVvsZh8V4D0cRZU1KRQ2OPnFVi26eR5uVcr2fr6tkh1rolC5L5en4cvYd6?=
 =?us-ascii?Q?xSnB2yF/Swv5+hXlRzLmi2Jq4sYSyyojsVHpXpDqBWc1hTdkqs1RwU+Y1dfn?=
 =?us-ascii?Q?eiRFWiEnE7Vp5TJMFU70vbdnpqdrEc+LZie6IS/TFHkgzCmOCc6wjZy/DQgE?=
 =?us-ascii?Q?opiqaFDx9buZH7KkYci1Px9158bKWm0oc6oJJ7CTP6EhxI5aMzPJMfEYEWSc?=
 =?us-ascii?Q?oKkFbZbcPCYmoNBTvkARW5uq3S7Z2xIgpB6NLP18tHIosT5UmYtJ1Fdk/Ypa?=
 =?us-ascii?Q?fS4/UKNOvmKDM9HueBHTDYWPBtjuTBqGECRT6UHQTFIoHCvliK7NGeTlZAPx?=
 =?us-ascii?Q?UsljgDfSiMv5swgi7RDOtFAdf0C/iqeKbl08iAVnuOqxCAZVD0x67wzxT9je?=
 =?us-ascii?Q?uWDYs19iZVquhHnGiPIeXDnwSsWlEFOn1OGHqN7Lc3bju2jD/M2bDlJ0kb56?=
 =?us-ascii?Q?xc6V+lJjVh4/x2QmlXVdgkQnLMIFp2lMW21Xy7fz3zzz5TdB7ZkAs8CtZaOz?=
 =?us-ascii?Q?kPAzFTAMRb5EviJ+grK5WSYRh3JTIrnhITLS+lpJznJCTC14xV+kdic4l+5E?=
 =?us-ascii?Q?73fnworVQgyNRlXf7XfT+N2hF4FnCxobp+eskycqb03YPHmERcaKFGwP4aEU?=
 =?us-ascii?Q?TiDu+81S/MGB9WH9n8j5mrzpfT5NBHz2qnxSBVXWhrqHaIDzqIw00fKDKmpt?=
 =?us-ascii?Q?MvR9od6A7M77J2AsFd/KP8IYYNDRtFMNvg5dRgLPoyFvcaBkPqhK9nFnwZ5w?=
 =?us-ascii?Q?TiGJYxebd3xLCkk5/nCkIsYDcEX0kag1ixIuB6yI?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58266ec0-620c-4080-75e3-08dab04893f0
X-MS-Exchange-CrossTenant-AuthSource: MN2PR10MB4013.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Oct 2022 14:04:59.3896 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wTf6rVBmYkPQkixImguHju1cqn2mgTB6ujTCq2MKsTGUzByU9ZoDje97tL3R/cubyeC7IVDvKO9DU1hRvhw8Fw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4834
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-10-17_11,2022-10-17_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 adultscore=0 mlxscore=0
 spamscore=0 bulkscore=0 malwarescore=0 mlxlogscore=937 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2209130000
 definitions=main-2210170081
X-Proofpoint-GUID: fkNgrkJspEIWGaDt__cdSStXnetlF1nG
X-Proofpoint-ORIG-GUID: fkNgrkJspEIWGaDt__cdSStXnetlF1nG
Received-SPF: pass client-ip=205.220.165.32; envelope-from=jag.raman@oracle.com;
 helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 17 Oct 2022 14:07:29 -0000

grub_buffer_free() can handle NULL input pointer, similar to grub_free().
If the pointer is not referencing any memory location,
grub_buffer_free() need not perform any function.

Fixes: CID 396931

Signed-off-by: Jagannathan Raman <jag.raman@oracle.com>
---
 grub-core/kern/buffer.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/buffer.c b/grub-core/kern/buffer.c
index 9f5f8b867..a2587729c 100644
--- a/grub-core/kern/buffer.c
+++ b/grub-core/kern/buffer.c
@@ -49,8 +49,11 @@ grub_buffer_new (grub_size_t sz)
 void
 grub_buffer_free (grub_buffer_t buf)
 {
-  grub_free (buf->data);
-  grub_free (buf);
+  if (buf != NULL)
+    {
+	grub_free (buf->data);
+	grub_free (buf);
+    }
 }
 
 grub_err_t
-- 
2.20.1


