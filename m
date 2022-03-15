Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nU7Sp-0001ZS-LF
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2022 09:43:51 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43166)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nU7Sn-0001WC-Jl
 for grub-devel@gnu.org; Tue, 15 Mar 2022 09:43:50 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:58024)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nU7Sl-000860-5m
 for grub-devel@gnu.org; Tue, 15 Mar 2022 09:43:49 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22FD4wgr026510; 
 Tue, 15 Mar 2022 13:43:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2021-07-09;
 bh=iqgv9Ry21MIbOewNG6wYdoUC8y1B1pAOqrJkCqLYy3Q=;
 b=ZgW/dB8MxDD8ulOe9KDo5I6PMO6ybEVGTY0E3zLOAPB/tqFQtzK6jnlfcqB2MxR/d6Ms
 3iD9nCREGDl90SZc6qmbxs39G+ZYDEqQMfqiEHOsfx+JwgXom4vUthFaiCWsLjPTTBg5
 isoYLWvSOsixAvs2s25DwwBtzKOuu3pDJ4ZmeryF0unwhZRabcPzNmj1Vz4i4QqEJbuP
 DcbRBMwnS4OJOF1paOnNtIJiAn+s+EwrJcvYmb8OMRupu66HKCgRLsRY8j5OBYy5PCN/
 RVbuT1CfK17EKdggBT1mJHosFEzOKaKnQp0hezwmqcUuMm+cB/L4+lkyuzd//7ezL0C8 Mw== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 3et60rk5t0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 15 Mar 2022 13:43:41 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 22FDa0S4185299;
 Tue, 15 Mar 2022 13:43:40 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2175.outbound.protection.outlook.com [104.47.55.175])
 by aserp3020.oracle.com with ESMTP id 3et64jym70-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 15 Mar 2022 13:43:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=kcuTSc4ri+4sWLTkWLNpgyGsG44jLQu11QFhFCOF7n7MixSKXh10YCDSuh2z8QKK6PfFQsHGpCQkFvMVZsFxa2kBH7/Oo9Plu8VOzVQwvJvZrpBtqHTEOrXmmr079BsVdk+lnzdV2ctgm8oVmQ/NL97siaoS9DZxebCHgof3i5pKa6+kbIpSowgcbvhOlLoCVIBP/F/pQdiqFN5ACHw1MmOizYEK7d1/JrENrdo4sRSi65HGHxNMHSUj2OiYQdfPYJ4hdVZjEdpYCdx/4LgsUgj7wqvhH8IHBB3JmtnulJ81CqQgxWU6+2eWqVedkAjLiAb0HwmtAfrI0TwC0FYvWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iqgv9Ry21MIbOewNG6wYdoUC8y1B1pAOqrJkCqLYy3Q=;
 b=HuC0EMNRsE4D1CaEBZ4KAw0CajqAtV/hM9OVxQ0NzolfHLJwm6QeQNkDOWse88FI4/bM2WZxKNbS1O6GcIAYeAY63acmVv35enPg+meo4gc/+pavledgj1vYl+uH8AIYHPsU0519HPTwkqE3Ts1CF0oZpOWXXIJCqBgPVRc7Iv5rXJx+ciMtfSIwwUa4kU7SNWe250S1JZhjXhekme7rsmypiewfA/Y0c0OAiWMEev7HKUucAZOKq1wlkGXAb9lQH4TGRsWYlbX0TO+44Q6g0LN4Pi7vpqZh3Ujj/nuyuA+uJYODuXGIh7EBaa7Aa/qCB6aBkTVCPfjfJOUItzy4og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iqgv9Ry21MIbOewNG6wYdoUC8y1B1pAOqrJkCqLYy3Q=;
 b=Srr6TN0zj/0iF5w1bn4+rS1u8p0qmECDky/RVmcwRuG+ORVbQoGN8rVcuyV74m5Y0iv09YO7airlf1r+4swlYZr2LQDzVNsb/AWfrzmOfw8AK7desas6kr6EiHfQ/0yvwn/4HAfTb7+sqByKg4Mn7M36GL2ovcWq8oMWJ2r50ak=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by MN2PR10MB4368.namprd10.prod.outlook.com (2603:10b6:208:1d6::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5061.25; Tue, 15 Mar
 2022 13:43:38 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::13a:62fb:671e:c7b7]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::13a:62fb:671e:c7b7%6]) with mapi id 15.20.5061.028; Tue, 15 Mar 2022
 13:43:38 +0000
