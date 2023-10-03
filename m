Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3ED65E7AD78
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 17:13:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnixh-0001fJ-Na; Tue, 03 Oct 2023 13:13:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qnixd-0001Vj-C5
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:13:30 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qnixa-0003UH-TT
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:13:28 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 393Dwjqm024405; Tue, 3 Oct 2023 17:13:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2023-03-30;
 bh=cDzpUnDbS/etrEnx6tRYlWoHDXnKMsnS5BeD+MwyLSw=;
 b=k9+hSKnnM3zkPz09xQUf2PK1uc4qYoUsMYxx32bGLsW8UKw6ZsQiQuvMzj6lfCcPvbzC
 g2dtUMIHaYh/7zzvsHVcJpau7CYIliyebsQ1BXe+Sq1n6Zc6ZNfYko0bq8KePTbs3jAk
 kmBFIgHKYTVHnIur4CqSPJS6atcHQxf+r8uvbOwh7ftQOTv7W8SHXqOOxf/XKVimGpDN
 Rf4Y/wkxzSgsqTzNQArEVranWohIfJiLDXeQAmGfXp7VNTtignj6qGZunUREANApYtzg
 DfuxHzBtPez2oHnViNxkVQSuor1QiBqkjOlHfC1RucbQmjVe170Nuft28YN2/vVWmfIR xw== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3teaf459yp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:13:25 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 393GR1YF008791; Tue, 3 Oct 2023 17:13:24 GMT
Received: from nam02-bn1-obe.outbound.protection.outlook.com
 (mail-bn1nam02lp2046.outbound.protection.outlook.com [104.47.51.46])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3tea46uf9q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:13:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=h/ePmV11VV07hbR6zjyGlvd9h5DE71+ReTPmklBynVJ5a5/xY8TpjxJbh1q8YRemh371qWnGgDUYSxHlkQXsJ0RG+m8Dy+jvybVcnzq5HVR8klX6JyYQLDc5EJiM/H01BstPOsvEs25mCg3gc//G6CGBj8O0pdV1QP3XsC3ChWHel0t52Gtt5tFDWjapgQ2QtWEhmg+dvSVE2iD6Fb1YG0vba4bBB8PakC6JQZZNHFcbf1Z6VhKjD+U29gGHSndgv9VxjbWVPCEJkpdM1Hbfr7ROcnoL2XhamDWocjW0M8Vu4xpXTdQS9HsNmYLLBgjptOZtPMq/UTbvKK5s8lTGgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cDzpUnDbS/etrEnx6tRYlWoHDXnKMsnS5BeD+MwyLSw=;
 b=mVvnJd7oq1DpZIwd/57yZ1Ezl8Qe3Jk6PQmmvyQckxxm23ImPSekftAUT6JQ12Vby4Ts32Wx5qwWqV4InA4Da83J4g6nyDFKRa3fk+teQewdlfyvhTxqPbPlmeaQrVY0UCvJOKlp9YWVDOBUg96psdJ4gsoz/Z2GF6SrfB5sutFdIja3S1gLJrDlzWFonBTXgT1xAqs5kflOCxXCPkQu+WRQW1rA5Oh3R8Jy9RPtaX+EVrE9li1zul569nhmxvbOYzC4aM8VVQiFZ1Glxa7bxVC0Nzko1b7LM0BAPDMUB8OGgWCnmLWJ8mjZaElVnAVHPcvd+y+7TCkBF/W32aEm2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cDzpUnDbS/etrEnx6tRYlWoHDXnKMsnS5BeD+MwyLSw=;
 b=bRwXLSB/pSTLqkCof+8cMqo3Yq0KXOCX3ory1t61pZ44US1DQUuNzlLTkjMBbjVkVWJtd7LZqk4ZYyev+dO+2hjc6ugvOwQcw6XSohpWIBRxGh3oIEVIudRE8aZddV/hK/gQKW1rON752WKYlUw/PlsLS9JxCuTv/mu7NNZe/M8=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by BN0PR10MB5319.namprd10.prod.outlook.com (2603:10b6:408:129::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.33; Tue, 3 Oct
 2023 17:12:55 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9%4]) with mapi id 15.20.6838.024; Tue, 3 Oct 2023
 17:12:55 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: dfirblog@gmail.com
Subject: [SECURITY PATCH 5/6] fs/ntfs: Fix an OOB read when parsing a volume
 label
