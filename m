Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E465C47DDB
	for <grub-devel@archiver.kernel.org>; Tue, 23 Jan 2024 13:32:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSGsl-0001Kb-6w; Tue, 23 Jan 2024 08:32:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rSGsi-0001Jr-JQ
 for grub-devel@gnu.org; Tue, 23 Jan 2024 08:32:01 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rSGsg-00065P-RP
 for grub-devel@gnu.org; Tue, 23 Jan 2024 08:32:00 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40NDEbAE027969
 for <grub-devel@gnu.org>; Tue, 23 Jan 2024 13:31:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=Gif93DbOcmLpVQODLXTVvZOwMZXVSe413jzUxMbq7Bw=;
 b=oLEbiYXotNZMzyuf3kaVbN4GO5ElrQCi93+ae26rCOGu9dWlork0ZUYobdI8uIqpeWjt
 /9eoOdLmzAcfXFgjW/kEsFR/qqgBUQc1+CCsVVKTB54a6E5fj9cqufPVW0g2RgVhfcmH
 Y9WUT8alKRfvVnIBC6skeH4WDEFr01AJ4Td+nXSV4OqB0W2i0cdQ8S0mIbCfl11zCcp1
 6gVwAp03Uzn9mILpG6wV2nQgyjGheohBmBOICMtL+NL2y5U2cfEWxg0iuFqaw9jZMOoV
 nqGYakTUVoUIUnDm3nYiW3o0ftENwqOBYwMvqz/GxCGsFjZmuhpRAltENx8XCRg+MtEg 7A== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3vr7abx8jt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 23 Jan 2024 13:31:33 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 40NCIqS3013023
 for <grub-devel@gnu.org>; Tue, 23 Jan 2024 13:31:32 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3vs370srrx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 23 Jan 2024 13:31:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=biKKXsy8MSz/p/WIODqLDvrHNCYlZ92x4PQNfPKla2K6CL4q3+mEv54bZHKPm5FHgDm2lEYD8qWzcQuUBTrWK5kiW71rGF+sx8/SSNHDC1W4dzFKNEzw3rfp1SMzM+9NsmqnLyyh+Np5Hy81NuWaNKixmA+FPhIeWSS42FyjguB7+ZDPMF5upb2ir/CJahoyCIg+dULMSIK7L3q0XE0AyLGJjZIJRpmnpIKcPd4lBNuh2JtU81PLhVdWrv/qOFjshtUmSFrwrUHCX/FDcY8VidlaC49p2t3lsRXdl15J40KiW0bXEDqg8ZEZ8eSZIsUHW6uBVzrJsuirq+TxCjB9lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gif93DbOcmLpVQODLXTVvZOwMZXVSe413jzUxMbq7Bw=;
 b=YbL0HnOjo4+I+KyNgxrH/e5OGTj5uz2Zp4xjxBWfQvg7+mTXJO5FU9PUeHXYrCbpM1vZM48zM4jYnB0vcwGpeXN5TtbAGXg6CKZsxwGICRwvTJLX816fX1/ihsi23L57jDbH/rjiSX4amPa819vwwc2Mt36rawTmPES4in8dzBiQlwrMbc+vy+WIoKhNGMPREJ+lmLNb7n1pDS2RfNWdb45yNLgYW2IwgyX4srMXDEfjgGUUWknwrAje5jEdTnOTAW5N9TYYsTnbCZw1+EZCUTQyEldsuR399+Bjlo0oBnkz3nIuv59D5b0tJdBTsibhFoEI0VSrcCAFFFmAYltS4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gif93DbOcmLpVQODLXTVvZOwMZXVSe413jzUxMbq7Bw=;
 b=Zxj5F5Yh30PTtWSThC7eAvW7Qj5aUcRWebpOYcCWr0Xqg0fCFNZ2kdISor/5Uv3/o0nWw2y7zuEoK/199n4pKLLWJGVG+1Cv3/HUMvk6pYP8QYHPK6sP37ChUQaRj4kAINZvXuPUwJC7OSdUwJoHJ9NCQ9z/XcLU/ODt2DXRI2w=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by LV8PR10MB7845.namprd10.prod.outlook.com (2603:10b6:408:1e5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7228.22; Tue, 23 Jan
 2024 13:31:29 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f%5]) with mapi id 15.20.7202.035; Tue, 23 Jan 2024
 13:31:29 +0000
