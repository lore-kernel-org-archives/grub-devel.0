Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B75BCD128A
	for <grub-devel@archiver.kernel.org>; Tue,  9 Apr 2024 17:56:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ruFhl-0007Rz-PH; Tue, 09 Apr 2024 13:56:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ruFhk-0007Rr-HX
 for grub-devel@gnu.org; Tue, 09 Apr 2024 13:56:20 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ruFhh-0004NN-F3
 for grub-devel@gnu.org; Tue, 09 Apr 2024 13:56:19 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 439BZLZ2016858; Tue, 9 Apr 2024 17:56:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-type : mime-version;
 s=corp-2023-11-20; bh=RZMcAh/nqd+hSwOjX2oBMB66OhGfDVtQSIGdMkbjThg=;
 b=En3gsLXVv6eaMJ7dpKrS67WbXqHnPoZhHJ++6G4+LCW+GBKK/NMVcc4ivCgAdLas58Xv
 3/O4+VDGELb5BkyOCVbiMT8xkRXlztn5XatZ84zLwmMvbrl3lB4BMZ229kBs97JSlpi2
 gdwHpjoSvOQ5N0u5LLVyM80B8HzoywciAHseFM3U87C6jMDaDattYWJ+y6kqwfn1TEA3
 oml8vIVFdKV3SveM5tG2Z8Sw644XQVH+Pvf0WnfXUKdcqquvbaR30TlNuBSVgyxbiwuz
 3npi5KIXaChvOyPdYWwezWrzNsKYvBnKgjJv8fM9fFzD4hDre0DlYGLUIAQHKdXhKIMq Ig== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3xawacnp7f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 09 Apr 2024 17:56:08 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 439GPFTA010830; Tue, 9 Apr 2024 17:56:07 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3xavu72jwx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 09 Apr 2024 17:56:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=I0E6740XlLuuqixOEreZy+0dMGDIqybdd0kAE+oFsipKRYYjAAXxHJUmgwBrzIlizAeokQq9ShkooWTfhinVP61+r3Z5OuAsmGLtrKG8UGsMm0xg8pHiu++yZC5hGGWj/lJrU7gDeIjSDEqZDhoa7pXH72Ur/aX0/MQ5zZJmz6UqIKUGHLbsMRRLghr+cANKknX3iEpwhJOC7+LzTmRweB/QamAauNxokYWewb1PIJFn1BkfHu+fme57ybgxLV8AMgjjAcUg3Kg4khpm7KV3LZqf6UMA4NPOU8Ti2bMSMki4gzDcrhcR96Pb0f7zynM2lCTLZ+h38KjnjjyF7saHeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RZMcAh/nqd+hSwOjX2oBMB66OhGfDVtQSIGdMkbjThg=;
 b=aF8pz4X/fCYd/Ec3/8f0kCFT9WHL2Zzr1xd7VBRyz31yhZPiUz8+ZPTWat/54nUPuot/XcljBWXGmaFItWsO3cVhZIAWSCnGQJkxNZhQS5hiW6/iOo0IBEBXJu8AaMDNs3kd/CGWATRXTXKkyLj9nw4UNXGpQ+buUyxyHH36GyWlnOdiWau4E0xOSM7AQrsTzfQVZIS30CxKzhsbIYy3KZcb/0xKYWjX2RXVNdIGAQkbMNv94cUr0NF9AMyU5QuKl2ZUpyCfROr8/XQgAYx9wAvHwCJ5+cFfscoDx/Pakmy8VB1LpwdRroCHXVxn4y/G3EZvmqPgzCZTrYgqDK0jzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RZMcAh/nqd+hSwOjX2oBMB66OhGfDVtQSIGdMkbjThg=;
 b=riAgMEWKgOYeH0t2WY4Jqlevw9GW0bMpuqAmf2mddMAYx4Wq5fDoKxzaY6ntnH9/+oWYR8UlKRuN6aopDU+rS3NcTYO5CwDOazO42En0yAvYaUpftFzxKg5+8CPTSZx714+QirrhfYcwTxblDMvt1YLqh+NZgfc6OFaZ0lJhdOc=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SJ0PR10MB4430.namprd10.prod.outlook.com (2603:10b6:a03:2d5::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7409.46; Tue, 9 Apr
 2024 17:56:05 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1%6]) with mapi id 15.20.7409.042; Tue, 9 Apr 2024
 17:56:05 +0000