Date: Tue,  3 Oct 2023 19:12:27 +0200
Message-Id: <20231003171228.17251-5-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
References: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0010.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::10) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|BN0PR10MB5319:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e43e128-17c9-4c0a-77cf-08dbc433fbe6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: XXd4mOcAz55h/HxwiU9BL3LYEYlv7Li8T0UX8wSitMnfPC0T0kemMhGENXhg8q7ITGd7xxF/4xbH2FCQG/6V7t+27iaKl1oJZ3FUrHtwQKWEh2wkvx+Yxqdijkz4Hb6ZUyIcwPqTGIf2efgHDmx5hHgaH1deka3tfFg5IDXoawUvIJLkHFuxEFk+cmlX9LuKGqdvYPNBWVGuBzfxgLK8jSrU26AfFhmTDkIeryUUueAGNngZfCG5WsfW1GJ/6ccd8MGjaFH9X8dQQcEisEFeXVDhcr1Mpjvhm45ympH2dRGaPQjK77lVXMZ5dbeMd3EMam5HaMb8A6gslLIazRAQRWvMAY2oyVFkaPolrpAbRT2k4wo0zQb0IEDgaqZpWDJ5wcpM1ox3FR1jhHCbXszfo8iUareshhqQ0ptfIQeANhRXg1qsggwr3ozB/qmiJZvDLDnswLDAjMmGijd5XFpPKg5aIrVEFYTak/gPic4rqRDJTZkdLpWmZ1w3mSOWuq316E5kj3FbrI7qrMC0i+RWHK4M4LLvG01jkDuz+xK6XYewoSdVSZipOXBueMKbQfo3
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(396003)(39860400002)(346002)(376002)(136003)(230922051799003)(186009)(64100799003)(451199024)(1800799009)(2906002)(83380400001)(86362001)(36756003)(38100700002)(316002)(6916009)(66476007)(66946007)(66556008)(6512007)(6506007)(1076003)(41300700001)(6486002)(2616005)(6666004)(478600001)(4326008)(8676002)(44832011)(5660300002)(26005)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ThLDCvwfzoLZGBnvoRk7mXYxmy38cMb0IqAv7dhFi5l5TGzJgFzOcMo+Tjm8?=
 =?us-ascii?Q?CNMGzcxotW2GFQtKNGqMNeAh4RyH3MAVFrzH8tlJ9xnPnOAxFAwR9srZNqPS?=
 =?us-ascii?Q?JmHYPr13vC3b6U6gFuuXiu0boh7FjK9pr50oEis9nAYnoqp4V2ZRacfIx29P?=
 =?us-ascii?Q?eIOFy6HuyPIqAQKtFkV6DOT4SoVxS77vUTQ7HhCU5LP82erb9reH2K/rfdKy?=
 =?us-ascii?Q?JuZtp9DO0bLQcQmAMFWJwk7vC4sqorQP8gBZkAyNYM0IaOOVs/BfIvQc7Vj+?=
 =?us-ascii?Q?YQzrzCxoVu0uzAtM1wALhXCY05e3iIOEfwKhk+/fIMgaOwf6ifjQ0/zyDkVU?=
 =?us-ascii?Q?tN6Ubu09Aj8e/pT8DcisbTKky3lkEwbL2XGfQmCC2g+kg1EGl88Z/ZU9UKmX?=
 =?us-ascii?Q?a0RVBQq92eNRg/vDWOkog72vOLCXVtaC3bg0oSv5CfePihZVfEvYynxpV17w?=
 =?us-ascii?Q?grJqtBlLOb/IxMVzFIT0yTRZVGy+fqN9dA66p1wXmD9iPz8DqOBpDHVLWPux?=
 =?us-ascii?Q?u83srEHp+n8/CfKl182pEbieYBQb+Dd+hfQMt5e+PP5IK3dozlB3TRZ1NdE+?=
 =?us-ascii?Q?mdfnnmrm5rOTqGRnpCg1/4AqSdAAma4BX2zCRfjEY6uxqjJ/AA5jhQNX0VDR?=
 =?us-ascii?Q?8OOAEaFrMTu2pK6gOFZvFmPtL40f6OOyr4i+ZAuIg8BKzLD+5PuqNEBU1I7V?=
 =?us-ascii?Q?MGgp/fE5xVeUoO1L5VplHjXzN6IroVeZ+fqB8k7h6SXv6ESn6QxrHsqWYy9z?=
 =?us-ascii?Q?m2HsV0DtGT9qCcM2lsBZ7bOEdni+jQIiylJwy8Ptjrhk72psghQqRXrmp2Yj?=
 =?us-ascii?Q?J8hmywQoDGYyS9IIiNKLoK/K7HVRK6r3lb3Il3JC8+dywfq+oXvbX5sV6x5a?=
 =?us-ascii?Q?hRGZ9JB7WBn9CKJahw8tp3yH913lNShZ27ymQ+amMWauF31LcEYg7P+CBzXA?=
 =?us-ascii?Q?Jd3VRRlaXwnQ8dmTCsTa8Uz/mjbhSIVxcOWTuUOAd5Jw4aeTno4Axj3qVLsQ?=
 =?us-ascii?Q?Hb6QmyeSp8amQKx8E/K9RWrtxDR8rzBAMqxhnoGPGKFFd4iVYIEWESxuBH5u?=
 =?us-ascii?Q?7cvxquGVW2x1kMpOqCEU177PCH0A/bGIp5N0fK21QHsdBEIAv4siTzjx3hc2?=
 =?us-ascii?Q?07aoLJ9DdsoksbRRnoQ5Ytu5zwg6SZf8d4cPZiN6BBAWeXPQ9BB3oSaTd3mz?=
 =?us-ascii?Q?3ZBeKG48N+JIKMxGHYAQX1QolJC5h9eocvTHXOc+p3D1qn/0+nM86qLcKb1z?=
 =?us-ascii?Q?XKJI5t278DN7WhuwsoVVaNyGj6DxBQefCHl4xYffd3D4hec74NWiutwIBIUt?=
 =?us-ascii?Q?OYVyCY+iUQ0OC0F7mrdyxNe6VPKH1NaTBDEg+FeG3aMOMh3deindPq/VC8+Z?=
 =?us-ascii?Q?TRMh8HAYPNgh5aw7Yp8qHnTVwZ8QqV+VUPDnu5BhRZK4Ug/ZxYSJueCUxmFg?=
 =?us-ascii?Q?2RYT+1ryDKV0TzoCmyj/thyoKO+xJx5d2TFZvFRoazXcRUyAGU2mg7uYYOlG?=
 =?us-ascii?Q?rc9DQyHSQINjdUHBBBjmC6IVtQS4sBbPeW6+aZgqvgwSI01wTNalOIW1w3Wx?=
 =?us-ascii?Q?CzT0FttMvW0ucbcp0R8AdiXdN+ZdO30g8Icy6BmU?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Sx5QugF0UJ+IiL4WnQD+dEPHh8e1vowfedsbjjStmX9bTlIi01pY8Z6ICWGIhl2zuUqwvdaE3hfMz8pyV9LK/XpBREoRHakDI/mFJ3V887F2xMLeM84ZZmuBVECogUkKFuNRRd5fFR03Qpmnotrs7HOjEvOqljatX4STkSMbxOFZejxm5pYNPFkNUW+PHuW/OTIa4Ctua0mSTD8krt/ISa3oxLdSdrXxHGSFU/gjOWJst+ty+Hxq5Unu3+ZtSf7R6jw9Ij/XDcbVVlUoA5T3w9T1bvX7om0FzPF2U34l1AWv2WSkfw5UlcHTMKQwh6eC2GbBvdJsuIsTgFuSSfdUb/UI1UpBSuG6L5YKiRfIXFWQEOW5DNyQEIVQPe4btNnd53B/oUmpjfYilQQcggsBU9J/2J6quUE1OQzv5v0xX8Ieftisdi6bgDZc5aE0B9xTTUo/UgpVXr5m39YygUk18D9IjuJbLYQiVAKTGrG64a/cl+jEqY291bg/bVZ8GDmsr2c3zO8dHnieCApEbYcG4px0LL8YpCIeoBao7B14jAY84259Vl6QsMsd/387dJaiG89pM2GLudY6xX+HyfIisYEeUPOglSISGKZ4nFwo23r6qPkqVDlWi2LtRaEFix3d8aeisxDLSBdDO7vZrP4zXoQbR+rWS93voh2ziLm1IZ28cgEDMhAjSJTvKH+JNwQrMS+qlQHXcLSogfs2a7D4XR+YAatqqCmsG7AkoITTdlen8Skd+9E2uEF6l9lmNN8kZNHCEneL9klFl8d0B1TIPw==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e43e128-17c9-4c0a-77cf-08dbc433fbe6
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 17:12:55.2221 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tVMJH7MiGYQ7lYFJrREzM7XZCDP3y531+SWlPhUuogTALK8LGkddZMHljXur4nJRUITiXPvWk+fOoWtg5uTR1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5319
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.980,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-03_15,2023-10-02_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0 spamscore=0
 phishscore=0 bulkscore=0 mlxlogscore=999 suspectscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2309180000
 definitions=main-2310030131
