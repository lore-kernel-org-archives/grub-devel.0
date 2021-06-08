Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lqfzv-0006gH-HA
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2021 13:58:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52762)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqfzt-0006g3-KG
 for grub-devel@gnu.org; Tue, 08 Jun 2021 13:58:41 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:26396)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqfzq-00077m-Vr
 for grub-devel@gnu.org; Tue, 08 Jun 2021 13:58:41 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 158HuKs9025998; Tue, 8 Jun 2021 17:58:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : mime-version; s=corp-2020-01-29;
 bh=kGO4BAIFFkyr0I7E+BtzOWu0rNDgNRE2DEnwZJUIo14=;
 b=J9DmuJa/AMoiurZxbgkeHVu8W34zfJSVwPvLNRWDFbKeqzqrwxjPrieJ//axnueIaHqY
 Z59EyLvHKroiZKDxxxEuBTHXbHDzqBHOMz1/5CUq6CC2oYHaJ2RzbJJRtDExYCvd+4gg
 D3scnzpM99FpHoK9zQSDJ/tirxwhqFuG5NcbCCEQuxrKP633SIF2nNYocM54mK3OB9TT
 XDx+UYrkDAwaSGSUI62b+plwPBRZuuyyqcjo9W/jx0VXWCCXFqK2XCJ1k9xLxE2mVxQE
 sgJhEkLUioRsZFLppZtAb5mQZ96JxifkHqLIU5BIZYgjTX+eA6T7nyBBWVoT+zqOF0iM 6A== 
