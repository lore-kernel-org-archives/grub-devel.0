Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77BABC04FFE
	for <grub-devel@archiver.kernel.org>; Mon, 20 May 2024 07:59:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s8xvD-0002LP-UJ; Mon, 20 May 2024 03:59:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jond@nutanix.com>) id 1s8xvC-0002L9-PQ
 for grub-devel@gnu.org; Mon, 20 May 2024 03:59:02 -0400
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jond@nutanix.com>) id 1s8xvA-0003gX-Go
 for grub-devel@gnu.org; Mon, 20 May 2024 03:59:02 -0400
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 44JKcAvU003671;
 Mon, 20 May 2024 00:58:56 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 from:to:cc:subject:date:message-id:content-transfer-encoding
 :content-type:mime-version; s=proofpoint20171006; bh=YS//I9AvvQZ
 Vx7QyRAm+RJiwbRbqLH8ay4nN00Ns1q8=; b=o4iVe/oAECiEow209EI5XYz2j+G
 miGKhFyDKAzM+DRpXnRkBBQuEyjk4xx4GxvHLoAVSVhnuNn5ECjQUuncbB+MBung
 OdaEYPDRPisGqyhUb84vyIglWN/z2OZzdePeuUyELe0+0aKEs1sPa0DxeNBmknKt
 +u7jBPM7XaoI5s3C8JQRc+CGEI8gOeHH2OGkLjU30qJ2NYglablrwhUka9kJB1cb
 FEuOxbN9ioloIWaAGG0jziVcoToTWwPWEzCbJ5+EvvRCMxB2+Ye96NnPzIlV3pxR
 ihUVIRoH9WbuuyAcxvnlur+CuZOUZ2Ye1NM5ROOfRuG/RZFxfc7/9j1ra4Q==
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2171.outbound.protection.outlook.com [104.47.58.171])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 3y6uncajfe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 May 2024 00:58:56 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=CWSggYk9Jg329P3L26pmjEmYVAw0SO03r4WnRLuBshH+O38OemkxIPYLYwihGjnb876VvwwJU9YRA6cU2CFl4qrgvDDzg4Z8aVJwZAKFtNheZ7IFZ4auGdOQGnMk6w92vxyl7g2Wajc8PkGHzla15UxRF38KZEWhXUthn5BhRaFH22vKyDb2/8ZNkDmEOdkqnDoDQX3UMZ8hc6UlKzegMyXFCzjla30ROBFLAwZPmvw35EZAbv3ATg0QNGX8Ssa1qaU6u+rvP87l2I2FGdod5s96HYcTj+RbxeBBw+05vcVJ3BU9rdCUL1lEQdIHQ6F+1WmyZWRHSdPJNMozEYfglA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YS//I9AvvQZVx7QyRAm+RJiwbRbqLH8ay4nN00Ns1q8=;
 b=NM+5SV3PQdoZm//VPP7rG/Tv9uJ4YN0/6mDmybIXAKm2KR0UQFUThjPY+HV0FGgu6oe9VzVNl+cCtaOkRvyXx8L9O7Ble0xdu/4MVL4j7v4D8HfJlpbs7BgiBgnocI6lFb87lU1MyO3vF3aXkk7qi/Lrf8+FCf5R48oA44Lxi30gO4329hov7IuCiIc/lmjWrif2LRViD8r5CuZJ1jD6EePrn8gJChQ47EV9UOQNqaisThObcN70Ii4aCw6UKuVJRq7Ossaz4ejfKy94qRgQCA5q2UTMh7BANU/0opa0XhdEpqSk3BR5tDKHTKxSQxrAOkIn2p3uYDbTEr/ydw11vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YS//I9AvvQZVx7QyRAm+RJiwbRbqLH8ay4nN00Ns1q8=;
 b=V9Bmw3KDNGVVYqG8pWvhyXjrumyU/Hix1rFdSii6bVgfS62IlAaQlCYhfHPM927n29R2YSmwolpbT2HVGXFmvJmrwPXYaUXM38AZ8qGGn/lxAxwByMsyGgC9KiBC+i9r2aG8Eq6ny1s1s9RLwtPbRfYumC8gCG+tB4+iNkO1sYUqAAwtmzsERrNIosjpDTBaunpeG8k1bmK0UT9OoHZz8aB8H0Q8dKgqMXg8MiGWELpLAK8Zdk3uSXR491oUZ7geYdM8zrR0SFEqZgkj4//RgO0KFd+x3zlg3UJ1/BTBvYZis8du/0RjDNM1OkztusEGoIQHuHhVsFrCATXCVw2zIA==
