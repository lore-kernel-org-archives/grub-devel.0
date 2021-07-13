Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m3MLZ-0005VM-PY
	for mharc-grub-devel@gnu.org; Tue, 13 Jul 2021 13:37:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56512)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1m3MLV-0005Ss-45
 for grub-devel@gnu.org; Tue, 13 Jul 2021 13:37:25 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:40444)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1m3MLR-0003MJ-FM
 for grub-devel@gnu.org; Tue, 13 Jul 2021 13:37:24 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 16DHVEAx030539; Tue, 13 Jul 2021 17:37:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=nPaSWrXvI6FM+dK5kguiXMC82d8D2orfkL3BNeTbLPw=;
 b=Y1oTPTyBJW2TA+uEZ0CzmUdC5f4wPB/M+O7iMyle750Z5dkIWNujVTFtsrDhB5LTcJV/
 IEfKMdSUyjAqmJ/yqYFXfote3pHLMXabY5mfV0uLYiyvIp6Bkr1+TVM9qYaECON/R1iv
 B5yXpNHTWjqYDW0xJUjQieVbGMJN9uhT5VYXRnQFqJ9d/ZcBrCyHqTCe5x/6ZvDz17Iq
 AnmNw+POdNQTCU4RMPbpuOiDiOUe1xxZj/ihXq6ecUyJ6RS0lfk3LSQGXV+oigm1B7+X
 /WooHXcSroT0fNuFuIOPSJVeZiHLmeLYFSo6P3Vkxc/mhCdKcZRXoVKE14OK7l5BdukW 3A== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 39rqkb2yeh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 13 Jul 2021 17:37:10 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 16DHUYKk126765;
 Tue, 13 Jul 2021 17:37:09 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2176.outbound.protection.outlook.com [104.47.59.176])
 by userp3030.oracle.com with ESMTP id 39q0p53e7n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 13 Jul 2021 17:37:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=N5/+QfHbTeXAvGohhY+N+R0jtds1INoe4S36JfpJzJ1zsj2QGqalEKkGb6TxnaKoTPWmcdBje1NOViNuS/skZDJHmPlazUK1xRQMIsrKKzmxiSr94RQf7Eb7HyrLaohdiEUq3uOALB252ut32k1wMlOnYjiEJkXRxzfsrIfMhzRJk6EveAzZVRPIAe9wwA8FMVCK4lhKdTBtkOPxPX19MuRLRzHMZHH+WHJGFTkbtFkqj3Ue3rVZHdfhyMBNQh11zg+54fn82Tdyppdz7AG+Mvbpdr/dFinc9p1QErAmymtnZT4aW338HHMk0i+CsOflslZqBCPpklzcYKIkBZ/iDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nPaSWrXvI6FM+dK5kguiXMC82d8D2orfkL3BNeTbLPw=;
 b=DkbIbUjlFCeLA/vxko8mopf7G2Qp/7BRsXNgYgRNSgXLqGnnrQ0eQF3E38fNh4jFpNgBf2I2yxxkdTok7YhfSwpGsfiJMDs4rqQrJY/L+dlqnqNVDyTPmIH2QTJbZzLA1RgL93J7LvvuaAkAnAOGMd/K6V+R5oMAlu2fhihLiaQ31lt6HlTZB6R+3j0fMrH/OKBI13GOOii9tCLzaQyKg8FKPTPd4AVKEm4Zo1DWOz552grpgER2NT/6wZhXmLZUdfKpjmbKqU5QEqzL0pd4awcW5l4Gyrs42Bc7V0drA+mRuxkSFbFCS2j+mv77g574S9vO8mXO4KzIcit17zYhYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nPaSWrXvI6FM+dK5kguiXMC82d8D2orfkL3BNeTbLPw=;
 b=o3SPcZgMjRsnEwUDC+yS7AFKwo9aIDOLz2F1E3tIM13SYqyRHywH7++iiG5cL3EmK73tb5j9wNHtjGNpPOhhyRi9k4K2RQslqPUAlx2Jf0LeEnfuScTnUDDiR76swUbwq3Db+vx+xkN01rdwk+OxcHwOwt2txDyUhAjn8v9syqg=
