Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9826C41535
	for <grub-devel@archiver.kernel.org>; Fri, 22 Dec 2023 16:14:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGi9m-0005QS-Ss; Fri, 22 Dec 2023 11:13:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rGi9l-0005QK-UQ
 for grub-devel@gnu.org; Fri, 22 Dec 2023 11:13:49 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rGi9j-0002Tl-Ee
 for grub-devel@gnu.org; Fri, 22 Dec 2023 11:13:49 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3BMFTHZm016392; Fri, 22 Dec 2023 16:13:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to :
 subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=VxHwvHhUmbaaqpPYNu/QlT2kGp6yxGDT5djuyPHfHqw=;
 b=Vjg2P+Hb6j3XzqfSo2ZK1v7EDOVxBsJFQf98k6JRdmM+ndwLe5V/bUyWrkiM/Fl5hUuy
 EC1GVv6jXLf6SVFHYHZ8ExfCx02JDHr24/3RmWz5qL5DZ4NM8bKYFDCTFwKWA5GstMUn
 ZZq1w3UFve4iZeuxFxr45RqA+ipxV3tZskzDrjMi1Gm4LiEPpdPcQhztM2gWShgVcPc4
 zoDZsBUBnZxNb+I3ISC8xjl4MlsBQlDRmqXqT+oZQjb4dVlc1qIwXn/PSPhGg8+InlfV
 hrVdxN6xiyUyENiQIT70HqyrRjYwSXHgtOhoAV+64LH6CPYW4Vwwzsx70agC44k5bzkN IQ== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3v12tce1uq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 22 Dec 2023 16:13:41 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 3BMFMpCE035519; Fri, 22 Dec 2023 16:13:40 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3v12be9p2g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 22 Dec 2023 16:13:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=dynIAaRQSB1YaINf2SSb1IqDhn56FeCNjgxuDULAorI1wMh1Xxc/8srMLTkNTPfG5MEoZAIHBiQCl6ggH18h7wEfnHWXhPt7ENHU07bAYErc6XViPauZKpYu1+FgbDkjD4IRdjkaehiSSybwjvMvSRkyh3VllDdxzpDenRNbDQJ219CjL2ujk+p8lVbLsfVDWg/hThxDSY1Z5INM7pKyOTIhbdOVRf152Jx39/VIbzBLJD7zcVn6Gy496cje+tDZ+yXKNIFWB2oYP6YNBU6nyF4rW2kyRp/mkGxHNHN7GoPJJ1ZT6Rn8PEcNoMu4QX5v68AmrZw3JIx+vfFJKKzwZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VxHwvHhUmbaaqpPYNu/QlT2kGp6yxGDT5djuyPHfHqw=;
 b=ZLoVz0dYIHeK+iVkOF8ffUIy4D/VhTE52DDuyxyjXAQH1gqGn1DfLbIdGC7Fk+iOSaKuAcPb31Y8P/o/5NZ8ep3VbiBp1k+9WieIziY7YgSR2CuvHpGyc5ae6mG5QcwOa+On2c6xSMLeBXgEDRAGW1Pj9+qNGMVJ5TzNsIo3+wGvhP4GeND+annCSPiNKhAXeYd4Bqc9RaAD96EpKelazSPH2aZAKsBQx4rgBdwPQgFI11ZP+DNItb2byYLAxmnMlKQ28KToNJWUDnhY/WUYu/0oe/vgtb4Jo6ZjDiiuOeTFwER90i1N/Mpox7KSsN+kzQubWPM8nfLuow8WCVkPww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VxHwvHhUmbaaqpPYNu/QlT2kGp6yxGDT5djuyPHfHqw=;
 b=uYdtzIXj90v5JndmzSImb36mOxX6hG864bww1C3K3mR331WNAG62rBdlwBbP1uFF4ylkw6GQ1JGvbqFIIU2i5yZt0jBNtBCVx1isOmfPo9PFWTA5zS9MlHkymOAp5FNOnY4Qe8lsKuLrLAm3lslVPilKoO4mUoNX22Yq9pnTg8E=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by CY8PR10MB6587.namprd10.prod.outlook.com (2603:10b6:930:58::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7113.21; Fri, 22 Dec
 2023 16:13:38 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f%5]) with mapi id 15.20.7113.019; Fri, 22 Dec 2023
 16:13:38 +0000
