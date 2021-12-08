Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1muwxn-0001FI-6E
	for mharc-grub-devel@gnu.org; Wed, 08 Dec 2021 08:26:27 -0500
Received: from eggs.gnu.org ([209.51.188.92]:46772)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1muwxk-00019Q-0K
 for grub-devel@gnu.org; Wed, 08 Dec 2021 08:26:24 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:36944)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1muwxb-00065E-9j
 for grub-devel@gnu.org; Wed, 08 Dec 2021 08:26:22 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 1B8CxWaF013664; 
 Wed, 8 Dec 2021 13:26:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : content-transfer-encoding :
 mime-version; s=corp-2021-07-09;
 bh=AUCn4ZwN2xK/lFKFxz1sGlW1F5Q0TgACHLuQ59+PrJQ=;
 b=xOt5T42BuRyTL2ijgS+oUjCn3E33GhBc3+6L1Q7RLblbGT9ZBfYYoR9qFWDInLaLuKME
 9U9glKq5eGLe9Rs6TaynxnT1ADxwAAa3q7ve+UV0/cmGaK6wK3IPyaFwSTKX0d40uVqf
 iicHeyuxhibKxEK7Ghq5lEdfBtI+HGracvPRIq1qyKaUNO1wg4+JZM0veAgyOrd41R1s
 Xir1F9ntfJo0oM94r8w5m5Ez6uKm2et8DoEAlVNYynrqPhd49ACnYEmLd4HIN7gER48p
 NgERapAd8OXZrjQagvoPWTIgfYUpkGyJeMBPSsg/oAFfR7oa3zybxG6y4wgpHJNx9kiJ HA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ctse1gm2d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 08 Dec 2021 13:26:01 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 1B8DGifM074414;
 Wed, 8 Dec 2021 13:25:59 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2109.outbound.protection.outlook.com [104.47.58.109])
 by userp3020.oracle.com with ESMTP id 3cr1sqqkwe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 08 Dec 2021 13:25:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=nJp1ZMiIaxmHMToPxTbR5fZrdDNN0n1vfhcuKgcnnqs7rHl4nlVh9/Iu9zlLDQQtbEU5bQ9VL5Mq+GCsMdoUMYdivoLEPiEZR6Ka+rSUdaHPt3x7udDUDqJOuKQFTPwDfQ/O285sPDaQiGz89OKHuHCetZ6HPl6mxpeTcospdTzWaMSqEX7k+62oqo5R/XVyA5gtZFbyZewpHpW+CjklJUdZxQPUILq2Y9r4LZV60chcvXoFZAc4XZ0N9vuFBNTE6QCiMD0N8903j3g+WE7yoNTfpmbLF8R7IT6iMebpuDRZkXIfIutSfDj4MwZkMc1NN7Muq6NpgXS/j0dgxVZQtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AUCn4ZwN2xK/lFKFxz1sGlW1F5Q0TgACHLuQ59+PrJQ=;
 b=f1y4FhrQvUZ0KBo+vWGgGFaaeMhB1ZQRE2JbkiwjYMEiVyYmwiayKnd/WSFfktwUqz+3S2dXYngKSs8OC2rOp5ObHcrBAM3o4Cvv4mTcYmyMQzy0AHEoFt+TNbdBBuP/GTn7OoeYJpFoaHwyWQRFhifxrx7yQafchDA1jtFTnHRTAMd771lNErTS+Nh6+PZP6LLx1RuzZsZi8HbbLpEa6E/MBwnphUPudrTD6FbAgUw0xBavPkJOWkAIGadHd9h9y1UyF9G+aKwvcJDvfkBTybdWodE51NREraS7Te4Gt6Iy3tH/p6bqLKFnvYvKO/7Sz7RSO+/N3nnpbEsfe4059Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AUCn4ZwN2xK/lFKFxz1sGlW1F5Q0TgACHLuQ59+PrJQ=;
 b=klaW8BhZjbSA+B5XWyZXjvL883T5pLd5S/oaLS3LB/VzSmBi9uyggQMcoKsZXvnqnweWt/IaY5KS4e37RQsptAKfZbbK0fSg1xwMZgYdNfvgVugeM9GmSkv3MhMYuYo0pJ+Ale0p8+U1+EnRP9WSdteeuBmPtYtldzhj3Xt6D8Q=
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by MWHPR10MB1981.namprd10.prod.outlook.com (2603:10b6:300:10c::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4755.21; Wed, 8 Dec
 2021 13:25:57 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%8]) with mapi id 15.20.4690.027; Wed, 8 Dec 2021
 13:25:57 +0000
