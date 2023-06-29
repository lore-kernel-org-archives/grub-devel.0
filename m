Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEvz6-0002KI-Hm
	for mharc-grub-devel@gnu.org; Thu, 29 Jun 2023 14:03:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qEvyw-0002If-LW
 for grub-devel@gnu.org; Thu, 29 Jun 2023 14:03:04 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qEvyp-0006IC-RK
 for grub-devel@gnu.org; Thu, 29 Jun 2023 14:02:58 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 35TH44ND017548; Thu, 29 Jun 2023 18:02:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2023-03-30;
 bh=3pVc9IvoYSP7+x0nEowgPdKxw0a8tPthU5YYQ835GIw=;
 b=gAa1M4onQzNBHkWgw/iAiu6YmSOQJL0IHcy1qu5Y+U7U5hg3AY748agh3Fx65X7aPyeZ
 RtFgWooVgdcSq85R5m6Zl/Wa298nZnSPRZztfQhGMUqnowq2y4uZqNrwPyRukRLv9yuX
 PilwvjDo6s9IgGYeGkZ5Or5Zu0OP+rlVSthkFeZUzM8DXcOM4wPcdWxgVC19lWjM2v0q
 8dcR/jvoC45WdUyf5kF/SQrAOqox4F06xnRJxB1XgvQnVV3zc1r5J7wfVpGpHVsdZF5l
 l+RM5en5VWZbPPSpefkHuYIvzrL5rHy8VU2D20/VHZBtS3zqM1Y81seRwd3FsMZ5PEXA kQ== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3rdrhcwkb4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 29 Jun 2023 18:02:48 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 35THna01008685; Thu, 29 Jun 2023 18:02:47 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2176.outbound.protection.outlook.com [104.47.57.176])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3rdpx7qxv3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 29 Jun 2023 18:02:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AKifyBhgNnS46txV8yK9A5qyHoQBg7r1wyhiiJSVfzT6j6rgAklYawXOONqApCaHZcp67am6+PuwXsphxo49rPYYQO1dS9D62CDvTclxxtAv+L8QfykqgdaH4xd/1C28Dto0RdRrV0GkyT7X+EYVNDj9jRL70raoiiZ85tXgstxvn2vu5JCs2mAxmhW8ZS9Ru7sZfdIDdj6n4Dc2uifmHfWyCZm2ZxzDBQfcFo3xP5s7g35HOcJevHvOz86UWi+gsmz2QfVQtL8xbddZOkaPw0yrhZ82Ij3d+uCoQ7k1WN4zhYtWcCpnbVHUP922pHqMb+xDbrV/+Zcvos+F7JLdSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3pVc9IvoYSP7+x0nEowgPdKxw0a8tPthU5YYQ835GIw=;
 b=YaYWxCqNuX/xA38aMg8+ab1LsnpjKSgkzV/q3oMA2SQ4RyQOepnfe4i4IWaMffXdFR90csiSdxcjnqynwe6ub7K7RqHwmWzRb114+G5z1p1quOXWiqCpYqmC+ks1dK4AYN0kAseMiO2qKjapQ/khEiNCYbijlvoCeMuwzGifAs22b4x1nodXTb17/ym1NAIDrupzmB3Hro0xy3YZupuaeFDDhDzTwsbpNxK2tnNcOY9iBz3vDg3xIGzLMlcNIeeZIEiSqi1tev/Tij98IaUL7msRlpqkG9WjVuvWTcgSvCyyCzsD/Q66rsXQeoah2oBUIQASarvSIxk6LsbdgdCb2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3pVc9IvoYSP7+x0nEowgPdKxw0a8tPthU5YYQ835GIw=;
 b=y2a5Tqjp2lUF5aKBuVdVwlJPwZGicAF/zUvsGKMEi7zcbhfbc99z3h5qP6PYaBDDEkFwA1scaqToUkf3d3ir7V0W2vKJ9qp7FPeYMP47HiHAdu3IcPL/gOlf/yar77cJr8mD52+wRAU2eW7HAOglJ73Dp8OGhRzcCYkLkdcEEwI=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by DM6PR10MB4140.namprd10.prod.outlook.com (2603:10b6:5:21b::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6521.24; Thu, 29 Jun
 2023 18:02:45 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6%2]) with mapi id 15.20.6521.026; Thu, 29 Jun 2023
 18:02:45 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: ardb@kernel.org, development@efficientek.com, dimitri.ledkov@canonical.com,
 julian.klode@canonical.com, mjg59@srcf.ucam.org, pjones@redhat.com,
 rshailu.yash@gmail.com, tobias.powalowski@googlemail.com,
 thomas.frauendorfer@gmail.com
