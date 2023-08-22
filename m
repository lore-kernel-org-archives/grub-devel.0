Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42C77EE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:40:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6F-0006IY-Js; Tue, 22 Aug 2023 17:39:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6D-0006I8-Jp
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:41 -0400
Received: from mail-he1eur04on2135.outbound.protection.outlook.com
 ([40.107.7.135] helo=EUR04-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6B-0001Gu-DH
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:41 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=M6ep9k2dHPzaUUIvtd/hAUpyDv38gvJs18/5SQ5Hy+v7ybruZoPHhyiIc631050H0ci2RW1dNo4Zg3Dk6qf+5jh6s5JTpbdxuRwXeHe+qQfFqk84IZooAkqgJWkAsh3iwthe84/ona+97ynkMOwMG9eSAELEkItb1oSD32VVexJPcFn08E+YAlN6ZNp4ZKmaZ+qfPuN1l7Ez5eqM6MDtIVq6DnTAVs2JrAkGdRXvk5vW63/dUqQfFquuYjNkMuTzsRDXsReU0P+BWVzZP29rwCcmYJlpg9MQA/xrCuvgrFG35AmW6TO1zXydXeuJmdA8G7Hzkn3iIsoiPVROSYNBLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oLDCVRkaumSlP54xzAQn1tOunYCWcKj1QZcEEUI2DeY=;
 b=WDqET50l8RPDOTyZm+5FmSQtl5l98TahBmVmGo+TcO5tT5Z3oo29MqwvXQhMgjJTMs6ksMasznywYMQDkfZB4V0ALz1oaiwan5cpjYu6gKE6WDzWR3ZiuQmhDKnnx4KVbSw9jg21whqwHNJDGNrUhPIgacKU48SPj6HtFF6NqSrlssx6yuLw51ug3qO3oU9bPLBp9kKn42KK8iINDzRKcu7F9LLWKf9Vd4flTMkOSzH45LYp6D0IWb/akGfuTw3+XV0W0HFOPNzOG0Fgie1bwoM0DcfMJzyI40ta6XXIPOsJgh/qFuPHW0vSJxnGajB+GSnEuWdnmvm/GPg7Mer3jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oLDCVRkaumSlP54xzAQn1tOunYCWcKj1QZcEEUI2DeY=;
 b=bkzoAjYbvEN6v9gcL7LFJEM4Gcb3yf53GHQS0vo3JoG9rwTtQqA3837Gvm/1avZ0rbxbblzOwXK/8Hpjl+70D1XAgZh4+eJIW3i79ek71Re53taeo03F6TjJf6ALTx5VbHGXoGYcvNjEClFB62vGPmjbtCE0A6RcFxuGrNhQ5r4=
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
Subject: [PATCH v5 03/16] commands/probe: Simplify 'probe --part-uuid' command
Date: Tue, 22 Aug 2023 23:39:11 +0200
Message-Id: <20230822213924.183321-4-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|DB9PR10MB5526:EE_
X-MS-Office365-Filtering-Correlation-Id: 052d305e-ecee-4cb4-87d5-08dba3584591
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: DLBzL2h7UMXPBc947DkTcr0SMqqbrpBHdyWufDsjg6bNwbqemNRh5Sj7ZvMsUAnnsOObQ30NvgUI9NUxhAS+gC8g3xX06wZXyK7wIMGxleLHml3IlMjzgWjdeV9MVjaNvRp0BplQ12KBwHeYuCQrWPnrludPL8E7so5Ma+q2zRhE0t18ImURLFYHBic25VqOgtTOwkY8gjUNHfopSmTOEfIKgkD8v3P+4SACJd8CeP7Sb2yrxcA8hFpy5YNrocm6eaUIEd/sfH7RBi7KusvW48kcJ2q+1iZpbOg/Ogs28MmKyBDr/w8p7OVJL/Oc/mR4kbBwTeWCP2a7l9LxpvtfU1+V1yPPVL0YTGRyM1Nsu6X5wBVy8U4FTMAbACqN4XMCc4260IigCwSNIpjjrAXJfMTM3wH9vDaZTvSZuGUofM9xUGB2KJqH2BkSxWgtCp0AUV0euAjT699MTowi3YIEbiIMT2a/IYrHgJ0I3b70m1HAAlLP7VG4FcCeLas8t6+RAVoPAitcFGRMlXXaix9SlRgf4pJOZ3VqBsvfylH0ypd9P+PcK9OcHxiShRLckgC3Xg/veMVK3AJwq5JDOdBQqJdYGv3dK3Jje85j3dRJ3l6ZCX5SUEoSQ7+VnANas8Nl
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(366004)(346002)(376002)(136003)(396003)(451199024)(186009)(1800799009)(2906002)(52116002)(38350700002)(38100700002)(6506007)(6486002)(83380400001)(5660300002)(44832011)(26005)(86362001)(8676002)(2616005)(8936002)(4326008)(316002)(66946007)(6512007)(6916009)(66556008)(66476007)(478600001)(6666004)(36756003)(1076003)(41300700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cCwPYlKp94rnlTRlD7DyH1mnDwJ1hkMpPkll8EpvI4Umx5aZd2z/FbPMSHtc?=
 =?us-ascii?Q?CA5uF3qU2FDL/5e0veluWwaQ2+IymWGtZeBgOve6PpW+na/+g1nkJc/xQrtU?=
 =?us-ascii?Q?BmdXH3g7EpqX5cqatbRNHCvhQM5odhWfWYVWWjMEHNIylif1usOEjWcr5z6g?=
 =?us-ascii?Q?wGBeOQ5na3iKwkuVR+m/LdS5uQCzo9rz39EiyD5uaopV9rmccz/E9h8weKmh?=
 =?us-ascii?Q?z/onsbd3T5A+wht8pEQCmBK7vFppYC/ij7uy2pAizdOiLStr/r3XWPrfFtwY?=
 =?us-ascii?Q?aqVxqaVV7d5rV/D5rQVtal08FGKvTWCPf9YnPwmzB5ZD6NWCQTR5A1KBMbva?=
 =?us-ascii?Q?RdwQ4NtnTSXvw5WW61dukfqIY5D0NUNY7ba2BEH9iD+rpru7ppdEUgtlGxeC?=
 =?us-ascii?Q?ejOuM5zoFcpzzzGlxAjGqrkt0HHXb1o3fISDE7H6Vq2PpDYjTYocrAVgu+f+?=
 =?us-ascii?Q?cCMWGhZqD8HESX6DjufqQPnDiXwORl8eXnHs8K8z9uU3UwP6NlhhcDqem/vE?=
 =?us-ascii?Q?/lgshXeZ7Ir67UBcePf3jZiyPL8cQ/LLlgXZcDKBFW4klaIJi96Nsv2NEf61?=
 =?us-ascii?Q?8Az4nkjAObu/xKYocJyQKFd8CT5RHMLhI5ndE3CCgAhpRsguxpDHAggW7WqY?=
 =?us-ascii?Q?AEK+f/ai1cR75DeNcs+9UP+XKdFuXK9Wmhxx4V4LU66jELi8VyKf3BfAK2mS?=
 =?us-ascii?Q?jTtPIr0OrX2yOy6RVuskxkcI/rtADIjgoXeCYZkYngOdBgzGI1H93Y7h7CU7?=
 =?us-ascii?Q?GXAumyioUgbOpeAUKE4mgkkN2wRSCPLxFkQen8006MV2PMaIuYqubQwtb20t?=
 =?us-ascii?Q?+61SpAHdSIlcI59XRmtu6oGeRaBeU9ABSaVTy0+l8rTMuTOA9o3zSO7/Fs9q?=
 =?us-ascii?Q?QOwdPr9zG1liSA5K0f+dZxBF8l0cB0T7178I19g14X5Fi2Z+Y3VDgeL7imsN?=
 =?us-ascii?Q?WLdETuZz1w7qPc9DTAjsi+Hsci6Z7w1l3/+nCApOxblxCj9jD/hDi0UHYTy/?=
 =?us-ascii?Q?IzqPCdsaEIOwvKotQcZY6A+8iIZqV0Rrys9zWYluh7JYt6xyRhWTaV68oM/Z?=
 =?us-ascii?Q?zIMYFAWVeZMdiwC4kFl2+9KPgez5A0cSXW18GLEXCoNI3VmzQVpPvTgRFwqx?=
 =?us-ascii?Q?FXnrOCsXNtKM/29xoN2k+tMM3MnWj42nKDntc8dSedB1BWnC651rvWORswzo?=
 =?us-ascii?Q?w0QN2mo7XOBgR8kKi4SMefU6yILhkIZz0dOrkI1ISr1cii+qqTuq/mPcDqzn?=
 =?us-ascii?Q?6ScLqL/UqponqOf5/ZOMkEvBM54hf3a0ugaDGN8sRD+cJAPQaE25qgBj8XH2?=
 =?us-ascii?Q?dVRFRLbbifGmLR44fkhKUgGGoRtWmmrrVOUzgIpZo4qvzhwRhNR3EVT7adxT?=
 =?us-ascii?Q?o62v80JUq5MEP864KXhXzvle+/IviPzPhf7WrYNnvddv3IKMa4giX7rgkjQU?=
 =?us-ascii?Q?8De4N87gHEfP8BnqGNPWUXGCMm1IVHX8T8hz9PuS3BflTYMl2ZiKwmnXbrRf?=
 =?us-ascii?Q?CnSFP9QIowXLFieUbuNzlmKfsKYm+WqEqSB4T2lNoAgMqCKUicof1/rPktIs?=
 =?us-ascii?Q?VW8elBMca7C/bYXdqnfT/OdjSQMBfPDTY10td4Gh134zzi9Z7k1dit5l/omT?=
 =?us-ascii?Q?/g=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 052d305e-ecee-4cb4-87d5-08dba3584591
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:32.3659 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +mznj+FDlvZPMgZeiAjIB08QmTXWIAvICdoDVoRXnL4FmXTadlix46x9AaQu80xQYETo5WUrmGqE+oftyaq2z3DwmKOiL8yiuiq6N6oY6wE=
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

U2ltcGxpZnkgJ3Byb2JlIC0tcGFydC11dWlkJyBjb21tYW5kIHRvIHVzZSBqdXN0IGFkZGVkIGhl
bHBlciBmdW5jdGlvbnMKZ3J1Yl9ncHRfcGFydGl0aW9uX2dldF91dWlkKCkgYW5kIGdydWJfbWJy
X3BhcnRpdGlvbl9nZXRfdXVpZCgpLgoKU2lnbmVkLW9mZi1ieTogVml0YWx5IEt1em1pY2hldiA8
dml0YWx5Lmt1em1pY2hldkBydHNvZnQuZGU+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL3Byb2Jl
LmMgfCA1OSArKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNo
YW5nZWQsIDE1IGluc2VydGlvbnMoKyksIDQ0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9jb21tYW5kcy9wcm9iZS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3Byb2JlLmMKaW5k
ZXggYmU5NjM3ZjMzLi4wNWFlZDIyOTUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9w
cm9iZS5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9wcm9iZS5jCkBAIC0yNSw2ICsyNSw3IEBA
CiAjaW5jbHVkZSA8Z3J1Yi9kaXNrLmg+CiAjaW5jbHVkZSA8Z3J1Yi9wYXJ0aXRpb24uaD4KICNp
bmNsdWRlIDxncnViL2dwdF9wYXJ0aXRpb24uaD4KKyNpbmNsdWRlIDxncnViL21zZG9zX3BhcnRp
dGlvbi5oPgogI2luY2x1ZGUgPGdydWIvbmV0Lmg+CiAjaW5jbHVkZSA8Z3J1Yi9mcy5oPgogI2lu
Y2x1ZGUgPGdydWIvZmlsZS5oPgpAQCAtMzIsNyArMzMsNiBAQAogI2luY2x1ZGUgPGdydWIvZW52
Lmg+CiAjaW5jbHVkZSA8Z3J1Yi9leHRjbWQuaD4KICNpbmNsdWRlIDxncnViL2kxOG4uaD4KLSNp
bmNsdWRlIDxncnViL2kzODYvcGMvYm9vdC5oPgogCiBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMr
Iik7CiAKQEAgLTEwMyw1NCArMTAzLDI1IEBAIGdydWJfY21kX3Byb2JlIChncnViX2V4dGNtZF9j
b250ZXh0X3QgY3R4dCwgaW50IGFyZ2MsIGNoYXIgKiphcmdzKQogICAgIH0KICAgaWYgKHN0YXRl
WzZdLnNldCkKICAgICB7Ci0gICAgICAvKiBBQUFBQkJCQi1DQ0NDLUREREQtRUVFRS1GRkZGRkZG
RkZGRkYgKyBudWxsIHRlcm1pbmF0b3IgKi8KLSAgICAgIGNoYXIgdmFsWzM3XSA9ICJub25lIjsK
LSAgICAgIGlmIChkZXYtPmRpc2sgJiYgZGV2LT5kaXNrLT5wYXJ0aXRpb24pCi0JewotCSAgc3Ry
dWN0IGdydWJfcGFydGl0aW9uICpwID0gZGV2LT5kaXNrLT5wYXJ0aXRpb247Ci0JICBncnViX2Rp
c2tfdCBkaXNrID0gZ3J1Yl9kaXNrX29wZW4oZGV2LT5kaXNrLT5uYW1lKTsKLQotCSAgaWYgKCFk
aXNrKQotCSAgICB7Ci0JICAgICAgZ3J1Yl9kZXZpY2VfY2xvc2UgKGRldik7Ci0JICAgICAgcmV0
dXJuIGdydWJfZXJybm87Ci0JICAgIH0KLQotCSAgaWYgKGdydWJfc3RyY21wKGRldi0+ZGlzay0+
cGFydGl0aW9uLT5wYXJ0bWFwLT5uYW1lLCAiZ3B0IikgPT0gMCkKLQkgICAgewotCSAgICAgIHN0
cnVjdCBncnViX2dwdF9wYXJ0ZW50cnkgZW50cnk7Ci0JICAgICAgZ3J1Yl9ndWlkX3QgKmd1aWQ7
Ci0KLQkgICAgICBpZiAoZ3J1Yl9kaXNrX3JlYWQoZGlzaywgcC0+b2Zmc2V0LCBwLT5pbmRleCwg
c2l6ZW9mKGVudHJ5KSwgJmVudHJ5KSkKLQkJewotCQkgIGdydWJfZXJyb3JfcHVzaCAoKTsKLQkJ
ICBncnViX2Rpc2tfY2xvc2UgKGRpc2spOwotCQkgIGdydWJfZGV2aWNlX2Nsb3NlIChkZXYpOwot
CQkgIGdydWJfZXJyb3JfcG9wICgpOwotCQkgIHJldHVybiBncnViX2Vycm5vOwotCQl9Ci0JICAg
ICAgZ3VpZCA9ICZlbnRyeS5ndWlkOwotCSAgICAgIGd1aWQtPmRhdGExID0gZ3J1Yl9sZV90b19j
cHUzMiAoZ3VpZC0+ZGF0YTEpOwotCSAgICAgIGd1aWQtPmRhdGEyID0gZ3J1Yl9sZV90b19jcHUx
NiAoZ3VpZC0+ZGF0YTIpOwotCSAgICAgIGd1aWQtPmRhdGEzID0gZ3J1Yl9sZV90b19jcHUxNiAo
Z3VpZC0+ZGF0YTMpOwotCSAgICAgIGdydWJfc25wcmludGYgKHZhbCwgc2l6ZW9mKHZhbCksICIl
cEciLCBndWlkKTsKLQkgICAgfQotCSAgZWxzZSBpZiAoZ3J1Yl9zdHJjbXAoZGV2LT5kaXNrLT5w
YXJ0aXRpb24tPnBhcnRtYXAtPm5hbWUsICJtc2RvcyIpID09IDApCi0JICAgIHsKLQkgICAgICBn
cnViX3VpbnQzMl90IG50X2Rpc2tfc2lnOworICAgICAgY2hhciAqcGFydF91dWlkOwogCi0JICAg
ICAgaWYgKGdydWJfZGlza19yZWFkKGRpc2ssIDAsIEdSVUJfQk9PVF9NQUNISU5FX1dJTkRPV1Nf
TlRfTUFHSUMsCi0JCQkJIHNpemVvZihudF9kaXNrX3NpZyksICZudF9kaXNrX3NpZykgPT0gMCkK
LQkJZ3J1Yl9zbnByaW50ZiAodmFsLCBzaXplb2YodmFsKSwgIiUwOHgtJTAyeCIsCi0JCQkgICAg
ICAgZ3J1Yl9sZV90b19jcHUzMihudF9kaXNrX3NpZyksIDEgKyBwLT5udW1iZXIpOwotCSAgICB9
Ci0JICBncnViX2Rpc2tfY2xvc2UoZGlzayk7CisgICAgICBwYXJ0X3V1aWQgPSBncnViX2dwdF9w
YXJ0aXRpb25fZ2V0X3V1aWQgKGRldik7CisgICAgICBpZiAoIXBhcnRfdXVpZCAmJiAhZ3J1Yl9l
cnJubykKKwlwYXJ0X3V1aWQgPSBncnViX21icl9wYXJ0aXRpb25fZ2V0X3V1aWQgKGRldik7Cisg
ICAgICBpZiAoIXBhcnRfdXVpZCAmJiBncnViX2Vycm5vKQorCXsKKwkgIGdydWJfZXJyb3JfcHVz
aCAoKTsKKwkgIGdydWJfZGV2aWNlX2Nsb3NlIChkZXYpOworCSAgZ3J1Yl9lcnJvcl9wb3AgKCk7
CisJICByZXR1cm4gZ3J1Yl9lcnJubzsKIAl9CisKICAgICAgIGlmIChzdGF0ZVswXS5zZXQpCi0J
Z3J1Yl9lbnZfc2V0IChzdGF0ZVswXS5hcmcsIHZhbCk7CisJZ3J1Yl9lbnZfc2V0IChzdGF0ZVsw
XS5hcmcsIHBhcnRfdXVpZCA/IHBhcnRfdXVpZCA6ICJub25lIik7CiAgICAgICBlbHNlCi0JZ3J1
Yl9wcmludGYgKCIlcyIsIHZhbCk7CisJZ3J1Yl9wcmludGYgKCIlcyIsIHBhcnRfdXVpZCA/IHBh
cnRfdXVpZCA6ICJub25lIik7CiAgICAgICBncnViX2RldmljZV9jbG9zZSAoZGV2KTsKKyAgICAg
IGdydWJfZnJlZSAocGFydF91dWlkKTsKICAgICAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogICAg
IH0KICAgZnMgPSBncnViX2ZzX3Byb2JlIChkZXYpOwotLSAKMi4zNC4xCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