Date: Wed, 8 Dec 2021 14:25:51 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: michal.zygowski@3mdeb.com
Subject: [ANNOUNCEMENT] FOSDEM 2022 - The Open Source Firmware, BMC and
 Bootloader devroom
Message-ID: <20211208132551.4ibkgymsiyda4q5x@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AS9PR05CA0036.eurprd05.prod.outlook.com
 (2603:10a6:20b:489::20) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS9PR05CA0036.eurprd05.prod.outlook.com (2603:10a6:20b:489::20) with
 Microsoft SMTP Server (version=TLS1_2, cipher=) via Frontend Transport;
 Wed, 8 Dec 2021 13:25:56 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ed076eb3-894b-49a8-d2f4-08d9ba4e44a2
X-MS-TrafficTypeDiagnostic: MWHPR10MB1981:EE_
X-Microsoft-Antispam-PRVS: <MWHPR10MB19811CD39B304AFF1C42D343E36F9@MWHPR10MB1981.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: vvLm9NGjAqR2oi3kXE0JDd56Y0cPIdPe7qYBo3UTHEQDelocdWic1iexof4Hx7slImlr0rtWZDwstpcgtm7DqMGVz4hLtVmcjsW6eElcWiLiQHx7sdeJoKf3ZpFlyNSb74GzSMqJevNLrWpkiGFCLHGHV92gsvljCnFygin6a8F/L7UfDpOAGCa82bWAKp/Ud2CBHDdQE5IgXFM144TNL71C1oeCDui3vpTizyx/0GlUKp4fxi6GyidrkzkSCyykB3/A6J/2lK6vFc0CpcVmZRqswZ2NqR1DmWAvWuwZi+8Z7l5Q2B57VFDEekJ2U0fdeKbSry34+B0yWAEv5vchY1Zgg4BQ2plUFv6/kOfJTqMalGKp6gMn25I/ah0lDXF9OGO6CiUPDVBtuUvbcqKBVPFbxYG+RYRcIYlPKQ2hPg/Y1/7q9PwuB0FE6ShqwNxoBXDFDL8cP0iKcJ4ZUENALvph/eH3XjuqtLyPDkytZohvCyO+SlcA9SScW1buh0soNjPG25V4CTV7EuxHuHmqHytSt37BWBVwIiM5mtf8638ZPl6GF/ClPM7AzJ1cUXs/XFL4F1tnxZqATWXiJtdRB1KTsPKUBGH1jMr41CtVxvbKH8/MbJlMeA5Bq1YvqJ4Y/cMXaRP9/iOqf+EdquXClPZZ+zB352mx4oahqXZsYHQUqZLcycySDGjoRX9tatBsrKu6ZxkNFqjNkTtnduzo9T3lW/TUtnCw23qkwL0X2vIccL+CzMhoNKTKJjWZWjz7SbIwllh56L3OrE/359Zjj3/HAwQGCRheyRbjmGMe8SCBgIs4qnb6P+A6fwHFE6/M
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(1076003)(44832011)(4326008)(956004)(83380400001)(4744005)(6916009)(6666004)(66556008)(38100700002)(9686003)(966005)(55016003)(26005)(316002)(5660300002)(8936002)(52116002)(6506007)(86362001)(2906002)(66476007)(508600001)(66946007)(7696005)(186003)(38350700002)(8676002)(533714002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K3Vxa0FyZDZPaEJZZHhGL25XYVlhQzhub3J1L2ZmL21wWGtyNWFJaDZ3Qmsx?=
 =?utf-8?B?MlFkaFBlRGVIUUZpRXZFTUFNNitVN0tMSi9uSTJ5UXg2aDlCKzZadUFFNlRF?=
 =?utf-8?B?SG5sUXFudG85STdPTXgwZEJobkdnNUc1N0xnOTdBMmVMNlREa0NXUHhIdHk4?=
 =?utf-8?B?MlpyT2VTY3VNdk1WWmUwbjdXd2JvTnlQeXVNcEM5bytkeDNWUHlwVjh4Z2hs?=
 =?utf-8?B?Sk1IbVgxbEIwRWhlMmR3VGFBdFVReWdXVnNzTHVna0FyRk5FRitocUk0Zlha?=
 =?utf-8?B?SmpPS3gyNysvR1FVUytxRkNOcWMxeDRDZGU4UzI1RDlTREVUQVc0L3JiSm8w?=
 =?utf-8?B?WThPZml0RWRXVXNGWXVvS2Y1UGUyaTdHbFpDa250NHVYTmM2ZVZQVVdxb1dF?=
 =?utf-8?B?UXlEZ3pwMFNhOWU4b21DSVl4eDJyZnVCYlpIM1JVVGVISS9udEJyMXduVmxt?=
 =?utf-8?B?SjI2bmIyd3ZpZnpWb3o4MVgzZ1lrUkh5TGZZYTgvU01lYnloWGgyK3lVWXFH?=
 =?utf-8?B?Q01vYjVYQmlJTHI3cDdXUE5jQ0Jla21HSjR6NTdaUnludHZFTFJ2Tjh6enNI?=
 =?utf-8?B?WmR5UFNFNTljU3hYMVFnNUErLzFSVnJXaDZaaEdFVGNnOXBDTG9CbGJNWWJ1?=
 =?utf-8?B?TEwvOVRGM2Z2ZmdFVTFiL2FGbWphK3dKTE9IeldBNkt5WTI3WXRnbjBrYTYz?=
 =?utf-8?B?dXpZajhuU0o3elVkMzNGUE1VVlRGSmE5U2dVd1c3NS83c1ROZnZXckpyTWJV?=
 =?utf-8?B?QngxVVhmbmlyUzY3R0plUDJzNHNQWEEyNkZqelRUMzdmamJhQmVnUXhFZ1dK?=
 =?utf-8?B?M2NObzJzM1psaUY1VC80QUJvZmJiV2wvdUZQS1Qwc1RxdWVXOTZBOUU3b09a?=
 =?utf-8?B?dTk5NFVLQVZxdmRFZ1F4R3UyQzJHRVNUbG0zRkZ2N3ZzVFJYNzFrbUF5TUtV?=
 =?utf-8?B?V2MyNjlaQU1WYkFaKzIxdlkxaVJpeU5hd2NrQXBKMEFybEU3L1ZWUW5wRFJS?=
 =?utf-8?B?YVhRdU5FS0tSSFZDSzhJTVBjZU5aZE1zS3JMR2gyMy9IL2R2R3MybWFjZHJi?=
 =?utf-8?B?eFNLQU85di94SjZPeFZtWGI5QzNxWjcyUUdLaWN5OFo5YS9iUXhMZ0tiYTdB?=
 =?utf-8?B?U1pLR1hJcWwzZ2lCV3VCYWhGUXNZaC9uWjdqVEdHeTc5ZDBuYmlOc01MT1ZZ?=
 =?utf-8?B?TldkSXpZZ21ibjNtZXFCS2lBakZ1R0xJRTdHTkNvOUpkM3pUSm0wbXNLbDZm?=
 =?utf-8?B?a3FZQkVIZ01xdnBHb3hEUTk1c0poU08xUGtuWTJiSi9aTXJWQjRNdHhWYzZy?=
 =?utf-8?B?OEpPdWxXWFBhalMzQk84Zy9sWmd4R1BRWjRzRFJPMExBRjdwMUtYSFBjRDIy?=
 =?utf-8?B?MTVBVFNpSWZzY3NnVHkzVkxoZjVRajlNa2RUY0UxNG11Y2J6amhETnllVTJP?=
 =?utf-8?B?LzNsZ3FiUGt2VFgzd3dHR0pnTzdRZVpReVY3b3VDT3dMbXZNc0o5NWZLTDls?=
 =?utf-8?B?cHJLR1c0OVJWbTM3TFhjOHZRUWlCRnBTQUZWNjluRitJM0tZQjBvNGVJWm0v?=
 =?utf-8?B?RWJXMW5LYXVPcDJtaUpHWUlqNnN4dTAvaVZqNnFNYm1kR1NXSlorWEJNRGIr?=
 =?utf-8?B?KzIwREdoazJ6QmtIUzRSQzlVSVBLRkJGTmh0WWtydFVRWHNwUHhIajV5WkRt?=
 =?utf-8?B?OTRiNmkwZXVvOUZYOTV6VC9WL0cyYTBJcnZDVEM1MmZNM1RqNGtVVE5sZzZG?=
 =?utf-8?B?S3hielUxT3EveG1UUmNOVTE3RGUvdW9iSGdDQTRpa1RWY1owM01wdE1lY0c3?=
 =?utf-8?B?aG9sMHo1Yjh0Z0ZORzBZR2pYd09UUlE1SlozTGhZY0thUmdqQk9EOXBYaFp4?=
 =?utf-8?B?VnZNZ1ZoaENPWnIvcWdSMDJObnhKbmdjK3hwUndXQTR4SGk2bFBqUDJNUkNT?=
 =?utf-8?B?TkQvdFBnODJTOERvdlpiaXFQckNpNmhpa1RFQlFibVRJWkFsL1JhRUFaeHZk?=
 =?utf-8?B?WHl0SzFqTU15a1Z1NGhwMTFFMVJFUXhlNXZMTjU1WTNWV1VlR1I0WkRxNjhW?=
 =?utf-8?B?NGVxYjNSN25tUlUzcHpnMDlEWUtDT2I3OEV3d3FYd3BtU054THhtR3RxdHIz?=
 =?utf-8?B?R3hJdm0raHJGYWNzWEU2azZTUFBPRUVpZGFNQWcycWFrd0ZGRWIyQVA4aEhL?=
 =?utf-8?Q?pEFMeAdM72qEQxs4lrTU2g0=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed076eb3-894b-49a8-d2f4-08d9ba4e44a2
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2021 13:25:57.4767 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x3F3ZF6Vz1hMW9WznBsKThhUoPmod/jqxiNW6ZUN+L+4/HRiocWVDOtkAzh0nxZlEI2jXgc/N8sYJuPR1g/M+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR10MB1981
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10191
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=799
 mlxscore=0 spamscore=0
 phishscore=0 bulkscore=0 suspectscore=0 malwarescore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2110150000
 definitions=main-2112080085
X-Proofpoint-GUID: A_Zi6IZozIeExkefxXLiGcWk21jpZXvP
X-Proofpoint-ORIG-GUID: A_Zi6IZozIeExkefxXLiGcWk21jpZXvP
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 08 Dec 2021 13:26:24 -0000

Hi,

I am proud to announce that Michał Żygowski from 3mdeb and I are organizing The
Open Source Firmware, BMC and Bootloader devroom at FOSDEM 2022 [1]. The Call
for Papers is open until 23rd of December 2021, 23:59:59 UTC [2]. We want to
encourage you to join us and make a presentation or lead a discussion about
your current work. We are looking for proposals which are discussing
developments happening around firmware, bootloaders, BMCs and platform
initialization and boot process in general. We are also interested in
presentations discussing security aspects of firmware and various boot
components. If these topics sound interesting for you please do not hesitate
and send your proposal today. If you have any questions please drop us a line.

Daniel & Michał

[1] https://fosdem.org/2022/
[2] https://lists.fosdem.org/pipermail/fosdem/2021q4/003320.html