Subject: [PATCH v2 1/2] efi: Drop __grub_efi_api attribute from
 shim_lock->verify() call
Date: Thu, 29 Jun 2023 20:02:31 +0200
Message-Id: <20230629180232.1023-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20230629180232.1023-1-daniel.kiper@oracle.com>
References: <20230629180232.1023-1-daniel.kiper@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: BE1P281CA0106.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7b::10) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|DM6PR10MB4140:EE_
X-MS-Office365-Filtering-Correlation-Id: 05050f98-5557-4c43-99a0-08db78cb0a4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: EcTOfhBqySYrSmDqu1KvGwJXBxHkQKH9LG2gJkIsetvxJN6qcV09RztbNC6yQsaOCFt0eYMYzJZUYiuVDeNsHICVSY3mBQvbDxVqIrYtombPaxvy24xAR6SNL1PP1aXNBgJEmqdezs4gEV27k1blIoQCsO4NVVnFauDO19wHXJ1lsCr4mjYaFJDa3r0UdbBLKGe7hSK8Xnbc0lIBmqEo5gCQzCWEBxQSKloc5hsl1dwltUyGJH14OAtjUn+Ayzcc/m8vCJZhOXTQ93U7dIsX/by76we5z2hbpEzsLCq/l33a3jI615uOkXKdaCF4cVNJi3g1CjsIhFzdz9LTySqvg2p5ieS9ZndyY+WDyU2KaS9ICh8XFhf6/+6VssIFQVF9ajasG8IXCtVHKi9iFsDYyTVAOd/vMIakQCXQLfe3rUgnTzxJWQWtghcyiEh2icOMo0VkBWBXRg0yEoAlYXdDs+rjoQtAwqnNwU2GFpzstEzUNX6LKXlQ5DMgIBhoDtTHnm6Np1xN1+0Kbw0Na49j1/X9EREv6q9vMAJgVw34qrVDaWuzJK2HDB0Ng7ScgsXM
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39860400002)(396003)(376002)(136003)(346002)(366004)(451199021)(83380400001)(6666004)(478600001)(6486002)(1076003)(4744005)(66946007)(2906002)(186003)(26005)(66476007)(6506007)(66556008)(6512007)(4326008)(5660300002)(316002)(44832011)(41300700001)(7416002)(38100700002)(8676002)(6916009)(8936002)(15650500001)(36756003)(86362001)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LIrOG8zWWNZxAwgVpW1dQMconO/AxbcEiSRpJvgB+0075NoJdmBLxdQp0JAD?=
 =?us-ascii?Q?LI33HqdzognTAbzaj+KzP4oBhWCSUFajbtn5EPlfX70uBLdbpw8KaDez8hRz?=
 =?us-ascii?Q?Vx8+mDOtwWeVE0z6hy5iyNGhpec5Pc6qf5vsCWvHjlp678IAXpDFEXh2EHaf?=
 =?us-ascii?Q?DSPM9Kb0ldHr0xyTdXZb3iiV2gBvVOcnv1ACfYWSmxaAg0cCawoSnaa0fyR1?=
 =?us-ascii?Q?kHClFqgDRTQoNwvYPG7WWNpCzcikNnCvUmTdBuK6s2ad/XW5WvHWWN4rzPlY?=
 =?us-ascii?Q?nxGTmtl1pLhx+O+DwyNYEYmMY2uncHcXxICqr9/RBfDEmkRsRXbM001wlVSD?=
 =?us-ascii?Q?BB99qjzgFZRLBhYvwGrGbbfnPsMmvJnvLnBPAN2drOwTqBr2FMNGeonQqdis?=
 =?us-ascii?Q?MlHIEp5Q3evmd84fMZfu+jKJK7YtvRLQ9rGBivsUZp5MM/2gjqr9I7IxtjV4?=
 =?us-ascii?Q?bZ+bBprQaYbUZ7cnmRnMmr0Ttziv4sa8HP0sBhOVMI6RdYVqtV4i80YW3tSL?=
 =?us-ascii?Q?unAc3B2S+LmdWBSQscuomR3TTjPiy/eUMu76hM0ebLrnX/jvMO0azoWAmdQj?=
 =?us-ascii?Q?7CtfIZta2hpoHnbu1hY3Y4bPMNDoGHPRtRSFBAKcQEA4/S3z2JCYLMDv0qa1?=
 =?us-ascii?Q?hYooNQkbdNd3N1NU+NDHdO2hAkuQ0xSh/33dSILhBMrrFkKXRWNLj8KPr9Yt?=
 =?us-ascii?Q?hXezpc7TfeiSLbb7Fbglt7TSzrbwapcwX0J/2kXUzPhbJ3QrAgwm2e/l8fTA?=
 =?us-ascii?Q?1AFlRpzuS530yUZaWpm/a/cwxqEN9CKNew0FGRNfykc8GL35YoILCBZ8eFKW?=
 =?us-ascii?Q?fGSIJ26g008Dr7IGGu4v/ErsKgBm4IAYoOLkS8mTJBMUx0tJzj6xA/SssDTO?=
 =?us-ascii?Q?hoShntOvVANZ379BGr0CwIlwCQtdPpbCu46SxcAS/qeSUMuq1VEGqhtYJPQN?=
 =?us-ascii?Q?/6YA/U5/W/lOgjacUBeG99v+5CFOvxgraxVLwGrlO1bcu4aTSfKPp5pcSFkO?=
 =?us-ascii?Q?JFwfrRRIeO25VAFx5WlguMXCofToRnJWa3ljAq5PkRuQkerZ0DE1A1ChIM5u?=
 =?us-ascii?Q?MhMDpy0rkaps0shthMj+mcA59mzCzfFRzJUf0xD1OD6UsbdvgaYMdwO/82lV?=
 =?us-ascii?Q?CYbHQ1uVeTyJ5OTJ1QNv0bdy7tEtg/dtyHxeg23b72Zy8muHDJ/oUQlHxJ57?=
 =?us-ascii?Q?y99lJMBd/MmwGqJwimWe0HwRkEQaqV5idw4lUUhycpDC30+CxKqYQM7yVmPS?=
 =?us-ascii?Q?WnUeuwfQMtWXWXYHF+BBUgTSXZEyarHUlx+KRKjW0yDWi2MqzqY+2TtG5kbG?=
 =?us-ascii?Q?GEwYPcHFmdKans1DuhB1HdcdC5H++iY8N9Orf5dS0j8nvix+cVtt4pKi+7Nj?=
 =?us-ascii?Q?1lnCEZtzawFIgh53FgSyO9UCRXgrv+nmryyIGqBcir5Z0yz2QmaRibo2qVzX?=
 =?us-ascii?Q?W48u1tNINGM6J0Iw6nUCcye7XfCYapocaxRJ5b1Ev4i7vr/VqbPfp/7CBy75?=
 =?us-ascii?Q?S431voA9VHvakBC82lVzBVD5u4ox3KqrcmUiL7EM3Lmg23uUnFGoiVWqJ75V?=
 =?us-ascii?Q?DCaEuW1JM8WkA3HNbFy0mjCU9OidRfSflb3csX6V?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?cmATLiDjlA2s/Evh9FKLo4IRPLBKdJ9XqEUXkhuilQ6joE+nmukB92EBuPA7?=
 =?us-ascii?Q?+omGPfz11KTb7El2l94R6T1cnhcxT+KcACbDNR4mxbJdG5c/bcENj7Ku8AJq?=
 =?us-ascii?Q?g9DbSqPm5JSbl5xe2WeRB545HzU0pNvdt7k97Zcb3lm2OEahJD7rBWl3bYO6?=
 =?us-ascii?Q?E7IBlKbLfnKsVlNarKssMcbzZ75kCnqozWAzNNmlGBpomalHFD5U1oRE2/CX?=
 =?us-ascii?Q?7m07fGoac5HUfC5zveHZtXq+ZoyI8B29lwPcSdKnM52CQUnHfbJ1i35izBz6?=
 =?us-ascii?Q?nkD/CBpq4ix45ZEhC85m7wnMUp2N8/6G97KMX76xfwBwAGJG/Kys6GbH1EqO?=
 =?us-ascii?Q?ZzsmzvlcqC8ycb9IewtppwAZASFdxPg+gaIpnQ5tYOBK5pKGaGVnfmxHN7+n?=
 =?us-ascii?Q?EB5aItdcd9S1EdDckqEIxEl0sDXk/HbT3bgT1sPYwzudiyzE9XpKzoR9v/2U?=
 =?us-ascii?Q?BcTrEqORqELUZHSK43Rku8jnW8hwAi+ykItRERkiab/8M86VuI4Q1JTLqQnK?=
 =?us-ascii?Q?cHjaeTM48PJ1oHXvOxDQSmvYwHoDxfK4hVlkwUbIYkjUdgbLuuZLna7Wfk2o?=
 =?us-ascii?Q?Ms0ypDMQbYxu63VlVbv4kztVjosdqHd1ZF8CyMFFjZNgURo2QYVVPHnmEFyp?=
 =?us-ascii?Q?M8SSuHsmrqO9FKozNlglAw7u2NHIU8P/fc4zbvF5UarUjHNmfpGXeW1Xlt9n?=
 =?us-ascii?Q?BOQ2goTQN0FVjMYkjpdAKq8lfRXTDaaPrKSThrz4rbHYY2uI1dyxUhGSL05i?=
 =?us-ascii?Q?gK2PDkqS/FX6+WZuMf/AInAa5SEWcNgAsYLsjjVv3gyP+drHXLAedWlX5g2k?=
 =?us-ascii?Q?k/keFcB4sz/2RAV4jrhHD0o06wULAmgqpfMTtLxXkCPscREGrjCzmY5StwpE?=
 =?us-ascii?Q?a8ilfmR22qAZNXlDsrbu7Bu/TdbJwm0BjnCstR+/Ow/r9O9oxTXR6ibqlQ1E?=
 =?us-ascii?Q?8NOo2QrTUHEbnEr6O8+SQbJy5ThcoG9SDcOx3tNpJQM=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05050f98-5557-4c43-99a0-08db78cb0a4d
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Jun 2023 18:02:45.0400 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1djKM5N6W7WMJaXABAquNsroJ8KzBZJs/ly0L3ToKzpPOQwo2eRLntIAPFwfPfVPhscRL2H9nraXwfxU7vwzFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4140
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.591,FMLib:17.11.176.26
 definitions=2023-06-29_05,2023-06-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 malwarescore=0 suspectscore=0 spamscore=0 bulkscore=0 mlxscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2305260000 definitions=main-2306290162
X-Proofpoint-GUID: hYfY4Iu3qjqE723oYo4Xuv-HRTzfxNk1
X-Proofpoint-ORIG-GUID: hYfY4Iu3qjqE723oYo4Xuv-HRTzfxNk1
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 29 Jun 2023 18:03:04 -0000

... because (surprisingly) it uses System V AMD64 ABI on x86-64
architecture...

Fixes: 6a080b9cd (efi: Add calling convention annotation to all prototypes)

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
Acked-by: Ard Biesheuvel <ardb@kernel.org>
---
 include/grub/efi/api.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index 16161e1f0..f3c50ed5d 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -1777,7 +1777,7 @@ typedef struct grub_efi_block_io grub_efi_block_io_t;
 
 struct grub_efi_shim_lock_protocol
 {
-  grub_efi_status_t (__grub_efi_api *verify) (void *buffer, grub_uint32_t size);
+  grub_efi_status_t (*verify) (void *buffer, grub_uint32_t size);
 };
 typedef struct grub_efi_shim_lock_protocol grub_efi_shim_lock_protocol_t;
 
-- 
2.11.0


