Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mb5oZ-0000Kf-Mk
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2021 14:50:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38618)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mb5oX-0000JQ-1V
 for grub-devel@gnu.org; Thu, 14 Oct 2021 14:50:49 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:10194)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mb5oU-0005nm-Fa
 for grub-devel@gnu.org; Thu, 14 Oct 2021 14:50:48 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19EIFg3J025078; 
 Thu, 14 Oct 2021 18:50:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=kkOF4013lMz9O4A2wS3ATnrTtxVz6MyNBmkK2TlrF4Q=;
 b=XogWCsYyBHf+XSQ973SnjnUTNsldB24irYdf2ZVwJYGDOdc3cFvhmizkFrWcaBQCC731
 gy4uodfsCvvpXdl2G1kndH956z3WEZshWC5bn7M4HaNWm4lcXmPefyXu1jxbYKQVVgXm
 rhZis11ow0qMZyMQCfkEFhHHjmG0BxNILtXf/m+5vXO0TyL9uyh3s2dBWBhaE3sqkemz
 TWFIoN0bT4TpksKf9Pg+YyiLp7uciThguZnxgvbnB7ASCV5foeu76kTZSlwmnQy2XUQY
 W9lqAnpvkxlfY3GYhNOquTyoIpgIiYNENWsimYkh2X6mEs/GquE+jhFxafMJHxqsALVU Uw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bpevad01p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 14 Oct 2021 18:50:29 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19EIjGB1011365;
 Thu, 14 Oct 2021 18:50:09 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2045.outbound.protection.outlook.com [104.47.66.45])
 by userp3020.oracle.com with ESMTP id 3bkyveh5ep-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 14 Oct 2021 18:50:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JjYOGWZGzKocH/K4bk5qy5OKtthI3YVL675hAaOAv3TIkMizj9X5hsVPBZaNCYn7MUYt+aUeZG72IHTS4soZAUhfuhSlaU1bRy5FO73AdJTVBEtK8F4OwMQawh1ZjHXa4XcOGxzjIJVNGLnN/xsgY4HD57Vu4P1l+cu1mtsUzPWdo0SEPLAYBQlHSjhziuPrAu2/xdQWkp0OAu66Hr+WuANUKlcAAkACQja0r2dBm29X1Jhw4P1uVIgJsysYwvT1T8D18N4eOLEjSq+e6EmQLoGYjfwo/cQZ2OiNVKLIzgperf7azcW/oewvrkkSyB7jkFy3kzx/MvA7yV72+J5Krg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kkOF4013lMz9O4A2wS3ATnrTtxVz6MyNBmkK2TlrF4Q=;
 b=c/gOoCr/YbHlaKh5YPfgx3iUmMz8BPGbkZm8b6LgqeUk7A/FZIXISnQfZGU3e2bOCA20DPvLfnghu9cRVXyfIWJlHXUO9yJKFvrrCanO5rHY+K/Imzuxl6r7ObTPZune2ECwh3MhO3APoIFEyaFNeh1etL5yChe1H+3HDh5/Nx75KZjlbnte64OLJWs6Dfu5oY4vvG4GM4GDfWN4h9YAhV0FtCdYoaatY6dT+cStkwGlT6nmc2xfA7BrBZ3AiBcrfT3YW6KavBQVqImO6ha6MU0xPJ+3D+1t3qKuDSAA3ta11JkfiL4piYx/n4TnBhONGJTwmDMFLAklG+nB2RcV6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kkOF4013lMz9O4A2wS3ATnrTtxVz6MyNBmkK2TlrF4Q=;
 b=d7DbRvAJ8EHRPFbzzTSEY3H7KnBeYNUV6ynugANS2FGdhqN69kIglsNR77+GEAoOOzmoiI0YOrJDpgAo1Ewk2G5IJExJs6jC9qQbio95dgg4eCK5qETAiyhpPG5jjo927XM35S+3TPMy1iuuuBX9PRCDmZfYKWjNzIV2PCzWrUM=
