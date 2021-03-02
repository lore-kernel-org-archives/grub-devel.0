Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Nh-0004el-Mm
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33818)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Nf-0004Xo-8l
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:23 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:56338)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NV-00007t-DA
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:23 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0HpA181631
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=UrUW4w/L1Cn19PXxT9j8Vd6e8nRGcVtm2ZjvXAPRwVo=;
 b=QX7giZhGxe8hadj48jSE8kLTKgB+FzeD+MJ5gFvoyQo8E9veAaVgErx+TYULYWhav5Qs
 uL4u1+0M0cA6bEBZ3TSX1tYSi7SpJ8xvn52BESy3jkhpFzR1bHhFTtScbZChpfFXTs49
 iIRLXaPYBKMUT3HxGonaW4aRIdiDfzkgoC8Q7l+fm683TvxHWvp2Rw6hx7bUl2iK1Txj
 vUIehRhzxApsurfpEegw8hsJ9FGJQKXDusTYMIKG5XuOaupvkYHEaJev9t2jFV4uRft2
 7UZz2bPcXvgeY5+9ys9quYosWWsJd3tcOcTajj4DmC/PCR0GAz/ory4pm/TBWoHnqmwO GQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 371hhc21qd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:11 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0XUn067511
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:10 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2056.outbound.protection.outlook.com [104.47.38.56])
 by userp3020.oracle.com with ESMTP id 36yyuscdwv-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=H3nZtfI1FJK9SFsJ7MrOJS+c7ByLq5cuC4gP0rjZxq/Or+4jMmZQx2g6ndfEr/piLGGLHQ7HcCgFwNxcSafyFmVzvLJu25xgYtTOC6R3xktw3mZu1434FftUHNzKwOECJhqauzhE80XUptNCwhTcGfq8j3LdufhfIOI9WwpDlArB7t7haWRMOrvbSOrCPED6EN0Tx87VKU5KUUhjQxec2N7s0hE/kfQFpzrIpaFQtR56Izy9y0V2b51VZ165UdGsqmo1utv5ibEIU3537tRBSvg3WaJSu8AVDe8+He3BUJneJa8V8+FZvL6DYe/n9Fgbv3H9A+hQzsEfcNY230g/Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UrUW4w/L1Cn19PXxT9j8Vd6e8nRGcVtm2ZjvXAPRwVo=;
 b=FRNhachYqjP7fYmugjD2gnutn9SAD30ArJxMDtvB6GRkdxB5WvoW4cJfGl8m+NSIWxrCv8TDhJtLWBDtMgI15JPkqNVG/mnI8HPjsrvKtOSmCu+h0dk22Zf/Vja1I3b6nGaGqnrofhMm60vG/6zyRDzw/r0UB3HKuLa/azin8T10aTfnRWYGkPyFdWvybVkFPOmj1fqRJR+AiqyM7uEXWBZDExDlWPYB3xhTaoanBESHa2ZoMqKIMM6ADWIEL9zsF3Qg3upFhqNV2Moqrby+icZ3GMp05w/iHTs5LmiGUnEk7uj6Gb2PAxAxocGeIv67pCZms9BJeJgpiscRl1UzHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UrUW4w/L1Cn19PXxT9j8Vd6e8nRGcVtm2ZjvXAPRwVo=;
 b=I7YnsbMOQxn+2dhxoH/S/ka4B86cOfcVQSdYJex0IYFzm+c+Y0FAu4kh3L7vpWfhwooHVEYbzRAZ1S+q0xVDilBpL+OZ/LxdYT+s3+zOXBzkk4EIfZGRheDdj5MACN7jDWqceQyorpIcVNJ1mDj6SMrqmtBjHUpPHxV9gY4KWNw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1937.namprd10.prod.outlook.com
 (2603:10b6:404:102::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:09 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:09 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 067/117] video/readers/jpeg: Catch files with
 unsupported quantization or Huffman tables
