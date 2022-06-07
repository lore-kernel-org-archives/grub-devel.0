Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbB-0007md-FM
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37410)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb3-0007fi-3J
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:26 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:62902)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycaw-0005Qz-Er
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:24 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F90dP018341
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=tfSv3l4vJ4QjRxwH9y2WmTW2tpGUm6EKPHaQ+ZPA8Do=;
 b=H++AINetpmf4gjP025lIc2ZfXMtABNTFdand4iAQBw5We7s7W9XJPzxJOKuky5GcPiUY
 /B3GQvRVtmWnhG1eRqew6W4Q5EGQCGqUrppLlTr5JnuAHZ6PEQkbAktq2E72nsOsgCNB
 1HS6uqZZjb/ijuOGO5E5a2X7BGpJ3a4y9YYuQ4ysDi331/s10PfD5mu2r3BJccKgCqqj
 I6RDDGbCm2KBf89bmFPwHlceHjGdOYmUs2wUuKvMetGRwkfGt4EvUXRW+OAtYdC+uF8k
 Q086dow9GsnZZm2rIwSKr4XpiAxQZUwQ2lj72wT3tSA+kPdFJ3HLXTo7cZv4uBPRg0up gw== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfyeke9sw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:16 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0RFi012607
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:14 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2170.outbound.protection.outlook.com [104.47.56.170])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2pxym-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Dj/XZ+vkfNhXqZFYUk/JwtHZhmDS92uLxqNFm/kWcBMPyBbU8HYjmA3oHVVk4ZX7uWL9DLyqJfSFV4V+03g5OPaNU1OlQ4NDCNApfDx7ir8qZk1zen3Yql7cb8Tr0xhCMrip5jiRrIricxJZT4uEsU0c6iR9zbh3qJxzu6bEkzan9nskY1zOTFMy5nMsgdaRcK+WqXt9i/SrfSAL4cmrS4HQcuU6T5dYJwpEM3lPHEXsBYy6P4vuL8IhQuNl0zLomjWNop9cdJlLk9I2kX8beg2l5qk5QJdNKOYCftZIN65taw6rH9sNc7BwpdM8dOhgiY1bbyp80iNDhm8ThQTGBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tfSv3l4vJ4QjRxwH9y2WmTW2tpGUm6EKPHaQ+ZPA8Do=;
 b=YtCem1Qovng01j6ZANWwQGokvCEk9FknZKXMnOcFOoOTSOaKnrzYkmuilYcDl1bV+SKQHxu5YjwxYYiCdXVGVUMznan0HzgcTRVNe/cminf7NIj0I+sGcvyBLV0DLSeL3EAqAtvleUKIobW62vU0J/QjI04HJSeII1KMbkZqWQq+uIiQi7LzP5678fIqH4cDcGc1DqoRbmTtQZuQlLrkV16L2hZSQoom+73nXebMfAsWEe6UE7EwFq6jyJeU5ne3c4gNQPkXcDvIFLySj6Y41mXi4UaPTct1Epi2cMhR96vCpAXovntosNBQ+IYMlvh6a4wLp9lFA7UNy06O4ZZyJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tfSv3l4vJ4QjRxwH9y2WmTW2tpGUm6EKPHaQ+ZPA8Do=;
 b=faEj054a7Bvn11ug6UFf/HpjPjRxRIii0A2/ZggIJ4y6f6B7C/xcXB9c7kKPCku0FTHHVfe63gh97f9aAMuCPD+QI7t/X/e+EpeZs/YMn5wxwLL6e4OjV2Uae7yGuMYml7E31jFpMaDf5NZ6u1ppBxko9ejT2hZsQf2vNDPAGVo=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5787.namprd10.prod.outlook.com (2603:10b6:a03:3dd::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.12; Tue, 7 Jun
 2022 17:02:12 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:11 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 11/30] video/readers/jpeg: Abort sooner if a read
 operation fails
