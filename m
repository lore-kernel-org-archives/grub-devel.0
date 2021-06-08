Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lqa3f-0004Tu-SV
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2021 07:38:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46750)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqa3Z-0004OP-Gd
 for grub-devel@gnu.org; Tue, 08 Jun 2021 07:38:07 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:46492)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqa3U-0008Fh-0t
 for grub-devel@gnu.org; Tue, 08 Jun 2021 07:38:04 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 158BUAgY153328;
 Tue, 8 Jun 2021 11:37:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2020-01-29;
 bh=tNFLsKo2gswN6Dyb5+TZUCYns53ZPa16yTBcLRTHFPY=;
 b=SclulEPVpAXGgy03nW6xVi7S7gmH3HCEBDpZmTA8pP0dVY+5TEZbUUmuZ6oGPZf/PqMd
 elmGtPL2v+re9WgsqhFDcdYLULd2BYFIGz1IauwUERCu3npDBpFX+zPjZCxYcRFkA16Q
 Tv9IE+9K89A9gEEyaiTYpLvIwYRXR7udfOQYLYkhqiQI8puSrEBj+mePvSH84IzJ9Jnc
 c42daNuA5By7wQlODVwLKA4qdC1w4Qux6IMTn6zS2HT8zWJk0u26inh2Pa75T6TU6S42
 Ne83hOTH+RRKG3teYi0VwaRsrF3Gps1JS6etzl8tAXBf5q9eQBZL+gvpL27XNPyQtuHj Rw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2120.oracle.com with ESMTP id 3914qum96t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 08 Jun 2021 11:37:40 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 158BaLLQ092096;
 Tue, 8 Jun 2021 11:37:40 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2177.outbound.protection.outlook.com [104.47.57.177])
 by userp3030.oracle.com with ESMTP id 38yxcunhp5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 08 Jun 2021 11:37:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=EOaWjvRACRJk2ygxCUGUxDqZ5aFPSVtAToxCjGgb3OZNX14PV7oWcKXa6cyHhRxpXD6YagewKqGebvsnOImwgT1muUAPHA0FrQ2zyo8oIDW/pqNLY5UTgLjn+bNJV4JvW2DcmJhZpXV1cOLnO69pLP0pkVRehkSJpjzWFKRzS5NNkEUHKBS8JjdI4wzrmXJfaF8ZiWJ+SkbnfGWxoKaOIxOiF0GJ1/Wi8rloff5KNDMgUgktr2yboj5ClxI/u8XIbRDPhXrUKl1wdTsJWR5ZzK0/oRnq5VIeZ1O5w5icPIonuv8rMnZdxHHzAucLfK87ve3RGGLY9DQq2LEgw1vfrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tNFLsKo2gswN6Dyb5+TZUCYns53ZPa16yTBcLRTHFPY=;
 b=eZYoJS1cdO/ZdNpXKtskVDzwiHctukNpWZYYMVuPRTHHIzpy3HsaLxTAl+QTWPFX5wh3xJ3QM+DWZYrIi4SxXGWOSNzaQbk7TyPKg0DqYRvjEZl1ELeJhyPbYMMmpOs/9V7U2xvkkH1gFXtCpLZUXGpK2bid+dLINfxP8U7rGu4caodNKqqJwJxhqtKqQIiotmNlyQG2BTft32bTyTZNKLyZvnIIAimlrVCg4MttpK0FHPxkxHIO82ijyXELKqWbqnAttUF+LPqzLj1KHfpYMnPV1hlm3BqYQ0DVupxaVNjYCOqczams/7HqciuXTfYntQOeL31Fxp2y9vp1g/zDdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tNFLsKo2gswN6Dyb5+TZUCYns53ZPa16yTBcLRTHFPY=;
 b=Q8HneigN66oDId1DpyS18aV3TBhQ+jTf9GpcRd5yct016Cuu5fujbj/zOD5JHpM+hFxjhYDrvlC4Sooao68ltPB9AB7HZvZjzwU0MONNlb/v2n6XGoZR/ZF3sPKng5140pfwLeHbENwPD0EXPXTfvTkigTgqjeNAweymt2g1b6k=