Authentication-Results: suse.cz; dkim=none (message not signed)
 header.d=none;suse.cz; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1233.namprd10.prod.outlook.com
 (2603:10b6:405:f::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4331.21; Tue, 13 Jul
 2021 17:37:07 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4308.027; Tue, 13 Jul 2021
 17:37:07 +0000
Date: Tue, 13 Jul 2021 19:36:58 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org, Michael Chang <mchang@suse.com>,
 Mike Gilbert <floppym@gentoo.org>, Jeff Mahoney <jeffm@suse.com>
Subject: Re: [PATCH 1/2] osdep: Introduce major.h and use it
Message-ID: <20210713173658.fc23yio5tqfwkozi@tomti.i.net-space.pl>
References: <20210708155558.26466-1-pvorel@suse.cz>
 <20210708155558.26466-2-pvorel@suse.cz>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210708155558.26466-2-pvorel@suse.cz>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM5PR0301CA0029.eurprd03.prod.outlook.com
 (2603:10a6:206:14::42) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM5PR0301CA0029.eurprd03.prod.outlook.com (2603:10a6:206:14::42) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.20 via Frontend
 Transport; Tue, 13 Jul 2021 17:37:05 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 2a15ab14-03a8-4477-6c34-08d94624d5a8
X-MS-TrafficTypeDiagnostic: BN6PR10MB1233:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1233B4E36207FA3ED2CCCA1BE3149@BN6PR10MB1233.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:341;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: KcsOwfbdAylrnDqVFV/++JRGnDFVG5YaZLF/c5VoNXQtZTL1TOD2j4zvNLEpTJuUZ2kIMb/+vabz+3dxXpKG6y273iI8/peE3LoGdwFvYsMB+lC3fGIjBAaTOPcYsgC8P+AB3BnnfKAUNrN5fx/bj3zmUkhpNHDHAQ32icKN1ZMzIiZIkbZ1v1FQwbLallLKR7XeqGnNG4XAqJrDdGxxgZuGSFDixSZ3rVcIu9VCmltE/RJWs2Yh1SWaWH3gYWiOFgjJK0BpUA1lIQB3uSyuSDrNnzcrhf+8D0FyfWXlH2+tqvVv5XhPff9sT/OOP8s5h52L2ra+Ym1ccQ4UB0leVEoUW4eaIdH1J3mn0iztcHFps92uax0rXKwafbweLwMuywA8NosPrpKzhhZcSq6d1mHS5DXmAFkcPnZx2f7FPipBFEl4Uuc2O1erdYN+yEX9gvtO18kxZvRTWq6VywUBDvBwnoBUzZ29sszbOl7yVDn+71o2ZU4g/MatibH/YOyeP9NnIpnN/lkgg/gD3+DsFF0BtG6tauN6EITBbXTC5jHbAIrtfDjk91F7pSDpLE6c6/p3g/LGXZfCEmUiinDr7N50c5pY9vIjlvIU16PjXk/pB86fWTWqvfRSLXJiiU1R37QKfZXaNNjbM3Ms/e7F5I55WcdlleY1jZ7K62dx24RCSE5Mou/ipBv82g1k+lX5a41Zp5DCFwbAaSI52GxIrA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(7696005)(83380400001)(52116002)(66476007)(66946007)(956004)(478600001)(54906003)(6916009)(316002)(66556008)(44832011)(55016002)(6666004)(38350700002)(8936002)(86362001)(4326008)(9686003)(186003)(1076003)(26005)(4744005)(8676002)(5660300002)(6506007)(38100700002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IJzm5+0VpjiNhrJTwPWUQ1hsIN2nlFBV5LYO2Bj/BAhKxYz+zR8meWVe4NMr?=
 =?us-ascii?Q?j/VK330wYBYckPXSWfVg3frXY1YP8elsRBICUIcNjiPO8XlWryYzxWPBmGZz?=
 =?us-ascii?Q?Rx/2f890JVSacmW6VxCmqICyJtPNBJp9mJQ9N7mwznt8gIwUSmJ/ujk6dHmB?=
 =?us-ascii?Q?ycgnKilyLNGjXkQmchVcwDGF9D75eMENKXBYHkTDEYrpPOcWIZsJ3Rn6c1Ug?=
 =?us-ascii?Q?fQ0rr+jqO3KwR07l/ZAhoaXgdmH/dFd+eJujpRqk7GG+CE85bJ/k/AtdgMg9?=
 =?us-ascii?Q?RviGImtAyYOLG+HBNp6M2H9i8fbQx/sy4YhUsv6XW2FBM21bHWB5RtT72pNO?=
 =?us-ascii?Q?vNqsgoVM/NKUTv7mJoZnlRNTcJuyEkeCzgl0w7dUHDUd539ZhQK4OGGqLCwi?=
 =?us-ascii?Q?XD6hkzdVwzY9/SYaNOeVPKWHGvotip4KWZp6JCbb+nTagFTGBi6cmuTu5cJS?=
 =?us-ascii?Q?hmpvh/KUOjajsAkgg8+0xYHqYNqOtH7aaO7DzKzgsa5FLPJ7nH6syv37zGma?=
 =?us-ascii?Q?Dg67D75vD/1sK2jNzYkFZDy7Ef0kvLUsaijPoxQHkDjhb9cXQ3vnAn75PbBC?=
 =?us-ascii?Q?TiIj0kXwTsrurZHWfYiCfAmV9wCoMbMmKuwhpqSIh9N9p5ybuEDHBhUZPciT?=
 =?us-ascii?Q?azggbCbX+fC4rgzd0nyrHFaGCCtElzYgULXF7zDf6Q74h61N/25/Ha1EQ0Ru?=
 =?us-ascii?Q?t+zsIEu+UUJBnjjnOvctaNPbhjRunA22siJjFsIlrf/yREpGiRpkGCvkYXsw?=
 =?us-ascii?Q?hVA2AqPAEyVTmU7FjpM41jicUGCsFFgMLWNyKvgAlXaAho0hhYgEc//YUp9p?=
 =?us-ascii?Q?9kx6OPifm6fhJJSWf/ekjH+AvWli9RfXpRub/X/HBbmSHIXDcyCdxcYwDhRp?=
 =?us-ascii?Q?oJBdv2NfqiIBzWJg5/6qXQKgCb/1mwNvrpFSbEIIdXpVvLRu4gf46FPQjqA3?=
 =?us-ascii?Q?J3IRjfkka/7aymtnuEzOAHJ9+3JpNr9ryFgTh2bkgavfE/gPPNvhs3AFgTiV?=
 =?us-ascii?Q?+fKoBIW+BdoV3sTk6meXpejxzuZmTgdvwIevDKADHAgl/CbCSD0cVWGT9NXx?=
 =?us-ascii?Q?YZXO7vpe5A8I32hXd1rrIq1663MQM1Kn/FWUgjp6ba22Z40D1rVdeovvioBA?=
 =?us-ascii?Q?6bYYUAnAG9An51SB+IPjEw8erXW49W3R+Wqu22qYxUP9Ny3nnaRJhkj9an5n?=
 =?us-ascii?Q?oH5BrZpuRWf9KG4YDRl+wZIysbJyOu6pJw0rq3VFu5u8kw94GEhdimL3xZRf?=
 =?us-ascii?Q?+rfbXPBVoK2VLf5r6808bZfIcmM+ZWhUlYysFTgJwtcKXvzExl5IBmmOP9fW?=
 =?us-ascii?Q?VxPnTBlFkR9v3T5Lqor9NpVU?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a15ab14-03a8-4477-6c34-08d94624d5a8
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Jul 2021 17:37:07.0245 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: teKyiDrCMLwjhh8abiaMqsk5F/Il6jFFbd1PFUHHP/50DwqpMUVB7z2YMLuV81X1WzTh8Kw9YnHzspG9UFwb0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1233
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10044
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0
 phishscore=0 spamscore=0 bulkscore=0 mlxlogscore=709 mlxscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2107130110
X-Proofpoint-ORIG-GUID: XZTpltTMozNvcEIogYHE45rZx_8sfZFs
X-Proofpoint-GUID: XZTpltTMozNvcEIogYHE45rZx_8sfZFs
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 13 Jul 2021 17:37:25 -0000

On Thu, Jul 08, 2021 at 05:55:57PM +0200, Petr Vorel wrote:
> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> ---
>  grub-core/osdep/devmapper/getroot.c  |  7 +------
>  grub-core/osdep/devmapper/hostdisk.c |  7 +------
>  grub-core/osdep/linux/getroot.c      |  7 +------
>  grub-core/osdep/unix/getroot.c       |  7 +------
>  include/grub/osdep/major.h           | 30 ++++++++++++++++++++++++++++
>  5 files changed, 34 insertions(+), 24 deletions(-)
>  create mode 100644 include/grub/osdep/major.h

May I ask you to explain in the commit message why this patch is needed?

Daniel