Date: Tue,  7 Jun 2022 19:01:20 +0200
Message-Id: <20220607170139.19968-11-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a22822d1-6934-448b-57a0-08da48a776b0
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5787:EE_
X-Microsoft-Antispam-PRVS: <SJ0PR10MB5787D907E661753863D65E0DE3A59@SJ0PR10MB5787.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: qK+uyoOLgXLLy6TGo+oe8dNiVCNZ4kuZGdqBM86iqa8CA/bdDRYkQw+fMtYQZ4iLwglGACrwBp/WuiZc9ROS/0sn+xspkh7l0wSBxYF71aAhZeOoF00K3ru325IH5/Yci44RNlVDGmMICRnUMo0CPupvY6egtd89CjcFjhQzLR+ayL1vrt/iyRYTHUgPeXXduu1J8G+4eSd9xhat1flmE6KcuLFDi6MLckzimlpI/Q00kL8g0s8h/IkEdHNuzjqICrWVKV7EZO2oQoiNHZmUhlz8PivJj9w7d4Bm2dIlbIhTH88fhUlKu3jwrGAMJWt7pX8Q0wmboeDqbAxWxiEg+ZdeuDGWLaPF/8lvWbdJA/c+9kMFqO4+9Ca6YHqOgMIkcz9JPUI5vYSMVtHr4vlFul7UBF/g51QcyjBM9jb9wbbTBXXjcja2a6XtDNuBe8hf7+bfRSm5Bdx7Lv+RAEMchm9Owq6WOV6s+23xA1dQo9HYdgTSGiX1r5XILqlwUh714kPEH11Kob1JQnVs2jhQzpqEmFE/rHeeANmARWllzySvllHM6lY7y3LcaVyFzjROYD0W7Dq93YW+E8TPeY0bqIDZagveKpQPN8shn6k/TBRtyDhd7sCsl046II6mUOSeVoP1cc7zWqmITF2sgE5Zi4QbBP0qCFDepyUJwxcp9+QIqmPg11R8w01xUvdofRTTHyYrJt88LZj2QxS9J4Gbnw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(8936002)(8676002)(2906002)(36756003)(5660300002)(44832011)(38100700002)(38350700002)(66946007)(66476007)(66556008)(83380400001)(316002)(6666004)(86362001)(508600001)(6486002)(52116002)(6916009)(6506007)(6512007)(26005)(1076003)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gwXh7FSXgdiMCcXwppL+bkYhCo6NSLnbE6k1NUM05iaodpGUl3PPJibLTRXe?=
 =?us-ascii?Q?9E+4S7g73BjSZuGG4QRDSKuBJfrxi6E5V2qAkpuNcRyx1YN16kcSEhH23LEP?=
 =?us-ascii?Q?gcRCdxCQ8s9zS79XfvDDVwpwVWSU6A80OGPZa0mI+J58fT5O9EqzdSYNOtwY?=
 =?us-ascii?Q?MGLBR3ZP3HqNggHV0Yp0hK6gAFFSA9GwHdn3escieuji/mkP2772/j7npLjE?=
 =?us-ascii?Q?mc/G3mH9WEjk7RM/42Ljg8Pm9JW/BMv/GZGLpVlhy0kXt2o7TpjSLXAVYATq?=
 =?us-ascii?Q?uG83I03OT39ORIw+WWyUoKQqCK7HC/dUYuOql5XvrRF67tpiqCsfxeDweWqk?=
 =?us-ascii?Q?q+SRwAGIMiCWWpX55ZdQSwxLqdsw3xZqwI+MTt+00i7ZVYXwxA2kgLUggspI?=
 =?us-ascii?Q?i3wijQNwW8UZiUM0t7jxpyXph4sybbUydXo0Vx7CWzbtt1KyR1Sbw0N3xs6R?=
 =?us-ascii?Q?JETcb71JkTmuH85UiD0ck2O2RQ/PQunaltxgw7/Ruuix/2YKJzElzIo/UTGf?=
 =?us-ascii?Q?EisIaz3KvN0Xms3rSZYvsW4q6NyEnj8g3FvaoYHxp4/m17r7KXlSes7a+KO3?=
 =?us-ascii?Q?MLo6fNnRJvcqU31OGsLxGOjbguzr+CCRb4BsdTK8GJoaCmiNsQORal21iPYn?=
 =?us-ascii?Q?RIgWhS+4ZXj4LOgECUBrbEcv0COdmgpHyhLRrqsm5PHNnR/nD6SJsBZjYfQ0?=
 =?us-ascii?Q?pLXe4W4PjiUToTKy/wVm/d90BIMOhGz+KaS/Pk8QvRuJsy9txhi9Hv58vUFi?=
 =?us-ascii?Q?SR+mkqM3POWXWz6wmYb/MXysDNceG+z8KKv9+0op1bcJu7XMwQNGF8Py7Kkn?=
 =?us-ascii?Q?Y5D/mM7LNcLlRfEQkDeEgywMTdBUykk9rRgdIS/U7iTVELjKJ/K9P17EK4jW?=
 =?us-ascii?Q?7QUXfTPpjiTlWXqFfiy2BukYZW+ZhzYqbrXdJp3gtiVk15JeVFCLjNc7G0Dq?=
 =?us-ascii?Q?3/FKGQmQh1dPiaMvBaFqYrr1uvewdI6SXPauZw0F5r6L0EGIcDB4xEEDwX+g?=
 =?us-ascii?Q?/GlQPVw9YD1vR+CwEVu9xjfwYRqc406d2HuCnPcviJCTuuBj+dGlUuCK9hun?=
 =?us-ascii?Q?XVsNVcwknYXGR29ByA9Y9uSswEBqNVP9NCs/jCtolDXsaHrXQ3OA48iC6+G8?=
 =?us-ascii?Q?iDZoV7qOCvdRCRaR9Ce9ycCVamOBWTE6Cfppo+FLj8l2GGP9qd1EdlkEqVW3?=
 =?us-ascii?Q?eQrfer2v27h3fq/fyLKJ/Iah8pIDZDMc5k4g7tKaHZA+uU+1tfF5Bq5enGvo?=
 =?us-ascii?Q?PQUKWlcZ7PjFPP5OL9rNfZu4G441OgDgjRsPWVgGwMVqSjhW5MaYIYnK3FJL?=
 =?us-ascii?Q?4kpvqYa/sABLuip+YgBaOUbgsl9NrZDMjrqvxaZZ4zhTElWCmS7dF+j10tAg?=
 =?us-ascii?Q?nuagfonnrrUubGyq4gHIb3BdJmmVApOqxuqKgHf7+kllbQqJDy9aK+C1sqRT?=
 =?us-ascii?Q?iuioIkJ00r8szNq6HTwtTzQSUrhCbxPBnnaWW/J7RQoHZ0W+uXpDjCkSRIp1?=
 =?us-ascii?Q?fLjgEdT8hgvckcOI1TG7lSOq9bnWEEb/33prqOsHSJFQADnVJy0Q/3rQ0uhs?=
 =?us-ascii?Q?zb3osGIiA9fc8jVBTWX4zdWyceyNdZsZwZTXmwHlvl8m6une1KakIRigPeGz?=
 =?us-ascii?Q?bqs+LV39IbiIxwE1r2JFxGAMrGJcpKK17QipC9qmuhgWI+FXFx2lxPrzk2XJ?=
 =?us-ascii?Q?G/YklbKRE7YbQs++YJdlh3KRHJbta2LPmZjHCs5yTKmtmx4/zDJhzMcWLZQU?=
 =?us-ascii?Q?MFYOQyQsY5IANYXihY+ZyQ0xr26Ywj0=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a22822d1-6934-448b-57a0-08da48a776b0
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:11.6071 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aT6a7vPbq/Vb6+OscnBLoVISNs1jXK3eCl7Z/XQ0kamGiK9HkalGFHGDjf9j7I5Z0QxE2eMcW3oh8JtryEqvjg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5787
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 spamscore=0
 phishscore=0 mlxscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: vyJenNXzCr1C8S70tH8Rs20821F2s8yX
