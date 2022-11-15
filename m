Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0FW-0000wu-Ff
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0FS-0000tu-UF
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:27 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0FM-0007Jk-Si
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:22 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFFqWmB023851
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=HLTyy9Vm21jJe4beL6M4OLBpzwwlUB146Zu0xTCQXRI=;
 b=JreDjY6J1CSmaG4CjyiWSFWeej0mWXsKLcpY9xRrlvpy0S/DP11jQD4SMLrCCw7VuklX
 qZGZ4hQF95sencJEoPJAtejelVjkIk0Vw4tPIg1tBuh1ISjNaeECeZ72ZBRpLtRaWsJw
 uR3nCAZXrqAc/VJIWyPRvmfxtGFnhOEwy7SqeCCtlh42IVl/TJg5uv2XL/sY1kYoFJoL
 EU556+2ED2O9uWbKz8D2R7cBvEvgSG2Um+QHnqxySQS2gF6078jCqhK3UUZqUOaCYrA9
 pX428KD04hg8LeOpvNcBoC/+Lg+oXBvJF57EfnSvEsdVOy8QAmzWUsijZ9nVtCSLl8U9 bg== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3hdt58g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:17 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFGiRPG010203
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:16 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2175.outbound.protection.outlook.com [104.47.55.175])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3kt1xce6ja-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IKN6VEoLlI95telxdH5iNsTaxqhDBNFjoHo7K4qFtnyhNPjpm5Fkqg30WGQweLr6prroX7FYTJw6Sw1rhKIrMqQn57xpJkfmr6mPajNZ4rzvWFmdU0fRFSpqQdcVODsI1Jf6WGeQI+zQUxLslDIPf3MjxRsT1ax8Uhvqx0HKVi12f6meU9X8DYNJhvZgsjt15zrFI0qzSX1wVcQ9d3amtFU96JREvoeW6D5jSOIZZl+niuEBLC2RPe95/cfnAnujhmG9NPcdBuk+QjbGpzs1xfaG3XMymBnYAFzlpqDd1uUSQ7Y32gN4AjYudYDVz4gU6pQHkNSRK5b3E0IdJPsGrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HLTyy9Vm21jJe4beL6M4OLBpzwwlUB146Zu0xTCQXRI=;
 b=eVXK/0CnKrFyTC6m38mADaCBWt20oAFM9cAjkUePlAD/1RRvgqQX2AHugfNATwx2BAk13Y7WYOicP6RkS3EMCvmNKzHK0SVQyn0l73WaG2f/Y0i7g8lgulhW82k6K5W/jEHdJmPkKyvTip9wChWNXW2ZG3/klMtfFkUSx8U/HHDn4Ex1E3XeUk+XMqUPWef1KxSrqv8p3dyxEBuA76Y3HZSj6Co4bVaXak7h62sPajqq/78WXIZvAsUdf/PMbtanL74lfpJe/n3JEwUpvpCynoxgVzD5rNSlzje9RaXQuU2n5xyyU3K085Hl4dr6ZgAwdq2PjzXp9b10/jVdSEa1yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HLTyy9Vm21jJe4beL6M4OLBpzwwlUB146Zu0xTCQXRI=;
 b=HAOeNmfGrrzGXRZmNLmIHPzKRVoXtNOSI58Pt/0nlcCI4+4rQhz8Jk/a1Md/JR50HumxLl+1VG0SYe7j8TtGYT9thUAaed60Pw6kg+ohPK9PAex8j0sfq8R+YNcH8kq4ccJKQvGF2295o2+jojDoZd6roaA0Va3Ai+EqWNAxkpg=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by PH0PR10MB4711.namprd10.prod.outlook.com (2603:10b6:510:3c::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:01:15 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:01:14 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 01/13] font: Reject glyphs exceeds
 font->max_glyph_width or font->max_glyph_height