Authentication-Results: altlinux.org; dkim=none (message not signed)
 header.d=none;altlinux.org; dmarc=none action=none header.from=oracle.com;
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by MWHPR10MB1918.namprd10.prod.outlook.com (2603:10b6:300:10b::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4608.16; Thu, 14 Oct
 2021 18:50:04 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4608.017; Thu, 14 Oct 2021
 18:50:04 +0000
Date: Thu, 14 Oct 2021 20:49:56 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Nikita Ermakov <arei@altlinux.org>
Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Leif Lindholm <leif.lindholm@linaro.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Andreas Schwab <schwab@linux-m68k.org>
Subject: Re: [PATCH v2 0/7] Add LoadFile2 and riscv Linux loader
Message-ID: <20211014184956.ng2ciztwh3mkexn2@tomti.i.net-space.pl>
References: <20210602211235.377366-1-arei@altlinux.org>
 <5805a009-4476-a76c-6a52-d3367c879ac4@canonical.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5805a009-4476-a76c-6a52-d3367c879ac4@canonical.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6P195CA0077.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:209:86::18) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P195CA0077.EURP195.PROD.OUTLOOK.COM (2603:10a6:209:86::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4608.16 via Frontend Transport; Thu, 14 Oct 2021 18:50:02 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 89db1879-b5be-42ba-edc9-08d98f436f6a
X-MS-TrafficTypeDiagnostic: MWHPR10MB1918:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <MWHPR10MB1918A16ABACE7CF8593B98BEE3B89@MWHPR10MB1918.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: K44RdXsc5M07H88ySRAaeYb+jKYYatfs/tBMN4xKwnr2TTVZmRBGwoZKmrAVHr/ZEi7vavyMAnR9/SlG1mGtWPnhzkztvfLyAXJ9mn5umncqO4q8tCpx95f4bjGWplZUgikPEhbqtrsRudrOlnl6pscgVrCt+lWjsy7nsfZPCLUHAUTlG10d20oxUMcNAVqNE39VI7NUD9hpLWynpa6MOM8OjXWMcVEYDnCYt60nPa6zRMtk5y2JW7VRUY19QdN/zPhwDiRZl7WObEJIzepKPKp48twb7Hw/aaTgsVbu0EE0VwZUWp46x7oK+QgQ2gg65oUcYxeZJo/CMJG4Sl0vw1vybfEZ8QroKzl+lrMxK3UDSeyxjWIK7PogA0xHdnLFIzp7pUsPe12PCine09dV95EBD6eQwEqR6PgH5DJJNwBQ4Q+WY6guj0YrPTJHYiklhIETlY2TeRkw6CE8jufFRN3zGt/pueDIszu+Vv9uMhr/yIof7no+CMiDLWKyDaCYozrMAGABOpX8tWj3rxHdeiIKtm4xsI6pGalj0FHqnTOfiOAkBFGRqb44rQmParS5qk2xonyPD/fmHVk6BkwR2QX7+4Ce1rtEqNe6hmEn53aseGw/0ZxduQic2K1fQgp4vzF/nOxUMFJOiqB4ygElMpZHq08L72bi5dE3dSREaTpL5K+xdXk4/Ot299AyeDm51GsjY5rwYFoD51xiAnJA9g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(53546011)(6506007)(6916009)(1076003)(6666004)(66946007)(26005)(186003)(66556008)(55016002)(52116002)(9686003)(7696005)(66476007)(54906003)(86362001)(508600001)(8936002)(8676002)(83380400001)(38100700002)(956004)(4326008)(2906002)(44832011)(38350700002)(5660300002)(316002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TfKqSmK4g361JTtD7sZfYkMFN8jW9AAc6hprY7ZrrQKcUyqnrzp15AU85Slp?=
 =?us-ascii?Q?jbf9QG4vVuz2ue+FlkbZyed31WsfBVNhiDB7FQfeCfO3tIR4FFCEehHhQoMv?=
 =?us-ascii?Q?7dxNXYyA3NFc5WYcf+grMeKv4hLgRW1dBXFVQTFagVMHJ1CMlpg1ui42RFMi?=
 =?us-ascii?Q?Pbxnkb5KndqhPWOLo1ka/q75bmsBVmzSaTwUuJ1T3++uFoThgy2dJyGHotr3?=
 =?us-ascii?Q?lZVTt1FP+MsByYTckhyju/jDEeXU6cuWLRofRhxf7cFtbhVJI7b9T4/w0bFM?=
 =?us-ascii?Q?Th6PjD9Ngt2cdxoHYsKFtt5G4B0G1fhkkQWEJZzsSjQUSvcy5Zkd2tJoWDUv?=
 =?us-ascii?Q?h28GtVMuGPp463y4ACcVUKmZRzhByN10y8r5AL69cQo4Dy0M30FqmpsrUrkY?=
 =?us-ascii?Q?yG/RaioExLryeAg7fv5eg78c27H/5EqcrrRs1z+h4Id1tlRNUqZh6UxHqHSn?=
 =?us-ascii?Q?2hp1CL1wVKgcrLjbGVTD3khgKIx2uNpGvYEonVxJ19TcC0ag+nmfjaqXzMci?=
 =?us-ascii?Q?B25Kq6d9eqReGklE4dHzJwmswgGa3I7ilm0ZMqrfnmXu+pWQhZBgpzgQ7lgA?=
 =?us-ascii?Q?qcrDmoNoWfO5q+QJKQXzSXZq3Lvjf2XtPYK7zWDhW9rt051NNFt0xftVrphM?=
 =?us-ascii?Q?8KS75tg2WW1z/ZazN9Rx7o+5Or1TkGduy6OapVGDncYk9i2h1BKcLW1YdFzm?=
 =?us-ascii?Q?LhQq6FzA5C9OeKGuRUYpjvsta5flZdCa2fhmmx9HzROi+dy7DTWnHw77jLzB?=
 =?us-ascii?Q?ZbfZlD3RS9S5mhqmUO5bg2YvfMOFEMjv/uQRYqSjXnLpWJkZOjp/qJvhLRl6?=
 =?us-ascii?Q?VEEdFpEAIATwHsjJOu2w0bqKeB7IImu9j6E/kgUNJjiRvMI6TXobu1FZBxUK?=
 =?us-ascii?Q?g3UW//ZyzntTu1QSqHmO0n9nW08zqnFtmWZJ4/VceuB1wcOdQmXXfIxwENOk?=
 =?us-ascii?Q?zjmXZf54CRvbzqZKkBw13pOYXEOMdAlGE6cP4+ZkDE799d2hu8Xq5djJKGD5?=
 =?us-ascii?Q?MUA6pcSEZ6zth+N48G86j7wMfPvqBE5fnffcSpV1u4zC5nRJIwugsjThWlXV?=
 =?us-ascii?Q?GNQ8Nm6w60jcNuqZc3y+tKAbky80qAhlrTm7lifNtmHQUTclNSMyu/9w9t7s?=
 =?us-ascii?Q?YGzxkb4dAuAEv20H38NzQI4au66tFYDaDiWieZZmsBcXTmPtL6r/01RQOqEt?=
 =?us-ascii?Q?8Zk3841EEGXoJjFRdbRY0iJQBuWMVg7DPhbF5Fc51ORnw4p15+FPyssLhRX0?=
 =?us-ascii?Q?hov7HMcpK0CmVBcvdI8GI/wZzSzIo3CTf9/VjFxhv4TjtuGc7hx83q1CQF0v?=
 =?us-ascii?Q?rJxfpCaVHB9hOvECzKLxBejH?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89db1879-b5be-42ba-edc9-08d98f436f6a
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Oct 2021 18:50:04.8238 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hSOTvYAffQo4mFH+xMANU4BVa/dgqeJRannsFNAPLOP81G5QjlEaP0YUxmMpQIlFq2uoAVWjvMe08jCRLUMJPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR10MB1918
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10137
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 adultscore=0 bulkscore=0 mlxscore=0 spamscore=0 mlxlogscore=535
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2109230001 definitions=main-2110140105
X-Proofpoint-GUID: isUxDvHABKQGF123sffTPvygzgBTXz-A
X-Proofpoint-ORIG-GUID: isUxDvHABKQGF123sffTPvygzgBTXz-A
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L3=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 14 Oct 2021 18:50:49 -0000

On Fri, Oct 08, 2021 at 07:46:17PM +0200, Heinrich Schuchardt wrote:
> On 6/2/21 23:12, Nikita Ermakov wrote:
> > Hello,
> >
> > This is the second version of the patch series. The patch series is almost the
> > same as the previous one except that the Heinrich's suggestions were
> > implemented.
> >
> > This series contains patches to add support for LoadFile2 protocol to load
> > initrd on EFI systems. Also it contains patches to load Linux kernel with EFI
> > stub on riscv platforms and unites arm and riscv codes together into common
> > loader code for EFI systems.
>
> Dear Daniel,
>
> as all open questions regarding this series have been resolved, please,
> consider the series for inclusion into GRUB.
>
> The RISC-V platform specification requires support for booting via UEFI.
> Redhat/Fedora, SUSE, Debian, Ubuntu are all working on RISC-V and are
> therefore in need of this change.

Nikita, may I ask you to rebase this patch series on latest master?
When it is ready I will take a look at it in a week or two. Sorry,
I should do this earlier but I am plowing through backlog and trying to
not get more stalled patches.

Daniel