X-Proofpoint-ORIG-GUID: vyJenNXzCr1C8S70tH8Rs20821F2s8yX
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:26 -0000

From: Daniel Axtens <dja@axtens.net>

Fuzzing revealed some inputs that were taking a long time, potentially
forever, because they did not bail quickly upon encountering an I/O error.

Try to catch I/O errors sooner and bail out.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/jpeg.c | 86 ++++++++++++++++++++++++++++++++++--------
 1 file changed, 70 insertions(+), 16 deletions(-)

diff --git a/grub-core/video/readers/jpeg.c b/grub-core/video/readers/jpeg.c
index c47ffd651..806c56c78 100644
--- a/grub-core/video/readers/jpeg.c
+++ b/grub-core/video/readers/jpeg.c
@@ -109,9 +109,17 @@ static grub_uint8_t
 grub_jpeg_get_byte (struct grub_jpeg_data *data)
 {
   grub_uint8_t r;
+  grub_ssize_t bytes_read;
 
   r = 0;
-  grub_file_read (data->file, &r, 1);
+  bytes_read = grub_file_read (data->file, &r, 1);
+
+  if (bytes_read != 1)
+    {
+      grub_error (GRUB_ERR_BAD_FILE_TYPE,
+		  "jpeg: unexpected end of data");
+      return 0;
+    }
 
   return r;
 }