To: grub-devel@gnu.org
Subject: [PATCH] windows: Add _stack_chk_guard/_stack_chk_fail symbols for
 Windows 64-bit target
Date: Tue,  9 Apr 2024 19:56:02 +0200
Message-Id: <20240409175602.25519-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-ClientProxiedBy: WA2P291CA0005.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::11) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SJ0PR10MB4430:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: VjqRfg7XBICOGiunvRxY8EVgH//A5BmKS+nNCc7NCre+tF6qfg+pI9GUuDj2B/LLkc2RPyIUxeCKjKdxe7pGp+xVAyPxCrC4uv3Hsfo3MxloAwYvZ+5jDU/PhUVZYfjvezIbfxDY0RPOmptfno1FwXGe7S0ro+2JJlgp4wivRsyRcYpbMOC4RpVcOFJesXr7mp2rHkxOBxxNJYy27RSzwEShJ5CKWkhG6K4wkYwrK1jzN6++Q+jD3MxulZZUN9/fn4cP9LU9nWQa7RJ05sGRXfbMRDai1uZEWGFf4KfCCuu9momyLNjue7oFdUPGkDzOnfhUe6fp/ywi0/Wg2Ktz3A4XRbZnWM0I4T8MPgZGBrBu5xjwFUy/Y4XfAlgAlmbOykv7geY5lcWutCaLYWF9V4jWpNmzi4dEV/ODECUDeNJdaLlIjQtuCdJ1es4DE2PvtUFCQa2qTW/CsgwT2kN1DYwxKxjYUdt5QyK23+JVywUXFKxY+KxsLukqb4tQLhcGfSc53JT8B734nFjB0OIFMt9K/yDAdb2LMZS+vidFKGUzHjjmhisGvRnLn6J6fmbJnLGqvZWfcJiXX2XFgxnMgPpZpZu/1xvmyacTA6GIk10vVxCq6YGtlCdoksZbIgAXyRDqItG7GiHxC/aEhO3LXPEKuQLkIx8qHi0AOAGtQww=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376005)(1800799015)(366007); DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Al6FEa8B50vQYScv7MPyXBh2FrfZ0PMnquzDRJ/wvaEwX7ql3PqxOdcbOoHV?=
 =?us-ascii?Q?C8aoto6WdBj5qKBKwpSSVu4pZt97c2r8SFr5PB2tdl/SzLw8zdDSOSaSmAHv?=
 =?us-ascii?Q?HItvjddO7/Xp6PA4MSq5JwibPUMERuIENtyCyo5J/LdlYxBQngjoK1zWMF1k?=
 =?us-ascii?Q?5HVWJPdTetdEa7UXPDiUOlt6EpmOhdTkPf1SjcMYLY9jeygd3uVjT8BW9L5d?=
 =?us-ascii?Q?nTc6beZvpZAWOHFQkpH14e4Lh/XfTnKlr99QLu4uSTN6MCx3WH35m/s2N70w?=
 =?us-ascii?Q?7Ico2ce6Od+jlAZg7Z2NS6al9u4IKY4mc5uZ/IixfMQ8BGM5rmbhLATF+Cyd?=
 =?us-ascii?Q?WaJdyGxqsC/JoYbxPgSVKh8oYKz3gVIUzHNzHh97Cl/xCitAjTf7m8I9fWNl?=
 =?us-ascii?Q?k2Chp/5lkQtYIbdRT9cyYnkW17Hoe+F7n4qRCH2mKyyfWgv1dSycf4QSSpCP?=
 =?us-ascii?Q?cyA4hoxtumZdg8iQux+vRRUPmaFzA+01H09alt7d2dbq9ZE4+wQfVjuX1/Ex?=
 =?us-ascii?Q?OfPqiiaCWQxZVuY2NytmB6gtZHAFKFlpQSHv8kwU8ROXbjm75HAM6LFn8kqK?=
 =?us-ascii?Q?yCjsFjWc3YTrpYcHF/HKGcQHZzw0E7oM51Z3EnPc8y60vbOd6yNmJfA7cRVm?=
 =?us-ascii?Q?o0HnqqoeniGOCnn7GWrndBA/3ypyAzyd3xSYpZsLydscTBiYkfsIdQvfseTV?=
 =?us-ascii?Q?c1f2bS9jGctYyy0AckkpU1U8Xq3XMcF5axHLIig5NQ4Fhy3SaZ+zgCreg5un?=
 =?us-ascii?Q?5LdWHGqUuuEYmCaa3X7qSuJnAkC4QShatoLMEOasYzYvctg+2yFJD1h2SDpm?=
 =?us-ascii?Q?0Ca8ruXw4pwgdU+VEo0MTb4BNYuULJJesYBKda0+1TPFDV5nc0JuKalOhXCj?=
 =?us-ascii?Q?/cElzq1vBer6yATYXsseA4DG0fipgCg7x9AGXksMlJ8Nbj5Ix1LrwDXbbbdp?=
 =?us-ascii?Q?dzV/4pvG9r2Ym5zHFKN4+cjRMxUCAAFznMHfCywHvT+cmN1Y+v5BPPVnw2aT?=
 =?us-ascii?Q?/5uSrOaDpGLMkClD1RMk7F8ewMH1hDbwtVmXp/cZniMRDZtqCHhaA4EFl2kc?=
 =?us-ascii?Q?RypT8BlPSej13zI6CELnv7E1vmPyicmXRSTgpcZTG1v/0CW+/XxfB6YoKBKZ?=
 =?us-ascii?Q?e6TOdmx3Y784ugAqOISaQF0qjVyjtuXGxWsrocckg7NG+9kd06adVqZQ7Z3q?=
 =?us-ascii?Q?z6CsOjCIKtvydcRrWeC0Jo7SO+02gy79bDbmrdQNrR92ZezuCX/6mdaRagea?=
 =?us-ascii?Q?+S18Y9MUVjvmPqJLQi48Ds6yoPnlw57hidS0UFZHuMHgrVteDb4Xq7KzAGIc?=
 =?us-ascii?Q?VW/utwb1b/cqk2VuxhuLcdBTEBKBMs6rtIFoU/WDG27+cVHYjIcGOFCm9+R6?=
 =?us-ascii?Q?qKgxbqMmdCoFAvlSvQFxqoAgxHFnzvfLZkiNlciAyLOsUMAet1nZ3qINO7sb?=
 =?us-ascii?Q?cQZ/hdijMuWj8Bhz4VsQkLiJFd0zTCld6vaRuloASLhasI9cAfAcLCKjI6yD?=
 =?us-ascii?Q?O8nhxi8u/Lfn9A1kkCgs/WR+ELKi3omMJsmX2hKCKfg8zu+TAoLObI7fb5OY?=
 =?us-ascii?Q?FjDW4iynITSCcsRueHVJCsAApAczYKpCeCHKKpNH?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: w6MTZ595zejdrZgiPgXHlunrz7m7DJpFKcBc8+rOlXVGi85rwLsDVOjb/On5QWec713X7XT6acWlN1XyONg/4PXyb7uFiNtQn4JgxT8NCOcJH0Q6He6T2oQerakotRp4k4hKBe8rfPWncY63+vnh9dzESCKkwMLjaXy80sFPbLBa7GC8jJgAOaBKUc32Af9HJW3CU84kokVKd6CHzxiRXtQV1ZJHbrSNpwTR4TG53tqs43a86QAcfbj8lRgii8YVY7inJ6lMdL6QrzxUIJw5ZloeUAkGz0An6dBOGGYEqdzyuybfre4uqKJC3DnIb0wG1jxhgFqod45T+OPc47mzy6oVUOMzU9SctCU/VnPe2Vu5jPJZFajqK1djlfmI8RR3P5v0l/nBI4fDD20CKUtGeY6MR6vDPRDBWvKn8OlQmH02WV/lsosNLw0k4PpjhsR4Mbc5m5sEnE25CT7L7x/yr23wGzfK8nr5WJIjLAICwHAiFQYkQsnqK2+0qLF4u1tKgpnaA/7kM5Vs4SjThYhG4RYDfZPb6rzAB/I8vg7YvSUqJKnnLd+Tbq9HMPJIqdBXXtXlbd5ePIYaHiubgtxpUd0AdqiP+zGtX5aYaoiEo88=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d03ecb4-64a8-470d-ae91-08dc58be53d4
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Apr 2024 17:56:05.4487 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uqw/SbylLJqWr9k2AYykERyvhofbZRC0oCssSAAhB6G2VAZ0nBmWg99VSi237X2eIgyRhfqCQQzy/+YZXwENXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4430
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-09_12,2024-04-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 malwarescore=0
 suspectscore=0 spamscore=0 mlxscore=0 bulkscore=0 adultscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404090117
