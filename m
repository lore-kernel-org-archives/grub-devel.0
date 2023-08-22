Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71A75EE49AE
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:41:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6N-0006NF-Kk; Tue, 22 Aug 2023 17:39:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6M-0006MC-7R
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:50 -0400
Received: from mail-db3eur04on2114.outbound.protection.outlook.com
 ([40.107.6.114] helo=EUR04-DB3-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6J-0001HJ-OR
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:49 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LLx2cNeXl1CZeUu1MM45uvswUnTNOgsXjrVQrdAC87/i1qlG5MJPhr04i8qfU/rPoUTOj67qXd38O7kJqWZxshI9hB771hsdBfLGKE/itK88fRPN9tb9KbY0OLwJTiwbZx1C1hw9gnyQFPkT/6uAloe+RwNTfDqpnfKPUl44+wDJ4EVgutHpKhnR/fXZQJvJQENlRG1OC/WNlWFlU8GuZC1W+jimvwHYkDaOlFxKb2dXdHtSfBPZC0UUrbTuughY8DdhddQENyPG5buxq/1X5mQl5FR/w5lLkpyPH1ORvFbYpDrh73gRB6IxUyXDVKYXUb5MbJfCQAtfFyb9VRiqiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uqTuswcnFd0msjxdFWEKXAZoDAyuto0CW2O3kfIoq/4=;
 b=LiD1Lh7DkieddWh/8c2vuULRN9ZpsREoV1LKgCz5tqIJEs9q7rRqHFmY+QL9Kj7r2qIHoOQ5Vy2+7eCje/Q7O7wVb0QmZysYT9VYw9/rxGdG7r3e4AO3/I50C/TnZGeKuV8niUyuhazpzmb+ElnIk0SkyhKpC0KQhj0NFfaztptwWYC2tvXweiOiBWvMj0LRCQ8dQO6OuZdkt8jsJpGZCPZG90KRp2m3Dte61uUDsYnMEDzVbm7P9uUfgxuPKv/H0Nl8wHnyaQdaQtV2VnUj53ZoyLzyVwv86b7Ko+Eh4BcY3aRynSvyBfqSK8Xs25nwfG0aSyb+xzqt7+KSVQHO0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uqTuswcnFd0msjxdFWEKXAZoDAyuto0CW2O3kfIoq/4=;
 b=k0APrOI5FvGnYjtKC2Zx1jHJzf6cy6lbnl5A/kLOIVocCK8yc79iWRtaq6sCv9egFvcAbHkkj/MDGrcH7duLTJNhR0vlobvLvHP14fu2PTLcCjMtCDe+/Qb5D+b37VsBAU7mHg+87HDL6h2BqfVfLjndMnTrWqYRA/Ympf1KIQA=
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
Subject: [PATCH v5 14/16] fs/fat: Simplify to use grub_utf16_to_utf8_alloc()
Date: Tue, 22 Aug 2023 23:39:22 +0200
Message-Id: <20230822213924.183321-15-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|PAXPR10MB5184:EE_
X-MS-Office365-Filtering-Correlation-Id: dbda59ed-b108-4d85-f822-08dba358484b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 2nfZUzjZEHVr+P+wDkQcLaUYVtzK2sc9i8O/cICL21jZiNso3zdKRmpzYitFBy6zNCh5NGxq77qXwnv/hZjTnv3L49wN5ojlWXBBMAOIKLhtsjpk/RJds36G0r1ZnmEGQyaBWOA4AWLiVRHCMUJWbnb3WED8T7kNNswfZ2O4n1fBgXwlnjUw3eOFlUJXUh1SUuOh5Dkazl1C+CSA9TuzclX71hImgjolNzCDo4KqDTG7JR9s6rs8hcgsUc8p6Y/l95KtmGMIW4DI6EoOsdXIIpbHYP7sp5IL2qPOLoFRPDAngXobB2vGgG25KkgGQ1PvzSaRorDLbXooLw70meElwaVcN5efk+Z6WWZZy1myIwoIUNGLrmhWb7sxSjjjvKTBj5/9aSUKQv/2qRJhMZneQ4t1vp/Ewf5G2qRptYsILm6ICFyiRcioVkHhfX0rbyxjImU0PYRxhpIoP4JBFX8w7Nt3znVCHQxZU15a8jpVN5eykjQo+8c3Ktk4HSMhKtA0NjMvV1/J382tgiVQarPvIolH5Md9SUVjxjrG7ETXvxU5IbT2B23A3CAZMpz6ERhrc74OSkHf9vk+8NfDt2yOHy6m+mcHi7moeMXEJpFniYh5DS1z9GVY5zLpXynhFeOt
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(346002)(39830400003)(366004)(376002)(396003)(1800799009)(186009)(451199024)(6666004)(38350700002)(6486002)(6506007)(38100700002)(6512007)(52116002)(83380400001)(1076003)(36756003)(26005)(2616005)(66556008)(66946007)(2906002)(6916009)(316002)(66476007)(5660300002)(41300700001)(86362001)(44832011)(478600001)(8676002)(4326008)(8936002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Iizgj9lJrZy0nSl+OgTsRuzd1/XPVugoCHPPZLW2RydXXYFvRrp706ghZuEA?=
 =?us-ascii?Q?2YDmfXEI9NgxBLajYCFJxETjhT+OcQ1jPcD7R3RjV7/kvJmCgNwvLAhNHzns?=
 =?us-ascii?Q?7Hf3XYwwdnIdLcPXM4t9C4uscu4tjSITkS+stGVvuWltU5JNKZRYb1lb0553?=
 =?us-ascii?Q?548ataEQUAPT4R7XWO0YtclwmjW4vfHdYmm/sE5r5lUvHwGYMoXEl2xTWo9f?=
 =?us-ascii?Q?E4tY6RsW276ZgUwbDOci2eYbLHj+XghfBM7XOHfC73p9KYZyVzQF2Od4Jst5?=
 =?us-ascii?Q?2q86HBRlDCUn0s7dikztiCPZK535u+KwUNPnRbtH4iEQlnSJpnGtQSbe7p3a?=
 =?us-ascii?Q?5NDFkZTMtXp4ZfQn3HdPcPTpXq5iy2kmmnQzoRfKuRvsq6JoeEYU2QVNzKig?=
 =?us-ascii?Q?5kGbHZxD0qmvw9KwG4p3YmZ+Pxs6nZRURTuZus/Qi82acGDMg1DFfIsVkXnC?=
 =?us-ascii?Q?mjhm1CK71KM3AVMUMHdt3ybwPQb4h/Yl00A5UeVcC5dPklSuKWhs1qFOga1v?=
 =?us-ascii?Q?NwGCGcCqVXAccfMbm77LJWdnmFHemb34n9RTmjHBLR4VJDokb7JqTqZu/T5B?=
 =?us-ascii?Q?3mSi33sQ6dbVA4rqGaWu77nQMk33YxeY0GYvlrRWWXKtylWPp47/wm9i3E+9?=
 =?us-ascii?Q?e1CoP8TECiGqudLp3bZSUDXw0KYkYGIEM6wosWkzINQEoQF3+Y1c8rm/RF4W?=
 =?us-ascii?Q?Be62q9E0TqLZovH5T0NsCtuoooXSVk9qbm3F3kRhvwiu2MXm/+ZRgzzELD9t?=
 =?us-ascii?Q?wwI0qtXxA1Ni7MZKeplgMnzpJKcYT7a4BvKJOmQEXnahmir/PinKwJKZ514/?=
 =?us-ascii?Q?j69XujGJPoHn+ZtJl2GYqj2V5iv+2bcp037CmP4R70BmBDbPgoYSLP3ey9zj?=
 =?us-ascii?Q?puUJAAXfTWFxO13ILlUTqzOUTQiXq8K1UQNDYvPEkE8R3uCSFDiP/6mX1QsZ?=
 =?us-ascii?Q?VFSRC86Z2xl7BjNBVdqbaE3pYGq07uLOQdAQAOuWSg+PRU/vDYtwb9+tj+Bo?=
 =?us-ascii?Q?cUsWDIXy6v1wExRidoD7CBAi398dPa2EJIMuvVLx67q9m0mfdOShaMlNNUSh?=
 =?us-ascii?Q?r3fErd/orSCRjCsR6xDyJ70F5Foeq2vwYeBxMuHphziLqi8QSqdnRmDeRAo6?=
 =?us-ascii?Q?0QqwlhhrtAwXq+MFzEXod458TL6v/3+qU7Onq9gE7bCnT0AG/RD8mPPz5EJE?=
 =?us-ascii?Q?YEvHDQUgt4XTlyTMtG52e5Vs+811dAcbqZR1zGdEqQHD4Eifk/U8158GIq4S?=
 =?us-ascii?Q?PLF1XZkccUmVHivCeZDjNCpNY8F9gejwySphb3JjMj/SjBSqzIR3KAiA+/z7?=
 =?us-ascii?Q?bjYiBXcqdEdWDcT7o3zbwk+Nbcki4Wnb8uJJJuHDJT12bcpnpxY3wjGP2Pr9?=
 =?us-ascii?Q?yZ757NxkN0TdpLE6txpE14GUc+jYPlR9ctT88DF2OTVDJYVZhr9Sg4vYuVeD?=
 =?us-ascii?Q?stqZb/ElqE8+ABpIWKvBiLv7rXZO2BrvAwMTDxldrxecBg1v71mecIa1u2RL?=
 =?us-ascii?Q?UThUu263zKnnuizIoVACpkx9PuqEykBca5OdgGWL3FBUd1GM8e4o6P67JBk7?=
 =?us-ascii?Q?NI6YvaKcghpuY1m4gxCpxr5r8Oc23CW/YHzN19kDeZaw3Ew/i8IzCvWFageA?=
 =?us-ascii?Q?8Q=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: dbda59ed-b108-4d85-f822-08dba358484b
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:36.9310 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8MOw01lihCMwtRHoda+3bg7KQBXLC88FjdnrjOueM85f358zyZCGr1HTIVd50ipZFIO4MGM2mWsOQ9FVzFDBW6wuydH04VTa5oH3xWSIDEA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5184
Received-SPF: pass client-ip=40.107.6.114;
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

VHJhbnNmb3JtIGdydWJfZmF0X2xhYmVsKCkgZnVuY3Rpb24gdG8gdXNlIGdydWJfdXRmMTZfdG9f
dXRmOF9hbGxvYygpCmhlbHBlciBmdW5jdGlvbiB0byBjb252ZXJ0IHZvbHVtZSBsYWJlbCBmcm9t
IFVURi0xNiB0byBVVEYtOC4KClNpZ25lZC1vZmYtYnk6IFZpdGFseSBLdXptaWNoZXYgPHZpdGFs
eS5rdXptaWNoZXZAcnRzb2Z0LmRlPgotLS0KIGdydWItY29yZS9mcy9mYXQuYyB8IDIwICsrKysr
KysrLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspLCAxMiBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvZmF0LmMgYi9ncnViLWNvcmUvZnMv
ZmF0LmMKaW5kZXggMjRkMGI2MjliLi42NGU5YmU4MGQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9m
cy9mYXQuYworKysgYi9ncnViLWNvcmUvZnMvZmF0LmMKQEAgLTExNTcsMjMgKzExNTcsMTkgQEAg
Z3J1Yl9mYXRfbGFiZWwgKGdydWJfZGV2aWNlX3QgZGV2aWNlLCBjaGFyICoqbGFiZWwpCiAgICAg
ICAvKiBWb2x1bWUgbGFiZWwuICovCiAgICAgICBpZiAoZGlyLmVudHJ5X3R5cGUgPT0gMHg4MykK
IAl7CisJICBncnViX3VpbnQ4X3QgKnA7CiAJICBncnViX3NpemVfdCBjaGM7Ci0JICBncnViX3Vp
bnQxNl90IHRbQVJSQVlfU0laRSAoZGlyLnR5cGVfc3BlY2lmaWMudm9sdW1lX2xhYmVsLnN0cild
OwotCSAgZ3J1Yl9zaXplX3QgaTsKLQkgICpsYWJlbCA9IGdydWJfbWFsbG9jIChBUlJBWV9TSVpF
IChkaXIudHlwZV9zcGVjaWZpYy52b2x1bWVfbGFiZWwuc3RyKQotCQkJCSogR1JVQl9NQVhfVVRG
OF9QRVJfVVRGMTYgKyAxKTsKLQkgIGlmICghKmxhYmVsKQorCisJICBjaGMgPSBncnViX21pbihk
aXIudHlwZV9zcGVjaWZpYy52b2x1bWVfbGFiZWwuY2hhcmFjdGVyX2NvdW50LAorCQkJIEFSUkFZ
X1NJWkUgKGRpci50eXBlX3NwZWNpZmljLnZvbHVtZV9sYWJlbC5zdHIpKTsKKwkgIHAgPSBncnVi
X3V0ZjE2X3RvX3V0ZjhfYWxsb2MgKGRpci50eXBlX3NwZWNpZmljLnZvbHVtZV9sYWJlbC5zdHIs
CisJCQkJCWNoYywgVVRGMTZfTEUpOworCSAgaWYgKCFwKQogCSAgICB7CiAJICAgICAgZ3J1Yl9m
cmVlIChyb290LmRhdGEpOwogCSAgICAgIHJldHVybiBncnViX2Vycm5vOwogCSAgICB9Ci0JICBj
aGMgPSBkaXIudHlwZV9zcGVjaWZpYy52b2x1bWVfbGFiZWwuY2hhcmFjdGVyX2NvdW50OwotCSAg
aWYgKGNoYyA+IEFSUkFZX1NJWkUgKGRpci50eXBlX3NwZWNpZmljLnZvbHVtZV9sYWJlbC5zdHIp
KQotCSAgICBjaGMgPSBBUlJBWV9TSVpFIChkaXIudHlwZV9zcGVjaWZpYy52b2x1bWVfbGFiZWwu
c3RyKTsKLQkgIGZvciAoaSA9IDA7IGkgPCBjaGM7IGkrKykKLQkgICAgdFtpXSA9IGdydWJfbGVf
dG9fY3B1MTYgKGRpci50eXBlX3NwZWNpZmljLnZvbHVtZV9sYWJlbC5zdHJbaV0pOwotCSAgKmdy
dWJfdXRmMTZfdG9fdXRmOCAoKGdydWJfdWludDhfdCAqKSAqbGFiZWwsIHQsCi0JCQkgICAgICAg
Y2hjLCBVVEYxNl9DUFUpID0gJ1wwJzsKKwkgICpsYWJlbCA9IChjaGFyICopIHA7CiAJfQogICAg
IH0KIAotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