@@ -120,9 +128,17 @@ static grub_uint16_t
 grub_jpeg_get_word (struct grub_jpeg_data *data)
 {
   grub_uint16_t r;
+  grub_ssize_t bytes_read;
 
   r = 0;
-  grub_file_read (data->file, &r, sizeof (grub_uint16_t));
+  bytes_read = grub_file_read (data->file, &r, sizeof (grub_uint16_t));
+
+  if (bytes_read != sizeof (grub_uint16_t))
+    {
+      grub_error (GRUB_ERR_BAD_FILE_TYPE,
+		  "jpeg: unexpected end of data");
+      return 0;
+    }
 
   return grub_be_to_cpu16 (r);
 }
@@ -135,6 +151,11 @@ grub_jpeg_get_bit (struct grub_jpeg_data *data)
   if (data->bit_mask == 0)
     {
       data->bit_save = grub_jpeg_get_byte (data);
+      if (grub_errno != GRUB_ERR_NONE) {
+	grub_error (GRUB_ERR_BAD_FILE_TYPE,
+		    "jpeg: file read error");
+	return 0;
+      }
       if (data->bit_save == JPEG_ESC_CHAR)
 	{
 	  if (grub_jpeg_get_byte (data) != 0)
@@ -143,6 +164,11 @@ grub_jpeg_get_bit (struct grub_jpeg_data *data)
 			  "jpeg: invalid 0xFF in data stream");
 	      return 0;
 	    }
+	  if (grub_errno != GRUB_ERR_NONE)
+	    {
+	      grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: file read error");
+	      return 0;
+	    }
 	}
       data->bit_mask = 0x80;
     }
@@ -161,7 +187,7 @@ grub_jpeg_get_number (struct grub_jpeg_data *data, int num)
     return 0;
 
   msb = value = grub_jpeg_get_bit (data);
-  for (i = 1; i < num; i++)
+  for (i = 1; i < num && grub_errno == GRUB_ERR_NONE; i++)
     value = (value << 1) + (grub_jpeg_get_bit (data) != 0);
   if (!msb)
     value += 1 - (1 << num);
@@ -208,6 +234,8 @@ grub_jpeg_decode_huff_table (struct grub_jpeg_data *data)
   while (data->file->offset + sizeof (count) + 1 <= next_marker)
     {
       id = grub_jpeg_get_byte (data);
+      if (grub_errno != GRUB_ERR_NONE)
+	return grub_errno;
       ac = (id >> 4) & 1;
       id &= 0xF;
       if (id > 1)
@@ -258,6 +286,8 @@ grub_jpeg_decode_quan_table (struct grub_jpeg_data *data)
 
   next_marker = data->file->offset;
   next_marker += grub_jpeg_get_word (data);
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
 
   if (next_marker > data->file->size)
     {
@@ -269,6 +299,8 @@ grub_jpeg_decode_quan_table (struct grub_jpeg_data *data)
 	 <= next_marker)
     {
       id = grub_jpeg_get_byte (data);
+      if (grub_errno != GRUB_ERR_NONE)
+        return grub_errno;
       if (id >= 0x10)		/* Upper 4-bit is precision.  */
 	return grub_error (GRUB_ERR_BAD_FILE_TYPE,
 			   "jpeg: only 8-bit precision is supported");
@@ -300,6 +332,9 @@ grub_jpeg_decode_sof (struct grub_jpeg_data *data)
   next_marker = data->file->offset;
   next_marker += grub_jpeg_get_word (data);
 
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
+
   if (grub_jpeg_get_byte (data) != 8)
     return grub_error (GRUB_ERR_BAD_FILE_TYPE,
 		       "jpeg: only 8-bit precision is supported");
@@ -325,6 +360,8 @@ grub_jpeg_decode_sof (struct grub_jpeg_data *data)
 	return grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: invalid index");
 
       ss = grub_jpeg_get_byte (data);	/* Sampling factor.  */
+      if (grub_errno != GRUB_ERR_NONE)
+	return grub_errno;
       if (!id)
 	{
 	  grub_uint8_t vs, hs;
@@ -504,7 +541,7 @@ grub_jpeg_idct_transform (jpeg_data_unit_t du)
     }
 }
 
-static void
+static grub_err_t
 grub_jpeg_decode_du (struct grub_jpeg_data *data, int id, jpeg_data_unit_t du)
 {
   int h1, h2, qt;
@@ -519,6 +556,9 @@ grub_jpeg_decode_du (struct grub_jpeg_data *data, int id, jpeg_data_unit_t du)
   data->dc_value[id] +=
     grub_jpeg_get_number (data, grub_jpeg_get_huff_code (data, h1));
 
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
+
   du[0] = data->dc_value[id] * (int) data->quan_table[qt][0];
   pos = 1;
   while (pos < ARRAY_SIZE (data->quan_table[qt]))
@@ -533,11 +573,13 @@ grub_jpeg_decode_du (struct grub_jpeg_data *data, int id, jpeg_data_unit_t du)
       num >>= 4;
       pos += num;
 
+      if (grub_errno != GRUB_ERR_NONE)
+        return grub_errno;
+
       if (pos >= ARRAY_SIZE (jpeg_zigzag_order))
 	{
-	  grub_error (GRUB_ERR_BAD_FILE_TYPE,
-		      "jpeg: invalid position in zigzag order!?");
-	  return;
+	  return grub_error (GRUB_ERR_BAD_FILE_TYPE,
+			     "jpeg: invalid position in zigzag order!?");
 	}
 
       du[jpeg_zigzag_order[pos]] = val * (int) data->quan_table[qt][pos];
@@ -545,6 +587,7 @@ grub_jpeg_decode_du (struct grub_jpeg_data *data, int id, jpeg_data_unit_t du)
     }
 
   grub_jpeg_idct_transform (du);
+  return GRUB_ERR_NONE;
 }
 
 static void