X-Proofpoint-GUID: 0paCneZ2cgWfiuQ6mI9j5PBea-uYjPvQ
X-Proofpoint-ORIG-GUID: 0paCneZ2cgWfiuQ6mI9j5PBea-uYjPvQ
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

RnJvbTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgoKVGhpcyBmaXggaW50cm9k
dWNlcyBjaGVja3MgdG8gZW5zdXJlIHRoYXQgYW4gTlRGUyB2b2x1bWUgbGFiZWwgaXMgYWx3YXlz
CnJlYWQgZnJvbSB0aGUgY29ycmVzcG9uZGluZyBmaWxlIHJlY29yZCBzZWdtZW50LgoKVGhlIGN1
cnJlbnQgTlRGUyBjb2RlIGFsbG93cyB0aGUgdm9sdW1lIGxhYmVsIHN0cmluZyB0byBiZSByZWFk
IGZyb20gYW4KYXJiaXRyYXJ5LCBhdHRhY2tlci1jaG9zZW4gbWVtb3J5IGxvY2F0aW9uLiBIb3dl
dmVyLCB0aGUgYnl0ZXMgcmVhZCBhcmUKYWx3YXlzIHRyZWF0ZWQgYXMgVVRGLTE2TEUuIFNvLCB0
aGUgZmluYWwgc3RyaW5nIGRpc3BsYXllZCBpcyBtb3N0bHkKdW5yZWFkYWJsZSBhbmQgaXQgY2Fu
J3QgYmUgZWFzaWx5IGNvbnZlcnRlZCBiYWNrIHRvIHJhdyBieXRlcy4KClRoZSBsYWNrIG9mIHRo
aXMgY2hlY2sgaXMgYSBtaW5vciBpc3N1ZSwgbGlrZWx5IG5vdCBjYXVzaW5nIGEgc2lnbmlmaWNh
bnQKZGF0YSBsZWFrLgoKUmVwb3J0ZWQtYnk6IE1heGltIFN1aGFub3YgPGRmaXJibG9nQGdtYWls
LmNvbT4KU2lnbmVkLW9mZi1ieTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgpS
ZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBn
cnViLWNvcmUvZnMvbnRmcy5jIHwgMTggKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdl
ZCwgMTcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9mcy9udGZzLmMgYi9ncnViLWNvcmUvZnMvbnRmcy5jCmluZGV4IGJiNzBjODlmYi4uZmY1ZTM3
NDBmIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvbnRmcy5jCisrKyBiL2dydWItY29yZS9mcy9u
dGZzLmMKQEAgLTEyMTMsMTMgKzEyMTMsMjkgQEAgZ3J1Yl9udGZzX2xhYmVsIChncnViX2Rldmlj
ZV90IGRldmljZSwgY2hhciAqKmxhYmVsKQogCiAgIGluaXRfYXR0ciAoJm1mdC0+YXR0ciwgbWZ0
KTsKICAgcGEgPSBmaW5kX2F0dHIgKCZtZnQtPmF0dHIsIEdSVUJfTlRGU19BVF9WT0xVTUVfTkFN
RSk7CisKKyAgaWYgKHBhID49IG1mdC0+YnVmICsgKG1mdC0+ZGF0YS0+bWZ0X3NpemUgPDwgR1JV
Ql9OVEZTX0JMS19TSFIpKQorICAgIHsKKyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9G
UywgImNhblwndCBwYXJzZSB2b2x1bWUgbGFiZWwiKTsKKyAgICAgIGdvdG8gZmFpbDsKKyAgICB9
CisKKyAgaWYgKG1mdC0+YnVmICsgKG1mdC0+ZGF0YS0+bWZ0X3NpemUgPDwgR1JVQl9OVEZTX0JM
S19TSFIpIC0gcGEgPCAweDE2KQorICAgIHsKKyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JB
RF9GUywgImNhblwndCBwYXJzZSB2b2x1bWUgbGFiZWwiKTsKKyAgICAgIGdvdG8gZmFpbDsKKyAg
ICB9CisKICAgaWYgKChwYSkgJiYgKHBhWzhdID09IDApICYmICh1MzJhdCAocGEsIDB4MTApKSkK
ICAgICB7CiAgICAgICBpbnQgbGVuOwogCiAgICAgICBsZW4gPSB1MzJhdCAocGEsIDB4MTApIC8g
MjsKICAgICAgIHBhICs9IHUxNmF0IChwYSwgMHgxNCk7Ci0gICAgICAqbGFiZWwgPSBnZXRfdXRm
OCAocGEsIGxlbik7CisgICAgICBpZiAobWZ0LT5idWYgKyAobWZ0LT5kYXRhLT5tZnRfc2l6ZSA8
PCBHUlVCX05URlNfQkxLX1NIUikgLSBwYSA+PSAyICogbGVuKQorICAgICAgICAqbGFiZWwgPSBn
ZXRfdXRmOCAocGEsIGxlbik7CisgICAgICBlbHNlCisgICAgICAgIGdydWJfZXJyb3IgKEdSVUJf
RVJSX0JBRF9GUywgImNhblwndCBwYXJzZSB2b2x1bWUgbGFiZWwiKTsKICAgICB9CiAKIGZhaWw6
Ci0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
