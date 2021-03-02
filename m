Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PY-0007Au-Ik
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34996)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PU-0006zV-KW
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:16 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57718)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PD-0000On-TM
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:16 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxbn9180644
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=uQMo8yw5v1XEc3GJfh4Vt6azu/nYp8bx6oAL1SvdIPM=;
 b=yD3kPLjBvLDXTQB4zam+1WS3xPQbJV3vKi3L7acCIQrkxxJ90AOIRxmSqsjOEx0h+EcD
 2t5AAih75oGRvgnFIya7CTE3UJIrnly2WRmRir1YoLYDXpwQsm2OqrNVwhXUwQQt0EuW
 roRE1g2i5D5ZkpqYne/0hR7n4kVb28wuhKyDgcQhUgkqUB1nsangL8zJcvCtrt7L6Mfp
 1kULHjgnhseloplH2Oivi0k8gCXTerW1t6kauiDLwga+U/3lNTt+fXqw/TyolQjgEobm
 kCoF6/YRDe6Yseev3nJypMGCZj3N1PNSp/o1PeKhXQjrB76h0ioAyl0gtgfU3M6PKij9 tQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21uy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:46 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I53Ce150837
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:45 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2108.outbound.protection.outlook.com [104.47.58.108])
 by aserp3030.oracle.com with ESMTP id 36yynpgrgr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=L+NZ0uY+ixbzJaswSxwEnNltLBCOPYYk+qD0YscT6VPib0fU1XXypLIBzOhMPkktkOhQ84OQOESvy3X6o3zaF6gYv77Liz0RP0yC73PCqumD8UpcxW61/6NP6mpSLODx8CFBKmUs4Venl1+NEHX44qA4pttST/GYiwMfiwHzC8G/Q7DFaCZiEDWUEk8zwItiM3YEssRWQWa+xJ0MTdVTCvFaRqeVj3P8nrhJk0GheK/YY/6+xEyoVnsxXsXKldg906vhZ/ilZw6BTVcEHLwf9EKpczFIAC9UcKEwqiGJWEq3Q4AEnvXqC1dEu9McX+N7xPc/G7jy0vblgr1XE/KtOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uQMo8yw5v1XEc3GJfh4Vt6azu/nYp8bx6oAL1SvdIPM=;
 b=n2jJvH89fV3paYRuuN4SaRdWqwkY9S4sgz05+vgGq75a81ZOsXtesbyJaFkbM9Zssbzm3LA/KuT5h104JyRo6v9Jph3GI6LuiA39Bk1l+3uDtpfbq14fTjocZaKu6jin625pI+pPDV7051LPV7ZfOfHYfH6VxdtjYzINqCVClMzcO32ZlPD3ke/thbh02EsLaVO9A+CQW+7aYZD2oLGRNuBfhBA9ee5+ztTBvVwWz0RcBECtWNa//IGNgnDjoLUNCkNZ84BOw8oy4/Ooa6Fi1kCNasYcM8GHzkHuk380RUH19wcSUIm7PwjO0b2Mdg4NjsCjDfOPgPponFqmSSsjkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uQMo8yw5v1XEc3GJfh4Vt6azu/nYp8bx6oAL1SvdIPM=;
 b=LvotJThyUMAXOFhUsr4KuSTht/L+hIFcFjrZXWTVZhXeqExcyofSQ9/Bm5iWPVtaGIDVI7GvLJut3J4NZkkDjd1G8NbdrJoZ6dPttaTm2MwMmJN5Q+9S/u1qOiad3V6CsnJNmurB21du3VHm3AqTVctjkRHlFbNAfRDPitw8A2k=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1380.namprd10.prod.outlook.com
 (2603:10b6:404:45::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:05:43 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:43 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 113/117] kern/misc: Add STRING type for internal
 printf() format handling
