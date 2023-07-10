Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qItrv-0000Zu-Ud
	for mharc-grub-devel@gnu.org; Mon, 10 Jul 2023 12:36:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qItrt-0000Zc-P8
 for grub-devel@gnu.org; Mon, 10 Jul 2023 12:36:09 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qItro-0000hF-TH
 for grub-devel@gnu.org; Mon, 10 Jul 2023 12:36:09 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 36ACRC67004902; Mon, 10 Jul 2023 16:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : mime-version; s=corp-2023-03-30;
 bh=tgt3rG8cna2kE9yCzYXhZoxrvMc+r4Y/5qQuggIJDKw=;
 b=gYjrxCfvKhORFcKKKyTGJI5JdzNX4Ff/WSSQowoSOZw6NlGtHTDoJu2IzkQQVP7qTBNx
 do2ykxtzXi7BoTHQ5pecNsv9neoipp42/yfuSTyYGKYb2rYeOpmWZZZzq5v17h5sOrnN
 OJ0mRQm8o0NbuUo+7/2jhoXlQsJNFtqRHwGjx++lfIwy00o9Kp8pQG5GHMfU8EcNRMSE
 pnUUp5XY1nM+qRw1dDdTs3VFDzpN+NwvXQKt8O9wreBewpOCkF11eoX5YPkyqfHHcKbW
 4I21fOCJV5hirAOnV05UjR6wS/IvIomjs1MU2hE3m39J8QaPcRetWm0WaBSj0EgMS2VC qg== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3rr5h11j1y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Jul 2023 16:35:58 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 36AFmKeY022123; Mon, 10 Jul 2023 16:35:58 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2104.outbound.protection.outlook.com [104.47.55.104])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3rpx847c81-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Jul 2023 16:35:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LIJwvv1w+QLGkzMqex+5tIccn+qRiPRCEWocUlmnfI8o/eQrng/FzSkCXfsgkJYoZIayP+VxLMkmwYVCoY8MIfd84DrJqXNX4edag5QfbSgryJxWy52+DkM5PzAPwxyciXdds10ZcwA+RDTGY2FxY1F5OJ4BvL5oALD/7TqJxf8aCkcN3y1iWx1eR/T1IFis+RxGVZVOC1ULJg4vvQabAfHMvUKNZenngPyAxLVi3lXcA8T+r1JTgIECss6xQjU7dGQ53T2GaDyMrVPGLVobnj4Ta2nJISR1AVu/gIKEncbHZ1eshMEDMrr/VKJechXH3Chcr7YyWQawrJ5tliKmSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tgt3rG8cna2kE9yCzYXhZoxrvMc+r4Y/5qQuggIJDKw=;
 b=HkyWypyJVsUKAdLJ1O+tTB+SHlugXjRDDzsRYRk9g6kUEoRzweWSH1j95cu7uQEgiQHYZRUMd9IxTH0Ppv00nwvjqwBbRPogdj19+tLkS2ryhwAFtBvTfgZtnYWAWBUkwIET9hmzXTel/jEp+UJyn0L8tmz09DwpAtoTHq9H/4zwV4djqXiE+m6jZUBTpxL3JDYvTe51KcLbEHPs6WjPUD/Pez599JnXc15dPptZCGGiGk/Dt/1Y7bxVGO2Rzk0BbaYoLoqZhxxw9eFtHDbwwSlQgZ31p2fKjkdq2PQDPX5iekNqtUlNSbQT3hVC8hpQbxBVWH7pygAh6yo9s4Nc7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tgt3rG8cna2kE9yCzYXhZoxrvMc+r4Y/5qQuggIJDKw=;
 b=H4lRSfL+Hs9togTNE6zygYM+kKNtMy8UlgJRO543vewMNANWRk/Zi79VFymZUqTFCwhZFt9ahLvGtl84JPn1GNFsp/BWWUJw9FcFc8JS8is6BXNPOEH0ryZDXodbmvmjzjCkZHqtWnThv5mrvAA596/RFzfQqd8GFkM5VGKlRGw=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by IA1PR10MB6784.namprd10.prod.outlook.com (2603:10b6:208:428::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6565.30; Mon, 10 Jul
 2023 16:35:56 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2d84:f65b:cde0:28e7]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2d84:f65b:cde0:28e7%6]) with mapi id 15.20.6565.028; Mon, 10 Jul 2023
 16:35:56 +0000