Date: Tue,  2 Mar 2021 19:01:14 +0100
Message-Id: <20210302180204.23887-67-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:36 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f949800c-9282-4537-c6b3-08d8dda580ac
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1937A5395E7490F0CE39A717E3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5516;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: lTu8s+qW7c6O8MUrAaqz4LzYjqDTQHoO1Ll5jGNiTCHdC8pRctTUaBtcnps/No2bPoh2+OYgWFLQepwFWccjTooDP2fGB6KJ8OaUvBrZOjOxPv+vFIldH6xYfEhMLSWJvV/LZcE2UoGr4F6PgxHeQrmaX+26V4LUQE2I2tjeWv7QqT9grm4V7X4Cu+RKDwj+0feOxwyIOD1nWbg/kOyWPoVzctzFH1L9LpybJiM1xONnV4PEtpy7Gf36lTOTYAa7YT/gIgP26EIAidlXFzNEPnEIZVGKJ3yWHFM0yLd4OpPFqoR2BGTy5MPquUv7XdPUFqu7SxDU39xo5WgaiNLcpS9Q87xeJ3kTNs5gnlZ4ZIquTPedE7gv7h4V2DuhwjY7LuemvuPhIcvZvq92EOnuEc+jdsO4f0TjUkVH45YRF1xeAo+OaB+4LYGIWTNWdQ2ux57VCtupVrpRF8E96NYBjmPYRDJcXObV4HqFF9GzgmEm+zTK0/lPzLMjL7CmYQTc3XW50dF+zjTMn4VHFwzsLw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?HuKFp+keH62lYi03mAbVchctoWNjTn4U7frgemXM7Rm7LgaW9CHIMn15LKK9?=
 =?us-ascii?Q?Fmwp7eCXbnWJ701hFrXpxFXbiqWPfppNIcY7HKXwhDjBlMZknAq4XTcUHKSQ?=
 =?us-ascii?Q?C8xWQweo0LRSi9cd6M9AG0fmu/VmWVhp5AsLgFYNrDkn2XboHL+yC2GdoiXk?=
 =?us-ascii?Q?a+oeC6tB8cHZTy75LM4rMhj0dCCPohJkRgMGpIB6sY5vAvkoJUsOXsSFIaPu?=
 =?us-ascii?Q?rM2cOsf3d+rzd+3WmSQ9eziGsKuRL0NamxtWXIs11JjPqTYNafV4c4epbFrg?=
 =?us-ascii?Q?OTylD1ymWgLPsY2YV219e1AZKLY7iPer6DezEtMo8FR5OwmC+l5tXTjIAuFg?=
 =?us-ascii?Q?C2G58MZOlxowm4qyEX7Ks7HbCQzg4ZF5G9jych6HWUUyNFvnE/iKJQZ1MwzW?=
 =?us-ascii?Q?XKZNxiGywrtreMSwTk4ncHfQ3GlRn07BViDV+SPjK2bcCsW0mdvdNEmH1lLy?=
 =?us-ascii?Q?h5jNVmvFMBGHPbS50U+t3GpKCxvPr70p8170RluZvQIJuFq5//bvUQED0Z8+?=
 =?us-ascii?Q?13YdccVacwbk8zelMsdpZBwKxzmwGsHxZecJADhvZ95jqEkzOOhYiVj7gRXT?=
 =?us-ascii?Q?D6OnjMp30MFU0VR9j5qCJ6Eyr8QdUBok16MneDQn8pl+C0B7PfQe+9b28nme?=
 =?us-ascii?Q?81ehsq8Ew8Z1XICpyLovR2q94J9mV8v1lMgMhYZcP2I0aaUbhuWNvXeTBoa4?=
 =?us-ascii?Q?hM9g10Vh1Ct43CLn98fDFnRaA13Q2gq3RIy8eYa6YY3kc5/yLzsNXgFB6hEV?=
 =?us-ascii?Q?BApUnrjvxaa1jkSumj2XFT8TmRrZ9TfeiV6SAbTRmfBVbzS8HQs29FGcq5Wp?=
 =?us-ascii?Q?zbrSFmC1zJYYBsAzwck/589J61EWvS05bL1yoLsm5+yufn8DHdBYiPVJ77Zt?=
 =?us-ascii?Q?A526jP/uLlvTJM+lfP4n9Spn7a1ae3eipQTOrVXJpplmqh35vzpiPKX/StXN?=
 =?us-ascii?Q?9st6fwIqR+LzLs95CKxWJKezoO4aQZTdVHy4Rgyq9JK4zzmg9YUUcBQq9tT0?=
 =?us-ascii?Q?1hKpNiK0qAp/7n/w3vb8uj6Lqkdl+tCRymJrddNclboNGdIzZIWOAWJbE5Zv?=
 =?us-ascii?Q?7Bhv2TD/R7A53QYIBBqZ4qvpqlNVkrSg9d83B5XqAQdo/KvuT1vI6gUCYx4h?=
 =?us-ascii?Q?cLuwmXq/GCv8cbIN+9ceMo9sgpbnvcIg0MJZgna4WDqExMI1/dkpC18ggtrI?=
 =?us-ascii?Q?sBnLFevqpY+q4AQSTqG+NcqKEcTmwZ6Ge53edpzZqmi9lTDUQYe5cF5d6uHO?=
 =?us-ascii?Q?5KoO4lgTVKhv91jovHQ3r+1rZuh8ZzSIL8dAd5ZYWTMXm/GqyO4aq0s96vnD?=
 =?us-ascii?Q?5u/oqyVnxMNohNZ94I95L07W?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f949800c-9282-4537-c6b3-08d8dda580ac
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:37.2143 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gkAjzfLxQ6IxoSq5MK1sFgj3wO/3ZLqntRPDkzBlmZ48TIRyoUsoQ1L+aEe1XtOzK5Ki3yk39NI2Wm+jJNi1Pg==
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1015
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:23 -0000