Date: Tue,  2 Mar 2021 19:02:00 +0100
Message-Id: <20210302180204.23887-113-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:17 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: cbd0be8c-2bf6-4c40-2be0-08d8dda598d2
X-MS-TrafficTypeDiagnostic: BN6PR10MB1380:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB138073945BE5B3FE74FF7475E3999@BN6PR10MB1380.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:580;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: +yxR5XC9XBoHogi3JC3D9CkN7leY/GQvCHHaGbjQ76HEPowOPyOtK8djPrbT5pI72iv63VWejZEfs89Jk7QTzfwxr33Iau9Lqr2rHJ4+M0SyvShaOevUP9mMZrqHsBgRreZAR3PnHRROARZEuO3Xq1+Zg5OA1LtHfdHA6E1mkLDNKw1v8em5w7UHzv7e6bFCYkp9piQ2jJCBayk9R8CW5X5SDaIack2cwoIFPXPMJgYr7K3S6B9xdgDKZQ/wcbAy5RrwX5ju9Wh9uLgyGgHpQRjfPA2PrnpSdyZIsZ9TezppcjXfd3G5YfK/YSaiFCtQD5epuCMjwrCr1m2kVfeGn4Tea9vM3cHkrzlRAMRTWnxCzgB8rmzaa8Ds5a504LS0+U33nE4smSs7lJnIshx2kuqY2SLlcnDWeLyBSXay2wlptbRJmpxEMBmU1MCUUCWUDO5lv+v3ZFarWr0tmSnM0ky3lT2HxyAVbXj2ZDMHjrc0HupdlULdjYYpiC1E9MMk8teLlaGKBMLgJZxEh9FmfA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(136003)(39860400002)(366004)(956004)(6486002)(6666004)(2616005)(16526019)(86362001)(6512007)(186003)(83380400001)(6506007)(26005)(52116002)(44832011)(478600001)(6916009)(316002)(8676002)(66946007)(36756003)(1076003)(5660300002)(66556008)(66476007)(8936002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?VHRMPnwxlrGf8CKelKpV3PV8EnrfKqwD3aeZYcTcfryMblUwTgGbcau1EgB/?=
 =?us-ascii?Q?4PeXobVcjrh/fOdyoTSt21HTuXtSYXXG6bc3j0/5XKLz1jIxEqd2zzFxz+1R?=
 =?us-ascii?Q?LUt2/9NyxTLogS33tprEr3Nojcg8sKks/IaSu3c/Tl8Oy9eHa/ixoPnA8ENj?=
 =?us-ascii?Q?Oue1klII6qdISlaGc0Kq25fucOhuRppsdRXu56ocOBbO2ORRik/wfx5fqM2n?=
 =?us-ascii?Q?J+ax1xzQXdSYRjT2ZN1rs6jC1bD7vTFqHKzazKq5nsDoxzHQXJdAWPykmDh3?=
 =?us-ascii?Q?ogyzdH212Qnzi4fnCIlNwrrYVBG9KMvBjqszMK0q6H2pBDYkuucjjDUkfEfB?=
 =?us-ascii?Q?34QRwtZhfjg5UoPjLkyQpGv0gv+fkiZsmaPluUFW1/gPm+EyN/8tx/HHSIJv?=
 =?us-ascii?Q?kDgt0jBAX778SePo/JvaMGkKAKZlGv+lT4UwKlCNJq7tgcce6Pvys0o42zc1?=
 =?us-ascii?Q?CHmKULkjl0ejqz3uciZ5swfsOi8/FcMobQTyqw04gYksfUVjUoSDnz7HTx9K?=
 =?us-ascii?Q?EX9jgE6PRkbNm88OeDE5FyezZAQcxTZdf4t71Ue4dqKib5ZkAX61cU5ma+05?=
 =?us-ascii?Q?vbNxBJqx9jHNxWBfjWX9Bo90dkYBEAmQAy8zXJKE7rQNmSBpTAFneY9FMaQ7?=
 =?us-ascii?Q?UQ+0Z2VFTpsPHSeyezIIK/zs+mnn9Rvml14MWxGTggQ9t2sD+yF1QfE6uT4w?=
 =?us-ascii?Q?f+esycksLuALO2b9eF8A0i+jikm2+X4oXdScxir+f1/dCA3WQX7x3FDroJ5C?=
 =?us-ascii?Q?tKtmCSkJsL9PAFUz4HLSF7L2/tdjffQy/KhD6f/O1sawIHAGv6PUjuElcUhD?=
 =?us-ascii?Q?nUfRkaAOTeJrkND49iLvBDSIxDWmmac/1tec7yMfWeykLeHg1RxtF0VSDBW2?=
 =?us-ascii?Q?8s9pACvs50uXaLxzJzEBPASAMyB4wld++HQsn+f+VWMboweAivBv6oszSi6N?=
 =?us-ascii?Q?DEAgit1TEmqowBa8fSIns3yolHesVeSTNwnN6EgqFNdZ1Lh4YBiLi3gQjVyI?=
 =?us-ascii?Q?uoelgqeYGX7fCgyaBXtHKfEtD4lzLgeGSs9GnRYAZTNKhhIFxT5KzzHbCALp?=
 =?us-ascii?Q?Xzq+nDDeSxbwqKhurJWJ0XmyBPWqCj7cadeEbR2QE0Ez21/go5Z+lInuY7Rk?=
 =?us-ascii?Q?wF2xx1OKf43PSjGANllMrBW6MmRa9Q6moMTGIidT6LGuIySj/fht3FawhU8G?=
 =?us-ascii?Q?yMSXQ3JedbZMw3LcNgy3dmvcHlIQY3rAkwEN97/VXjon9cmilb7DYhyL4ikb?=
 =?us-ascii?Q?hNv7KjFjptfLwltwRzDoeElqXUF3Tm4kunHubTWlTQpPfeM+LiHH/9RkFBxT?=
 =?us-ascii?Q?fy7qpL0Mx4v59Rhltfc1fdnB?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cbd0be8c-2bf6-4c40-2be0-08d8dda598d2
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:17.7297 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +J8OLPac69snrp9HyzTRkLJAGwmLcCgcikAoc0X+L18FASVvbrHSHg3VEJHXYNBsEl3AaGCiDGmr2vkkO/I6bA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1380
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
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
X-List-Received-Date: Tue, 02 Mar 2021 18:06:17 -0000

From: Thomas Frauendorfer | Miray Software <tf@miray.de>

Set printf() argument type for "%s" to new type STRING. This is in
preparation for a follow up patch to compare a printf() format string
against an expected printf() format string.

For "%s" the corresponding printf() argument is dereferenced as pointer
while all other argument types are defined as integer value. However,
when validating a printf() format it is necessary to differentiate "%s"
from "%p" and other integers. So, let's do that.

Signed-off-by: Thomas Frauendorfer | Miray Software <tf@miray.de>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/misc.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
index c58857ca2..074728b2b 100644
--- a/grub-core/kern/misc.c
+++ b/grub-core/kern/misc.c
@@ -33,7 +33,8 @@ union printf_arg
   enum
     {
       INT, LONG, LONGLONG,
-      UNSIGNED_INT = 3, UNSIGNED_LONG, UNSIGNED_LONGLONG
+      UNSIGNED_INT = 3, UNSIGNED_LONG, UNSIGNED_LONGLONG,
+      STRING
     } type;
   long long ll;
 };
@@ -791,12 +792,14 @@ parse_printf_arg_fmt (const char *fmt0, struct printf_args *args)
 	  args->ptr[curn].type = INT + longfmt;
 	  break;
 	case 'p':
-	case 's':
 	  if (sizeof (void *) == sizeof (long long))
 	    args->ptr[curn].type = UNSIGNED_LONGLONG;
 	  else
 	    args->ptr[curn].type = UNSIGNED_INT;
 	  break;
+	case 's':
+	  args->ptr[curn].type = STRING;
+	  break;
 	case 'C':
 	case 'c':
 	  args->ptr[curn].type = INT;
@@ -831,6 +834,12 @@ parse_printf_args (const char *fmt0, struct printf_args *args, va_list args_in)
       case UNSIGNED_LONGLONG:
 	args->ptr[n].ll = va_arg (args_in, long long);
 	break;
+      case STRING:
+	if (sizeof (void *) == sizeof (long long))
+	  args->ptr[n].ll = va_arg (args_in, long long);
+	else
+	  args->ptr[n].ll = va_arg (args_in, unsigned int);
+	break;
       }
 }
 
-- 
2.11.0