Received: from BN0PR02MB7966.namprd02.prod.outlook.com (2603:10b6:408:168::14)
 by SA2PR02MB7820.namprd02.prod.outlook.com (2603:10b6:806:14e::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7587.35; Mon, 20 May
 2024 07:58:53 +0000
Received: from BN0PR02MB7966.namprd02.prod.outlook.com
 ([fe80::1eb3:27a0:d440:f3e1]) by BN0PR02MB7966.namprd02.prod.outlook.com
 ([fe80::1eb3:27a0:d440:f3e1%4]) with mapi id 15.20.7587.035; Mon, 20 May 2024
 07:58:52 +0000
From: Jonathan Davies <jonathan.davies@nutanix.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Jonathan Davies <jonathan.davies@nutanix.com>
Subject: [PATCH] docs/grub.texi: fix spelling mistakes
Date: Mon, 20 May 2024 08:58:24 +0100
Message-Id: <20240520075824.2849176-1-jonathan.davies@nutanix.com>
X-Mailer: git-send-email 2.34.1
X-ClientProxiedBy: LO4P265CA0236.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:315::15) To BN0PR02MB7966.namprd02.prod.outlook.com
 (2603:10b6:408:168::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR02MB7966:EE_|SA2PR02MB7820:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c337f23-6e39-45ac-d5dc-08dc78a2b071
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230031|366007|376005|52116005|1800799015|38350700005; 
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?+3r2zYfCb3yiEKHWekqtI63M+QKAH8P4zgv10XhbPmWABY8fR5glBryuy8Gn?=
 =?us-ascii?Q?OyxntHe5gK1snDiXR1GDP88yoGvUwlzQhsK/i+9ThcTPoLnwh/ODaJOX6ubI?=
 =?us-ascii?Q?iv0gw3WUgV92k5S2qXjatYfZjDCJQfWNjcrP6tX7+W+qGfjQTGgz+IorSL15?=
 =?us-ascii?Q?PfjHd30MTKw+t8Tda9cNHwEuV2e7cA995XW0Cj7d92+jK9sZk/n4vHz/lOtB?=
 =?us-ascii?Q?9jeseBimdenH6YPPbYy+YCU8b5mJX+FQn172qdG6ox3qNfmgA16+F9mTBhCh?=
 =?us-ascii?Q?YJ2qj/XEGve4xJFEeV45qOnExMK9eYCUptkv+oe1Mgkmz1f/wAAmTy+MpNZ6?=
 =?us-ascii?Q?qdrBCm5Qtd7pE1XTXRGbWW1u7pQpo8F29hogrANouE92rehx0IlecVA2JcC1?=
 =?us-ascii?Q?i6tMloT1WnPqGlox7pmethBiDlLF6sl10V2WpJ001hfTPDNv4Wpx3gdVRO/2?=
 =?us-ascii?Q?kitlya819jzo6PcNy0EsGEFRTt+uxxX7aKu5plzBeDazYI8tHmGQNwL85iXy?=
 =?us-ascii?Q?Tv2UTcuMMKtuC4opl1MVUNAc2Iy+Wwubm8dP821w3PhM+62VBJlM15e5Gjzq?=
 =?us-ascii?Q?6s6m9df2Y4vZ4MDj3XqNlvJELO3IOd0Ad4D9RCVVuFJkMp7lakeTsIdg9G2J?=
 =?us-ascii?Q?6bMzlzHrrqKTSUEgzlIGR54ph7snD4QW76lWkemk9h+4sf7hXVGs/cVS+hTP?=
 =?us-ascii?Q?zk12sWKkUeogLVHdM5E8jCbuqIVihgyfS78O+hSp0+jTM0g+VPbqCSoJdDcO?=
 =?us-ascii?Q?uvJJflFj6m6YNtySD6QBSEDwwgYhBkHJ2qRWM574GyLuGCBvC1HIdvOnFKSA?=
 =?us-ascii?Q?EwlY13HkIUII3hy7cePHsznz3ogHWCJrsiUi64p2BftveE3M6D8BPbydG+xR?=
 =?us-ascii?Q?uwi2HFXvG2cUYTVO2uUAdV3MSRkvonHZ9v1U6mLFKAxldnguJSXuR/OpdFYN?=
 =?us-ascii?Q?+dOHCI/zZzMoJTQvRHBmt5ibQ8CXg16wSp52dPN5k+9Xq8KU+JcfewhAaIag?=
 =?us-ascii?Q?dzsyTJud/93BE0oqePW5KmEpsLfBbqTkjHQeMmdyxHPXEEdk9ojaBGKJXKZ1?=
 =?us-ascii?Q?UaY5lyOIpZj4OiAc89ldKgZ8gcl+Agd1CwR3sEY6jtNfiys5K0BfarmwnRI5?=
 =?us-ascii?Q?IiS69IvXVFsWPSGed9yxtnR9h8Xdr4tu2jW3mOuNdAv967oaxoZ3dd1p2tWd?=
 =?us-ascii?Q?hAbtTPri02HulV/ZiQks86KQPkelwJ94Egxe4aVNr5MVs4h/6TjUhLv18tP/?=
 =?us-ascii?Q?Dv0OhGfp3WnHQ3w0ZrXIcnnHhQemAK1RbG4wTFAiDtgtnukG1xeePlQW5Jtu?=
 =?us-ascii?Q?zLtZBo+kARobNlolblT2Fl/WBjM8s3fr1zixIfY4EafAMw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR02MB7966.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366007)(376005)(52116005)(1800799015)(38350700005); DIR:OUT;
 SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FGXislcTuaGLcFUGRZbGLBWZtF1HW/z/TGrUQ3WnDJ05yHwxNkb5Iw9QAwM6?=
 =?us-ascii?Q?R6qaK65dGsxkpWCaRzTwDCbkYt8fOV9NT93x2JBe3vzatJCz4X514Hym7EQr?=
 =?us-ascii?Q?O/G8f7YdXM20AckftC6SmxVg2RQunwzI2Q/W5ymtC4wPp0zdKUud9/0CVH4i?=
 =?us-ascii?Q?acCrFoTqWTuJe9p7T5skXeeSI2NibyvVcRFeCztwa54Bf/fq0lF2RTqqLYIU?=
 =?us-ascii?Q?a4HMvDgcHZ1GPqUbrEGv0K7fUVn0aCuir5JN6Z+wJP1TSNxN/W8nF9RZU+Ky?=
 =?us-ascii?Q?UmoIk2HKcFGXm9zyjkcPrlouGaYCs100YtEAMRQCHCYXjORFYAFRuwaoYnP7?=
 =?us-ascii?Q?ifw94a1fTOHj3kqVKo2zzbZqhW8djaadaDvC6oqzqcmSZGngXoiB1Yff9qD/?=
 =?us-ascii?Q?7PqKgillPNer3kZOPYMcUDZd+e79MrOuXX5RDfYclHq799RoM0yp0jD+cfqi?=
 =?us-ascii?Q?w4q0XGjFbcpGnEXNCB8kWfVHSdJ/86Q9W64DgXlsWiwJUKQSrU1msibBJs6p?=
 =?us-ascii?Q?UZYqsOk/XmyrwW1AwBQxtEh3kS5MxwfDfaJv9ZfvSnQT3lZLNwV6lFLYnSM2?=
 =?us-ascii?Q?KSN6pvK44RZz7hf3lq2bDkgsxxFjAtKImCaV5sRwhITzLM/dhTbkcxcFNWxl?=
 =?us-ascii?Q?SNOxB3tL4tiPn1asiunkm0ORmwBaOsmkH5Y1RUQJmr0UILjOOAxumkEnBXrL?=
 =?us-ascii?Q?OhXYax8PBCMzjEnq9bDn1zW+4WQu0rKjxhu1pMvmWTsZHRZWzdEg8dKjVzl6?=
 =?us-ascii?Q?Sdn6JbIbQvKbMua/KRjrDE1vMc8yLFvtnIjHgqyGnzusGe1zDuG/nEUhljzT?=
 =?us-ascii?Q?9b6xxvF/xUZFEH8nhnOwxgnmyAgVAMEw4Z5ibJMzdycoA39hzw8s2Af/PCx2?=
 =?us-ascii?Q?BLkyadqlF1WlOaU6gcvgmQqj4JQjzQVfBVsf9d+OnfyF6qFMhgXOtjyKAIen?=
 =?us-ascii?Q?iez+yx6yvpSh0Wc1N5T7bKcMAivX/5RVt4DWJfkBecNzybT8MF6yHommBwIa?=
 =?us-ascii?Q?lTHYKbM/s6VvlSHIARLwak6S/Nb2EVUbgBOwhtRGxBkbsR3vhTRDfHaVSHvs?=
 =?us-ascii?Q?8HZykH2++4tJz/EvzFCralwj/NVj13q0ShrBeNYsBNXo97SjPpi9tqHYj8Tw?=
 =?us-ascii?Q?cVSHXPoLNuy2eLciSdQS2IkXo4IAraxnO3Xo0qEdxMZ34LHUxxK9FlC0Dwv3?=
 =?us-ascii?Q?rp1strwMgt+XJmNvUdH8gL6+dIQbkvHMhS9yEdBF29a5WSZ1n4UAk8knQGVh?=
 =?us-ascii?Q?SsgqGyZAzMoociHmf1CfYeFPkpmDq8itrKoVBTMJCKzzr+MfrlKqtqwuI3Go?=
 =?us-ascii?Q?OhCQaQd3xm3RmZfQB5Y6m7hu5E0a7rLCeEABlcD+yEbL0HEJckOUSFgOQAVI?=
 =?us-ascii?Q?IqrI2oP4de7CytKhzgzpJkP1VIK6tU1KBttlZWxVoDjkO2cEBY3D0YZ2tnCF?=
 =?us-ascii?Q?TSL9fj/guBgLj4U53fZO1rCC2bOQx6Rnd3rAJ+AEjSPg/7y2jlsLL0C3eL2h?=
 =?us-ascii?Q?vxCw2pBOQrxwtSZsTsipE1kYHsTaDAwEvzcAJGHByjS6VG5m4TJRVqpmULp7?=
 =?us-ascii?Q?+XXavt2s7eo/8RmB91kUAmUbwJrhM8SZnmgxMzrhFCk/Wt+ZyH9bbl3k+Sx9?=
 =?us-ascii?Q?nQ=3D=3D?=
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c337f23-6e39-45ac-d5dc-08dc78a2b071
X-MS-Exchange-CrossTenant-AuthSource: BN0PR02MB7966.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 May 2024 07:58:52.1180 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tOHBtUmWyfMEPMj3UvizLDWJAS/030jS2WQb2Wgkbu7uHmuNXAzX1CBvbA2nOQ/3TVgUvQIUcnOQNqqNpqIpqT1MsYf2nTHmegmPanS8S8M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR02MB7820
X-Proofpoint-ORIG-GUID: HrqY0KEtcNNuBPwlhocHI6cgMrh6EsrR
X-Proofpoint-GUID: HrqY0KEtcNNuBPwlhocHI6cgMrh6EsrR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-20_04,2024-05-17_03,2023-05-22_02
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12; envelope-from=jond@nutanix.com;
 helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.383,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogSm9uYXRoYW4gRGF2aWVzIDxqb25hdGhhbi5kYXZpZXNAbnV0YW5peC5j