Date: Fri, 22 Dec 2023 17:13:33 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org, alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: Re: GRUB 2.12 released
Message-ID: <ZYW1rXvSjDAQMsiY@tomti.i.net-space.pl>
References: <ZYMgIWh22neEPu2y@tomti.i.net-space.pl> <ZYPpezkAFb3us9D2@dj3ntoo>
Content-Disposition: inline
In-Reply-To: <ZYPpezkAFb3us9D2@dj3ntoo>
X-ClientProxiedBy: WA1P291CA0020.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::24) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|CY8PR10MB6587:EE_
X-MS-Office365-Filtering-Correlation-Id: ac105bac-e7c0-4fb9-41a0-08dc0308f4bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: gBrY+AndQ1h7K02N43Jxc+IoKzKRBBa+vU11f4RFo+NhCWF0P+2I+Z/H3DSAvfZarI4R3AfwWuTiqGy+XYYDUgGj1tQ4KMWdMAJS87T2juuBRnqpsXZ/KsWwdj555Kr3vKG5pl9Hva5IjVSgdXP81ktAjwf1lSNS8qSDAfb7d47VX57ZY5pMIBVqk9GUMhJ5co59xPhWueRVgfbhRapBIR5At34le/fKk/KBIybXdxgxfB8L0bRJbzrvGbk4JXBVWzFXWabYVR1d1QQqrUz1gqzsGjlc71PJyyq3AU8qMcitwfYLKzSpuUCeta4P2yqgu5pA78IcE37uzoKXsEzJf6/YcV3PAmrlNFSTnO3kNcJjGPg5dl1gYgxW1Zj7zzoRFNtKFkh/HvDeX+u/3qUkjCHwVZLHS2Vd1XtzeUG4XvXDWlq2ihStYG8GMnaErANs+oH4CeyI4gOavGiNBRDik998JebppMoPVEwLn4nwfN223taLvYO0Sp5S3udVkijYDYK/kRTWnY6NNrQDtTMNi03qtUYY5DeLNXw5vLewufo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(136003)(376002)(39860400002)(366004)(396003)(230922051799003)(186009)(451199024)(1800799012)(64100799003)(83380400001)(53546011)(478600001)(26005)(38100700002)(8676002)(8936002)(7116003)(44832011)(41300700001)(2906002)(966005)(6486002)(9686003)(5660300002)(6512007)(66946007)(66556008)(66476007)(6506007)(6666004)(316002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+JtPPrB0lpwp82FOpfDB8vmQHoQmCrsZASMzLmqzCxCuyMCX1pC6meImpgku?=
 =?us-ascii?Q?F1SmvkjzCqWU/IUePZRuY+t3OwYcYDIgt5jrTEQn2DZ1R16QP6rZiWtfEuw3?=
 =?us-ascii?Q?0oWoC87MCWy7pUCHYjwcGakSqn0hL3Ws3Ok/SQ6H1y3K4KeS42FXlBgB/l1u?=
 =?us-ascii?Q?+AfM1r2EMLIHCT+R+As0dGF21fyxh/ft3BHiFCu3o0Uf1EIAezHY/uVlyZxT?=
 =?us-ascii?Q?Z0qLwatFRk9pXih2WlFBfCTRnehMk4CObx1MloqGd0pj3l9iRLOvJs/rnNkq?=
 =?us-ascii?Q?RkIcqhauuJbRjupcOWb4Z8olIa9h8iTKKYLclha6Y3agxa8VxdBnUIaY/4hB?=
 =?us-ascii?Q?SH9C5n4M49QjtIw75DT8rJf7fiS9CulcW16l0mS/oJMNez5N5CHg45bZIArg?=
 =?us-ascii?Q?+Oyy2NwRe5cRAS6KtsjYRJ54KehbluVrnWMzjR5ROCm0owaFusPvPqOtJtr3?=
 =?us-ascii?Q?Dvgc+JX9trYKvrNWMjltGP1pUv6r2wIp5QekfIgebBkmakZcR6AdDT3qFi+f?=
 =?us-ascii?Q?pSjPVyjeYFjBGZ9t/JUrGl6jAOh+Uxy+5UGcciQsRTti/pjGeDV1WdvUaWP5?=
 =?us-ascii?Q?u5T+kir+HxW+GMN9IFeDWU6zBra0H9ZgC1Yee7sELl31g9R1U6YJVVL0spcL?=
 =?us-ascii?Q?Jofp5lSIZ9hUAqM+WxDhNLlMxpSiTUtBwf2TmpdjCjdakTCDngTx9APz4Bzc?=
 =?us-ascii?Q?vyqIXIjg3FQOZtGSCnS67dAuifjgfitOZkQeOPvSVJOiPDyv87ABtMKFIaBZ?=
 =?us-ascii?Q?aX7smYw9+1KKfa/WABjQreXLDzGSwgHCMi9zU1+x5XHrwew0zEFmbKLpfnHT?=
 =?us-ascii?Q?dapNclUqB9W0vkVU07NeliI+tJFTRptjjQAkYlkqbagPw9Z9YFWSS0O7PK4S?=
 =?us-ascii?Q?WxHKXiIOPTOnymtXdqqC8qlDfutaSRfBv8f98s3zFXshlqA550PwHpqoaSNj?=
 =?us-ascii?Q?smYl9tfxzgUjED0oU5mxv0BRbVOrNYsDoLaImrGFisbzwTNBbjmmsTXHauHO?=
 =?us-ascii?Q?Der04at0/ODeCnNge2XCnYweczFJ/CDZMJI4Kj4tM2eZjTnHwkEL8Og48zj1?=
 =?us-ascii?Q?WIIvmhE91DI0bYvG+AmamWH6aSg8TLIxAyHm5ZvgsWJ2W7iRuqVhjQN+2FE+?=
 =?us-ascii?Q?FU9YhaJx805GB6rOX4lz8HXMFtVc4ewPngmovJjtnlino9Rf58fvwQ72Wmt0?=
 =?us-ascii?Q?2MkFQbUviozCUD7UXbP0hlGVyYsVahBD32ArQ8zJ3s6E2GYY/wpjYOfXE6SI?=
 =?us-ascii?Q?l7XUaH3OOkiB99rE1TKZRzKrjYB1kvwQjqzEJSjaresiWLV61Wwh/p5fNi9r?=
 =?us-ascii?Q?c8JwJBuLPj/S9EMfla5jCY9khDlCt5PfrW+9rND1dBih651a6FI1rSU28sRZ?=
 =?us-ascii?Q?DwEZ6V5P3BbPUcRMfxfPeXDAWFhBsXL0nRoOsqptv/0lpvT4IAh5LPNgz7Jb?=
 =?us-ascii?Q?eV/6E5nAkhU8Zqlyjld7GtrJuz5wovwGUfp1TNi5Y0Jn3lnRkx2OOiANq6WP?=
 =?us-ascii?Q?iMmqizjbkRGbdxV61WbE36dnWHcVw7lrEvrJeimRYR41V4AY8+Zmnrq2dnBy?=
 =?us-ascii?Q?cDzYEWZ1I0QSttbd/Ud8tnzqmUIxtTuLku8WiDmZ?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: T+jRvE8gpIPOsJ6iR/KEL9Pc2wVV/Xg43CVKSMHnbnufaU29wIk23z5lyk0r6wDqZo4g587WDyFKENkvwv7sd+5PuydG3LfkDVIRh9lQ3TgBM1oB8ZtFjsRoEdCf46EGqlKUojy2eN/TrUXkFAz3JZiMFlIohIGXuVlL1j+MmMiY4XB0h2ES/fVQ/8LkR0z501iYdV3IvIYW2uEMV6k9DDbKHV3jY36MM7zokLSWooldHkeUef/TjteacwfyTgvSfBqOhqWXYWoGBdwMaItJi4aKT2NY3RO+rnwuuOEFmiWEiEw4QPL05JHeElUi5UBXaXAaEqxI2aD7DBZ5ExBrX+/gom2N9w77L6Oq1ixPdPgHJKhADq7lL4nFqGAbPrl/z3rS6s/UeUVJmiEHbjhCG61iE0v8kSLu2PkaVCwlgwvBZy6JtrhCaVANuaTMb6xPs5dWojrWxWerUg0Sd45aaSTUD08x4TSyT+A06/sRDxMZkSeZ9r24spU3V40+GoD04GnbqDLNnHbIGQ7QaNAXbHNRIee4ZkjvBTYRJbJomi58FWnXyfmXuPvJkCqFrytXlmOp8Edbbciz1QnVCoqLXtNDTGDnIXKO40p/H/duXm4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac105bac-e7c0-4fb9-41a0-08dc0308f4bc
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2023 16:13:38.1465 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YxknQjfwhmSty2Zo0tNkcx7Q8OZT5KpBxcbkQ8/l30ikd+0kv9moCsPYDGlu7m2as+rioMw2jaUGRM3JCyEZ5A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6587
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-12-22_10,2023-12-21_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0 mlxscore=0
 mlxlogscore=905 bulkscore=0 adultscore=0 suspectscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2312220119
X-Proofpoint-ORIG-GUID: wV2QkA48IztZPetUmSj-GPujSBalOWX4
X-Proofpoint-GUID: wV2QkA48IztZPetUmSj-GPujSBalOWX4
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBEZWMgMjEsIDIwMjMgYXQgMDE6MzA6MDNBTSAtMDYwMCwgT3NrYXJpIFBpcmhvbmVu
IHdyb3RlOgo+IE9uIFdlZCwgRGVjIDIwLCAyMDIzIGF0IDE4OjEwOjU3ICswMTAwLCBEYW5pZWwg
S2lwZXIgd3JvdGU6Cj4gPiBIaSBhbGwsCj4gPgo+ID4gR1JVQiBtYWludGFpbmVycyBhcmUgcHJv
dWQgdG8gYW5ub3VuY2UgR1JVQiAyLjEyIHRoYXQgaGFzIGJlZW4ganVzdCByZWxlYXNlZC4KPiA+
IFlvdSBjYW4gZmluZCBsaXN0IG9mIG5ldyBmZWF0dXJlcyBhbmQgbWFqb3IgZml4ZXMgc2luY2Ug
cmVsZWFzZSAyLjA2IGluIHRoZQo+ID4gTkVXUyBmaWxlLgo+ID4KPiA+IFdlIHdvdWxkIGxpa2Ug
dG8gdGhhbmsgYWxsIHRoZSBwZW9wbGUgd2hvIGhhdmUgY29udHJpYnV0ZWQgdG8gdGhlIHByb2pl
Y3QuCj4gPgo+Cj4gRmlyc3Qgb2YgYWxsLCBjb25ncmF0cyBvbiByZWxlYXNpbmcuIEl0J3MgYmVl
biBhIGxvbmcgdGltZSBpbiB0aGUKClRoYW5rIHlvdSEKCj4gbWFraW5nLiBCdXQuLi4KClllYWgs
IEkgYW0gbm90IGhhcHB5IHdpdGggdGhhdCB0b28uIEkgaG9wZSB3ZSB3aWxsIGJlIHJlbGVhc2lu
ZyB5ZWFybHkKc3RhcnRpbmcgZnJvbSBub3cgYW5kIHNob3J0ZW4gcmVsZWFzZSBjYW5kZW5jZSBh
dCBwb2ludCB3aGVuIGl0IGlzCm5lZWRlZC9wb3NzaWJsZS8uLi4KCj4gPiBUaGUgdGFyYmFsbCBp
cyBhdmFpbGFibGUgYXQgaHR0cHM6Ly9mdHAuZ251Lm9yZy9nbnUvZ3J1Yi9ncnViLTIuMTIudGFy
Lnh6Cj4gPiBhbmQgaXRzIHNpZ25hdHVyZSBhdCBodHRwczovL2Z0cC5nbnUub3JnL2dudS9ncnVi
L2dydWItMi4xMi50YXIueHouc2lnCj4gPgo+Cj4gVGhlIHJlbGVhc2UgdGFyYmFsbCBmYWlscyB0
byBidWlsZCBiZWNhdXNlIHRoZSBncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QKPiBmaWxlIGlzIG5v
dCBpbmNsdWRlZCBpbiBpdC4gSSBqdXN0IHNlbnQgYSBwYXRjaCB3aGljaCBmaXhlcyBpdCAoYXQg
bGVhc3QKPiBvbiBteSBlbmQpLgo+Cj4gSG9wZWZ1bGx5IGl0IHdvcmtzIGZvciBvdGhlcnMgdG9v
IGFuZCBhIG5ldyByZWxlYXNlIGNhbiBiZSBtYWRlLgoKSSBoYXZlIGp1c3QgcHVzaGVkIHlvdXIg
cGF0Y2guIElmIG1vcmUgaXNzdWVzIHdpbGwgcG9wIHVwIHRoZW4gbWF5YmUKSSB3aWxsIGN1dCBh
IG1pbm9yIHJlbGVhc2UuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
