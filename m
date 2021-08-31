Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mL8GI-0003y3-Ob
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2021 14:13:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35066)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mL8GG-0003rp-Ot
 for grub-devel@gnu.org; Tue, 31 Aug 2021 14:13:28 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:41042)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mL8GE-00066M-PV
 for grub-devel@gnu.org; Tue, 31 Aug 2021 14:13:28 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 17VFqMf0013065; 
 Tue, 31 Aug 2021 18:13:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=KUGE/fwDtqV1KLvddgb1X0ESXMt+kW9VyUNHhFBBrto=;
 b=i2fI3tX5oRSdtgMDzS30nTFmbL6Wtt+f7By3IFfbyv31Q0CO/XN3OJYjTwgGscsJjk8A
 3NGohyay891IGvcpCwhcwxJZSxqsLrkaVDqqBVjegfSEvaruP9lK8f7jMs6ldaHFx90F
 e8abMn/KvRsjBU15E8ZjxeI7wjq0c8P7nRAExi35kfgsIPcnTvcRtAGdpjFpRXPQziW4
 pfaq5Ltrb63r96BijqCFmwqZ8sK7EkVZfKlJy0EQGmrfo0s0o/QuNw5c9uytoEqueaNt
 vVzMyVe4vtEoYmGygbJr7Doua0ap74ULx3jgXkm8E7LiXGWqNSwEl90jA97MzfGjZNPz tw== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=KUGE/fwDtqV1KLvddgb1X0ESXMt+kW9VyUNHhFBBrto=;
 b=CWMPbTrg7Cm1toCAUPcFKcNhXMbxzjkzI0shXLefUoiTWLCOZzjlncI89dsraHNAVM64
 70Ptz2dAQQH/cm2pSwBOHSLXQUfwm5Y957QPn0Legu3GNsRqEf7dloHtw490bt1apO4v
 v+gDhCUR/16BiatAni23fl+lWjTqrxU4p7EsGc1HK5dDhtjdH3X3+1UB0I70MRzCH3+b
 bym0f11jq72hSvfo2wAUg13ArFhfbFJgfGW/JPqtKkrkGBhMCnT0bCmnkhvP0LwhGNzu
 ygq+3RDM/+DrcPobbyszoCQ/2pbSyNiv53bJAlf3oPK/fK/9A+RPBl6Ica9rg3LEdY5o xw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ase02a1ja-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Aug 2021 18:13:23 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 17VIAIPh062295;
 Tue, 31 Aug 2021 18:13:22 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2103.outbound.protection.outlook.com [104.47.55.103])
 by userp3030.oracle.com with ESMTP id 3arpf4uqxj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Aug 2021 18:13:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IuyRGNARn/AaV7QbOV+HYoJAnq2M8GBin2hgDNj5RZu61Odu3pcUzLFZQZzM+bL3qFnZ2QRgE/8gFbYVKfWCW0JF7ikP75hYZUeR2TCLx7Oz2dTGfPlZMeNfN15P1sVxhlaadxT3IN0MxcOvhD4dlYn7vTi9ruXeC/aj44DS+c3x/NcXChld9/kUlzXrHVritEBAhIAeU/AGpRoie14ojcJ1cHVPtR5ytaQYQidXoBDODmF/uAsb0M8kSrP2grgT8Arh23qJExMbu8vylwvDrgCDSKHb+eGxiyXgYhr126Ia3mTkRwFB6B+vLIBIWbhcLDgXa65dalX9/PcyHFqS7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KUGE/fwDtqV1KLvddgb1X0ESXMt+kW9VyUNHhFBBrto=;
 b=P2teY71vyrXQP0//p5+4ZsIqV+qTZJT4tShwWU5KUVkUJsbl/Mqs/jt5c1BXq7K1tbZ6CWkdKDb8STDg7AtNEVMPOOuQ5e14sGFfNrj0Kw4g/JFn3ASe22lPB9Iv/mU2u+TdNeBatGD4qwhss0lBCOhVzWtso0SDP8LMXhZ+wAikD/7/Jm4aVp6gruwjn0Kk5Pbdv4lMCMRv07u8OGXLAUtKjXXWtRY7/yHmCSjJt3QQhNCXgGlxKNzfVXzEBMc6joG5jCnuubjS7uArrV1HCV9NzHWH/wOkWFfe2eXH77k1CHCYrRCZ5tPYgkfU3dO87XI0Z/ZzknRxjWg5gVc6RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KUGE/fwDtqV1KLvddgb1X0ESXMt+kW9VyUNHhFBBrto=;
 b=e/GvHDVs4ZX0+4pGNWfg4ybKXP6qpDhsTt309H1lxmj/v8U7kI13NGcaSNZTxc68FedWMvYgwFBc7+ErPdowfFGfF56UJ+IE+3TvTpW+3oGw5HWfrcqY/AEdZUqH00nFJnaN7lrmn7PJoS2fq5XHFREN41JY9gfrZJ1Lv0GMIVo=