Date: Mon, 10 Jul 2023 18:35:50 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: GRUB 2.12~rc1 released
Message-ID: <ZKwzVDESj5DM63Ba@tomti.i.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="4P4SsU8YygfgLeEl"
Content-Disposition: inline
X-ClientProxiedBy: BE1P281CA0490.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7e::6) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|IA1PR10MB6784:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b0ebf02-82f5-49d3-799d-08db8163bbe6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: eT7+9bd/iDNUV0lDbxNl3sYfhcdP9kl/nzI0F1TAZYj4Dqp4pLxxkuMGse41SU9gjAYf1E5GwN1rTGHQfa8e2V5/LfhPTkzH/iNhB+pCL5fxcXkS2hpVPUm+lXMvv07bmZGgQvXisWH40n8hZeaxgRmdNsQnvB76XKmfmI/rDcsrKLb10lY2K2r+XuN/GdsKW1KnZwkx4qbu/5W1OGNx8j1T/emMd/2j76ONDHxnmePwJ+4ztq5fcroC6sNpGFDBxScBoWWEENt2F8zttvhF8PUrrukprL/ejQtBW3fPYODaUXWRH5gbXEaLlPsgNmvVDggEkck4Pw+NQiFpzm0VsccbmxQ2rtjg/aNth4Hz1TxiiyghcOXei5n1KdSoKKec+07SBaKEWF3cSMlzdVlP4pz9/Eu2zaq7KB0EFTxIhJNNTcj8E/Ds0Jvjl+4CHh/pAKb9iidznIeGOkf/StOrYhf801PNU2SWRswWQoLj37kW9bwaqH4bUdd5U6P0B/16wlKBTFbfOIIyB19LCGIfFXmT1GatUVC++YgczFHGDg2BgrK4c7TjSGBZdWPBIj5Jp4OnPm/fVEQ4rKYVCI+9ot8/2be8UhJWzBu5Fj2wO9CR4MZEMjVhDUO3FkPerml2
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(346002)(396003)(136003)(39860400002)(366004)(376002)(451199021)(44144004)(6666004)(478600001)(6486002)(6506007)(26005)(186003)(21480400003)(9686003)(6512007)(966005)(66946007)(2906002)(66476007)(41300700001)(4326008)(6916009)(316002)(5660300002)(44832011)(66556008)(8936002)(38100700002)(8676002)(86362001)(81973001)(2700100001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Y5RPwLTuf4kR5lP4OIEHUOl7VUgEbbiCyZruKtvhciL2xktHPYjUMO6QJXkk?=
 =?us-ascii?Q?Kylhrgj31EYXuvMXzdgbOPK0X8i6k1QPOENX2NgttGeynqlNTqiNXh1aocfH?=
 =?us-ascii?Q?Qqcn5ig+rgc/MASv47oPBO5cKH/WKwzhoHbD9uX1bKaOr/CIQ2W8DNaRmsfj?=
 =?us-ascii?Q?EjYBr2Ev6MyGhBMEiaM0SLJv2Ah6X2fOcnO9FHEgxZ9otttib4eLTEkc5QB0?=
 =?us-ascii?Q?eoorRsrAfpB1PUqvuwx+2XsQB/zvbqPL84c9WfV1g06QTMTOWjPa36WWJUt/?=
 =?us-ascii?Q?ysKDuiPXS1IMOHFu/TxV5aUhCjnBzxUX6GzzdZEc9WYJlHdqJy2o/wSV4I/x?=
 =?us-ascii?Q?wVyx9wGnDENVeHrEq6YY5cZmfdLZEvUdNJ+KT1aI+crLYTssh52arJNN/+WR?=
 =?us-ascii?Q?zEUQkF8FNx1re1bN9/dV5D+TWcfcNhrwYWMV+3HeVPLTWjHBVf1osKgFftlW?=
 =?us-ascii?Q?wDYONEzUJD6vqAbvGjKxduCFQjj+KK5sao6Qxiy6ygOEz7Ese9bpzYFfSAlb?=
 =?us-ascii?Q?PUs6+v/ReHeKHgshpaAktqPJUB5XnoBGPXYXYeo3AMH26yRBrGZvyzE+1ljq?=
 =?us-ascii?Q?j40McoVGYwMF9YAwypWvCUU67uIn1Emxsuw/IYhZ88qkkNik8eBqkTZL0kHU?=
 =?us-ascii?Q?qgzvXTUHhZHVCmersUGaPUpM+6soDErpH+sqLBd8+BB+8hnXOj8LAk+QssD+?=
 =?us-ascii?Q?u2P8g/Mi8cYZd2/6wC8gGqlWHf0bZxEk5hzDos23fYHuN0sHLvs9DpsdXEKF?=
 =?us-ascii?Q?rBxQNtmngCiv7p/1at5rsdi2sf6oZYusAYdTYetoKqsh9R0JY7zEUJ1c5U3+?=
 =?us-ascii?Q?3k+WmL3y3cYNzcW1x+mGRXq59X5oWnZaF0uL/fAOAOqyHGq6dQ2LTt5jSg8m?=
 =?us-ascii?Q?voDrJgo+ZSHMXz4HxUza8fiSpmE7VLyaqnLyeoja2jgKUfG3+AjETinImndK?=
 =?us-ascii?Q?g7ZF6MBoQqNBVeVvTT+liqWtsfKbS0Mw8/QVx6YZSZisG8IkLJAvb5uYN1qy?=
 =?us-ascii?Q?sSIcv5YXae/Z/nfAIZBe6Gql/pau88+I6UWGb61rTpNTWEc2zRkKkgDciGk+?=
 =?us-ascii?Q?vE47+QW+tsbp6QKxV2Q85CTaXZlvPCxd5NkKgCyWMtgu4uK74pGuE6f4WbgJ?=
 =?us-ascii?Q?7Eisk2DVCVAuwt2iUBAW7oTgyVfQ8KZ0bEv4u4pdIscbjmPLjKcIHL1SMqKU?=
 =?us-ascii?Q?ls/LUyaXc2mp6SeaPrMBO9UJ8IqaiQTYEJsIhJYVrCVI8osNuEcy1iWdwqVj?=
 =?us-ascii?Q?aHY32x6hPxCUjOJu63Qzlnk91SIoQq+VIX2PMZrYmHgeXb19+SxfgLCkoQN3?=
 =?us-ascii?Q?c5z7AGILa5yA2M9pzwLaWTwaENuz9YQr1fNag8QQYtC/AuGf8g81YVGmTaZO?=
 =?us-ascii?Q?Id5/L+/PgWwPFSXkAam3mKN7vCSsPxIxctqHX8MeTDx3gMZF7vjz9xvSjMMf?=
 =?us-ascii?Q?jIFdhyZ3YC9d9bsldmw55NyNgXy2G/99thAWwurbPWpNxm9+mMDhDQEWfvSV?=
 =?us-ascii?Q?0XNLCbkrRIz1Wh0x4RyTISZ/ocoojB/G0Ds6ZlxpZMHPDdEYt4Em/FV6fLAt?=
 =?us-ascii?Q?lz3OctAyXuiLTnuQa0/XcyxXZWxvOS2SSg8VMiGm?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 4UI9pv6mK1TJhqYwKrBYCy3QpBKk0X15S/i/FhlaHP5egSxfTjkK/OjdHu/2U64FDoXxUd/a8K2F03rE4MWJBTReby7qpcae8FBEt+o8NkJkqS8dj/2AfHW5TeR5VioO+DUxRwxBGGIXa+rwIIWdSBIUH2UP3PxUyGn95yFNN0j0lfdRx06mKctZwfGkq57+1/N6GxrYPvEf54wAu+y3+xq3ziJ7p8O7oSaAT8tBVNo5KD4ykBpsW8PpKgHOWC57bvLBcwxssKE3fvp7GT7s5VH+JFViAN3Xo1z7bZicHnsGgMad76RVgtpdulLxTtbt+pP5TdbdMzAqzRaqhMCiBuDrZptHYDJnl5+iltM3yQrdywx3zEyiJs082caTrlDrQAFNwEfLJqsbNazW8kpbpiz+BaJGwOPcqI+IhKRZqllmw0YFHvmsh6P1fPDHvkUnlLIFzxUyjL+2lbaJHtD92tovs4f4TIIFKxKsnjnrFQzfxi3X0WuqpkRsE5meX4mAZcgMPTkoETMLr40oN192myrMM929X3FIHGzTKY3ks7YlXBTaLKs5hgjhn5Z4xzFdmcwrmoSoZyQhyebu2PAfd72yLDoFWHD6QBVjjhIUJtrmYvC6xRm1tjmqKoaqA5zq/GuNph2IQzIoOle1MRKYhswGRDd/T48vsqdR62Gl60wiMyRDkZ1EgkfX2LP2HTbMAYydl64K4QNUQgIriGPiF7yETqy227cY7BhJaa7UJLeusVLpAiIbNyT5hpAfkI2F82QnN7tuUuZX+gDcxCPUOw==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b0ebf02-82f5-49d3-799d-08db8163bbe6
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Jul 2023 16:35:55.9022 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c4grzJJLSbR2+cuO3p9BJZG5jS577uj3HwKIQqXggDarQhRYNqang4xzRBsgRHJPHDI7SMceEu53lg6MDXKFUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6784
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.591,FMLib:17.11.176.26
 definitions=2023-07-10_12,2023-07-06_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=940
 adultscore=0 mlxscore=0 suspectscore=0 malwarescore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2305260000 definitions=main-2307100149
X-Proofpoint-ORIG-GUID: js4zkH5LB8rcaaH9a_mmOkhSxkCzsqqM
X-Proofpoint-GUID: js4zkH5LB8rcaaH9a_mmOkhSxkCzsqqM
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Mon, 10 Jul 2023 16:36:10 -0000

--4P4SsU8YygfgLeEl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

The GRUB maintainers are proud to announce the GRUB 2.12~rc1 that has been just released.

We would like to thank all the people who have contributed to the project.

The tarball is available at https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.tar.xz
and its signature at https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.tar.xz.sig

Release is signed with the following fingerprint:
  BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166

It's also available as a signed grub-2.12-rc1 tag in official git repository.

If you do not have xz support alternatively you may consider file
https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.tar.gz and its signature at
https://alpha.gnu.org/gnu/grub/grub-2.12~rc1.tar.gz.sig

If you want a binary version for Windows (i386-pc, i386-efi and x86_64-efi
flavors) it is available under https://alpha.gnu.org/gnu/grub/grub-2.12~rc1-for-windows.zip
and its signature at https://alpha.gnu.org/gnu/grub/grub-2.12~rc1-for-windows.zip.sig

Translators can use http://alpha.gnu.org/pub/gnu/grub/grub-2.12~rc1.pot for translation.
The pot signature is available at http://alpha.gnu.org/pub/gnu/grub/grub-2.12~rc1.pot.sig

Please test this release candidate. If we do not spot major issues we are going
to release 2.12 in a month or so.

In the meantime we will be looking mostly at the patches fixing tests and
documentation posted on grub-devel up until now. If time allows we will also be
looking at the patches which introduces new interesting features which should be
merged after 2.12 official release.

Daniel

--4P4SsU8YygfgLeEl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEvlwjIJrN2s6yDbCijIGJ8ZiMIWYFAmSsM2UACgkQjIGJ8ZiM
IWZYgQ//asKHPRdfEXiFvj/o16CLdszUbUariqERx1E0EFSuElhBVF2h2irexfwV
sX9HO5q+qPnf55sYbjoVtO/HB6NfQu/t3V9pUjysUoXvmJZBHws2+kR7ES3HPo5s
Bvd8+8ixclmrdXR1XCyzivkvuADYJOitqcyla3oFgBB/xRVfiuYztshO30fsGfoX
n8RpOPXFsUREc6UqISwt+J8eFutkvNLk30JPguaQUd5wnSDcVWZKAh4GGhV49Rau
MtqVQaBQG4GsvIz0uEHlU5sS8it/wpr19+fuGjOisqRntnL65ZyeoeWs4oy/iKD/
qkwHOBI+XJOCMwKifXIejQCkLjRql6CLBzCfanv1cWG2Pq/FEqU4N0m+4gpRTc7E
HJuV5naIWrXMSwpaOd5WW3vZc93tCQdHpOwDcrQBKBd3PjnOK1IhiKpAh+ra0hFG
cnfWXF9Ba6JlQlNCh/xNd8ykPUJKG+uFe5SqaKs2eu3EiCPZMn44MPX19yIDbPY1
idrWedt5GOdhwDuupDwxcg/A9Ft6kONpNOgh5oLdg1oZURjc/bFxGV3i0rurhBxK
+pIEi62lrow9UVLtoQ44gWcPuGL0MV5X+jB6C/olmI4NIFD+60UyN78Et7Q4VeX+
SmnGv0Vy72S1AonRhF8jClRH/9+OTpO8MJqW09Hah9NpOquDkXQ=
=W/t6
-----END PGP SIGNATURE-----

--4P4SsU8YygfgLeEl--