Authentication-Results: molgen.mpg.de; dkim=none (message not signed)
 header.d=none;molgen.mpg.de; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2564.namprd10.prod.outlook.com
 (2603:10b6:406:c7::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4195.24; Tue, 8 Jun
 2021 11:37:35 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4195.030; Tue, 8 Jun 2021
 11:37:35 +0000
Date: Tue, 8 Jun 2021 13:37:27 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: alexander.burmashev@oracle.com, eric.snowberg@oracle.com,
 jan.setjeeilers@oracle.com, john.haxby@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com,
 chris.coulson@canonical.com, cjwatson@debian.org, javierm@redhat.com,
 mbenatto@redhat.com, leif@nuviainc.com, pjones@redhat.com,
 steve@einval.com, xnox@ubuntu.com, grub-devel@gnu.org
Subject: Re: [PATCH v2 1/2] MAINTAINERS: Add MAINTAINERS file
Message-ID: <20210608113727.r7akeahmb5qziejw@tomti.i.net-space.pl>
References: <20210607180734.32217-1-daniel.kiper@oracle.com>
 <20210607180734.32217-2-daniel.kiper@oracle.com>
 <23ebc93c-6589-5411-6bd2-1050d481be8d@molgen.mpg.de>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <23ebc93c-6589-5411-6bd2-1050d481be8d@molgen.mpg.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AS8PR04CA0038.eurprd04.prod.outlook.com
 (2603:10a6:20b:312::13) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR04CA0038.eurprd04.prod.outlook.com (2603:10a6:20b:312::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4195.20 via Frontend
 Transport; Tue, 8 Jun 2021 11:37:32 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: def4b667-2c95-43fd-5aaa-08d92a71cfae
X-MS-TrafficTypeDiagnostic: BN7PR10MB2564:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB2564D8AC5342B20C81C266DDE3379@BN7PR10MB2564.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: iRcomSL8BKmg6hB+HrtoOAr98DsclJRdQ1DNq205FbNfORIphAQCi+A0y0D10fElBZjUxNDsPahr6ju7PHrLo8Eem4Sacv2pYWEsx65YF86trBCcpDvMDzausdgwAKHx3+OT4GwF9ni9ZsG2ylO4ivi+xDHFnhUhOdA3msHkvcKZFztrcNDeNUR/czwbqzUwnkumwKZd4oEZPNSCNH1Ulq5G/Cojc175GoU3vO+RUFKcX+SmYB32mZtSe3/7uFSz3T/pF83vxCQFz91Bl8bTtLERPGSBO6VA6USc7oka0NPP/GHQLiZnAXqEdXpqqCJ7zdMut6f/ZKbeQNZ2SNlj6/IgbiicoJx3f8PxS61l8Jd0HtkF7+CzKvokzMe0P9jqmVy4VrK7WLgDH4/H/ezzlFpKTAWVGxQxxvcrHokF7L8hwOnvmTE+1bQolBBvdgTXEoNRnQChXia/OrMoQSVZg2hB3kgvNYOy/eOnnxlDN/0UBXwNKKzZ2vdG2IpC3P/iZlUwR79sKW/LDoA6BNMrU7XXFxDMQ3pTEYl6bz3AgLJn2+F9OwNIcJeTtT7p3/XmPhfN0l+m4/qQAbPq8WgEbDT9FZfbk4MigQ7fVaBLZ/t7SpVe85QKHZvb9zyWdNWcFoaNEJ55gY5QLNgQUVw7U5KdN1rn7rDq3f/j+gBt4BIpXcTzYS3q28U7YU4au6XB/VHbuT8aJRW29YRtpi73WDbn4cSCqjkcvEm+4yCCCXqoBMURqLKoBYgqkBnnDFqzfFUVYl373befJo4fen86yCPazQeaDAm/kCFjRvyht3T1p76LTnOFdwh+c0U3f0vL
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(396003)(376002)(136003)(346002)(39860400002)(52116002)(6506007)(7416002)(38350700002)(38100700002)(16526019)(186003)(7696005)(478600001)(966005)(83380400001)(5660300002)(86362001)(1076003)(4326008)(44832011)(26005)(956004)(66476007)(66946007)(66556008)(6916009)(9686003)(55016002)(8676002)(6666004)(8936002)(2906002)(316002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eUZRZ1hkQ250TDJyeDQ4em1lT1ErWnUwTENjdmhJazdrWW1MdTRoZnFLLzI5?=
 =?utf-8?B?cVViQ2VjVkt5emNHQndqQnhLNzVrSmwzcVNtT1kzQWxyUStNSkVQcjdkamlM?=
 =?utf-8?B?UWxXNkVJc1E3Wi9BTU1VeHp6eGJyQ2VsT3N4VlBFU1lMeXpJWlBvcTl2bzRn?=
 =?utf-8?B?WUk2U0p4SG9XUTJUK3hkMHAvUnNnUTZ4c0djeWR4Z0ZKMUxzTXBhcGZ5VDJZ?=
 =?utf-8?B?RmxiV1JLSVlCeG1zTHMzRkErRUdtYXo2Z3d2ZGtwcFBiWjkwNTBPZ25IY0Nz?=
 =?utf-8?B?ZFlVU016VFNkZ3RiN3hibE56eUtrOXovcmZMMEpybHpYQSsrckplbEp4M0x4?=
 =?utf-8?B?dExqczBXdUt3S1ZEblhGbFRNWEZGUkJpeW85ZTFoMzdGYjZJYzhBd1BKQy9p?=
 =?utf-8?B?VVIzYlV3di94VXIrSjA3a25tR21RVUJtdzVxNWRwTWNsSHBablJqd3BXK2xT?=
 =?utf-8?B?aHpFY1ZhRXJERGY1Mk16OFdLZnFzM3BrTVpDTGdLSVFIcmNtQ0plY01YZG92?=
 =?utf-8?B?YzFjd2dOYWoxVkJvOE55N2h0NHE2a1Rkbis2SEVoVDRrbmJhRXZCbk1rWFdQ?=
 =?utf-8?B?YzdZV1NpY1FDN0dEK0dRWnpUYmZnR0c2dy9JNVFWaVlKemFHa0Vxd2pXODFm?=
 =?utf-8?B?S0RvZlBwVy9NVFNSOHpCYldJMmkxUWVkUEphcThuL1JKd045SUVJdlBJaFRX?=
 =?utf-8?B?NEFHUzJwbkxlUmVRSTZoaWQ4NU5tdlJRanJjZ1FCazg5a2wwbDRKQzR2bEIx?=
 =?utf-8?B?VUcwazBBMkpUTlFPQnFENDlJTkRBVE5DTlFscTFaVEU0WmNwUkx1TS9VK3RX?=
 =?utf-8?B?S3I2aWRnMzN5ZUZ2U1FGSmVURVNoRTIrQW1rMWR0M3haQWlPV2oxSkE3aWMz?=
 =?utf-8?B?NUpIdXBsaDQ5VG8xNXRTNkNpOUlkb0MrSnRBWmFzWE8vajQxaUtqUDZENGp2?=
 =?utf-8?B?RzJ3SWZJVW9WL2VKa1VZeDN2QWZ2ZWJHMWJuZG9TZGVRaXdHSkVYZi90cGJV?=
 =?utf-8?B?YXpnTlBjMHEvN1kyWnViVXhnSU5ONmpJeFVrakhjMmwzSzlCVjhjUUZHSmRj?=
 =?utf-8?B?ODQ5SlFBZFE1S3ZpYkVwcVR0dzd4Rm5wR3JnSVhRSTBkR2FsbFN4MFk0bFNL?=
 =?utf-8?B?ZWtwTFVpaFFCOFZER2lWVlNVbkhvUW10YjRNeGl2bk5FYXEvUzVKeU5qeXA4?=
 =?utf-8?B?cksyUHBNNm5qNDJ0ZDAzVmZmaTdVUVRwWldqRnpVd05yNHR6aVhoaDcyRXV5?=
 =?utf-8?B?MDhkdmlzYjZXWHZqcEJjN0MwdkJQbnRXdFI1akYyTGFhVXByRUdReS9kS09r?=
 =?utf-8?B?R0J4RitDdS84MUQrVG4yeDJScUYvTnpSb0F5dEYzNE84cHVLNldhc3pEN3E5?=
 =?utf-8?B?RUtXTlpTMGMxYUFxVGhjbmQxbFYzQXN5M2d1ZExCYmtzdFJYQXFxeDFMYUUx?=
 =?utf-8?B?d0syNDlsVUc0WG1JTWRvSzFsZS80SG11ZTNhRlpkZXJwSEZLaXkycXJDd1FB?=
 =?utf-8?B?bUxRUlhSK3Nyczlhb2xObUNKRHIvdXI3ZEtzeWMxRVJTWTVBeHNpc1paOXdh?=
 =?utf-8?B?UTVyeVo5WTUvWWRPbVR5M21FSkJSSGVyU1QwZ0N1ckQyVER6ZWRWMTBaTnI2?=
 =?utf-8?B?V1l5VmNDOEpDSEZzU0ZJbmNmRkRCeTRtamdJZERLemRjOTlJL2NuVVd4c3Av?=
 =?utf-8?B?ZkZURDhqT2E3OVYxZW12YUhzcEIxcXBHMjRWVWdkSHVRT1F6SG1CMjNMUXpw?=
 =?utf-8?Q?GZmjm6jvDeAqsEjty/+55LL0528VMDtiujDTK5z?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: def4b667-2c95-43fd-5aaa-08d92a71cfae
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Jun 2021 11:37:35.7045 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7aUTDt3usqluNqppdRzeqbnhEyBJqViFfklv34pRpelGhsE2adDzfoWkCD/05PCokZPfyQqWkhrynPomJ7r0rA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR10MB2564
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10008
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 mlxscore=0
 spamscore=0 adultscore=0 mlxlogscore=999 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2106080077
X-Proofpoint-ORIG-GUID: dBS_yR5-1gUze9iXPPv2oQt6rKhJpOXp
X-Proofpoint-GUID: dBS_yR5-1gUze9iXPPv2oQt6rKhJpOXp
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10008
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 phishscore=0
 spamscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 adultscore=0 mlxscore=0 mlxlogscore=999 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2106080076
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L3=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 08 Jun 2021 11:38:10 -0000

Hi Paul,

On Mon, Jun 07, 2021 at 09:54:22PM +0200, Paul Menzel wrote:
> Dear Daniel,
>
> Am 07.06.21 um 20:07 schrieb Daniel Kiper:
> > The MAINTAINERS file provides basic information about the GRUB project
> > and its maintainers.
> >
> > Signed-off-by: Alex Burmashev <alexander.burmashev@oracle.com>
> > Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> > v2 - suggestions/fixes:
> >     - mention the MAINTAINERS file in the README file
> >       (suggested by Paul Menzel),
> >     - s/http/https/
> >       (suggested by Paul Menzel).
> > ---
> >   MAINTAINERS | 31 +++++++++++++++++++++++++++++++
> >   README      |  2 ++
> >   2 files changed, 33 insertions(+)
> >   create mode 100644 MAINTAINERS
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > new file mode 100644
> > index 000000000..9eff2b8ab
> > --- /dev/null
> > +++ b/MAINTAINERS
> > @@ -0,0 +1,31 @@
> > +List of current GRUB maintainers and some basic information about the project
> > +=============================================================================
> > +
> > +Here is the list of current GRUB maintainers:
> > +  - Daniel Kiper <daniel.kiper@oracle.com> and <dkiper@net-space.pl>,
> > +  - Alex Burmashev <alexander.burmashev@oracle.com>,
> > +  - Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>.
> > +
> > +The maintainers drive and overlook the GRUB development.
> > +
> > +The GRUB development happens on the grub-devel mailing list [1]. The latest
> > +GRUB source code is available at Savannah git repository [2].
> > +
> > +Users can ask for help on the help-grub mailing list [3].
> > +
> > +
> > +List of past GRUB maintainers and people who strongly contributed to the project
> > +================================================================================
> > +
> > +Here is the list, sorted alphabetically, of past GRUB maintainers and people who
> > +strongly contributed to the project:
> > +  - Andrei Borzenkov,
> > +  - Bryan Ford,
> > +  - Erich Stefan Boleyn,
> > +  - Gordon Matzigkeit,
> > +  - Yoshinori K. Okuji.
> > +
> > +
> > +[1] https://lists.gnu.org/mailman/listinfo/grub-devel
> > +[2] https://git.savannah.gnu.org/gitweb/?p=grub.git&view=view+git+repository
> > +[3] https://lists.gnu.org/mailman/listinfo/help-grub
> > diff --git a/README b/README
> > index 685b01657..b1aa79723 100644
> > --- a/README
> > +++ b/README
> > @@ -7,6 +7,8 @@ See the file NEWS for a description of recent changes to GRUB 2.
> >   See the file INSTALL for instructions on how to build and install the
> >   GRUB 2 data and program files.
> > +See the file MAINTAINERS for information about the GRUB maintainers, etc.
> > +
>
> I still think, it’s a little confusing to have the information about the
> list and the source code URL in the file `MAINTAINERS`.

Yeah, I agree it is not perfect but I do not want to delay the GRUB
release any longer. We can polish it up after the release...

> >   Please visit the official web page of GRUB 2, for more information.
> >   The URL is <http://www.gnu.org/software/grub/grub.html>.
>
> Otherwise this looks good.

Great! Thank you for your comments.

Daniel

