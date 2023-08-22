Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F365EE49B2
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:41:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6I-0006K3-Jk; Tue, 22 Aug 2023 17:39:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6H-0006JC-BM
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:45 -0400
Received: from mail-he1eur04on2135.outbound.protection.outlook.com
 ([40.107.7.135] helo=EUR04-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6E-0001Gu-0W
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:45 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jeIwPOmPfn6VX2slITrBYi0OSw+tj6PTcOMqhHKyNO6fyHAuWeVFB98y3ckKM9sn2LUS2y5Ni5sQy1VJYn+IhhQ4M2+DD7nGT22sva0n+pMuJKaryRvBdlGsqigA3p/lWKGDmDelvjLbJT1ra53pufC1I4HIAO+ZDkbNx+ke3g/BqPNwozmCfqlu2ha/nfLACuItMpO0sCd1VpOWw+Hw2HZbdde+ldU51Ar2u6x8WgpzrQ1yAzs6fLCR+Bdp8jPlYPVgC7tELBYcyj0LT16iZlq4V+jVnxJC1ktZdeDGOi0g2j3yTWIlW4rjMUjFN1hyBm2fqdKiVb0H15en1y0Mvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SKyCFQZd9TkiRyX/v5w1ikJ/fDRc2IEaS9LqgAEuEaM=;
 b=HbAE42FQqImUD6vXGYSAWFHPLmmXutqxKdUXfC18K4O6vda4IXNqwV4je9cRRpuLlPISk0TS1ei+l9xTpYRpECyqvH7nw5CkFdVfinMu+g7etiLYwhX7rPLpWkLnz6CNkgc1PL6SjJKmZBzoxX8K0Cdz4+NIq8E9R24dvmIyvBe9zDSX3aea4xAX3q2cekVTPKSxBLRkuMTetypscz/eSo4NULuCGoaRq3ePlOjYMajgqOFRxzSxtIYWyMC0nuRgvbLi8lpplT7NazpJ4pwroXkiS8wxd9Lg6zYhIuTc0k0TT5mb2Q22YX+Ok3+ZhMWbpYHcmOdIxd0SXGfLmobnDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SKyCFQZd9TkiRyX/v5w1ikJ/fDRc2IEaS9LqgAEuEaM=;
 b=o+ygxNEUrwEsN2DWt66hLmDTQb2UMcXEZArh1wb3kf4Is7zPujK2sSektLXwPcoVa5DUcszzIkXwXjpGH08PHNcDOjjaPHeZ3ldia9KyEL0cFJViCClfqTgxDNnl4uFT2z8rJSXRIRlKG3XKaw9c2oSP6hU4B7/byjOJY4BdmpY=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by DB9PR10MB5526.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:309::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.24; Tue, 22 Aug
 2023 21:39:32 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:32 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 04/16] include/grub/misc.h: Fix edge case in
 grub_uuidcasecmp()