Date: Tue, 15 Nov 2022 19:00:58 +0100
Message-Id: <20221115180110.26303-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BE0P281CA0017.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:a::27) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|PH0PR10MB4711:EE_
X-MS-Office365-Filtering-Correlation-Id: 0316846f-2524-4117-2de4-08dac7336327
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 3qQYU7U7E5DzL5UqgqVIbzt4qz359ldhl7bSNFn6brCm+xFes39HetZ+H08s+pmQq0KOitDGaZq5A/3r6wRutfRW3Z9eThc8MvuejSUkQCuqfSLDxTZvs6atKYD+Y/IWk+hD58y8SGOf5rEzvpyPfnVJsn9iyVwtIyLV+dAdVs8aywzYOmWnl/T/l0KwxpGMJTc3XQFhPYQtFoUuH89DnSzfqAw7TLTmNw1btovUU7Xx/KyCFdXAfDyRWa1Y1SsvkhAGs6a7EzW7OlAWemiCbtZsJ7nu+7kZqv17TgXx3TTADzn8sP3KjI4YT6nVLY0fOm9an3TAjxrJhN0RuqsU9WI03jRZjjkugUVBJ/fJwtjiv/QMMqj9xOjo6gbpF/feeZ3pVaxT9Sq4AbZf2Ep+INaQsWK0cuSFy12+KzCaNh0lcdevliklxJX4Qd/NbrCr/aKPD1ARe/2Obwb2dd1NjiJxSK3dBxrhmi3wBkRcp9uQVN/M9QU/FEsCtd9LocozsQPHf72tcxrqWd0BFwd4jXsln1KxF3LAxO0LAMuF4XfcV6RJSU7bF9kUWDlgUfM7I1rsr7xGCLGc3hVWN421Agpp+zQJj83af6bmuzw8ZIW8ZfzFhxssxNomwG5pcPBBq0XTjU1zpsNhBtbB726ivxSdZNTB9kfmxYhX1tdpwhSXtvdkZlRh7rcqYpnyDdtvcpkHvlEkOORH9CUrvO0gGQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(366004)(376002)(39860400002)(396003)(136003)(346002)(451199015)(36756003)(66556008)(5660300002)(38100700002)(86362001)(2906002)(44832011)(186003)(4744005)(1076003)(66476007)(41300700001)(6506007)(8676002)(66946007)(6916009)(316002)(8936002)(2616005)(6486002)(26005)(83380400001)(6666004)(478600001)(6512007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0kdabfE3iZBucagQf6q0RkMShPpWy0ViGyDa6T4eqZFc9R73BpEUo90Tkoe2?=
 =?us-ascii?Q?7Ash/zUVbiMD2cmDvs0i9u+Xbz1YScRcqZ+p38mqlpEUbQWSyZtA0lHtbf1f?=
 =?us-ascii?Q?tr9oZfvuRPotD7woAPmVpTSssw6uuDSpky8BNwLCgJG+sA/nsnVilFpT1XB+?=
 =?us-ascii?Q?SDmJGWkn0nxePfvxZUuCW/b8LpyZ86gjPKq6XiP9aHTwnq77a92fDLaVTc//?=
 =?us-ascii?Q?aDCZYw4/1V5sl0p/C9criXELBhpeSUBuMfInAbUznMBN3jUomFDCJLO456BM?=
 =?us-ascii?Q?XM4wUlk+UrB2M7CTJ8XJYgFnDGeum9d9GGY/OwnuSX4kvxWrksI9gXlE6+ln?=
 =?us-ascii?Q?AknXyS1tZ4jm/At50mKZlCo0NjuWP9QbF68grzQbqCu8+3mFd7XmbzET0bUv?=
 =?us-ascii?Q?AiQrlo/rERpT4Z0NeVOH0VphShIKPveAF3ZwHajspW/Sm1tcMMIYDBqxJ/I2?=
 =?us-ascii?Q?NVpQFSSrxeLErRVT3JmKfTur/C+aVZZbaP7By62meCHIzoFDif7nG1it0KqN?=
 =?us-ascii?Q?rAGuq85ZE9pra8+xorR7MdPZkwGFJEQXqO9DeQ39zyrhsXxb9CZ/vEUFvGcV?=
 =?us-ascii?Q?hqn9YmUaOr3HJbR+DVUUj0h4MMOAUD3lzqTBkCAK0fSeNaCi/qBuq+HkbCd8?=
 =?us-ascii?Q?mbz64Z8SGcfwAjzO8xSG/gmXgZM3lm70jlE8eUcA9c8os7rPci73mQFdxuk3?=
 =?us-ascii?Q?iloE2xm5sGTMNLEILUO3QOdGg3TAtBcbXqrJgWIuPZ1cz8bFy0jrIaJ5sV/j?=
 =?us-ascii?Q?yduO29Gytf6JBa2y0Ht9YzRsBm/PvkuSQP6ESXYGEdSvIiGXS1dfvgLlkkoH?=
 =?us-ascii?Q?AEfalKIzLIaduLl3W2JcKfkQwiXITjvN7SIYxwluDllCiHzbIYfXNgwnLrmJ?=
 =?us-ascii?Q?M8N/pnsKoyl9ZLl5BIm900TdpnytJM07UYne2FL1pae5aA4jWIg2YZ/y67Lf?=
 =?us-ascii?Q?374L4ndFnnPcTEAA1BBwkB4JsfrDaUMJfSD8sZggcf5WO3WWRUP20QtG2jVY?=
 =?us-ascii?Q?XRDKLSdacpo7//W1ynIJs/bYRk2XWPosm8QJU2nY8mkDipPN8Ny71tqjeWiw?=
 =?us-ascii?Q?7llZiENRyBMRxu/LYO7gcv0eBeKwIVv0qCiegACxK8wJcJ1YJ4hxkZ3uZl24?=
 =?us-ascii?Q?NsBTz5LDHzOE5A92/2V1QGgj7GNU5r6Gp10QO5CubMKAMttMj//nOO0acUtU?=
 =?us-ascii?Q?QpFOWWGpEUZfmGZpodw8Beht4tKhA3uRShmi0WklTOlA+QTCZb7IJnfAbkN1?=
 =?us-ascii?Q?HXLPDsRXmdCDzKOpsK/A0J2VWX+fgayU1nyDeoI2Mf1ud1z8NTcGGxhXYWHu?=
 =?us-ascii?Q?yOJtBOx7Axqfl0cqOrWcp6wYTKulu1s0tnUIizYIP/kxmXSf5ksF2DlH8uVu?=
 =?us-ascii?Q?8xYmEpYFueNnaoVY0bB7hwztQCX+dfrZRcuT5GIreasNy10IxWUy4ByJFPft?=
 =?us-ascii?Q?GcS1bJUOhL2+RmdPnWAcXRMhOsptgaNEmbNgCRgpz+3SZIp3ED9wk3a+5DLQ?=
 =?us-ascii?Q?DcrZCIfP59mCgVJh5a1Wkqo3+P247hIVOyE7bdTvBo6tRouxXDrYIVLXgIDX?=
 =?us-ascii?Q?49Us05Bb8PAV+GUNv+MKpkLM24VF3G/1GTKZpMd8?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: tqtLzQxalRUu7LoWORvTGqNDSDLH2qGuKKQtNx2rOSsOUeIHfDzOzyz7kxdTOMOBdQTSVFDT3i0G8OWd5i6IKaA4q3nVQvAz7MSfFpFzzwMqOfhbMqICQtTmca4Qeu1zWpYwujeHaGS/ijpe3WeXqhOUMStdW2i7aPcPSLtoRdElAjOOfjBAieUf1DQxXBSkDa+d4IQUCwYoF3Ja/9CRBLiUnJMGX+RUtLOrDK4oydWZsqupxk6C+/2BFGoWGEDt/MuDyX2Y31D5LsUo20+JT3ymA5mbJWXiAzti9LdO0Z18pNDZUVhVfx3yRvGhPg/+8mxr5g+Dwrm4BxUQgwJPlH1AMA5n0zjnjPJEv5aTXiSznN8UM20nbQw3z725isHYju/XdpssiMM17VLh+bLvYcmLSnNR2hl1xQNM4YM9M3CR7j+Ofcnpen4kNoxDSdky6wZhMCQzrzqZrZqlY6OnOHAJjVFbH0d0sF0lPBzW8z4DnrjmjVUcT+diS5eG9muHMlTLm3vmvRx/ST40pW+pAzjczcp5ynLl4NUhnKKoThrPWDyukwzzYpSPExb/c42MpYLqauQCguJf/VxDEuc92hWSZ76C2tpC+PsQDJYv4A+kopnqDnbC6tLmEytO2a4yzKimH3PkFkPlElkK303H/m8P85Xwfawnfj/1HQeqjBTWou1iYm0hqLI176Wb0r7/DQRo8Zq+0p8MWWktzyalZ6I7vjq9FKdjq+84k+h9O1HeMWpYm/79FfaUwI/C5J7N
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0316846f-2524-4117-2de4-08dac7336327
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:01:14.8367 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a/1GklAuH0iK5U/XM3wNZl+NFw1O0SCEVV2aP/Y+x1XAT6FltG4rM0xy5wpdMkIAL/9yvLeYB3vXbMYBbM8Qsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4711
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=972
 bulkscore=0 mlxscore=0
 phishscore=0 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-ORIG-GUID: gEzeGV9A0I3MDRhMwzyGGWg3Dei1dQC2
X-Proofpoint-GUID: gEzeGV9A0I3MDRhMwzyGGWg3Dei1dQC2
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 15 Nov 2022 18:01:27 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

Check glyph's width and height against limits specified in font's
metadata. Reject the glyph (and font) if such limits are exceeded.

Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/font/font.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/grub-core/font/font.c b/grub-core/font/font.c
index 42189c325..756ca0abf 100644
--- a/grub-core/font/font.c
+++ b/grub-core/font/font.c
@@ -760,7 +760,9 @@ grub_font_get_glyph_internal (grub_font_t font, grub_uint32_t code)
 	  || read_be_uint16 (font->file, &height) != 0
 	  || read_be_int16 (font->file, &xoff) != 0
 	  || read_be_int16 (font->file, &yoff) != 0
-	  || read_be_int16 (font->file, &dwidth) != 0)
+	  || read_be_int16 (font->file, &dwidth) != 0
+	  || width > font->max_char_width
+	  || height > font->max_char_height)
 	{
 	  remove_font (font);
 	  return 0;
-- 
2.11.0