Date: Tue, 15 Mar 2022 14:43:33 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 3/6] commands/i386/pc/sendkey: Fix "writing 1 byte into a
 region of size 0" build error
Message-ID: <20220315134333.jvzvj3tou367qndr@tomti.i.net-space.pl>
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
 <20220310233600.25910-4-daniel.kiper@oracle.com>
 <20220314041616.GA13957@mazu>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20220314041616.GA13957@mazu>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: FR3P281CA0021.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1c::11) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: e9c70645-cf49-4eb9-a1da-08da0689ceea
X-MS-TrafficTypeDiagnostic: MN2PR10MB4368:EE_
X-Microsoft-Antispam-PRVS: <MN2PR10MB4368CB8BBCA7D83B1162EF3EE3109@MN2PR10MB4368.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 2kY+DuxH9/56OBSyBBsWHWFTETG7Qu4IYPIX8H3+S7iNRFLkBVKzsHGT7JQHkdYhu56J4+HsJ1jkBVSIXjVxnLp7n/uKyWeWJtkYaVCRt+yvN+/gbwJTxCqMpnbj1mTNt5XdQQNrZJVWwWT5ErAM419RIejviN9a/K9hptVcRsH63yuxqqQXemVapL+s0Jmk/77tXBQT9MBLSd7Kk9dYnYwrgV+NeRT9XV1FEWfsCCC3T2UwrlIt3dEQGAJqY/C0QM7LN/Pstr79gNVBKdZVEXc2UG72ozXjsrK2zgKVHlJ3miaA/2ceUtVwaZd1sccJIyjyKmg2MSiyfzvNY2Z6GXcZBfX2EFlWQfE9EeJid4CG/TDPaPnwCfCL1piQZZZ4y1d2QVi/r7P73e4zad2wAB7EoKPMMYk8VQpe64h31hM8ONYCKP1DOuzJryB3u7GUlW6WHs64aGd64PG1+km2KJXp95qYbYAB9ItULBNlY74cK/SQOqIKI9UZKmJCB3k73b9DyNA4+vZsDVHhK+ZAYyRWdQ1PL0D1icToihk/SS71yGD5742Pp7xmVimfOxmW0Nht8MWpIelycD+TnoEnWqeGahPklcqHUbe3GiNrOXWZuajnYHajzrb6xTnX/UamvLWIFFEJ0Kvp2Do5bqdt/qHHdCZqouXhv1QRUlYQPtLyNZhM0IWx2P8/PvxK6OnzWhp01SQm0usPbfiF5e/m0S1YclffQjr2jsYwnaRWolcE7ee4YMe8fEaJyJ71BGwF1Z7E4czo/CH8Chr9l2Qnlf/aQkNyjaY6giaCPahHfjc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(2906002)(6916009)(38350700002)(1076003)(38100700002)(316002)(44832011)(86362001)(5660300002)(66476007)(26005)(8936002)(66556008)(186003)(8676002)(66946007)(4326008)(6512007)(6506007)(9686003)(83380400001)(52116002)(6666004)(6486002)(966005)(508600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?czc0Q0xTdDZweXJmWm52OGMxV2MwNVZqOC85RUc3RE5Bd2s0dStuT3ZJRzlV?=
 =?utf-8?B?czhqY2dBR2N2ODRGRVYzZE5oN1B1UDJrNFAxdWtWbDROamRXM1BQVDRsZVVI?=
 =?utf-8?B?MGs4T25rclJPUUJsWDlVLzIzb1ZDVUs2OVdqakFuUDNiTm0rcWFmWHVuSVBn?=
 =?utf-8?B?NGJRU3d4alVrMGMyNjlIcXpjTTVrYnUxRjVsVlY0Nm9uYmtCV2h4d1FXK2xU?=
 =?utf-8?B?SnAxc3BhaEUvQ1g5dDB6TVVFbU92VzBMaXpLMGhTb2tOcm1nQTNZMGduaWZ5?=
 =?utf-8?B?Y1phTWZyZEgzaHFRWUc4QW1nR2FJM1FKb1RaNW45dnFva2dESVROekhMQ0Zt?=
 =?utf-8?B?MG5qWmN1aVBQdWZLN3AwblV6c2oxTDBSSkpWV3R4K2tHcUx2WEYyMUtlM3Ez?=
 =?utf-8?B?TnFNbVFpdUJiMW9iUWxsSUYvTGF2cjgxK3FWaExqcHFGVUxyVlhIQWU1c1NU?=
 =?utf-8?B?V200bGRLS25CUmkrcEpHZ3ZBZnVRVHROVzBJd1JXY3VKUGRYM0dNTUZsSUJs?=
 =?utf-8?B?S01mcUhoVy9LRDV2c2Z0Tm9qRU9sSkNoeUJKNmJsQmZtUWNGV2RmaDhHYzlr?=
 =?utf-8?B?ME53bTZmNHlkMFFnMTV0VzJCbHp4bkFMemh5dEsvNzZOT08xdlJraStrSkNh?=
 =?utf-8?B?UkNWeXBrdzFKSzdiTkdQemxDUmlEeENENHR6dHQxVUFJRk9nSkFxdEQ1N3lI?=
 =?utf-8?B?RWVPdmJEL20yTlRZL2c2V3p1UGZQTm5lRGhlK0xEa0IyTnMzaldkRTJyTTlD?=
 =?utf-8?B?QnJWa2R0S0RTSGd1SVp4SERkaFJzTEJpaHZ4UE1QbDBFVGpSMHd5V3ZYNnQr?=
 =?utf-8?B?TjkwSC8vNXBQL0tncm5kN1ZlM0lKa1FtQXM0VXB0eFBUcWZqN3JsVk0zdkcw?=
 =?utf-8?B?cGxPanlUdUZYQWppeGFtOEIvNWNkd2FVUVEzcVpoU2VXUldhYkxGL0JiZ2cy?=
 =?utf-8?B?UkJnU0dTejlES1FldmtPWVZaZmp1UzlOd1k2QUloeDJEc3h6VUVtQW4vMmtO?=
 =?utf-8?B?d1JPcnE2OElDeHBweGJxL2tjcmNhUXQrWERlL3dPUGxES2c0MkhFbFo2WVBK?=
 =?utf-8?B?TU16cnBVT1doRWFLSExsNHNQa2M0ZFAzeW51RnRWQUVVaXNGdDZqWk9uR2M3?=
 =?utf-8?B?WW1CQ2x4VklzeFArQUZsUUlPbjh3a1o2SmNERWQ3UEVOSUdsQnVQc2dPVGV2?=
 =?utf-8?B?N1E0Wjh5T0VLWVVUTVpLUWlHbEt2djViVTdPUnYwNmhtYXhhcXExN21hNDc4?=
 =?utf-8?B?QUFTeDlhQkFiQ1hJWGk5ejBsbGlqeWVrcG1Jc1hpWUZPa2pnaS93TnFzVCt2?=
 =?utf-8?B?N0lUZ1hrbkJ4ZkYwbkNtVW8xMXBHczE0bEYvczVFeDVnaEhiZFVjQU5yZUtz?=
 =?utf-8?B?TWlNZHFkRjBMelRYZ0Q4dEhMZHNDTHQwNXR0YkdjVnVaUXZqMDN2M3hqNnlJ?=
 =?utf-8?B?NjJEcjgxSGJ0SmxwWENQUnFaeHE2M3QrRTcyL0ZPeFJEU3BVcDA0eHMxMkRu?=
 =?utf-8?B?Q0JiNW1sVnZCVXhvemtKS0xPamRMcDFRamhmZWdpbnRoUldGNXBNdUVIU3h2?=
 =?utf-8?B?OTRGVDhmbVlUYzI4WEw4bExsZEtwTzVZK0diNlZRQjFIdEFwRERUUjdYdS9Z?=
 =?utf-8?B?NllDTzBmT0d4Vmw1YTFBcW8rNldZK1YvKytHeGY3U0RkR3M4bnpxdUVRYlNZ?=
 =?utf-8?B?eXZEblNkUDFPU2VRcnZwYVFkMzFxOHZXNHJxcWE0RGJVbmNEMHNpdmdrTFBE?=
 =?utf-8?B?aUM2YjR1dVBGMURVN21NQWZlNXFCMmZYNDJNenZIYUo0ZHZxaTJzTitwZ3RY?=
 =?utf-8?B?dzNPY0JSdm12WExMYS9SR2Zrc09tWEZ3UlpocEVDZ2w1Z2xHV0k3N1VQTldi?=
 =?utf-8?B?NEx6YSsrczdCZzNQcFlyMUczN2N4dGt5c1Ryci9qMjdZdHRMQzlwa01nWStE?=
 =?utf-8?B?ZU5jaVpST3c1MTVPenJwbXY0aHlpYmNMaXoyc2NzVkxmT2RrcytCS1lmdDRT?=
 =?utf-8?B?UnJLa2tja0F3PT0=?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9c70645-cf49-4eb9-a1da-08da0689ceea
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Mar 2022 13:43:37.9365 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M/D6WuuYAQQGlpLxJGk/uDqdZbxq59ahrTDYSii0sUKuOSOcFMcM/zzzxywTP+a7QN2PYRyQyg9SAFiqsM9ffw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4368
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10286
 signatures=693139
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0
 malwarescore=0 mlxscore=0 suspectscore=0 spamscore=0 bulkscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2202240000 definitions=main-2203150089
X-Proofpoint-ORIG-GUID: ZsnPc1J97-uqJTl-gBh00_diV7aRNdZn
X-Proofpoint-GUID: ZsnPc1J97-uqJTl-gBh00_diV7aRNdZn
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
X-List-Received-Date: Tue, 15 Mar 2022 13:43:50 -0000

On Mon, Mar 14, 2022 at 12:16:16PM +0800, Michael Chang wrote:
> On Fri, Mar 11, 2022 at 12:35:57AM +0100, Daniel Kiper wrote:
> > Latest GCC may complain in that way:
> >
> >   commands/i386/pc/sendkey.c: In function ‘grub_sendkey_postboot’:
> >   commands/i386/pc/sendkey.c:223:21: error: writing 1 byte into a region of size 0 [-Werror=stringop-overflow=]
> >     223 |   *((char *) 0x41a) = 0x1e;
> >         |   ~~~~~~~~~~~~~~~~~~^~~~~~
> >
> > The volatile keyword addition helps and additionally assures us the
> > compiler will not optimize out fixed assignments.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  grub-core/commands/i386/pc/sendkey.c | 8 ++++----
> >  1 file changed, 4 insertions(+), 4 deletions(-)
> >
> > diff --git a/grub-core/commands/i386/pc/sendkey.c b/grub-core/commands/i386/pc/sendkey.c
> > index 26d9acd3d..ab4bca9e9 100644
> > --- a/grub-core/commands/i386/pc/sendkey.c
> > +++ b/grub-core/commands/i386/pc/sendkey.c
> > @@ -220,8 +220,8 @@ grub_sendkey_postboot (void)
> >
> >    *flags = oldflags;
> >
> > -  *((char *) 0x41a) = 0x1e;
> > -  *((char *) 0x41c) = 0x1e;
> > +  *((volatile char *) 0x41a) = 0x1e;
> > +  *((volatile char *) 0x41c) = 0x1e;
> >
> >    return GRUB_ERR_NONE;
> >  }
> > @@ -236,8 +236,8 @@ grub_sendkey_preboot (int noret __attribute__ ((unused)))
> >    oldflags = *flags;
> >
> >    /* Set the sendkey.  */
> > -  *((char *) 0x41a) = 0x1e;
> > -  *((char *) 0x41c) = keylen + 0x1e;
> > +  *((volatile char *) 0x41a) = 0x1e;
> > +  *((volatile char *) 0x41c) = keylen + 0x1e;
> >    grub_memcpy ((char *) 0x41e, sendkey, 0x20);
> >
> >    /* Transform "any ctrl" to "right ctrl" flag.  */
> > --
> > 2.11.0
>
> Unfortunately the volatile keyword doesn't help on a more recent gcc-12
> build [1]. With that -Warray-bounds warning [2] is emitted this time
> than -Wstringop-overflow.

Ugh... Though I have taken the patch because it at least fix the problem
partially.

> I believe this is caused by this gcc regression in which hardwired
> literal address is treated as NULL plus an offset, while there's no good
> way to tell that literal address being an invalid accesses at non-zero
> offsets to null pointers or not:
>
> https://gcc.gnu.org/bugzilla/show_bug.cgi?id=99578
>
> Before upstream comes up with a solution or introducing new annotation
> for literal pointer. For the time being their recommedation is to
> suppress the warning with #pragma or use volatile pointer which appears
> to not work for gcc-12.
>
> Instead of inserting #pragma all over the places to avoid the diagnose
> of Warray-bounds. I think we can try to port absolute_pointer [3] and
> RELOC_HIDE [4] used by the linux kernel to disconnect a pointer using
> literal address from its original object hence gcc won't make
> assumptions on the boundary while doing pointer arithmetic. This sounds
> a better way to go as it can work across gcc versions.
>
> I am halfway in preparing the patch to wrap literal pointers in
> absolute_pointer. Before posting it here, I'd like to know do we have
> any other prefernece like just disabling it via #pragma as that sounds
> more like a norm?

I think absolute_pointer() looks like a better solution.

Thank you for taking a stab at this.

Daniel