Date: Tue, 23 Jan 2024 14:31:24 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/3] Clean up unused values
Message-ID: <Za+/rCvK6umhMFmT@tomti.i.net-space.pl>
References: <20240120025251.967183-1-alec.r.brown@oracle.com>
Content-Disposition: inline
In-Reply-To: <20240120025251.967183-1-alec.r.brown@oracle.com>
X-ClientProxiedBy: WA1P291CA0015.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::13) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|LV8PR10MB7845:EE_
X-MS-Office365-Filtering-Correlation-Id: 72a10e10-b6f3-472c-ee31-08dc1c179b09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: owB9XRxI5MrsPfjH+Or1ViqCiNK5t8U60mKzCI5hboWEBvqsGFUKJA7zLYQRb6NXtspogEeQVakGxNupHtnGV1BVVXnvwcIoTWVSUBxaq+X43DYCQMKvMJbEQstniJmtkYX9Rgdd4ADFPcTr1VnRI43Rt8O0Mks3oRg5aExkRVAXW3ZPCpWyU5Ihp4TsJ4VvTViasr8oK1Gthj4CBAniPfJtHJuhVRIAnER3U6x349LJs/BiJcub8H/lkTa+VnZskmq55KpvinnwzPEMlFZ/09HapmkosffhoZJTxrVL+3YkMfyM+Wt7s5Q6E+CM4izyR3gjjWPoLOlwH/xt7muTym0ZDEnpzdDI2h4w0eSJ4AmZVCaH7ts3iRKkL11kCFxzaeplNysNwwPkFkBpf9a8rW2MZEmTbdN6WbagZfcmpdXU2tuMIsKQFiceAZ9LwuPByTiUYxPKFICXIJ3WddXybe0c4lYa4L0FNWthtMh/fGOMdxwWApoiHOE4ByyImLi9SngmFcmzYKusGyz4cpukw3kFoLxShiRIkrjmsb3bfyYJR+tCDq4chf3t3jaLemBN
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(346002)(396003)(39860400002)(366004)(376002)(230922051799003)(186009)(64100799003)(451199024)(1800799012)(4744005)(2906002)(5660300002)(44832011)(6636002)(316002)(66476007)(66556008)(66946007)(4326008)(8936002)(8676002)(6862004)(6486002)(478600001)(38100700002)(86362001)(6512007)(9686003)(26005)(6666004)(41300700001)(6506007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4GuTCbDXuMohX8h3D9lCPaIXWDn2v5g3iQ8TVUFuXQaIeSg4kK9EeXkT2jnI?=
 =?us-ascii?Q?JGJ4UJ1lxmXpCSsoPZfguSEBlg3TWGyWQiGiiHYbArDy3lTQIW+QIIA9XvL6?=
 =?us-ascii?Q?9YW+ONhPhZTH9bH+5QWk7BtWP8nqPr0Nqwv63uK0WeAKZKIVnYNVfEXxjOkw?=
 =?us-ascii?Q?/uyy2XfGqfIqBoOpoVJgAbC0f8SHpGEEeSd3pyhMmHtpPLHbphjETuY12jIo?=
 =?us-ascii?Q?zPAaZyDf+EflJcTzuidqYmFohgCZStvs7N7IZKL40M86kse3wC2afIlcbGF0?=
 =?us-ascii?Q?FCJ9dOVS3PxvYy6Jv5kIJCavyM2IZinIbFTsWqafYrC5+6WCl6BWsAjL26Z3?=
 =?us-ascii?Q?x0FMiV/Tbp20Ox9XXdGONZbs3ooWX39RtYCDEm4b1Ygj+MzT541PcCkqojvL?=
 =?us-ascii?Q?SNw0xdfDAEDx4QY7Ui3WgXP3cM6hzr1EvOeczAymwg+YDzOATrR5SzUSoVjJ?=
 =?us-ascii?Q?krfEOenU2rdqQyOzbZs0JdjYW+d5KB9u5XK+tujs2HWYfUR7Xg9XZljYxXOm?=
 =?us-ascii?Q?iM7G9hxaUJJU/TndkUZw3nkugS1anxrFsT38vMgiw6mI83ldQM5wGsUDsRd7?=
 =?us-ascii?Q?Cnui5UyuPuDaiU1um5OLR3CNSH71fL7Wx1uhe/dD6/TRtx8dLdyjm1+08d8V?=
 =?us-ascii?Q?JTXkBt8yi32sCH3iEXQCZWFlyNpTzkdTdLo6/2g59LEMWAbxfC2r6yT4uipZ?=
 =?us-ascii?Q?9vNp6cZEfr1z+BU/I3O23OjbNGs71OgSR3OFpvZ3o+aEwo+0reMZwqqOQoSI?=
 =?us-ascii?Q?ezdWrpjT5UjlLAhhRKKlEshF3X9q3nnZP7kaze5pmkqkOnRa92tW1XdDPrtb?=
 =?us-ascii?Q?MkTZ1jE+8y6fANhmHRFTfKNIwFZhhtpuiHPhGC2BJwBe7vJHSa8OeZSflq5g?=
 =?us-ascii?Q?8HlXLnKgp3lAtmCloOcB3zbSBD79z1+BYfKbHWbOIt+C6k/Cz3+SpkebPMG2?=
 =?us-ascii?Q?l1mUk8KS9L2CNFy3adpR0XVXRq9n9Fh/kRZEmYOVkeottBzRcCC7u+B/RFVS?=
 =?us-ascii?Q?NRnhfkkZwoCbnUn3xlOgQO+tREHzMIhleUxuzLbk+7d/a+Z+d3gwuqZ+CTVS?=
 =?us-ascii?Q?uIxTZ3J9azqD4rDmsyKY/f1NVnT0Z3mGDDIBJL+eP6c/mGFd4FCKpLzePt6l?=
 =?us-ascii?Q?n3e+5KPSQyJB7pjCMGPNQplaPkZLw/FsNABCx1Q25wqPFCYveTc0InejNa9s?=
 =?us-ascii?Q?6oGXq7pRqmYxHXFsXJSqHNYL21kL5tEK+IkAsUxafzjDYhPY8c1nH9qGnGSv?=
 =?us-ascii?Q?6a1WYLhAwaiEnDgqg6X0f5oP2ZyHl3TJ4V3nEccMgYwfzSqfOmLW+RKbbM/l?=
 =?us-ascii?Q?QrsHf5xaztbMe8sJW58kDVfYvP/SBsKnJeROUOuIGoyHPrZiig+mbAv6v2sP?=
 =?us-ascii?Q?bCysxE2bzF0v0K2dFRjFWwyweBOfksKdAmeTDbAMQZzK2dg4IHysFV3LFRDJ?=
 =?us-ascii?Q?JnraPPsT8JGEIZ0M+Nxl7WLemJ0PXRJJ1euqrmyRBtXepyf3QFS6XfANJp2X?=
 =?us-ascii?Q?/x/2WpAPODaDwKLE6w6kem56P0XZgBOEPTWzX++UMBKF5l4AEn5otV+Fc0n/?=
 =?us-ascii?Q?sxF+AgpYdMN9DBwkruHX04ejV1/7hqxeoS4XZuBh?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: cMjScqyzG9eGRksc/5xBsf6mXkAEmxv+IasHWixYwiemYEfAw3B5/6B3nKzDQ16v2H1H91PK/9ap328Hl1lH1Oz9s0R3AlS23+eyGQrWykF1viMIFdWk2pWctj4tLfHUhrtqAPskwllDZtPTzutF8y4mdDm7NiA9PqRxersCNxWp61MCUYt992UEG3AsEcgnRBet4GpU+rqLJcgMHX4m/E1q0+5/nq6Gi4dWb5RdKpTBtTXUaWQDYWW6Fl/V4FV9ppwhpKx0dNTqeINg6ZUB87VAIkfnntPKCgiTS5FDqV6ZSw7eRVlYUtYVuYi/uVK8r3ah9GFgLw4oqp1tz4924Evg3TWZZX5qVFCTk3KKjIDj3shQ6aQ4pxfgKJRm7Vjrb/g19pneRNZQqvU5EdIFydr79ei/C7s46w8hbTDBJRYT5oc4A4utkEv4rVW21iWILq6U3IMmnaEYuG+U6kpoOPN5SX/U36L9BlGVEhlHdZa2c3ywSbjlLQWgejl52sJ77CxN9ZBxlIqMHW3QLR1/3KPEXCsA276M+ne6+6JHWQuxjUhc7iJJQiMwKjDoLLD817BIzJoZNAdlr5N1r/V8e82SbkZCvRnAtBBIKMoRTTw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72a10e10-b6f3-472c-ee31-08dc1c179b09
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Jan 2024 13:31:29.1985 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mz00QPhdWVEZEHDKN2dRyo16mS4C3WV+BUo9OLW77E6GmWyQRiLjGSk//ZKOWfwxU9Plqy/Udt4/IAJfh6D3eQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-23_06,2024-01-23_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0
 mlxlogscore=999 mlxscore=0 phishscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2401230097
X-Proofpoint-GUID: P6X-LJTL1a6Y1RmkRG_3WRpTHedZCQqr
X-Proofpoint-ORIG-GUID: P6X-LJTL1a6Y1RmkRG_3WRpTHedZCQqr
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCBKYW4gMjAsIDIwMjQgYXQgMDI6NTI6NDhBTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBDb3Zlcml0eSBsaXN0ZWQgdGhyZWUgdW51c2VkIHZhbHVlIGJ1Z3MgaW4gdGhlIEdSVUIu
IFRoZXNlIHBhdGNoZXMgaGVscCBjbGVhbgo+IHVwIGFuZCByZW1vdmUgdGhlc2UgdW5lY2Nlc3Nh
cnkgYml0cyBvZiBjb2RlLgo+Cj4gVGhlIENvdmVyaXR5IGJ1Z3MgYmVpbmcgYWRkcmVzc2VkIGFy
ZToKPiBDSUQgNDI4ODc1Cj4gQ0lEIDQyODg3Ngo+IENJRCA0Mjg4NzcKPgo+IEFsZWMgQnJvd24g
KDMpOgo+ICAgICAgIGZzL2pmcy5jOiBDbGVhbiB1cCByZWR1bmRhbnQgY29kZQo+ICAgICAgIG9z
ZGVwL3VuaXgvZ2V0cm9vdC5jOiBDbGVhbiB1cCByZWR1bmRhbnQgY29kZQo+ICAgICAgIGxvYWRl
ci9pMzg2L211bHRpYm9vdF9tYmkuYzogQ2xlYW4gdXAgcmVkdW5kYW50IGNvZGUKCkZvciBhbGwg
cGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNv
bT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
