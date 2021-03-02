Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Np-00050a-Rd
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33932)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9No-0004xa-KH
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:32 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53742)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ni-000082-Jl
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:32 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxwR3041853
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=xfJMgdpu3E4EBo9NdFJSqI3P9VgyZhOwO2aE4IpuW4Y=;
 b=xyEbJblSL5otMmFb5z907VFANG9AcWTt3le+mTs2F6Fe5SpNdjkn2CGwRFvJOfdTT1G2
 S+alzgPOXwGdeBsPEmcjHSHktY6f3xR8PPRoOcttaEitVxlgZsl4hYqjmEz997UkzIXl
 asy4vj+si8z484YrGCCMw5CZz88NmB6ESxpp4fb84WHoQcSWMrkWIt+gN2/If2cBJ8Id
 yc8pWZbNn5kfx8jsea/81oXQcZdge89ljR27ZNJxXZekoWfD6Yk37yZ+LfU+hLHlREdG
 oXEOdYY4WfpxZpnI1JHz4f2ZqLNNfAhKYVand1CYwlDXgClZ6StJeNSXzOCYdhp7pfOA dw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r0x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:12 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0XUo067511
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:11 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2056.outbound.protection.outlook.com [104.47.38.56])
 by userp3020.oracle.com with ESMTP id 36yyuscdwv-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Kc+CE27iyiQcAQmIoW4VCduiKL55Rg4FP5yt08Q0OVS1E2qGTT/qxyifPS2pUpt5+fP1hhpDFLxsgyRYqkW3Wx9G2ESNv3avlqFKNn0z/nSLElcCH7J/9C9PQVzbuVNbAqJu51usIoxrLdbYepwTKtAVNPaIRBUz84eYjtv7hSdndTpPw9pULSQvqQwmepU31jfbnB9q0bL2QTL3jDtt1An2WL3TJeQzYtT/Q5WZn1ABY63XqYxmvMn/r88wKR6LvM/ZcmB8KIfQLtZ7+Lt1vArBzsNgVXoMVcwyBDhpOlnt9RuFIpE8TLRTIyukmiz2OsRlfRrYgU1YM97eKGUYvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xfJMgdpu3E4EBo9NdFJSqI3P9VgyZhOwO2aE4IpuW4Y=;
 b=lN/Pr03MY+czIlHWHGOXXvDOKzaUXzKjiGeYV6JTH+vqFgDH2AT0A2gaENmZR641eG8JousPrsAyrjqtlkB6dd4VkYxnqGUPjNEiM+fXXfv4NqHzFLM3g76sonAd+JdLGBPienD9u2FI/6FGccBMc7LCW+hKVmIErNR3aFaxUf77Lc4i6NkCBw8yqqXUCQuB3PzTwxXdPf6Fhp+nRCOnflZcZAMigNj1WdPOIiFTl/cz5lEJZSq6rSfTa7qc969UdP3PbLoElFpjPU/IVzvAZhbVeaylrSLkmba3ZC6x2ZKfPE9qhwYsyj7MoMZd41negjoEMVesmB/qOtTuciOybg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xfJMgdpu3E4EBo9NdFJSqI3P9VgyZhOwO2aE4IpuW4Y=;
 b=I02tnqsUAMK4i5/SmNGsnU1ccuzIrMlDzWcGCqycrTTFmVtMrx//yl5WSzYHHhHjH09onVBjbqk+9Ry1vSmrdiF40EHuChe5Gcx6LguGncQ1NMARVMCh4VBa2r5v7R9yuqFS606JLXMgbZYyPA+rZtNL5Bmlji4h5xMl4SxFwRw=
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
Subject: [SECURITY PATCH 068/117] video/readers/jpeg: Catch OOB reads/writes
 in grub_jpeg_decode_du()