b20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCAyNCArKysrKysrKysrKystLS0tLS0tLS0tLS0KIDEg
ZmlsZSBjaGFuZ2VkLCAxMiBpbnNlcnRpb25zKCspLCAxMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IGQzMjI2NmY2OS4uMWY2
ZDBjNzI0IDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpA
QCAtMTI1OSw3ICsxMjU5LDcgQEAgbmVlZCB0byB3cml0ZSB0aGUgd2hvbGUgdGhpbmcgYnkgaGFu
ZC4KIAogQG1lbnUKICogU2ltcGxlIGNvbmZpZ3VyYXRpb246OiAgICAgICAgICAgIFJlY29tbWVu
ZGVkIGZvciBtb3N0IHVzZXJzCi0qIFJvb3QgSWRlbnRpZmNhdGlvbiBIZXVyaXN0aWNzOjogICBT
dW1tYXJ5IG9uIGhvdyB0aGUgcm9vdCBmaWxlIHN5c3RlbSBpcyBpZGVudGlmaWVkLgorKiBSb290
IElkZW50aWZpY2F0aW9uIEhldXJpc3RpY3M6OiAgU3VtbWFyeSBvbiBob3cgdGhlIHJvb3QgZmls
ZSBzeXN0ZW0gaXMgaWRlbnRpZmllZC4KICogU2hlbGwtbGlrZSBzY3JpcHRpbmc6OiAgICAgICAg
ICAgIEZvciBwb3dlciB1c2VycyBhbmQgZGV2ZWxvcGVycwogKiBNdWx0aS1ib290IG1hbnVhbCBj
b25maWc6OiAgICAgICAgRm9yIG5vbi1zdGFuZGFyZCBtdWx0aS1PUyBzY2VuYXJpb3MKICogRW1i
ZWRkZWQgY29uZmlndXJhdGlvbjo6ICAgICAgICAgIEVtYmVkZGluZyBhIGNvbmZpZ3VyYXRpb24g
ZmlsZSBpbnRvIEdSVUIKQEAgLTE1MDksNyArMTUwOSw3IEBAIHNlYXJjaCBmb3IgZmlsZXMuICBU
aGlzIGlzIHVzdWFsbHkgbW9yZSByZWxpYWJsZSwgYnV0IGluIHNvbWUgY2FzZXMgaXQgbWF5CiBu
b3QgYmUgYXBwcm9wcmlhdGUuICBUbyBkaXNhYmxlIHRoaXMgdXNlIG9mIFVVSURzLCBzZXQgdGhp
cyBvcHRpb24gdG8KIEBzYW1we3RydWV9LiBTZXR0aW5nIHRoaXMgb3B0aW9uIHRvIEBzYW1we3Ry
dWV9LCB3aWxsIGFsc28gc2V0IHRoZSBvcHRpb25zCiBAc2FtcHtHUlVCX0RJU0FCTEVfTElOVVhf
VVVJRH0gYW5kIEBzYW1we0dSVUJfRElTQUJMRV9MSU5VWF9QQVJUVVVJRH0gdG8KLUBzYW1we3Ry
dWV9LCB1bmxlc3MgdGhleSBoYXZlIGJlZW4gZXhwbGljaWx0eSBzZXQgdG8gQHNhbXB7ZmFsc2V9
LgorQHNhbXB7dHJ1ZX0sIHVubGVzcyB0aGV5IGhhdmUgYmVlbiBleHBsaWNpdGx5IHNldCB0byBA
c2FtcHtmYWxzZX0uCiAKIEBpdGVtIEdSVUJfVklERU9fQkFDS0VORAogSWYgZ3JhcGhpY2FsIHZp
ZGVvIHN1cHBvcnQgaXMgcmVxdWlyZWQsIGVpdGhlciBiZWNhdXNlIHRoZSBAc2FtcHtnZnh0ZXJt
fQpAQCAtMTY0Miw4ICsxNjQyLDggQEAgZWRpdCB0aGUgc2NyaXB0cyBpbiBAZmlsZXsvZXRjL2dy
dWIuZH0gZGlyZWN0bHkuCiBtZW51IGVudHJpZXM7IHNpbXBseSB0eXBlIHRoZSBtZW51IGVudHJp
ZXMgeW91IHdhbnQgdG8gYWRkIGF0IHRoZSBlbmQgb2YKIHRoYXQgZmlsZSwgbWFraW5nIHN1cmUg
dG8gbGVhdmUgYXQgbGVhc3QgdGhlIGZpcnN0IHR3byBsaW5lcyBpbnRhY3QuCiAKLUBub2RlIFJv
b3QgSWRlbnRpZmNhdGlvbiBIZXVyaXN0aWNzCi1Ac2VjdGlvbiBSb290IElkZW50aWZjYXRpb24g
SGV1cmlzdGljcworQG5vZGUgUm9vdCBJZGVudGlmaWNhdGlvbiBIZXVyaXN0aWNzCitAc2VjdGlv
biBSb290IElkZW50aWZpY2F0aW9uIEhldXJpc3RpY3MKIElmIHRoZSB0YXJnZXQgb3BlcmF0aW5n
IHN5c3RlbSB1c2VzIHRoZSBMaW51eCBrZXJuZWwsIEBjb21tYW5ke2dydWItbWtjb25maWd9CiBh
dHRlbXB0cyB0byBpZGVudGlmeSB0aGUgcm9vdCBmaWxlIHN5c3RlbSB2aWEgYSBoZXVyaXN0aWMg
YWxnb2lydGhtLiAgVGhpcwogYWxnb3JpdGhtIHNlbGVjdHMgdGhlIGlkZW50aWZpY2F0aW9uIG1l
dGhvZCBvZiB0aGUgcm9vdCBmaWxlIHN5c3RlbSBieQpAQCAtMjU3Nyw3ICsyNTc3LDcgQEAgdmFs
dWUgY29ycmVzcG9uZHMgdG8gYSB2YWx1ZSBvbiB0aGUgY2xpZW50IG1hY2hpbmUuCiBAZW5kIGV4
YW1wbGUKIAogVGhlIFVVSUQgaXMgdGhlIENsaWVudCBNYWNoaW5lIElkZW50aWZpZXIgT3B0aW9u
IERlZmluaXRpb24gYXMgc3BlY2lmaWVkIGluCi1SRkMgNDU3OC4gVGhlIGNsaWVudCB3aWxsIG9u
bHkgYXR0ZW1wdCB0byBsb291ayB1cCBhIFVVSUQgY29uZmlnIGZpbGUgaWYgaXQKK1JGQyA0NTc4
LiBUaGUgY2xpZW50IHdpbGwgb25seSBhdHRlbXB0IHRvIGxvb2sgdXAgYSBVVUlEIGNvbmZpZyBm
aWxlIGlmIGl0CiB3YXMgcHJvdmlkZWQgYnkgdGhlIERIQ1Agc2VydmVyLgogCiBUaGUgY2xpZW50
IHdpbGwgb25seSBhdHRlbXB0IHRvIGxvb2sgdXAgYW4gSVB2NiBhZGRyZXNzIGNvbmZpZyBvbmNl
LCBob3dldmVyLApAQCAtMjk4NiwxMiArMjk4NiwxMiBAQCBUaGUgZGV2aWNlIHN5bnRheCBpcyBs
aWtlIHRoaXM6CiBkcml2ZXIgaW4gdXNlLiBCSU9TIGFuZCBFRkkgZGlza3MgdXNlIGVpdGhlciBA
c2FtcHtmZH0gb3IgQHNhbXB7aGR9IGZvbGxvd2VkCiBieSBhIGRpZ2l0LCBsaWtlIEBzYW1we2Zk
MH0sIG9yIEBzYW1we2NkfS4KIEFIQ0ksIFBBVEEgKGF0YSksIGNyeXB0bywgVVNCIHVzZSB0aGUg
bmFtZSBvZiBkcml2ZXIgZm9sbG93ZWQgYnkgYSBudW1iZXIuCi1NZW1kaXNrIGFuZCBob3N0IGFy
ZSBsaW1pdGVkIHRvIG9uZSBkaXNrIGFuZCBzbyBpdCdzIHJlZmVyZWQganVzdCBieSBkcml2ZXIK
K01lbWRpc2sgYW5kIGhvc3QgYXJlIGxpbWl0ZWQgdG8gb25lIGRpc2sgYW5kIHNvIGl0J3MgcmVm
ZXJyZWQganVzdCBieSBkcml2ZXIKIG5hbWUuCiBSQUlEIChtZCksIG9mZGlzayAoaWVlZTEyNzUg
YW5kIG5hbmQpLCBMVk0gKGx2bSksIExETSwgdmlydGlvICh2ZHNrKQogYW5kIGFyY2Rpc2sgKGFy
YykgdXNlIGludHJpbnNpYyBuYW1lIG9mIGRpc2sgcHJlZml4ZWQgYnkgZHJpdmVyIG5hbWUuCiBB
ZGRpdGlvbmFsbHkganVzdCBgYG5hbmQnJyByZWZlcnMgdG8gdGhlIGRpc2sgYWxpYXNlZCBhcyBg
YG5hbmQnJy4KLUNvbmZsaWN0cyBhcmUgc29sdmVkIGJ5IHN1ZmZpeGluZyBhIG51bWJlciBpZiBu
ZWNlc3NhcnJ5LgorQ29uZmxpY3RzIGFyZSBzb2x2ZWQgYnkgc3VmZml4aW5nIGEgbnVtYmVyIGlm
IG5lY2Vzc2FyeS4KIENvbW1hcyBuZWVkIHRvIGJlIGVzY2FwZWQuCiBMb29wYmFjayB1c2VzIHdo
YXRldmVyIG5hbWUgc3BlY2lmaWVkIHRvIEBjb21tYW5ke2xvb3BiYWNrfSBjb21tYW5kLgogSG9z
dGRpc2sgdXNlcyBuYW1lcyBzcGVjaWZpZWQgaW4gZGV2aWNlLm1hcCBhcyBsb25nIGFzIGl0J3Mg
b2YgdGhlIGZvcm0KQEAgLTQ2OTAsNyArNDY5MCw3IEBAIEhvd2V2ZXIsIHRoaXMgbGltaXRhdGlv
biBjYW4gYmUgd29ya2VkIGFyb3VuZCBieSB1c2luZyBibG9ja2xpc3Qgc3ludGF4LiBTbwogZm9y
IGluc3RhbmNlLCBAY29kZXsoaGQxLGdwdDIpfSBjYW4gbm90IGJlIHVzZWQsIGJ1dCBAY29kZXso
aGQxLGdwdDIpMCt9IHdpbGwKIGFjaGlldmUgdGhlIGRlc2lyZWQgcmVzdWx0LgogCi1HUlVCIHN1
cG9ydHMgZGV2aWNlcyBlbmNyeXB0ZWQgdXNpbmcgTFVLUywgTFVLUzIgYW5kIGdlbGkuIE5vdGUg
dGhhdCBuZWNlc3NhcnkKK0dSVUIgc3VwcG9ydHMgZGV2aWNlcyBlbmNyeXB0ZWQgdXNpbmcgTFVL
UywgTFVLUzIgYW5kIGdlbGkuIE5vdGUgdGhhdCBuZWNlc3NhcnkKIG1vZHVsZXMgKEB2YXJ7bHVr
c30sIEB2YXJ7bHVrczJ9IGFuZCBAdmFye2dlbGl9KSBoYXZlIHRvIGJlIGxvYWRlZCBtYW51YWxs
eQogYmVmb3JlIHRoaXMgY29tbWFuZCBjYW4gYmUgdXNlZC4gRm9yIExVS1MyIG9ubHkgdGhlIFBC
S0RGMiBrZXkgZGVyaXZhdGlvbgogZnVuY3Rpb24gaXMgc3VwcG9ydGVkLCBhcyBBcmdvbjIgaXMg
bm90IHlldCBzdXBwb3J0ZWQuCkBAIC02MzU0LDcgKzYzNTQsNyBAQCBNb3Jlb3ZlciBhbGwgY3Vy
cmVudCBpbnB1dCBjb25zdW1lcnMgYXJlIGxpbWl0ZWQgdG8gQVNDSUkuCiBHUlVCIHN1cHBvcnRz
IGJlaW5nIHRyYW5zbGF0ZWQuIEZvciB0aGlzIHlvdSBuZWVkIHRvIGhhdmUgbGFuZ3VhZ2UgKi5t
byBmaWxlcyBpbiAkcHJlZml4L2xvY2FsZSwgbG9hZCBnZXR0ZXh0IG1vZHVsZSBhbmQgc2V0IGBg
bGFuZycnIHZhcmlhYmxlLgogCiBAc2VjdGlvbiBSZWdleHAKLVJlZ2V4cHMgd29yayBvbiB1bmlj
b2RlIGNoYXJhY3RlcnMsIGhvd2V2ZXIgbm8gYXR0ZW1wdCBhdCBjaGVja2luZyBjYW5ub25pY2Fs
CitSZWdleHBzIHdvcmsgb24gdW5pY29kZSBjaGFyYWN0ZXJzLCBob3dldmVyIG5vIGF0dGVtcHQg
YXQgY2hlY2tpbmcgY2Fub25pY2FsCiBlcXVpdmFsZW5jZSBoYXMgYmVlbiBtYWRlLiBNb3Jlb3Zl
ciB0aGUgY2xhc3NlcyBsaWtlIFs6YWxwaGE6XSBtYXRjaCBvbmx5CiBBU0NJSSBzdWJzZXQuCiAK
QEAgLTYzNjgsNyArNjM2OCw3IEBAIG1hdGNoZWQgYXMgYmluYXJ5LiBTaW1pbGFyIGJlaGF2aW91
ciBpcyBmb3IgbWF0Y2hpbmcgT1NCdW5kbGVSZXF1aXJlZC4KIFNpbmNlIElFRUUxMjc1IGFsaWFz
ZXMgYW5kIE9TQnVuZGxlUmVxdWlyZWQgZG9uJ3QgY29udGFpbiBhbnkgbm9uLUFTQ0lJIGl0CiBz
aG91bGQgbmV2ZXIgYmUgYSBwcm9ibGVtIGluIHByYWN0aWNlLgogQ2FzZS1zZW5zaXRpdmUgaWRl
bnRpZmllcnMgYXJlIG1hdGNoZWQgYXMgcmF3IHN0cmluZ3MsIG5vIGNhbm9uaWNhbAotZXF1aXZh
bGVuY2UgY2hlY2sgaXMgcGVyZm9ybWVkLiBDYXNlLWluc2Vuc3RpdmUgaWRlbnRpZmllcnMgYXJl
IG1hdGNoZWQKK2VxdWl2YWxlbmNlIGNoZWNrIGlzIHBlcmZvcm1lZC4gQ2FzZS1pbnNlbnNpdGl2
ZSBpZGVudGlmaWVycyBhcmUgbWF0Y2hlZAogYXMgUkFXIGJ1dCBhZGRpdGlvbmFsbHkgW2Etel0g
aXMgZXF1aXZhbGVudCB0byBbQS1aXS4gR1JVQi1kZWZpbmVkCiBpZGVudGlmaWVycyB1c2Ugb25s
eSBBU0NJSSBhbmQgc28gc2hvdWxkIHVzZXItZGVmaW5lZCBvbmVzLgogSWRlbnRpZmllcnMgY29u
dGFpbmluZyBub24tQVNDSUkgbWF5IHdvcmsgYnV0IGFyZW4ndCBzdXBwb3J0ZWQuCkBAIC02NjU2
LDcgKzY2NTYsNyBAQCBPbiBFTVUgcGxhdGZvcm0gbm8gc2VyaWFsIHBvcnQgaXMgYXZhaWxhYmxl
LgogQ29uc29sZSBjaGFyc2V0IHJlZmVycyBvbmx5IHRvIGZpcm13YXJlLWFzc2lzdGVkIGNvbnNv
bGUuIGdmeHRlcm0gaXMgYWx3YXlzCiBVbmljb2RlIChzZWUgSW50ZXJuYXRpb25hbGlzYXRpb24g
c2VjdGlvbiBmb3IgaXRzIGxpbWl0YXRpb25zKS4gU2VyaWFsIGlzCiBjb25maWd1cmFibGUgdG8g
VVRGLTggb3IgQVNDSUkgKHNlZSBJbnRlcm5hdGlvbmFsaXNhdGlvbikuIEluIGNhc2Ugb2YgcWVt
dQotYW5kIGNvcmVib290IHBvcnRzIHRoZSByZWZlcmVkIGNvbnNvbGUgaXMgdmdhX3RleHQuIExv
b25nc29uIGFsd2F5cyB1c2VzCithbmQgY29yZWJvb3QgcG9ydHMgdGhlIHJlZmVycmVkIGNvbnNv
bGUgaXMgdmdhX3RleHQuIExvb25nc29uIGFsd2F5cyB1c2VzCiBnZnh0ZXJtLgogCiBNb3N0IGxp
bWl0ZWQgb25lIGlzIEFTQ0lJLiBDUDQzNyBwcm92aWRlcyBhZGRpdGlvbmFsbHkgcHNldWRvZ3Jh
cGhpY3MuCkBAIC02ODE4LDcgKzY4MTgsNyBAQCBBZHZhbmNlZCBvcGVyYXRpb25zIGZvciBwb3dl
ciB1c2VyczoKIEBpdGVtIHg4NjogaW9ydyAoZGlyZWN0IGFjY2VzcyB0byBJL08gcG9ydHMpCiBA
ZW5kIGl0ZW1pemUKIAotTWlzY2VsYW5lb3VzOgorTWlzY2VsbGFuZW91czoKIEBpdGVtaXplCiBA
aXRlbSBjbW9zICh4ODYtKiwgaWVlZTEyNzUsIG1pcHMtcWVtdV9taXBzLCBtaXBzLWxvb25nc29u
KTogY21vc3Rlc3QKICAgICAodXNlZCBvbiBzb21lIGxhcHRvcHMgdG8gY2hlY2sgZm9yIHNwZWNp
YWwgcG93ZXItb24ga2V5KSwgY21vc2NsZWFuCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