X-Proofpoint-GUID: fsCszBlGmaxq8d3xdxAG3TyWdaYWqFuY
X-Proofpoint-ORIG-GUID: fsCszBlGmaxq8d3xdxAG3TyWdaYWqFuY
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, ardb@kernel.org,
 development@efficientek.com, drummer@pobox.com, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T3RoZXJ3aXNlIHRoZSBHUlVCIGNhbm5vdCBzdGFydCB3aGVuIHN0YWNrIHByb3RlY3RvciBpcyBl
bmFibGVkIG9uIEVGSSBwbGF0Zm9ybXMuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRh
bmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi9zdGFja19wcm90ZWN0b3Iu
aCB8IDQgKysrKwogMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBh
L2luY2x1ZGUvZ3J1Yi9zdGFja19wcm90ZWN0b3IuaCBiL2luY2x1ZGUvZ3J1Yi9zdGFja19wcm90
ZWN0b3IuaAppbmRleCBjODhkYzAwYjUuLjEzZDI2NTdkOSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9n
cnViL3N0YWNrX3Byb3RlY3Rvci5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9zdGFja19wcm90ZWN0b3Iu
aApAQCAtMjUsNiArMjUsMTAgQEAKICNpZmRlZiBHUlVCX1NUQUNLX1BST1RFQ1RPUgogZXh0ZXJu
IGdydWJfYWRkcl90IEVYUE9SVF9WQVIgKF9fc3RhY2tfY2hrX2d1YXJkKTsKIGV4dGVybiB2b2lk
IF9fYXR0cmlidXRlX18gKChub3JldHVybikpIEVYUE9SVF9GVU5DIChfX3N0YWNrX2Noa19mYWls
KSAodm9pZCk7CisjaWYgZGVmaW5lZChfV0lONjQpICYmICFkZWZpbmVkKF9fQ1lHV0lOX18pIC8q
IE1pbkdXLCBXaW5kb3dzIDY0LWJpdCB0YXJnZXQuICovCitzdGF0aWMgZ3J1Yl9hZGRyX3QgX19h
dHRyaWJ1dGVfXyAoKHdlYWtyZWYoIl9fc3RhY2tfY2hrX2d1YXJkIikpKSBFWFBPUlRfVkFSIChf
c3RhY2tfY2hrX2d1YXJkKTsKK3N0YXRpYyB2b2lkIF9fYXR0cmlidXRlX18gKChub3JldHVybiwg
d2Vha3JlZigiX19zdGFja19jaGtfZmFpbCIpKSkgRVhQT1JUX0ZVTkMgKF9zdGFja19jaGtfZmFp
bCkgKHZvaWQpOworI2VuZGlmCiAjZW5kaWYKIAogI2VuZGlmIC8qIEdSVUJfU1RBQ0tfUFJPVEVD
VE9SX0ggKi8KLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