Received: from oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 391fyr0m2y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 08 Jun 2021 17:58:35 +0000
Received: from aserp3020.oracle.com (aserp3020.oracle.com [127.0.0.1])
 by pps.podrdrct (8.16.0.36/8.16.0.36) with SMTP id 158HwY6E022743;
 Tue, 8 Jun 2021 17:58:34 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2101.outbound.protection.outlook.com [104.47.55.101])
 by aserp3020.oracle.com with ESMTP id 3922wspps9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 08 Jun 2021 17:58:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=k2O1dZzEEBeNvrcmsMm0sIFiBA1W0YQ62Q7BW4xQGPnHcUq0ar3aBHn1p0N9MEN+dnsGJ5GvgyLxtJ7vGhKAD7hemOFN4njCzbkgCK5OIbwjvl3dpMDahdhZiQnqzAFguN4SP2zwxZzFZv1d1CjpwE5HzmlY7z9dXa6Sf7lmAb8JMQLk0KKNBcQSsYThCyj0cRcqJ3xWD5uaQgY5rUWc7sP4h7crrYc57eZpmBess409qb9fq1MQquAXF/nWMw9a3z7JdYwIakBy0SxV/NF2wNbIP7O72jzsql+VCtJ4whbclnXyD92M1+3wZyQVH69HT59YIL49kTnTsBDYiyUmYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kGO4BAIFFkyr0I7E+BtzOWu0rNDgNRE2DEnwZJUIo14=;
 b=nASC1AmIvLC6moMfHt3XM2GYSDihIAHNwv7WsoMc9SdbKsnWXk7MNV0EJpFsDla7LVlMuZk+Pb3ETPw/fnQWZ0p7+esb/+8hM0MO2yCRx87fFk2JfCGOHcmbn+eKcwmXET52saWGrt/P9cwv43rDFbD1h9d6b8SzYiJcOjNMNninfpVEGihB4hr3/qBU1kq3kXvd1vasNrXvjtVBnHuEUNCPofWzqdtHvukq7DBEATSckGD4eSzEu8a8FQPbWofHREt+u/Qfbks2dHOG+qulF1FDaFxMWn4Bn70/rIsKC2E2gsdx0wsUVKtx1wQ6uw0dr+BX7XjPl13W1AFS63sx0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kGO4BAIFFkyr0I7E+BtzOWu0rNDgNRE2DEnwZJUIo14=;
 b=MvibIiHPPnz4ZiUdDj6Y5FrVuokKlB67CxX2HF2B2Y1ObAlUfBop+R27J/uf0aym1t+QJa1ZIPy+1VHAN0NjJGZBvpe3mPt053e3KzHAA0P+//aQlZdFlyRUOJuE1CoJPsCXhfQiHpB847a9+xQdr6d9dgfUaSJD3Dw2jkVfVpE=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3570.namprd10.prod.outlook.com
 (2603:10b6:408:ae::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4195.24; Tue, 8 Jun
 2021 17:58:32 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4195.030; Tue, 8 Jun 2021
 17:58:32 +0000
Date: Tue, 8 Jun 2021 19:58:18 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: GRUB 2.06 is out - what next?
Message-ID: <20210608175818.dq4pwlpc2xpfwnzl@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AS8PR04CA0070.eurprd04.prod.outlook.com
 (2603:10a6:20b:313::15) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR04CA0070.eurprd04.prod.outlook.com (2603:10a6:20b:313::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4219.20 via Frontend
 Transport; Tue, 8 Jun 2021 17:58:31 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: c6343bc7-51c3-4285-c48e-08d92aa70742
X-MS-TrafficTypeDiagnostic: BN8PR10MB3570:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB357070D3650FC25923B4F4FFE3379@BN8PR10MB3570.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8273;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: z8TmFCEB14e12/WVKgek6DKs7wrsBxGYEfMv84d+OVShGib4UOyJn2zlxbEbzkAs3xZq+pJBWXU0sWWPVJoIanF7HHWPGQPFxGtTF6BlTLdu22cme0X8LyldoTkOkaTWcrypl9gQD+jcEhCCFZtHzDBOCT2P5DrK5+kZcBC6kjFKe7ySQ5JJBH5SBna0YRbTq1hNLTDmc7+JiJE16cfc8Uqku2aPbuWEtcrFdGTLFX9yZf0Dfmc8WviQwu/VKI7tRy0Z49soOeVwShx4i5+SaloKp6eTNL4vSdiYG45Lutpq3QlOrUxS9Xs3vd7Uyonz4Wgs4OFMbeQ+b+cIBSNjhY28UsskeCsznWn2X6+ZmdFPG4rE63viZERwa3wrlFQuSJtoWlSVtJx8bDlQy3dLTQ9AvmA4mKlcwDTa0s9sbEFIJy4ih/ysGK+anF4VPEDXGAR6WmUdM9a98UXc0cL/UEUoOWrTfFGYI0bw8dNgvHt9wYVC54ZZu2OkUSUXYt+HWROwvlMu/ULgjdRE3WcBIk89W4Z7uKC54cXTCEq8tYDaTi0O61H2FX8k+8EUuPPYvIaJLCFVkz+Hl+bwwrMQIUg92sRwehW0kQcKo3QF9/P6BEsmKQwooulITfOU4Zu3BUj02JgIX5HCAXyBLTxUmzARTGJPq8OHAJE45Ao+UE4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(376002)(136003)(366004)(346002)(396003)(83380400001)(38350700002)(6666004)(6916009)(86362001)(55016002)(6506007)(52116002)(16526019)(38100700002)(4326008)(2906002)(66556008)(66476007)(8936002)(66946007)(5660300002)(316002)(956004)(186003)(8676002)(26005)(7696005)(44832011)(1076003)(478600001)(9686003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Bot/uMDhIhpZ6BM/ZDRtsbtqPTmAJ2lU7+/1xw/nuaD4vfBXx1HNjNGY/lTT?=
 =?us-ascii?Q?Lh/AkDttBgi6ayNZf9D+KQXBAGv3d1e2jF8accj1yKfqwGpUjDAhProhwsw1?=
 =?us-ascii?Q?SsEZ7Kisiu9tpPfiEYZV6cHxRy7jRNw3k4j11mVoLlaFN4KqLiuOGiOFfbtW?=
 =?us-ascii?Q?2Na0A1tkbEW56/b4wi4eDJxGC3KTV9Wtm8XDj4i+c28/YfZL+X27JNSRsdj7?=
 =?us-ascii?Q?WA5SauzaaZaBmDdroDj87D52QC3U4V4PgwebnnK4/+bcEPsrgCoy4JzFy9kG?=
 =?us-ascii?Q?lZ5MLczKuum7D5tGRN8rNp+3kayuTe1th+D9Yat3J97chwWiXaeYCQEWY7fX?=
 =?us-ascii?Q?XfkuX+mremXpr6dxidXoWM2re79/ZCl9Z+VGHsmjNNUPDBM1H2Jc3aLLz+ek?=
 =?us-ascii?Q?EGlmAdt5yyDnKg5HWpCNvwF+7XvybFiJAV0of/CEW8vd8xAX0XoBUJEc+HiZ?=
 =?us-ascii?Q?OJdgaQMIgOJAqilpvDah1XHk+vghQQRr6SxH5R5kTXk2mhrO8eTn91knsp1G?=
 =?us-ascii?Q?zFOsZ0ElBDome5VuR95Z9ERF1/bu77Id4t7J9RNHkV6MiihX5gN+uKm/IEvO?=
 =?us-ascii?Q?WVl2oQ2CIufQANZUN2NJnXdvB9ishEXN07qsnbVUHi6omMb0bgBmqp6HKQEP?=
 =?us-ascii?Q?ZxZR0GI5cW+CNZrka8vEDi2Awipp/tCGo2mOG7sqof8eQ+Zm5+6B2lznYShL?=
 =?us-ascii?Q?7PQCUcPCOd+1s5GF0VUdCoc7g7XRYI753fYNOL1lh1M/+QStFzq0hIc5gRcR?=
 =?us-ascii?Q?Cr+vLOwTH9eUhQNQ8p2AaeuV43zVFbeEsddB/WqEMzktoOQavBbnDe27x069?=
 =?us-ascii?Q?t991M/weOU3Ul+XXuL3ffNk08wKSPNodK8ndyX05RxavSSyFu+yvu/IoEpb8?=
 =?us-ascii?Q?zwFXnTA5TexrjaWdg0ZvIKBR0MWl9iLr+vuVfT8GB873RegtahAOPan2cmTY?=
 =?us-ascii?Q?0R4v3dytizvaE3JBjYrXR1e8Ba0+1kW/BjaA8sGGj18f1+d4vfQgjdysPlQB?=
 =?us-ascii?Q?QSOoDaZifXBgAyx2DVjVUZ6my/JpIZ9Bl/5Z680TnHzBUkHbrcQP2+I9Z2Eb?=
 =?us-ascii?Q?8D4ZPr14HzE1et3m1/8p+b8iE0Wi4PzJeFWG2/wi6FGzQXp0Qkstc/vxgRGO?=
 =?us-ascii?Q?LZZo8/j/VHUK82QuWtk43Na+uyuPqNBwvGF4DjlJT6YEHfUdQJIPcM7am1yP?=
 =?us-ascii?Q?eVfbsUhxsT2sa6Y8cPZAZcTGSy6YMJzPO0T/TKm+UFETFrPhmisW1mq1k56M?=
 =?us-ascii?Q?BCOslrERa7sXT71Xr4WQ3DPLqvuAMJTQ/M7oco1pDVRwVuVSOkhUG4+nJ0H4?=
 =?us-ascii?Q?+igQDMJNwz/xKv4j70hfHLXS?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6343bc7-51c3-4285-c48e-08d92aa70742
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Jun 2021 17:58:32.0566 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +WyIbiGYlTm0nYPuUyKHcipvaal9c00xGyYObRTNZRsGUCouesaL9GSEzp6pAegUG3gL1eNPAFljL/uuMy1ulg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3570
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10009
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 suspectscore=0
 malwarescore=0 mlxscore=0 spamscore=0 phishscore=0 bulkscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2106080115
X-Proofpoint-ORIG-GUID: UvPhPLqnATDQeGpWkSZAT1eKXRkLovKC
X-Proofpoint-GUID: UvPhPLqnATDQeGpWkSZAT1eKXRkLovKC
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
X-List-Received-Date: Tue, 08 Jun 2021 17:58:41 -0000

Hi all,

As you may saw the GRUB 2.06 is out! This means, among others, code
unfreeze... :-) I am going to start reviewing all the patches which are
lingering in my mailbox since 2020 in July (yeah, this year if somebody
wants to ask ;-) ). I will be going backwards. So, I will be looking at
the latest patches first. If you think some patches are more important
than others please reply to this email. I will try to take your voice
into account. I hope I will be able to clear whole backlog by the end of
this year. Of course your help is appreciated. Especially if you feel
you are able to review a given set of patches. This should offload me
a bit. In parallel I will be looking at the new patches which will be
posted on the grub-devel. This way we should avoid new backlog in the
future...

Additionally, I will be working on improving the GRUB governance,
testing, etc. This, of course, requires a lot of help from you too. So,
expect I will be approaching you directly in the following months and
asking for help in this and that...

Last but not least, you may expect next release in first half of 2022.

Stay tuned...

Daniel