Date: Tue,  2 Mar 2021 19:01:15 +0100
Message-Id: <20210302180204.23887-68-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:37 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ebf1b331-f437-465a-6726-08d8dda58125
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB193774BF7ED287EF74A8EE4DE3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5797;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Ohu3UujBhBUcrJ/IjNnwKlYaCsRQPXFlqHVZASnfZ4EXhiFyMcxFoH9/pmQ5sZKj5usNOhAe0XRV8MNT2ZIwa5YqEfqnBbaJ6KN+EhGfNTgP53NFbFYWgbvcJ/GDOX3XG2FKUjYRSzLbxknbk75goNoKJRr5O/jtnB9o8bs2QGd57PUChSSSTCV5w91bmehnQx2iW51enLeFHsfsIaybIonP8irQSGFa6J9uDiBMZaIfqNygmfVY1BVXxDpbgCk7QNd53AQa1lyJSGHeAS4qu7Ioe2F2iT9ed5Dl6TijqK8xEF7f2cZQE/BkxX2lr6/m5t3nsA8xoxt+5bItbbIMGVZwbcevxrSDgty3HxHESYVfbkRrZ7hBXEKZwf5VAuId14j28sFaQwo8KHznJ5xwCN6d12QwlGkxNJuc8z+csP7NqpBBa98bF2A+tvXuL2idJVDQqy80ytgezmBVVmVM0UBfZQVYqHouXmZoXNK/FzwJ/wyh8s58p3kWAYosRU09BMmXVMt0kR2/6b0i4djYSg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(83380400001)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?SHcMcFxX+f3C8yT6S+g2oJKfuGHGJT3ySE9rpWu7tktj8g2s2RBna0mvJ1lL?=
 =?us-ascii?Q?YqAc0OhzLqzkjBhVMmtSOQiHkYYQi2ZWEHNQDjqSJjOfMlRu5zt75yQEqQw5?=
 =?us-ascii?Q?EEa5bh9zpa6LobClxSU2QIRkp62yAjwZzZIyjdinAlmM0PYcAlFj8MdFo3Nq?=
 =?us-ascii?Q?B/Ev6TZe7gORd/m71RS2fdrRDK6VX2hoxezZ6XwvQ+C7djoe8S6QW7hh2byF?=
 =?us-ascii?Q?rIJSpkwhR5aZtbJrQ8caZGdrXeM2gg49r1tgFMLOiHwjtnzj6hFJcTqqLxPI?=
 =?us-ascii?Q?xQLW1ceT1qc75wc+jyxNHRabf5+b+RIXCBknC/AUVoAifdBBGjMXMG1jO+Ht?=
 =?us-ascii?Q?QdfKT74Mtlz65bzCcGiNd13n9vGYin4zwqlXC9PxluwzD60phnYIrzgX/J2w?=
 =?us-ascii?Q?y5EdojEylVD2/c1PujAMm+KGY6Dg29sd6eox+44aZZfBIIC+qP0000yJu0ta?=
 =?us-ascii?Q?TnbMfDmXma7Ejg41IJSTN7EGaKA5Msz/scgGowTyFMERXpmankT6JJ6bICaS?=
 =?us-ascii?Q?SXt5fSBdymOVmXyiAbVDuqm0EuLG//JAL1JZSwbXAah8/6ZM+3TCXY9QfaXq?=
 =?us-ascii?Q?TlI63gH+Anb0Q0ictoCznZ32Mh8slLKHWpfLxE3wnl9HWWD4rCUrTZ7iRzb1?=
 =?us-ascii?Q?OrW6ZEXkYHNiumfA+7qDYRoIngHtZy/HByzmLJ76Xpf0FRAheD5qx9UZI490?=
 =?us-ascii?Q?rMaJAUniamGso/8Q5lbe+P9tBExT7Ad8pCvFLE15H01BmzSTgT84fPqayR+C?=
 =?us-ascii?Q?3ltFF/wjtvHtYORXGffRH5sUzprbjilyBnsgOJL0ByYaHAw+1MLbPwekXVAE?=
 =?us-ascii?Q?tjJmy/9WE5zrSVfayLLhxkZskjrbMY/nKWxFC4ro0va7uSkc1z0iuf+ujvGi?=
 =?us-ascii?Q?3u+RpOakAycK0V4UNo/PZcd9UEQ092EAxJLuwy51J3yomuEnIkJXS7kgm74L?=
 =?us-ascii?Q?RzZ2Q6QGvnZ3MWn1PQYXzXh98gCddKDZL4Vtdi6hZQxriz9/WLmR0nFT97rT?=
 =?us-ascii?Q?7tSkPL/wrsrcEwej4nGewi3v8R4nOgZ03hWNPxbqH5lf5axxChKdV8T2lv7W?=
 =?us-ascii?Q?/pLIm7eo5B0juLiVUFuNWboilUnpNzi35nEUyFy09rfs+fZe1C1s3IM8wNJo?=
 =?us-ascii?Q?6qqmw20LrA65EqusEPNTcgwoPp62xfbS0fYl50shRB1DX/5MSKkiMxuaFq3w?=
 =?us-ascii?Q?tAP4UYSQY1HPNvBBrq4b3OIUDBh4Nw/CAbfJbjBDLVLYKXb97k/b0HQGfMvA?=
 =?us-ascii?Q?/YqXnkG5s1y+sXeo/jC7Yxteici70lnVN1MTLpnDoiRyUADsnDi+5z9J9s3Z?=
 =?us-ascii?Q?p8A0KMqi2kuRehiVhi0Ypvd3?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ebf1b331-f437-465a-6726-08d8dda58125
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:38.1168 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZSqSLStIUIcjj8sddGfidlRDY64y0omvUQR9CPziYQ1rNjrZ3zK40uEXOPIPak481MJr2Fs8trSPF7AxFpqqYA==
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
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, BIGNUM_EMAILS=1,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:33 -0000

From: Daniel Axtens <dja@axtens.net>

The key line is:

  du[jpeg_zigzag_order[pos]] = val * (int) data->quan_table[qt][pos];

jpeg_zigzag_order is grub_uint8_t[64].

I don't understand JPEG decoders quite well enough to explain what's
going on here. However, I observe sometimes pos=64, which leads to an
OOB read of the jpeg_zigzag_order global then an OOB write to du.
That leads to various unpleasant memory corruption conditions.

Catch where pos >= ARRAY_SIZE(jpeg_zigzag_order) and bail.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/jpeg.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/grub-core/video/readers/jpeg.c b/grub-core/video/readers/jpeg.c
index 23f919aa0..e5148120f 100644
--- a/grub-core/video/readers/jpeg.c
+++ b/grub-core/video/readers/jpeg.c
@@ -526,6 +526,14 @@ grub_jpeg_decode_du (struct grub_jpeg_data *data, int id, jpeg_data_unit_t du)
       val = grub_jpeg_get_number (data, num & 0xF);
       num >>= 4;
       pos += num;
+
+      if (pos >= ARRAY_SIZE (jpeg_zigzag_order))
+	{
+	  grub_error (GRUB_ERR_BAD_FILE_TYPE,
+		      "jpeg: invalid position in zigzag order!?");
+	  return;
+	}
+
       du[jpeg_zigzag_order[pos]] = val * (int) data->quan_table[qt][pos];
       pos++;
     }
-- 
2.11.0


