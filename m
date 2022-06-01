Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nwU5e-0006yJ-BB
	for mharc-grub-devel@gnu.org; Wed, 01 Jun 2022 15:33:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41170)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nwU5b-0006y7-RA
 for grub-devel@gnu.org; Wed, 01 Jun 2022 15:33:07 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:45468)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nwU5X-0004S9-Mo
 for grub-devel@gnu.org; Wed, 01 Jun 2022 15:33:06 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 251GNlns021743;
 Wed, 1 Jun 2022 19:32:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : mime-version; s=corp-2021-07-09;
 bh=Ca6kHCjCwKEl6tLblH+QFBmmw5z6P6+3tXxDyDTzBQw=;
 b=ureMxfFsAzKUFzyG7I3i/MWJ/GIiMO3Bz2cmgPqUNRMvq/tQivkPv+vVqyUBrKGeqhPe
 XSfe2EEcPZfmGRcuV/q02NQesPlHt74pwEEuW8a60yC0ZRjDlOVl0Vf9q9rfaLkVNlnf
 c+QeRpZmp2UjBSTeJxZBVZuwNuotMfB90UJa8flxorKxRSTr+g4zofHuVsj54uWo81e4
 Z5L8p/7oT2ukCF6dPtNn+DvcU95QS4HdS5HuMUW3CqBmw+nkPKUZ1lioBYQytF69kCRq
 Acd4GQAdIn6BGPDF0fNfOngIlA+y5aPa4ZRpc3zoREhb4MVafhnD0FqTCz2aD5PdfbLm Dw== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gbgwm8abh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 01 Jun 2022 19:32:53 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 251JPeS4020841; Wed, 1 Jun 2022 19:32:52 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2175.outbound.protection.outlook.com [104.47.58.175])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gc8khca87-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 01 Jun 2022 19:32:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=MHzde/LLmpZtiREGQAlRc3p3Dy/nbMS8ruyKhfRezOcvz3Z5evR8EY88qBNqpGIjSSYqMxJYXYzvzslpgpnyYnRVI/zojIXZEahQIP6k90uo72p92Ov0wQsIOMKHnaXfjmjWy6lRFJ82XLJqkAAK0mnWvUUnMihqzP6EQKax/s5FJz3XCMerdqB6W76wr2spCcb8ACfXK5eQKPCPDqTyfxCKvS8Q1X5w9guXp5zexDkGL3QCorXZuKkEqRwDHYP5Hq4kYIFvmVUYAAM8Fdj0ynROJQszy0FElbCFxH01YX/SUnkzdIUKrDOz+EvymT642pPgs77A1Cj9tv+IiGIORw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ca6kHCjCwKEl6tLblH+QFBmmw5z6P6+3tXxDyDTzBQw=;
 b=bGV6nNuAttwxn8qpefZpDru2JAE70hUp6C4gDaHWayEDavU32fyzVuj5mFOUSqn5uvnkJK/MEF/q+9BXnMukhtrLGHCGcwiEEcf85XUaIyj1Z/k09he4UsUSXJiVZHKDiXDIAwmaFs95Ux/ThDWBr7RFVKNN500BskwIxBxi2+Dx5Vdvu3IwKiLBB6HSVZZRhivrqV6YPCjbHe2j4WNyOXpzPCQajGK6yckLS7lVj633h1adbowCnr/6Js7a9Bd6f12yLPZ5KD4keiVpm4wqd/fSqEsIFcpv6UmXezXHpw27DZZI3FkQheVv0ru2+v6AJizUrtaDD1smZtDvbjnXqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ca6kHCjCwKEl6tLblH+QFBmmw5z6P6+3tXxDyDTzBQw=;
 b=dAkbq7i9D3QukOufcgL2ffQ96kSE2JMfJn8+AbVaxrJumzNNwvYqnynxLrgJRBVvLumxOIF80Ay5lRi4VWIVzS5mxMDDDVwLWUKcTRczogNP9Nk73C8SmBeyTfrvkn1/A62QgyJ5p/cEHmsD3Z+KA3+KKby0Hc7nliY+fkWOvI4=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BYAPR10MB3206.namprd10.prod.outlook.com (2603:10b6:a03:155::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5293.15; Wed, 1 Jun
 2022 19:32:50 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.013; Wed, 1 Jun 2022
 19:32:50 +0000
Date: Wed, 1 Jun 2022 21:32:44 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, michal.zygowski@3mdeb.com
Subject: [ANNOUNCEMENT] System Boot and Security Microconference at the Linux
 Plumbers Conference - CfP is open
Message-ID: <20220601193244.3bw3eessd5rckcq6@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AS9PR07CA0010.eurprd07.prod.outlook.com
 (2603:10a6:20b:46c::32) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 14832518-8dbf-40d8-ee76-08da440583cd
X-MS-TrafficTypeDiagnostic: BYAPR10MB3206:EE_
X-Microsoft-Antispam-PRVS: <BYAPR10MB32061C1953439D9E7E35E45BE3DF9@BYAPR10MB3206.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ZD112pHvXLujGqSM4YjOVWlVgxYQw4bXRcId8m4lsVtZBQeFZ7pc9TDXQzBiw+IL9ci53m3rxmb82mjmmj4D6PLaYPnhsdNIpIM8dsrg2UofRgnJjHk8CtYJcYt6hTyY6prXRc7OlBnzNMpn1UqKT7ibgzi8vCIHcKZUvpP8VaU0Bqvkav9e0Fn3x6QBfW9HhvFnxNL3XReh/ppIKh5tJla808tOHQos8qeMMpdzV9xcFCSOOyJfubyKoEHXCknTmzvk+NwQAYy/JO8hICZ7yYAB6g0ZiSxWrf3weso2PTZKz3FzUQ6Klv0BefHFI1O4RdRLk4/znSRtEmLKO8FWP356oNotui99VOj3UqmWo2g8XsEniKkHNZrsRoCwrEXMfWPmv2wp1tevP4lwOl+8Bm3TGQaOfwHteTXnvh+UzX/ZfdacaJ+h6x1/wSzEKKjngVER09ufOkQ28/xeeA+XBEiTNqIWBEV3dVxopO97f9ut8/5/HI25w7ySHjYxO9QHk3XSRV/7Cnjt5yzi0VdqRWYIPJF/6eS3KckqlWyDHVduXILNI6GFvIci0XWbg5mGH206Om7pDs7Wy7eYhUhDZB6L/n/gf4Priknn5WccrF5ZyS2m45N+GO5FGlanvekTpj/aSxSQ4ykAEJXPSy03hbDthGY0BZRVPnkvlZub8nZiYqIohu2yY1gUiDcW6xmu9ys7OisahwQ0ziSEutk/J5lZFBdf3DWwBPBBKjXxuWaCiH4z8qNu1Pjr//O436h5Rxsrar4b0SRbMn2QKlRgXg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(44832011)(6506007)(26005)(15650500001)(316002)(52116002)(6916009)(6666004)(2906002)(83380400001)(86362001)(966005)(8936002)(6486002)(66476007)(8676002)(5660300002)(66556008)(4326008)(186003)(66946007)(508600001)(6512007)(9686003)(38100700002)(38350700002)(1076003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DoFKk9HcxQXe0z4/bMSFXDS814+E0ok7yK6Q7X2LWKfWG3SthKotIkICqPS3?=
 =?us-ascii?Q?R4p448/N79OUhxtoKbDZiV48L29YZbB6iYpPPEPy+Nf5+/2QGOi5sege3bJf?=
 =?us-ascii?Q?e9VSiPb4WS3YZ2z9NvGs8VGDhD3xeJw7C7OPaC9lPVmizRU4PnzjbkbjsLN/?=
 =?us-ascii?Q?6C5OrkWT7SGqA49cnQuMCoOzfSzG2mtOXyGy/xC74OGCzVtmfX08Ymo2+Q9r?=
 =?us-ascii?Q?EZ3nlwLiRZMkpal6EzFb5yq7D6pDADLooH/31bIzyZ7BauaZMp2JFafTmFQj?=
 =?us-ascii?Q?IIWP/pijmH1K3L/WHP8Qvf16n+OZ2VRDqMYP9RdR4v/knG6RYdKAswFcqgYd?=
 =?us-ascii?Q?shkoOLHoALqAieHFnvGUjm75Lju+6SCmIZqLg+t1ZCwE2Ii6mRQDBj4+F4YS?=
 =?us-ascii?Q?2p4SRRffIvcW5HAYIRCBZezT2Qr1zLB/KTqMRssu1t11zfQZm5sNHihK8/qV?=
 =?us-ascii?Q?5U/DjrHQ6vvjgasvma378BMeCQ39leJ208r2ncvGOf/3NIWiP5PDCHn2ZHj1?=
 =?us-ascii?Q?wJ5wjVrkQgAovdPwvw8x5cMGHGRNJNmESJjoK0DvW9KwTDRqYsKHhOdj6vkh?=
 =?us-ascii?Q?7LR1jI8cOTwj/LnIfy0rz6saE8U549WKekUPQID4OD8aGbFN6lBbEFcM3aD0?=
 =?us-ascii?Q?We/5G3wuGcz//JwMQvho23YDYo6nXDEOAZ8spjFfDslEpUN7pLTqigWALo02?=
 =?us-ascii?Q?rWorV4UD40iQVGRWMJXTgA8K5BLFr3/pgUUu+vLevHfyH/MNpegdDWnmPh95?=
 =?us-ascii?Q?WIzcVMKY/Z+uBqJG7DAQl/Iyo7zrOz0qTuSYOaJdoH8NkpME2BDJAJ4JWu86?=
 =?us-ascii?Q?3AxPLs8bAL9bgtzwwpc+m8m0EGgoWoaT5u5RuZjgsXOjQypx+4KHJ3oXo4/t?=
 =?us-ascii?Q?g2cBvv1gwQ7nFQH8g5XHPMSQqLwkLwyMtEGl8lAwUPnRnVzuQPadkoU6LStz?=
 =?us-ascii?Q?t7bmvvYZ/5QRK35fgMlmQkrQ4v7erTMVJLwLc5vCusMZlnM1CLB4QBEJJ/rh?=
 =?us-ascii?Q?IllzPapUinxnG4epLhmoGoWJQGbvu1jqGv7rvS0WM2OaOvTcZIjOlmLM4Azz?=
 =?us-ascii?Q?ILSIFunXkeuJ4urFabbOCGSyMQs66Xypr5bbWgFsXtHsAMs3twYe2dWQhRKR?=
 =?us-ascii?Q?ISwbaAQXHbBdB4ezmA91TAboopYMGBgDF5bkCMcMoEFyxsH7n4BvfLtSYXLN?=
 =?us-ascii?Q?RD0SQRtsoQA8UvS/ajcSuf4k9YWQBBhMLj/b1sg4UQZu3GB7Njo7vIOsdTuH?=
 =?us-ascii?Q?aKuPqZCJFui7GejhdIrYy3j7LVzG6DZVmBiQP7WZvPFh6xohr8EB1bnMRMDr?=
 =?us-ascii?Q?mz814/41ldbWgLvUFm6ppPy1nrpgeyoRfOaGCmQD725zTJfnNI5Wu5F9PPbw?=
 =?us-ascii?Q?ZG5dYNmWc7ktuuyH37LTjW+rrtXxjC3rt8Y+UA+e53vArvOz4HbN5gxwnEzO?=
 =?us-ascii?Q?nAoxB9V1IvbNjL+wXRu89XP4dhPH6oLVtBfCNFpNnIcu2PyATrNRFbospJjk?=
 =?us-ascii?Q?hS9gdTpRrzEdM+zYmi7YJ+IPU/0QJnWkur4zw2/w6FQ5HU2hThvXHBT/12Be?=
 =?us-ascii?Q?PCgc+R42vpkIxOjCiB8A1uVJObH08K27570Qkh4GBlWa344rRecJ0X0A8u1h?=
 =?us-ascii?Q?48xOiQg1BDc8k2VGeOs4nKb7f2+2Ff8ZTt1Sofn+8gaPPF59UuTOnLbO55oq?=
 =?us-ascii?Q?BxMSrSBeDlUNQiqkP1+A4N96wTggBuJ/YBVPzMIjfJNRxKr15Fu10gDaWgyn?=
 =?us-ascii?Q?RnmxCWu87A=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14832518-8dbf-40d8-ee76-08da440583cd
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jun 2022 19:32:50.3963 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1qnwYiapdCKrRIsUvKcLTeXyd4/+chGr73L2VyJZ5Zl5aKtR30/7UpRZF93Skn4jfD9wp6q22eCfjPXm0ZHtVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR10MB3206
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-01_07:2022-06-01,
 2022-06-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 suspectscore=0 mlxlogscore=581 bulkscore=0 spamscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206010081
X-Proofpoint-GUID: J9hc66PbhJ6dbWe3uORpQnz6Vl_S83ud
X-Proofpoint-ORIG-GUID: J9hc66PbhJ6dbWe3uORpQnz6Vl_S83ud
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Wed, 01 Jun 2022 19:33:08 -0000

Hi,

It is our pleasure to inform you that System Boot and Security Microconference
will take place again at the Linux Plumbers Conference this year. The conference
will be held in Dublin, Ireland. Though you can also participate remotely if you
do not want to travel. We opened the call for papers and want to invite you to
send us your proposals of a topics to discuss which touch everything around system
boot and security. Please remember CfPs should focus on things currently under
development and seek for input from audience to solve problems in innovative
projects on which you are working on. More details about the Linux Plumbers
Conference you can find at [1] and about System Boot and Security Microconference
in particular you can find at [2]. You can fill CfP at [3]. The CfP is open until
10th of July 23:59:59 UTC. Please do not forget to choose track as "System Boot
and Security MC" when you are filling the CfP.

If you have any questions please drop us a line.

Daniel

[1] https://lpc.events/
[2] https://lpc.events/event/16/contributions/1157/
[3] https://lpc.events/event/16/abstracts/