Authentication-Results: suse.cz; dkim=none (message not signed)
 header.d=none;suse.cz; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5255.namprd10.prod.outlook.com
 (2603:10b6:408:12f::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4457.19; Tue, 31 Aug
 2021 18:13:20 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::d542:dea0:e49e:26c2]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::d542:dea0:e49e:26c2%6]) with mapi id 15.20.4457.024; Tue, 31 Aug 2021
 18:13:19 +0000
Date: Tue, 31 Aug 2021 20:13:13 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 2/2] autogen.sh: Detect python
Message-ID: <20210831181313.chklf43hfcnh6cp3@tomti.i.net-space.pl>
References: <20210830095317.15290-1-pvorel@suse.cz>
 <20210830095317.15290-2-pvorel@suse.cz>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210830095317.15290-2-pvorel@suse.cz>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: BE0P281CA0026.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:14::13) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 BE0P281CA0026.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:14::13) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4478.8 via Frontend Transport; Tue, 31 Aug 2021 18:13:19 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 75165127-0a93-439f-b490-08d96cab0329
X-MS-TrafficTypeDiagnostic: BN0PR10MB5255:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5255E7A3EBE26B00871520BEE3CC9@BN0PR10MB5255.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8273;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: EitPQnlh5nBzRXmxXnLGxNrKCFm+Xf7EIMRRIq5PaWGHrxae9S2S84aiu/Ll4Qd0k1FO+2iQ+Wr9WhY/++cEFbgcs6txzXRwgT+fEiRAUoPH7qtwxH8XWbknscfOiHobB1Pnt1KLmmPAexAFmrqdzVlXgHcjH3XdkENlHZKt15J5INaU5Xde7/20EpWd3dDjIVNrfVuHg6CpAG+23qgEQEswymZqqF2/G30q9GGlxDtpp25Kxl4ZCDjKGQg34PiQOmABqcQfr8TiStiTGgISUVwHxYPvcR3byWmLB/1t5BK7A012RUaCxGqG31YE02pacbRFzuXlD9zMeiUVH3CDwCZdwpvUOVMCr662qCt+isYsPDHaQDu1ruj9TDO7EBp2nDQ+blZXrH9SAC+MKOqaw6RB81q2NI6CX7gyCMsn6zzcMCmN8kDV3bArhuPiam4IkrShyG5hPrDaoGFKzjdEcWE/XUyh6otje/yJe/DsB4X/LmzAmGXI8PgeQSJKKf1bpFhEFuuDyCH2cICf2cSUoEYu0aK8IV1T4yegO2aLGWHX31PEzXVuNTaxGHKC0MqtZopt0xiTQ9xxQSR+2H8/KoZsBQecmcNHRLlMR0y2XKJ327TtHLriIpuqV8dYkSphS84vuT7JO16PHCi20TTQoC1wQvHiBEKuevCm1iXzsU7A81vOamWaZylGqZAp95GsAlPGaujr9TWLO3QhqD39hA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(346002)(136003)(39860400002)(396003)(366004)(5660300002)(186003)(9686003)(38350700002)(83380400001)(956004)(1076003)(316002)(86362001)(6916009)(44832011)(66946007)(38100700002)(478600001)(4744005)(2906002)(66476007)(66556008)(26005)(55016002)(6666004)(52116002)(8676002)(7696005)(4326008)(6506007)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?r2efLProsRFtQNkoBUUo90/I2Pdp2G7XQVTRqwDb8U4vlD/GnT7lNF03Rs8/?=
 =?us-ascii?Q?O7UC6to69+4V3KXYCKdlnUzfwtQWbteBulAhwMYIZT8C911zJ9Xa/KTf35iE?=
 =?us-ascii?Q?yQdr8ACcegkHsLo9AsVp0bnEU3aTnHk8Mg8kVF1dsUg6lGmz4MJ9cmAiQJLF?=
 =?us-ascii?Q?NMfEHIPpiSr+YRlS9pIUHCng6hcLAjaWKKhHlg5TRKyv/zx2VWSaCKHlynxN?=
 =?us-ascii?Q?xKnZbFtci7xpEzuj93K4Bd/mDEcx2YIyXo4GpBIyCr20SnGpYoD1C394qKwD?=
 =?us-ascii?Q?eM8OiYyam7V0Fk5M2sXL/OimRUnHKmF8LkRvub2sEKkt6zlc3aVoIS1/SoxC?=
 =?us-ascii?Q?DZFK1gAdZOkmva1JT0zuayPK/BwjIngq0Tx8+K/AB1qkPETwLSo6SQGz6d7S?=
 =?us-ascii?Q?20Q3BYxIkTN1A/pkn0zfItCm4E3Zi/8Ul6IPLhmxv0sAn20ibSDij3db8WVO?=
 =?us-ascii?Q?l3S3oUOxNSD1RzhCvSSV/HCTnv4nqikbnjqmOnpLDxcGEW0MBUHTZH8o9rVr?=
 =?us-ascii?Q?gggDdIDt4h7s41UweOlVgvemIXBx0txe+n4r6OGUB1K96rzo657bTmShuOaQ?=
 =?us-ascii?Q?JYNUrJCS7dmarWj6qpcpdTM/RN3YMQ4EYJsMmJ8+IA5aUFwNAaMCOJjtOZUe?=
 =?us-ascii?Q?AEgTDiE7IB7ASELNMEHhLGNCd3pSWUyQmzVymPr7Xk0/SE8MZxF3zrEwesPx?=
 =?us-ascii?Q?+ZgAX5yLOO7mW0l6pvfMiwwwo99jcMb0LD0WHqh1/KKzebleXCaZAT7hGdxo?=
 =?us-ascii?Q?iVsOl027WzOeCSqtxMudWuhzle2J4w+7IwD8GXqCb99GYYP7NDE+yaKwLRUA?=
 =?us-ascii?Q?VV+0J7W9HjgUq8u7VwcZsFI2A5PT7jsghRSJpQxERMj6VZ3xUF0BbHQa/29Q?=
 =?us-ascii?Q?fAtJtgeC/Wr6vBUBAorejMRKaUojRnOnmG/6FuP5velxMFUBZ6p0mwouK0Ep?=
 =?us-ascii?Q?BntwaL+tFksvqMT550yTRtqV/AycS4lC2sZDTOUxZwCvelRjnXWjSbi7Rjda?=
 =?us-ascii?Q?OTkEMaestivSXns+GOH050Elw+7f/hO9czW1kxTJOb33NJ/z/vLB8xdHgEyJ?=
 =?us-ascii?Q?rLfIWAR8dL1ccuZpEfacjkWv5ntoWIB5rROlqg6C5JxkaBKi2fN2wzVI/J2s?=
 =?us-ascii?Q?O+0yzIgkGZsFRUlhEHsgGQjPGCVTN7h3hccG43CzFlDKJJRokLiL4ybZ1ZU4?=
 =?us-ascii?Q?CEUlrbR4sRBZXe/JcaGqavgvdy5dPbB7W6BXwj6v/ePS0NGwclUOi8YjF3G8?=
 =?us-ascii?Q?qtlE7BfuCx1iFnKo4qXDltvpZL0OodL4aIxJUaSv0/M4gdpu/vRC+yKrRdlV?=
 =?us-ascii?Q?qtZ7utLgF8QN8vYORxHCfK26?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75165127-0a93-439f-b490-08d96cab0329
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Aug 2021 18:13:19.9007 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lq/warvXLK8cQZhNgLGHTIbYtyFoq1sKzhHshfkMssGI0c14DuGWf9WxIQNzkv78V+iGL5s6If4jQcjZ8y9mCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5255
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10093
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 phishscore=0
 spamscore=0 mlxlogscore=999 adultscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2107140000
 definitions=main-2108310101
X-Proofpoint-GUID: Lr7xVGrnNRSlZ5TfOCjPmqOWIiCBx-dp
X-Proofpoint-ORIG-GUID: Lr7xVGrnNRSlZ5TfOCjPmqOWIiCBx-dp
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
X-List-Received-Date: Tue, 31 Aug 2021 18:13:29 -0000

On Mon, Aug 30, 2021 at 11:53:17AM +0200, Petr Vorel wrote:
> It help to avoid error on distros which has only python3 binary:
> ./autogen.sh: line 20: python: command not found
>
> Use python3 as the default as python2 is EOL since Jan 2020, but check
> also python which is on most distros if not all python2 because
> code still works on python2.
>
> Although it should not be needed keep the possibility to define PYTHON.
>
> For detection use "command -v" which is POSIX [3] and supported on all
> common shells (bash, zsh, dash, busybox sh, mksh) instead requiring
> "which" as extra dependency (usable on containers).
>
> Update INSTALL.
>
> Signed-off-by: Petr Vorel <pvorel@suse.cz>

I think you missed some minor requests from previous review. I can fix
them before committing. Anyway, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
for both patches...

Thank you for fixing these issues.

Daniel

