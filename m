Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F423AEE49AF
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:41:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6N-0006NI-Vp; Tue, 22 Aug 2023 17:39:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6M-0006Ms-PO
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:50 -0400
Received: from mail-db3eur04on2121.outbound.protection.outlook.com
 ([40.107.6.121] helo=EUR04-DB3-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6K-0001HU-LR
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:50 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JzreMhYZUtBBpkO6thuzG9ZKLMJLYusJtzwlKXrjtWXwOQsIu/XFTbk04QsvJPhXmZBXbRmCqWobgTK53RjAZjAmfvl5ud/Eb7Kbqdv0U96K8VNNY3sD7O2StVPJB5jOIGGfQQIVNNAcIBw8N2opoNCwAOji9XOCOMqliDMwiRBV8z2Uge5set50WamEjUShcT9RO8Ifjl2ZYiNRX7iONe/uyXxrEm1QW2sd1kUZiz+TnOwdpiKteV41OGFqo3Joh8fAYhb7EJlUpdtCStlHwAaDGvwz7P+YqUITVDDHxq447mpgULnZWlyCEwdnO1hzqScY0SB64z8fExdwZI19hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f0hN5yaGFOuk2675XG9lFwWHteJwbz+Wm4jGTvPVK6g=;
 b=YppkdL6ALMBfVMWClY9gSm+hsa0hu9icM8rpwHrvAroCIgFCCPjK4Hxp7dOzFOVG6TiooKscZgoO+tAy7nNS286a0xJ0PmwWBqz9fno2fTuS+NtQ15+lLNnRhFsirUNCX6jPrMu9zfkoTfOphg52Y6m7ZAYKPlepCcfpSbChov2pOymeC/YdZ2t4MPH6rYo+pEQCnv9XhmYlmeiXM5iwWBmeM3zJkXi679b6DZ18xvpX1qZRMeMg4y/rj2DfY5ThyRT09MCvAOHEk0PGvNwafCJaaihtNxL8DOk8+Ryv6bEwJvqx9Ix4Ijz5q2drngj/Asa2vN4SyxfFELuOqq6kcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f0hN5yaGFOuk2675XG9lFwWHteJwbz+Wm4jGTvPVK6g=;
 b=ue+V0+RnR5r4FszLLEBlCsmJe1Y4MqaLCF9cLn9Fb0fRgBdtO+A9p0vEpWqgeG13HqmOMAPFUmdBGDJq9XFct1VhCKqFv9BWruwYPGH1ZZxqOoXiTmpsUjE9moSq6/Z1Qarte1X/Qyooi32kdAfpG2NL8VH94yi67LTKQ9OjisE=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by PAXPR10MB5184.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:287::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.20; Tue, 22 Aug
 2023 21:39:37 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:37 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 15/16] fs/iso9660: Simplify to use
 grub_utf16_to_utf8_alloc()