From: Daniel Axtens <dja@axtens.net>

Our decoder only supports 2 quantization tables. If a file asks for
a quantization table with index > 1, reject it.

Similarly, our decoder only supports 4 Huffman tables. If a file asks
for a Huffman table with index > 3, reject it.

This fixes some out of bounds reads. It's not clear what degree of control
over subsequent execution could be gained by someone who can carefully
set up the contents of memory before loading an invalid JPEG file.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/jpeg.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/grub-core/video/readers/jpeg.c b/grub-core/video/readers/jpeg.c
index 0b6ce3cee..23f919aa0 100644
--- a/grub-core/video/readers/jpeg.c
+++ b/grub-core/video/readers/jpeg.c
@@ -333,7 +333,11 @@ grub_jpeg_decode_sof (struct grub_jpeg_data *data)
       else if (ss != JPEG_SAMPLING_1x1)
 	return grub_error (GRUB_ERR_BAD_FILE_TYPE,
 			   "jpeg: sampling method not supported");
+
       data->comp_index[id][0] = grub_jpeg_get_byte (data);
+      if (data->comp_index[id][0] > 1)
+	return grub_error (GRUB_ERR_BAD_FILE_TYPE,
+			   "jpeg: too many quantization tables");
     }
 
   if (data->file->offset != next_marker)
@@ -602,6 +606,10 @@ grub_jpeg_decode_sos (struct grub_jpeg_data *data)
       ht = grub_jpeg_get_byte (data);
       data->comp_index[id][1] = (ht >> 4);
       data->comp_index[id][2] = (ht & 0xF) + 2;
+
+      if ((data->comp_index[id][1] < 0) || (data->comp_index[id][1] > 3) ||
+	  (data->comp_index[id][2] < 0) || (data->comp_index[id][2] > 3))
+	return grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: invalid hufftable index");
     }
 
   grub_jpeg_get_byte (data);	/* Skip 3 unused bytes.  */
-- 
2.11.0


