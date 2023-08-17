Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BF0D5C2FC04
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 03:12:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWTPi-0003Or-Pc; Wed, 16 Aug 2023 23:11:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTPh-0003Oj-GD
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:11:09 -0400
Received: from mail-he1eur01on2085.outbound.protection.outlook.com
 ([40.107.13.85] helo=EUR01-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTPd-0006Sz-Ni
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:11:09 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=OYlJl8l13uAfaYqGv8OFYWxL5OCgfcd5ec70voSxee1ey0QzV+Cwer1ldzyvyj9A8ER0B+NfUW+EA4ToHPnFCeHDpDqeKe6kHYWCNd5zag2rvxMGI7kIFqDRma3UqY0SaRnARLBcdioAmN7LsJ5co1qP5GByUn9kXoogXc3ZMk3v/9nskoMxLbpUUSyX6QXJkD1ukRUv/TNja++7yTBEHQmupfGfs5RrdMwTOiKDK1vxLQWA2DFgcN/+y7sxpXeFR4iokfRQFCg2Hra+Xe7ewrTWoNOe6VvLbqB3Qan9ThF0EwR2iLGZW3Qqp5FsI8nc/VF/u1wC1XwyF2TGK7hwfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=atyNcncebyX9Qi7C4WswmlRzKMoI1LdmOrESgcKjd/E=;
 b=L1lUfoZHO8Tm4+HCrsq5nKOv8Q6q2zTgLypjVVdf+6FAQ07LPjtPI88q15P81Sqktb51n59x0Apm5A8oU8xZkgdUca6Ke0kXYvuixpHDpKk2vEwP9wWAgANyHoZhsKqd7JFwmQRTfzTupZttHFfKIvAvoFNBBkkZy/YIt6GUoJcX31XJ3/GLLH63qMONTQpA3w3f24hOz/uBu6hvzN5KKSFYJlCJjHxh25n4z82xwMn90DntaOjRbcVyIJjeEn4AI1An2CwX290cFI+CW7ipXW3B+Gt5BOgKWKfEUYGwV3acUljbOOtoe2v+HJupkSasc/NK3F37TFJF6G2M22w6eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=atyNcncebyX9Qi7C4WswmlRzKMoI1LdmOrESgcKjd/E=;
 b=X1nEjM3vaupduFbcdA2nwKPKkt0EmHRTHMfIXnoWY9MvW7/4vk8RrpOkbAFtCc4q7R6FF2v0cvgz/WfszN3pX8eNSEXiyVX/vwd/paTCZcYkDlQyK7wI7V59r4K+Hjzm4eqMxNehQThaSzEy0PnMY5Sdbvg6OZ4uWH6eAkxGKyBAJZSZl5xNnL1mRmKgcQh9VCzJXlBPbOBuxcM2iyRTLCTnHvH+cCPiJqf2zClLZh1hkhVAgOqzY8LbvoOVrObzdX46LIXA9iyycrfyaYlZg7dNufT2TXAoiqmzaNSYFzQ/6l4nT7CF4NXKjC5Z5boYQigBmW8BGFShf5tfdNoNtg==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PAXPR04MB9074.eurprd04.prod.outlook.com (2603:10a6:102:227::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6678.31; Thu, 17 Aug
 2023 03:10:30 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6678.031; Thu, 17 Aug 2023
 03:10:30 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 01/20] posix_wrap: tweaks in preparation for libtasn1
Date: Thu, 17 Aug 2023 11:09:51 +0800
Message-Id: <20230817031010.5299-2-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230817031010.5299-1-glin@suse.com>
References: <20230817031010.5299-1-glin@suse.com>
X-ClientProxiedBy: TYAPR03CA0005.apcprd03.prod.outlook.com
 (2603:1096:404:14::17) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|PAXPR04MB9074:EE_
X-MS-Office365-Filtering-Correlation-Id: 4809672f-32bc-4e46-f4bf-08db9ecf8323
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: P1uoBCtFtWkjd4/6UhZFRtOlWgwBxxjrADELvE9TBw+YPQJsH9reAFNz02eBSWNkSKPfDoII6v8vtXJfyjR78HJG8TpEqE/SoPwNguQZQYMHTSdC8n5g1pihN6SMDZQtLl3kR4qnNuAWfXgljYqyDNx5TlMlyQGJAhZ7xd/H83sNzgzyVyBxJgmZH2fNiMyEDyX/nu8mmsAbIpdJUvR+1KRRdEfsFAZ6lAf2+GYob5h7GVcBxHL7XeKt5QXEdDwgThWuooBMMQiBeSB3TTD2aLrFMdXNJSWClawWL1ouU8bxvlX8bf8gmUj4nv0rF2NjlFFq5GJ+6Sor5TrU1M7vGpPNYgrFhApdoD6mU5SsiArlO41fF8ed/pp/alo8e+ctXTle/tfBllYEqf6nqGNBgXVE2j182sWw6j3AHUL0t3yhgICMLBUuoTtFxyAR/bYLLHZ4WyrShzdBDhdu8CSkAs6gin5mchoyjRgtlFo6L7FeBWnfa9TrHg6scqICQMDQmAjhFRzvlSsadBaEv/ZkOPhCK5Hei4K6/NMOY1TktSh6N3tV9Z7FTPZ1Q5sQM1rj
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(39860400002)(136003)(366004)(346002)(396003)(376002)(186009)(451199024)(1800799009)(54906003)(66476007)(66946007)(66556008)(5660300002)(2616005)(1076003)(41300700001)(478600001)(6916009)(2906002)(316002)(7416002)(8936002)(8676002)(4326008)(6512007)(6666004)(6486002)(6506007)(36756003)(107886003)(83380400001)(38100700002)(86362001)(26005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9UKSZrPAWW6T4N3CIxOQouPGb/Z0ibwS87kodvXWuhG6OJDfkKm9ryuc3ObQ?=
 =?us-ascii?Q?JKVsQ654TNoRX0kMC2k8xdXJ/23YiBxPjk7bymzpkePbJBpm1Vwnxs/XqfXw?=
 =?us-ascii?Q?LLN2l9snWF3hVlymvD5AfdBuZnAeT9THuZNPo0N1d3Z1PqivA7Bzy6CFIK6E?=
 =?us-ascii?Q?dGqJBf74gg+2G/NC0NL6A3yu/vmh43LFV+o6emBnvlC7YmJ0a5HQtZWmmxpv?=
 =?us-ascii?Q?1+HwPyLlvhZGP+m6uZp5EA9elK6ivgKL8ntsQF8nAXEaAOsjHjpJV2RCQc0H?=
 =?us-ascii?Q?Am4INYjFXTmJCIuGa4868bKcOsDyMUsVIyggMfkDSx1/+q+j/oywApt+KmLM?=
 =?us-ascii?Q?CfZ/M4Qp1RdWxMnWVE/GG+I4hpSS5Ry3+6HZXmNDMHebgw+s+obL9NWb+MpE?=
 =?us-ascii?Q?rn65gR4L5TJwWR1PwrShMCOF2rflS22Y7RovNpc1QfIxVx2X9emu4+ZKcwxL?=
 =?us-ascii?Q?v4Xltm8QNGXvV4dGQogyOAdEXniExB9PjneXDIab8QEPC4EJyusbEDUI1a0u?=
 =?us-ascii?Q?B5SJd8V5HOD/SUb5HOM5W1B6FY5zNkhiOB4b2q9v+2XX0mdmbmaIxh7c7pwS?=
 =?us-ascii?Q?hsDlF3afUhg/Yb6b/nTSPbt6zHFg7yQejt/BPwTa933HcRbwJI6OOTHReeWk?=
 =?us-ascii?Q?x3zEKVIShaaDVBnHd06JZExkIRDAkjvxbQilpXlEqyk/Ur7HvVQxMMa8Dwiz?=
 =?us-ascii?Q?rzIXVHGSH5+9uRztEF5mZRKTVUYDzX5pTrYszp4T7aI4J2T46Qtz5f1b97pE?=
 =?us-ascii?Q?5bwcKcuh3jPYeT4TVkki4LcAu1K0OkGZ69Mw2COL0AY/9/pGkVoEMBrmbILB?=
 =?us-ascii?Q?7L2JzstqZD30WyXlxqd5dBqOlmmUCIVfvgnFpxkjsCOpdmnKZoQpXR//gQMG?=
 =?us-ascii?Q?uBYUsad8x9uFzX3mPuG4oceyZxFnTtxzVbTpfVMUGxTghqua+/2u/Y64i3RU?=
 =?us-ascii?Q?AHz4qT9cor6ADlW9KRJwKVBX08DvXHtQR2q43Eora2UHR7NOZ7FqdjGFZgvQ?=
 =?us-ascii?Q?gmjEXjl2BFIyZS8GQ8kbnjRD0ukAMP/9xxCn4OtTfuDT29LGzgKLEAqwpzKC?=
 =?us-ascii?Q?vVeF+8SzwAebFVpHn0LHztfQdzsA3Y0Z7jv/KhNqLbq9/D7B02HbMTUGtb5B?=
 =?us-ascii?Q?hrsDVFbonyeisKJfl90/Uy6pQL7FyAJO3P3p02j+SSkx4XAtUXUTaOO+smfr?=
 =?us-ascii?Q?p0o9qC5YVqdL9zwOUzAcltOvMPs8UxbfQp42FnPqe7BO9YRvmaQn5cppVttv?=
 =?us-ascii?Q?huNpvQMSVhqLEmpkxVc13+IXmK8GBf3hbt1cdXYnCgjj2n4Ub/3GMqVhCtNI?=
 =?us-ascii?Q?O3LaIMsMw3AjArWPT5lHSWxy3lHfUHgEsG2QXSEQct56E1jgSiOQ0uUTaeiU?=
 =?us-ascii?Q?uvthJjMA9+CiFrXH8v4YhJYoK3OQ+IbWnv6rObJZi9AIRQO4U1knwL+eiKja?=
 =?us-ascii?Q?UVvYNd6DcMU7QVELOjnMCGEjbpH7knlbU7desJMIpqMvHB2cAgf0XlQd4IYv?=
 =?us-ascii?Q?sySCmYHnTlpURHR/4hYG629lUasKxhT99trKvQUOmZYj+86NmTMTDU+0/wCH?=
 =?us-ascii?Q?F2B/0g8M/WVL8oVsFtFaN3BUvMM2GF1Gc+D/nxNd?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4809672f-32bc-4e46-f4bf-08db9ecf8323
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Aug 2023 03:10:29.9717 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gaGz+uIx6KzDmbwM0icue2L+Wj3xzCxwqoeWygaHQmj174+BJwqRytc4yzOJu6gB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9074
Received-SPF: pass client-ip=40.107.13.85; envelope-from=GLin@suse.com;
 helo=EUR01-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, 'Daniel Kiper ' <dkiper@net-space.pl>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, rharwood@redhat.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgogLSBEZWZpbmUgU0laRU9GX1VO
U0lHTkVEX0xPTkdfSU5ULCBpdCdzIHRoZSBzYW1lIGFzCiAgIFNJWkVPRl9VTlNJR05FRF9MT05H
LgoKIC0gRGVmaW5lIFdPUkRfQklULCB0aGUgc2l6ZSBpbiBiaXRzIG9mIGFuIGludC4gVGhpcyBp
cyBhIGRlZmluZWQKICAgaW4gdGhlIFNpbmdsZSBVbml4IFNwZWNpZmljYXRpb24gYW5kIGluIGdu
dWxpYidzIGxpbWl0cy5oLiBnbnVsaWIKICAgYXNzdW1lcyBpdCdzIDMyIGJpdHMgb24gYWxsIG91
ciBwbGF0Zm9ybXMsIGluY2x1ZGluZyA2NCBiaXQKICAgcGxhdGZvcm1zLCBzbyB3ZSBhbHNvIHVz
ZSB0aGF0IHZhbHVlLgoKIC0gUHJvdmlkZSBzdHJ0b1t1XWxbbF0gcHJlcHJvY2Vzc29yIG1hY3Jv
cyB0aGF0IHJlc29sdmUgdG8KICAgZ3J1Yl9zdHJ0b1t1XWxbbF0uIFRvIGF2b2lkIGdjcnlwdCBy
ZWRlZmluaW5nIHN0cnRvdWwsIHdlCiAgIGFsc28gZGVmaW5lIEhBVkVfU1RSVE9VTCBoZXJlLgoK
U2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYt
Ynk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdydWItY29yZS9saWIvcG9zaXhfd3Jh
cC9saW1pdHMuaCAgICB8IDEgKwogZ3J1Yi1jb3JlL2xpYi9wb3NpeF93cmFwL3N0ZGxpYi5oICAg
IHwgOCArKysrKysrKwogZ3J1Yi1jb3JlL2xpYi9wb3NpeF93cmFwL3N5cy90eXBlcy5oIHwgMSAr
CiAzIGZpbGVzIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbGliL3Bvc2l4X3dyYXAvbGltaXRzLmggYi9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvbGlt
aXRzLmgKaW5kZXggMjY5MThjOGEwLi40YmU3YjQwODAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9s
aWIvcG9zaXhfd3JhcC9saW1pdHMuaAorKysgYi9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvbGlt
aXRzLmgKQEAgLTQxLDUgKzQxLDYgQEAKICNkZWZpbmUgTE9OR19NQVggR1JVQl9MT05HX01BWAog
CiAjZGVmaW5lIENIQVJfQklUIDgKKyNkZWZpbmUgV09SRF9CSVQgMzIKIAogI2VuZGlmCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvc3RkbGliLmggYi9ncnViLWNvcmUvbGli
L3Bvc2l4X3dyYXAvc3RkbGliLmgKaW5kZXggZjUyNzk3NTZhLi4xNGU0ZWZkZDAgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zdGRsaWIuaAorKysgYi9ncnViLWNvcmUvbGli
L3Bvc2l4X3dyYXAvc3RkbGliLmgKQEAgLTY0LDQgKzY0LDEyIEBAIGFib3J0ICh2b2lkKQogICBn
cnViX2Fib3J0ICgpOwogfQogCisjZGVmaW5lIHN0cnRvbCBncnViX3N0cnRvbAorCisvKiBmb3Ig
bGliZ2NyeXB0ICovCisjZGVmaW5lIEhBVkVfU1RSVE9VTAorI2RlZmluZSBzdHJ0b3VsIGdydWJf
c3RydG91bAorCisjZGVmaW5lIHN0cnRvdWxsIGdydWJfc3RydG91bGwKKwogI2VuZGlmCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvc3lzL3R5cGVzLmggYi9ncnViLWNvcmUv
bGliL3Bvc2l4X3dyYXAvc3lzL3R5cGVzLmgKaW5kZXggZWVkYTU0M2M0Li4yZjNlODY1NDkgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zeXMvdHlwZXMuaAorKysgYi9ncnVi
LWNvcmUvbGliL3Bvc2l4X3dyYXAvc3lzL3R5cGVzLmgKQEAgLTUwLDYgKzUwLDcgQEAgdHlwZWRl
ZiBncnViX3VpbnQ4X3QgYnl0ZTsKIHR5cGVkZWYgZ3J1Yl9hZGRyX3QgdWludHB0cl90OwogCiAj
ZGVmaW5lIFNJWkVPRl9VTlNJR05FRF9MT05HIEdSVUJfQ1BVX1NJWkVPRl9MT05HCisjZGVmaW5l
IFNJWkVPRl9VTlNJR05FRF9MT05HX0lOVCBHUlVCX0NQVV9TSVpFT0ZfTE9ORwogI2RlZmluZSBT
SVpFT0ZfVU5TSUdORURfSU5UIDQKICNkZWZpbmUgU0laRU9GX1VOU0lHTkVEX0xPTkdfTE9ORyA4
CiAjZGVmaW5lIFNJWkVPRl9VTlNJR05FRF9TSE9SVCAyCi0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