Date: Tue, 22 Aug 2023 23:39:12 +0200
Message-Id: <20230822213924.183321-5-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|DB9PR10MB5526:EE_
X-MS-Office365-Filtering-Correlation-Id: 443e87f6-edce-446c-e465-08dba35845d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: X0wIbirqmROY2r8M1QB9ad+v+uKLF3IUNO1Lg7lw4VfUdlohXy80RdNeDsuae6EWdHET5DcKrQ9pmk2BMHgz5XtVO3+ckYMok7Ujr/tLJ+GcoSvil+XoU5ZkuSTfFGDaOozLdKl1VdUP96EubYGM+uA9WoXooqGcZNphw99bCEKc5uQQk8ntKZsBjSTQ+v3KP7DKWw2r0OXw1a+5ARsDRmhrhZ48tibp9YNzI+f1qIcxwEC9swz7uSzU4RJTi4gtN/mldDulbRHpkv8OTq/Vci3ZwBymvukEAVAa2b9Yn6Tj+Onhef185Z5xLCn5JnAdI3y4aFgC08aBh8Cx6Zra9J2UCv3FhKcBiS1NwAyx6hqA3GJCa3/F6V7Leav+QNSbGKfWe8Iv9gn1qBZJUZUabiYmvAFCZ1RMIEneFoHtnv/4Kjhu0Kni75uZmtf4Eawv0M4fOUaMySFIPnLH0ktgzgxwZIuRZNA8uOcDniyV1L7l+W0/ElzMAXGA2scUKJj5vuZcrKr3d8iOJ72N69boFFVTS5Qrjs9eDLT9SVZyR3AqQJgVwvGYTyjbLzX2PUn5Xe0F2Bla29j/4vy995ypRpNb8EcCoa0ei5CKpsMpHOzqKOGSQaOxCkcq9Ig5Wcya
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(366004)(346002)(376002)(136003)(396003)(451199024)(186009)(1800799009)(2906002)(4744005)(52116002)(38350700002)(38100700002)(6506007)(6486002)(83380400001)(5660300002)(44832011)(26005)(86362001)(8676002)(2616005)(8936002)(4326008)(316002)(66946007)(6512007)(6916009)(66556008)(66476007)(478600001)(6666004)(36756003)(1076003)(41300700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?42NhOjOMaY5GPa/1YvuvlPzlD07VFErM+mAquWrccfDjfGFA17ll/rq6IMi2?=
 =?us-ascii?Q?s/wyBe/lCjULFy86VLNigRtZxd35g5VJHAnr8eRpivUV/4TxpgIGTGirryQ9?=
 =?us-ascii?Q?Ta7JCwIPKiJZ9O4ktng4K3e4tNz+pdgjxvUcxt7JY39GduwD1EmGANYTgDaH?=
 =?us-ascii?Q?UaBc8HE9hTjyXAWOq8EruJY/1Y5j3A+2XyAkb7+1zDRIytrMyKjDtmvA1+Qi?=
 =?us-ascii?Q?yPy2eWX7N0sO+VKy3pmrsoDfS9dm6DsutFHpuxRKq3ylbwSn45uwwCThmrq7?=
 =?us-ascii?Q?G4bv7pKXgzAUl7Rlm9lSuEyGm8gd5yNcFw6DNe4B6t2iNbobFlllwb+p9D4z?=
 =?us-ascii?Q?iAw0iukIhHKkMkEbpofwiDNygTd9h+x+BamEGhO/FdWFi1V+wgHgxY/zfa5+?=
 =?us-ascii?Q?pR+H605hclmwM4dlK+cAUZMCy24s6PQuyTau+OjtbJjMMQIUhRlNOPah4CCb?=
 =?us-ascii?Q?beWwQXy5NaL5gxWYWz6uIFui361LKP6NCC3cUwribPFLQqo/7Ingzcp+gls2?=
 =?us-ascii?Q?brZ7lT2gd7oSmB2ynMzVy7kqHrOhHiJw7aV8lu+6tDtCXBjfTSFkInHxst0L?=
 =?us-ascii?Q?rTEZGbG5kINPhneiVgfqJ/RdmG5WH9zvOQpmvNeqX7UjoVatApuq4U1js04B?=
 =?us-ascii?Q?wBy1TJ+I8+6xwaLPGcdCMkFo4LyWw+ktOuoiNsOzkJmxrp6mZK3fQ2MYMBQH?=
 =?us-ascii?Q?YpudR7NE4vn7tEpW8crehmutT4d3bIsrWMbdFvA69Lf5E2yIi8T1m608IqVC?=
 =?us-ascii?Q?F1OAZGU7sWdFedV5ZbT9ddMPhaYYUygFUrYBhlFpDPR+84P70rpSJjpqKAsR?=
 =?us-ascii?Q?uDMKRYXqLeBWffSqXyTrwaQLlv6cBCQKsqnUI6uBm9T7f7N4PKKF3+Qi+Z0U?=
 =?us-ascii?Q?JJ4ltESMw/UBeVeeQSdysQudzRG527JdwpgHB9f6Uv8+cNFjD1//+Bmygxxx?=
 =?us-ascii?Q?cZwfW7P6COCzbe64TY459ruS91I4VXuAM/o+/pc4HTLyPpblEyZRoGNS5f5t?=
 =?us-ascii?Q?jCM/UdgkAYCoKIK4Zqb+ffekOGwwXfUSEgKG9SfJwaFW5fHtUxZEmkVh+EHV?=
 =?us-ascii?Q?t9WTy+91ilWY33NMvyYC5aQVo7NAZd0ZeS3NccDGC1E7DMe4MEva1m4r5Mqx?=
 =?us-ascii?Q?H/BAq2TFjO4GwmYGbsCVx5aen56V6EWSh6EgoZ3ijGzgjKUn5XXO0lDJCuVc?=
 =?us-ascii?Q?jhl201wW9M30bpSgNdLVk4HePMrwxaShRontZVNxSa9Loz5JX8Nz0hDJJ5Sd?=
 =?us-ascii?Q?BvqzwOftwE6uJgUrTfPXKuNIU9r9j6B7DnbNmIg/q8pQ2rPNyXbJCyrFdID2?=
 =?us-ascii?Q?SCXHbqCQUxy3EZEAfd5Mn9OtzqI+guuyaTNjJCJGlfCCvVk9Wa5cFFshiE7v?=
 =?us-ascii?Q?oS4wvofkWvYeY3qJeUii2Lkue1L7k46Vl13yf0LD0PJBCWKS8SZxXoNJTEEw?=
 =?us-ascii?Q?tl6t7jL4XLNRIyAJj+cG3+76ixy08VTsfxOqLJnvjWTdkNRzS9tizIJLSIWm?=
 =?us-ascii?Q?kasoZbJWGi+WGZn+lwsl4TrFBSOdLx2YEDwni0CHsUamkVV2OPGW6Kn36SD8?=
 =?us-ascii?Q?lyHoE1FXqney3v7XRiIGdqohwhJ6nTYurNQ/Ah8Lt3l6VNyyrLAsKoLDbEXJ?=
 =?us-ascii?Q?pw=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 443e87f6-edce-446c-e465-08dba35845d1
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:32.8213 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tyePUD2bU4MPRqraJbQ5+aJ27ZDWtu3JSR2Z6gz4i90sg8hZvMNfjU+DvczBdKSy1ePoZ2F9Yi1KfiMZBpwf3c5vFs63u84nEuGOzT5szyk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5526
Received-SPF: pass client-ip=40.107.7.135;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR04-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Rml4IGNvbXBhcmlzb24gb2YgdHdvIGlkZW50aWNhbCBVVUlEIHN0cmluZ3MgZW5kaW5nIHdpdGgg
ZGFzaCAnLScuCgpJbiB0aGlzIGNhc2UgZ3J1Yl91dWlkY2FzZWNtcCgpIHBhc3NlcyB0aHJvdWdo
IHRoZSBudWxsIHRlcm1pbmF0b3JzCmFuZCBhY3R1YWwgcmVzdWx0IGRlcGVuZHMgb24gd2hhdGV2
ZXIgZ2FyYmFnZSBmb2xsb3dzIHRoZW0uCgpTbyBicmVhayBpbW1lZGlhdGVseSB3aGVuIGl0IHJl
YWNoZXMgdGhlIGVuZCBpbiBhbnkgb2YgdGhlIHN0cmluZ3MKYWZ0ZXIgYSBkYXNoIGNoYXJhY3Rl
ciAnLScuCgpTaWduZWQtb2ZmLWJ5OiBWaXRhbHkgS3V6bWljaGV2IDx2aXRhbHkua3V6bWljaGV2
QHJ0c29mdC5kZT4KLS0tCiBpbmNsdWRlL2dydWIvbWlzYy5oIHwgMyArKy0KIDEgZmlsZSBjaGFu
Z2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9pbmNsdWRl
L2dydWIvbWlzYy5oIGIvaW5jbHVkZS9ncnViL21pc2MuaAppbmRleCAxYjM1YTE2N2YuLjEyZmFk
ZTVkZSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL21pc2MuaAorKysgYi9pbmNsdWRlL2dydWIv
bWlzYy5oCkBAIC0yNjQsNyArMjY0LDggQEAgZ3J1Yl91dWlkY2FzZWNtcCAoY29uc3QgY2hhciAq
dXVpZDEsIGNvbnN0IGNoYXIgKnV1aWQyLCBncnViX3NpemVfdCBuKQogICAgICAgd2hpbGUgKCct
JyA9PSAqdXVpZDIpCiAgICAgICAgICsrdXVpZDI7CiAKLSAgICAgIGlmIChncnViX3RvbG93ZXIg
KChncnViX3VpbnQ4X3QpICp1dWlkMSkgIT0gZ3J1Yl90b2xvd2VyICgoZ3J1Yl91aW50OF90KSAq
dXVpZDIpKQorICAgICAgaWYgKCEqdXVpZDEgfHwgISp1dWlkMiB8fAorCSAgZ3J1Yl90b2xvd2Vy
ICgoZ3J1Yl91aW50OF90KSAqdXVpZDEpICE9IGdydWJfdG9sb3dlciAoKGdydWJfdWludDhfdCkg
KnV1aWQyKSkKIAlicmVhazsKIAogICAgICAgdXVpZDErKzsKLS0gCjIuMzQuMQoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