Date: Tue, 22 Aug 2023 23:39:23 +0200
Message-Id: <20230822213924.183321-16-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|PAXPR10MB5184:EE_
X-MS-Office365-Filtering-Correlation-Id: 36837454-9c0d-468c-54af-08dba358488c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: LdqCxmh+kfxOh1TtZVvoR/Zcp8Oy1tmVgd655zeKK1zsww44zKVKGJ4fS//KyaHR2oOwvNe7RowjPOQ1m1LfSg77cob4wwac2JFRdmpoD+K6aBQ/jovwCtBYKM1p+vmfU9DqA/tKMhFEBhK3QL02VNfIfe69q0V32Zg7koo2/30eprw+XB/GfOVzUe57LCVLDiOqP/gUfZVQ6V1N2BEw+Cs78kptK8hDRKrZE3xm7nmtGChGHJvjDJ9sQzHchHb3uwz2OTKYE4X8avoZ2TeOJH2QdkQ8+ZPtsTjQMVUAW2RRm9BrDPQ4cGQqjfbSNDa+0w+tdaac09EjrE54dulfh2sQtCWBf0mxtHjMAubzeo7TBF7IW8NjVJJqXikHsXzlQoQODYUYmBl0Bc93aaaxDBifLdwNwvEfg6lYRlZGCU7+0Uo/iCT5DAFjwa9eUF/qyOt8Tflv+xGl9CcSsvQ02MRqMPxaKQzFl9BXU/scFUerUnJSyDeV8D/QO3cmpD9aQ6IPMGJEZYJgcGux1uOdFyf+MFw1AcANGlSxe++zMKAEBmal++cy/BLijsm4XITl4SkLWuq7HMB8CVHDSD5v9KmqUTPuYF0/sxGjAvEGFVWHWaPRTTKM+xCaPxU9iLdh
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(346002)(39830400003)(366004)(376002)(396003)(1800799009)(186009)(451199024)(6666004)(38350700002)(6486002)(6506007)(38100700002)(6512007)(52116002)(83380400001)(1076003)(36756003)(26005)(2616005)(66556008)(66946007)(2906002)(6916009)(316002)(66476007)(5660300002)(41300700001)(86362001)(44832011)(478600001)(8676002)(4326008)(8936002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?51sqN2c16VMfwq+dOA6uC136P1aACnBKk8YsympFoUKLEGTn8mv/fZwKOopc?=
 =?us-ascii?Q?MUGltT1/fmcEqS8t3J0AY6Co+y6wXqKWtTBbhMQkqRLIbjxAuM9k/sLQO+/j?=
 =?us-ascii?Q?81zCQQZ8x1eZ1MCnTsdLvjNYR/EDlnL18x7dYU66UwHg5vkaTxZe5opiIt2F?=
 =?us-ascii?Q?+GTl0ddMSHhoIMrkDxuCAQS5FohihFo5x5FKpVbzTzbdqyZP3pbknpcUcuPB?=
 =?us-ascii?Q?zbUJZ2qNvy8UGLrRcbUg/UMcdpFQn7equDrzS8D42Cmh0eFRkCUXIwOGZ8Y4?=
 =?us-ascii?Q?nd8WoBauJ5SZzO+RdNWTPVu9TdT863kv78ICbQWZiZpn0ibAzaDw/w5UidDc?=
 =?us-ascii?Q?D24TDNi5uVDA4eGo12w2ab6SXlziJstS4CjsLY95KKA5irZYV/2OoUZNdwu6?=
 =?us-ascii?Q?2HdO7KHOVmIYejSLnB+i5PEqwJMgm5Cy/VqWYr1iH2UWI6wLd56qv/vm/5ME?=
 =?us-ascii?Q?jwpB7KYOsBfK6tyk8Kb9D1Zz+7GjVJcnWG5lBFpi7mcomN8Yz28cgCwX46Qa?=
 =?us-ascii?Q?9o4W1TYCN/D1nM/YXxV6ZuUhca3A/tMI9IWcQhPYs1NCxXjIj3yxSzxe8gZ4?=
 =?us-ascii?Q?Azq8gv1E6poOXWV4vDDoiO61xbsc4dKefYRio250gcx3IIIVi0D+LIMU2ILi?=
 =?us-ascii?Q?AGYrKvVT6YyIDsm8rK/6PP6g6u4NEJG/q4m0+uOwvymdr0MpqiDOGGXTx3j4?=
 =?us-ascii?Q?xT+IgAqBYlH29rMmx6MGupWCNiqUm8dFyKvTAEn6jXlHOPOHO6gvcP6otOBb?=
 =?us-ascii?Q?wVF3L4HFjceyjGPIm+EFleITDB2UKIsv+kHk08FVpbTvG4ddSCgyW97hFnO+?=
 =?us-ascii?Q?BQoIf3jE4npeaJybbbtYSjhlPNM0ZtPJSFgy7KIICd77jAY2BzoS86yePkQA?=
 =?us-ascii?Q?FRnuHD5Vd86thqg/Oj365cOpUWzwT3Bwab3JXaBQ0n8YLix706Ye8pStwcFy?=
 =?us-ascii?Q?AvUzEN/Sj1UQGOJS1GraldvmcrnVOrgS4zMY4y19W+atXXN40ifYVWvpiCKn?=
 =?us-ascii?Q?wPbq/dPYQxvXs5pxmfu1Se6pLq7ydkmz3LX0qRqgjTbfmnq+HH6u24/ODJvV?=
 =?us-ascii?Q?jXhvKeSBuwnDb0SXUyIHAfRfhdM0jnEikazXKsRgitgpYP90Ldji9j0RFzZt?=
 =?us-ascii?Q?N3H4GtQieaQj0jerNHNhREswYHojoJCqGKMvTzBDyorLi/ywC/1goQ/5Cri5?=
 =?us-ascii?Q?JH0LVaRWIyCTwed7c583emsyMGAtruUtqOHaicHpLbxEWHw+R6V2u6jGsCmf?=
 =?us-ascii?Q?gN9FAwn4EGtPWu3XyZ89z5cnhc1loAw9e5APYozdDJGjVVYlzwOCp0Dt4sqb?=
 =?us-ascii?Q?HMY6bGa4VVhk/CdSTReZleRoptUqjjyQhyAZJBr352WeD7AzPXmla6s0JnPm?=
 =?us-ascii?Q?hQrGOHoU1vYgiG0pY3KUr3dJti9ISW4lGbbi7RwGE7jMzuR4UW67yh8lMRb0?=
 =?us-ascii?Q?IiElRFVaZqjormKZQ4nOzA2dKtEq5NoOn+MBcgPwIIHxz926qAbhg09PXvie?=
 =?us-ascii?Q?nVnvT1Rq3+tQe71eQV5bp4kyeDJoNootD/O0Qs2WbKpjewgrVvbhE/meXvvY?=
 =?us-ascii?Q?eUgTqb9KHCDBlZuVNetwA9IbdWRY1+NCfN5T5qXFi8L/rGqQPTu6H01x8/FX?=
 =?us-ascii?Q?FQ=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 36837454-9c0d-468c-54af-08dba358488c
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:37.4076 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dsmFiHEdBffqumHeLTYaRbPwq4RuTNDNq3SjIsOz6J46lpN3YRyLnsVSoT9lyEG3ZDrKSQbncH8SUCEx/OqlP+pYTmfGabVEWqDzW3BUDXk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5184
Received-SPF: pass client-ip=40.107.6.121;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR04-DB3-obe.outbound.protection.outlook.com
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

VHJhbnNmb3JtIGdydWJfaXNvOTY2MF9jb252ZXJ0X3N0cmluZygpIGZ1bmN0aW9uIHRvIHVzZQpn
cnViX3V0ZjE2X3RvX3V0ZjhfYWxsb2MoKSBoZWxwZXIgZnVuY3Rpb24gdG8gY29udmVydCBmaWxl
IG5hbWVzIGFuZAp2b2x1bWUgbmFtZSBmcm9tIFVURi0xNiB0byBVVEYtOC4KClNpZ25lZC1vZmYt
Ynk6IFZpdGFseSBLdXptaWNoZXYgPHZpdGFseS5rdXptaWNoZXZAcnRzb2Z0LmRlPgotLS0KIGdy
dWItY29yZS9mcy9pc285NjYwLmMgfCAxNSArLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2Vk
LCAxIGluc2VydGlvbigrKSwgMTQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2ZzL2lzbzk2NjAuYyBiL2dydWItY29yZS9mcy9pc285NjYwLmMKaW5kZXggNWViNmMxYTBhLi5k
MmVhMzk3ZWUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9pc285NjYwLmMKKysrIGIvZ3J1Yi1j
b3JlL2ZzL2lzbzk2NjAuYwpAQCAtMzc2LDIwICszNzYsNyBAQCBncnViX2lzbzk2NjBfc3VzcF9p
dGVyYXRlIChncnViX2ZzaGVscF9ub2RlX3Qgbm9kZSwgZ3J1Yl9vZmZfdCBvZmYsCiBzdGF0aWMg
Y2hhciAqCiBncnViX2lzbzk2NjBfY29udmVydF9zdHJpbmcgKGdydWJfdWludDhfdCAqdXMsIGlu
dCBsZW4pCiB7Ci0gIGNoYXIgKnA7Ci0gIGludCBpOwotICBncnViX3VpbnQxNl90IHRbTUFYX05B
TUVMRU4gLyAyICsgMV07Ci0KLSAgcCA9IGdydWJfY2FsbG9jIChsZW4sIEdSVUJfTUFYX1VURjhf
UEVSX1VURjE2ICsgMSk7Ci0gIGlmICghIHApCi0gICAgcmV0dXJuIE5VTEw7Ci0KLSAgZm9yIChp
PTA7IGk8bGVuOyBpKyspCi0gICAgdFtpXSA9IGdydWJfYmVfdG9fY3B1MTYgKGdydWJfZ2V0X3Vu
YWxpZ25lZDE2ICh1cyArIDIgKiBpKSk7Ci0KLSAgKmdydWJfdXRmMTZfdG9fdXRmOCAoKGdydWJf
dWludDhfdCAqKSBwLCB0LCBsZW4sIFVURjE2X0NQVSkgPSAnXDAnOwotCi0gIHJldHVybiBwOwor
ICByZXR1cm4gKGNoYXIgKikgZ3J1Yl91dGYxNl90b191dGY4X2FsbG9jICh1cywgbGVuLCBVVEYx
Nl9CRSk7CiB9CiAKIHN0YXRpYyBncnViX2Vycl90Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