@@ -603,7 +646,8 @@ grub_jpeg_decode_sos (struct grub_jpeg_data *data)
   data_offset += grub_jpeg_get_word (data);
 
   cc = grub_jpeg_get_byte (data);
-
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
   if (cc != 3 && cc != 1)
     return grub_error (GRUB_ERR_BAD_FILE_TYPE,
 		       "jpeg: component count must be 1 or 3");
@@ -616,7 +660,8 @@ grub_jpeg_decode_sos (struct grub_jpeg_data *data)
       id = grub_jpeg_get_byte (data) - 1;
       if ((id < 0) || (id >= 3))
 	return grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: invalid index");
-
+      if (grub_errno != GRUB_ERR_NONE)
+	return grub_errno;
       ht = grub_jpeg_get_byte (data);
       data->comp_index[id][1] = (ht >> 4);
       data->comp_index[id][2] = (ht & 0xF) + 2;
@@ -624,11 +669,14 @@ grub_jpeg_decode_sos (struct grub_jpeg_data *data)
       if ((data->comp_index[id][1] < 0) || (data->comp_index[id][1] > 3) ||
 	  (data->comp_index[id][2] < 0) || (data->comp_index[id][2] > 3))
 	return grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: invalid hufftable index");
+      if (grub_errno != GRUB_ERR_NONE)
+	return grub_errno;
     }
 
   grub_jpeg_get_byte (data);	/* Skip 3 unused bytes.  */
   grub_jpeg_get_word (data);
-
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
   if (data->file->offset != data_offset)
     return grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: extra byte in sos");
 
@@ -646,6 +694,7 @@ grub_jpeg_decode_data (struct grub_jpeg_data *data)
 {
   unsigned c1, vb, hb, nr1, nc1;
   int rst = data->dri;
+  grub_err_t err = GRUB_ERR_NONE;
 
   vb = 8 << data->log_vs;
   hb = 8 << data->log_hs;
@@ -666,17 +715,22 @@ grub_jpeg_decode_data (struct grub_jpeg_data *data)
 
 	for (r2 = 0; r2 < (1U << data->log_vs); r2++)
 	  for (c2 = 0; c2 < (1U << data->log_hs); c2++)
-	    grub_jpeg_decode_du (data, 0, data->ydu[r2 * 2 + c2]);
+            {
+              err = grub_jpeg_decode_du (data, 0, data->ydu[r2 * 2 + c2]);
+              if (err != GRUB_ERR_NONE)
+                return err;
+            }
 
 	if (data->color_components >= 3)
 	  {
-	    grub_jpeg_decode_du (data, 1, data->cbdu);
-	    grub_jpeg_decode_du (data, 2, data->crdu);
+	    err = grub_jpeg_decode_du (data, 1, data->cbdu);
+	    if (err != GRUB_ERR_NONE)
+	      return err;
+	    err = grub_jpeg_decode_du (data, 2, data->crdu);
+	    if (err != GRUB_ERR_NONE)
+	      return err;
 	  }
 
-	if (grub_errno)
-	  return grub_errno;
-
 	nr2 = (data->r1 == nr1 - 1) ? (data->image_height - data->r1 * vb) : vb;
 	nc2 = (c1 == nc1 - 1) ? (data->image_width - c1 * hb) : hb;
 
-- 
2.11.0


