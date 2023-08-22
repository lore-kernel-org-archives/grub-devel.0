Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AFD2AEE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:40:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6F-0006IX-DT; Tue, 22 Aug 2023 17:39:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6D-0006IA-RT
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:41 -0400
Received: from mail-db5eur02on2126.outbound.protection.outlook.com
 ([40.107.249.126] helo=EUR02-DB5-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6A-0001Gq-Jo
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:41 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=BPRqniX1mG25XloAyFYgeN9OS+lWtd3FABVohl2LIOsDsv2U0/iCpTkB+HJBkYAZuDXtDgtIYfJEFih6cZbkhi2nql8R7E0vigJ0TCmeY54H7tkDCKx5Z1mJt+Ca5BIw+hi4COFYlpIggj6+mCJmSmbEZgoxg7J67BR2XCzzw+epr+dyxKiga8IYi3muqHC71OCxBJDGHQgJ/TiXU+11vokelm+vAlKLu+XfvkdugY8CSTJNOREPVP/C93OxlDIOKurlkXZ1aBTic+JdQxs0R7c4Hewq/tiQmyFxyilaXzT9qlNBRyOAp4BD6+LESCw3nwqr2XbipFhDAnxeA3J75w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kg3NitxtBqxTVb0jVb51zuf+aexy954zGJA2w6KJ9Bk=;
 b=ZWJrbeHjVFV9clbuyWa9cy3IjLY4P4fVpXDP6nt0uzSHRYQsgBj1quly2E34bHhihRseQFVphH0yoEiByGzY9fuiQJazLrB1w10y+HGscL+WNPvRXJYqkdlK0uraEwqbZdvJ0Dxbs1/RctchZMWTd7ad5w+qDW1L37F+XFy8mC65gxl42uXgbOxpf1i3xT+2Y6VtY65glc2U41RCQvXKCxqaB0baRgSL2+idgG6to6mJ8Ya323PV2rhFz4TKg0Q/9HV+8MIzLsAPnLBln+VSLM51QOnmtNHai+0gcd72YpcnT6FJdNL+YtcCUDja4mzEN1rQLrWoVIcHcjKhbVEnYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kg3NitxtBqxTVb0jVb51zuf+aexy954zGJA2w6KJ9Bk=;
 b=XEVJS94dB5KJ0Zrqq4/aygLOqv+bnBQbP49fXV6dzkD+p7eXzPenGpM50h+V242YPWQf1bmdmtzBdbOX1/1PVchqzHKmOWqaOSHZFPrileI0psTLK1xx7nY5SY8CGB45Kt2lR82j2V3/M4wxJ4VktTLv6g2D3pqiejPRA3DCs2Y=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by DB9PR10MB5526.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:309::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.24; Tue, 22 Aug
 2023 21:39:31 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:31 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 00/16] Support searching by PARTUUID and PARTLABEL
Date: Tue, 22 Aug 2023 23:39:08 +0200
Message-Id: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|DB9PR10MB5526:EE_
X-MS-Office365-Filtering-Correlation-Id: bd659fdd-f52f-481f-c46e-08dba35844bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: MYp+qcPY5W+fuwqrTEFaZ5TLzAFqUTRJAUhiue2+WxvV3ho71nOKOdFRLX/ff/wSuAjF4eIukF5swYZOT74gNxIVBKUWg9Zs999/y2PnFE3S28PkYQ/JNPuG8LKRnXjVAXDP943t9No1XRj6vJiXraXlQAEG/EZwfJuHK8Q/lAhS7u1mQNfyVGYozxZRoONLrSTJi81GcB0V8a277BmFy8u2Db9qdwuT7kmndLNl2IIISg81+KKnE8AAXChTbZuYQuoYGvQb/NZ+BULiD9VMlNVsJPacd5jPGyotcQ57CCsKZhz1NZz75SXZUihpAw9ZQftzPcbSCCSfITkqyMpZVwi19KdvV8EKt+rNnto9Np63W01YSnKNdomJcCZXyjo1nAuIk5w6znGIHFLSbNlGZMIhRryYQ8GkVqI6SJqJ7lWYtpLm40HaMNamTjzBuLQLD5nj/5d0jGKGShb3Recl0AykVzmslSEnAJJIxJ4TbbYNrefsO19ji0Ls1lNkosb2MtZFYKSHBn+XmCLraBnT2Puz0OUijuItNBruqN5D9mUdPEf2cLYg5iuYIxJdNoOuzJHB4RB0HHBcMEN8/JhWvkAnuWib3nHPxK4tqRRLPTA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(366004)(346002)(376002)(136003)(396003)(451199024)(186009)(1800799009)(2906002)(52116002)(38350700002)(38100700002)(6506007)(6486002)(83380400001)(5660300002)(44832011)(26005)(86362001)(8676002)(2616005)(8936002)(4326008)(966005)(316002)(66946007)(6512007)(6916009)(66556008)(66476007)(478600001)(6666004)(36756003)(1076003)(41300700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Oe1pc9n2r34Kj79V4TMM8r1akfkeIjK8pm1hf8bS0T89K0JytXiZK5YeDvTt?=
 =?us-ascii?Q?AR4/F5Quf8X6/PE5+ryAU2WGnr3rUfdFsXOPdr3XJR0PyiyyzioY7Gzjxg4U?=
 =?us-ascii?Q?eB1ZinTM66RFgzfbKGTpaOGCnopNgO/KWOh2r9mkfVPtkjaBBbZ2aqxkk1QS?=
 =?us-ascii?Q?EtaVfr2nBKsETYjuXSfDTjbPKL9PvKDf6PlYRT/0twNPMtNQ+xhgdy8cJL5f?=
 =?us-ascii?Q?hxHV8PALeTw4mwMnRdp3aiaCe0y+eTU46fThFqn3P1dfwPxCOlqUog1pO4pJ?=
 =?us-ascii?Q?RPDngCl5WNRWU/uOjP5xYtaAYZjW9WPA4msPPB2kDnX9fBwJ3QT7ZZ9uWAAt?=
 =?us-ascii?Q?8mdiSE36iLfmXUPvFeAkEt3gDrv66/WtKVjwfyiEXROvVRaIj2mHFyaXjcR4?=
 =?us-ascii?Q?EiSx5tYgqO6MAX5BIG4mDZgBKIs9d2rGoR02CQz9lothSXuQ71FEJlghIQr+?=
 =?us-ascii?Q?KOMwcwhDeMBbBZt4hg5BwTJCHst0vfGo30LYrpZXjuhBESqrAmJ4MGvDJqKB?=
 =?us-ascii?Q?LlHweAr+heJZa6X+BMRQ3Yosbw1SH4qJGe688ZhkcH9+9xPtI5L7Xzvw9/G1?=
 =?us-ascii?Q?wiexG+CFtUz5dopd4EzBkdO+0LgF/b7iiJ452lG1YRy/1yuk2BVEOekBvJWT?=
 =?us-ascii?Q?D+jC6fXVlpCA7Cx1xppYcvzYYkvBdC8ThGidPnxyEwBLMDc0TcNvNrah5z8n?=
 =?us-ascii?Q?fndTF9kYUKZS/5NCOgji0imhr+j9jSyu0jwIpXNPvkIQyR89E42QjV0+86gZ?=
 =?us-ascii?Q?6lrN6rZEYGjqmVi6by1QTOMycAO0AA6dMeH541rZtDPIPq8Qt9J4rJ39eW1N?=
 =?us-ascii?Q?F/KLVKB7Ceg6Pat4227/J5dhq4yn2X987AcE9Cob0UzzXKa8oXWxmi9mm+tV?=
 =?us-ascii?Q?alFUD7G60ffRV5wPMYvf6Va5SFbKR6X+agL9DDsu1zRmHxYL5auV5GgR9U6Y?=
 =?us-ascii?Q?geFt8u6f4tzKQtfbRkg33NlIBRfRYlJXgO6I7ACyZEJEnOu7AVz4V6YwJB35?=
 =?us-ascii?Q?7X8cJS1TsL3Fex17mCYWSZaAMMhsf4OEtOemK6ZVP518MQR982xNiUOjA0Ww?=
 =?us-ascii?Q?h5jjOMJ+3+K/tCDI95icR5eZG6dwY350s8WOLXmJysjqoxtxXMxFJdasZsn3?=
 =?us-ascii?Q?qO/0jfkoLyTfEKyKKhn7cN0ebhB3TI43z2e2g25wDbjmsU4/WftcGsNhcNEA?=
 =?us-ascii?Q?OXJQZbi2Lw37nfv0iamBAw7TSz8rHBVxZPMHJzVm/FvLwEt0q+IvOAOgbz2N?=
 =?us-ascii?Q?+s6596LQJErWQZaK1PwOgYxAWm6mMgfHVoODnU7+14PCw9QNDMT5cYH1idjM?=
 =?us-ascii?Q?VJCtCA5g57r0aFNH1CsxedUusG7jh6BUidPglL+2bZkqOBM1lf1fDfIQxkKt?=
 =?us-ascii?Q?xox9eSXjx42v/SmW6AdCoSXKH8jGXkKjBGa2pMwmj0DZPHhaZCjJCXZySHs+?=
 =?us-ascii?Q?xfWuBeeinCvAxXMdnCz+Vipuq2TtbnVKpuxmp3t6z0kxv7Mg3nvuUV5TCdnF?=
 =?us-ascii?Q?csJMIJw1ktbZWlG8Zalolsjr0RiDXTsyyMc8aqqAw4+hkI5ZzBmEqza4MB3i?=
 =?us-ascii?Q?xS2ysl0hIoh9ChcodfSSf0qOznABjDazLWx8/tD2CCaAt0Amht0DcauGN9r6?=
 =?us-ascii?Q?ag=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: bd659fdd-f52f-481f-c46e-08dba35844bf
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:30.9995 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C8Z0KhNWaNrn8midf5UBIy7Y2BjigomHz6gGSCREg1B+egyEVI31Yr9Rfg9NTaWiu253csPY9INN2n6qJM78XFJNRu0SVAh1itqYWKbB+XQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5526
Received-SPF: pass client-ip=40.107.249.126;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR02-DB5-obe.outbound.protection.outlook.com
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

SW1wcm92ZSAnc2VhcmNoJyBncnViLXNoZWxsIGNvbW1hbmQgd2l0aCBmdW5jdGlvbmFsaXR5IHRv
IHNlYXJjaCBmb3IKYSBwYXJ0aXRpb24gYnkgUEFSVFVVSUQgYW5kIFBBUlRMQUJFTCBzdHJpbmdz
LiBUaGlzIGlzIHVzZWZ1bCBmb3IKZW1iZWRkZWQgc3lzdGVtcyB3aGVyZSBGU1VVSUQgaXMgbm90
IGd1YXJhbnRlZWQgdG8gYmUgY29uc3RhbnQsIGUuZy4KaXQgaXMgbm90IHByZXNlcnZlZCBiZXR3
ZWVuIHN5c3RlbSB1cGRhdGVzLCBhbmQgbW9kaWZ5aW5nIGdydWIuY2ZnCmlzIHVuZGVzaXJlZC4K
ClNpZ25lZC1vZmYtYnk6IFZpdGFseSBLdXptaWNoZXYgPHZpdGFseS5rdXptaWNoZXZAcnRzb2Z0
LmRlPgotLS0KClYyOgpUaGlzIHBhdGNoIGlzIGJhc2VkIG9uIE1pY2hhZWwgR3J6ZXNjaGlrIHZl
cnNpb24gZnJvbSAyNyBNYXkgMjAxOSBbMV0Kd2l0aCB0aGUgZm9sbG93aW5nIGNoYW5nZXM6Cgox
LiBBZGRyZXNzZWQgcmV2aWV3IGZlZWRiYWNrIGZyb20gRGFuaWVsIEtpcGVyIFsyXSBhbmQgTmlj
ayBWaW5zb24gWzNdLgoKMi4gQWRkZWQgc3VwcG9ydCBmb3IgR1BUIFBBUlRVVUlELgoKMy4gTW92
ZWQgTUJSIGRpc2sgc2lnbmF0dXJlIHJlYWRpbmcgZnJvbSBwYXJ0bWFwL21zZG9zLmMgdG8KY29t
bWFuZHMvc2VhcmNoLmMgdG8gcmVhZCBpdCBvbmx5IHdoZW4gaXQgaXMgbmVlZGVkLgoKWzFdIGh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDE5LTA1L21zZzAw
MTI0Lmh0bWwKWzJdIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZl
bC8yMDE5LTA1L21zZzAwMTMxLmh0bWwKWzNdIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZl
L2h0bWwvZ3J1Yi1kZXZlbC8yMDE5LTA1L21zZzAwMTM0Lmh0bWwKClYzLCBWNDoKQ29kaW5nIHN0
eWxlIGFuZCBzcGVsbGluZyBmaXhlcy4KClY1OgoKMS4gUmV3b3JrZWQgYmFzaW5nIG9uIHN1Z2dl
c3Rpb25zIGZyb20gR2xlbm4gV2FzaGJ1cm4gWzRdWzVdWzZdLgpOb3cgcmVhZGluZyBHUFQgYW5k
IE1CUiBVVUlEcyBpcyBzcGxpdCBpbnRvIHR3byBkaWZmZXJlbnQgaGVscGVyCmZ1bmN0aW9ucy4g
SG93ZXZlciwgZ3J1Yl91dWlkY2FzZWNtcCgpIGlzIHVzZWQgdG8gY29tcGFyZSBVVUlEcwppbnN0
ZWFkIG9mIGNvbXBhcmluZyBpbiBiaW5hcnkuCgoyLiBJbnRlZ3JhdGVkIHBhdGNoIGZyb20gRGFu
aWVsIFdhZ2Vua25lY2h0IGZvciBzZWFyY2hpbmcgYnkgUEFSVExBQkVMCnN1cHBvcnQgWzddLCBh
bmQgcmV3b3JrZWQgaXQgYmFzaW5nIG9uIEdsZW5uIFdhc2hidXJuIGZlZWRiYWNrIFs4XS4KQ3Vy
cmVudGx5IG9ubHkgMzYgY2hhcmFjdGVycyBvZiBwYXJ0aXRpb24gbmFtZSBhcmUgdXNlZCB0byBj
b21wYXJlLgoKMy4gQWRkZWQgc2hvd2luZyBQQVJUTEFCRUwgdG8gJ3Byb2JlJyBjb21tYW5kLCBz
aW1wbGlmaWVkIGNvZGUgZm9yCidwcm9iZSAtLXBhcnQtdXVpZCcgY29tbWFuZC4KCjQuIFVwZGF0
ZWQgZG9jdW1lbnRhdGlvbi4gKDM2IGNoYXJhY3RlcnMgbGltaXQgaXMgYWxzbyBkb2N1bWVudGVk
KS4KCjUuIE1vdmVkIHNvbWUgY29tbW1vbiBjb2RlIGluIEZBVCwgRjJGUywgTlRGUywgSVNPOTY2
MCwgYW5kIGNoYWlubG9hZGVyCm1vZHVsZXMgdG8gY29tbW9uIGlubGluZSBoZWxwZXIgZnVuY3Rp
b24gZ3J1Yl91dGYxNl90b191dGY4X2FsbG9jKCkuCgo2LiBQcm92aWRlZCBzbWFsbCBmaXggZm9y
IGdydWJfdXVpZGNhc2VjbXAoKS4KCls0XSBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9o
dG1sL2dydWItZGV2ZWwvMjAyMi0wMi9tc2cwMDAxMy5odG1sCls1XSBodHRwczovL2xpc3RzLmdu
dS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyMi0wMi9tc2cwMDA5NS5odG1sCls2XSBo
dHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyMi0wMi9tc2cw
MDEwMC5odG1sCls3XSBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2
ZWwvMjAyMC0xMS9tc2cwMDE4OC5odG1sCls4XSBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2
ZS9odG1sL2dydWItZGV2ZWwvMjAyMi0wOS9tc2cwMDExNS5odG1sCgpWaXRhbHkgS3V6bWljaGV2
ICgxNik6CiAgcGFydG1hcC9ncHQ6IEFkZCBncnViX2dwdF9wYXJ0aXRpb25fZ2V0X3V1aWQoKQog
IHBhcnRtYXAvbXNkb3M6IEFkZCBncnViX21icl9wYXJ0aXRpb25fZ2V0X3V1aWQoKQogIGNvbW1h
bmRzL3Byb2JlOiBTaW1wbGlmeSAncHJvYmUgLS1wYXJ0LXV1aWQnIGNvbW1hbmQKICBpbmNsdWRl
L2dydWIvbWlzYy5oOiBGaXggZWRnZSBjYXNlIGluIGdydWJfdXVpZGNhc2VjbXAoKQogIGNvbW1h
bmRzL3NlYXJjaDogQWRkIHN1cHBvcnQgdG8gc2VhcmNoIGJ5IHBhcnRpdGlvbiBQQVJUVVVJRAog
IGluY2x1ZGUvZ3J1Yi9jaGFyc2V0Lmg6IEVuaGFuY2UgZ3J1Yl91dGYxNl90b191dGY4KCkKICBp
bmNsdWRlL2dydWIvY2hhcnNldC5oOiBBZGQgZ3J1Yl91dGYxNl97c3RybGVuLHN0cm5sZW59KCkK
ICBpbmNsdWRlL2dydWIvY2hhcnNldC5oOiBBZGQgZ3J1Yl91dGYxNl90b191dGY4X2FsbG9jKCkK
ICBwYXJ0bWFwL2dwdDogQWRkIGdydWJfZ3B0X3BhcnRpdGlvbl9nZXRfbGFiZWwoKQogIGNvbW1h
bmRzL3NlYXJjaDogQWRkIHN1cHBvcnQgdG8gc2VhcmNoIGJ5IHBhcnRpdGlvbiBQQVJUTEFCRUwK
ICBjb21tYW5kcy9wcm9iZTogQWRkIGNvbW1hbmQgb3B0aW9uIHRvIGRpc3BsYXkgcGFydGl0aW9u
IFBBUlRMQUJFTAogIGRvY3MvZ3J1Yi50ZXhpOiBVcGRhdGUgZG9jdW1lbnRhdGlvbiBmb3IgJ3By
b2JlJyBhbmQgJ3NlYXJjaCcgY29tbWFuZHMKICBmcy9mMmZzOiBTaW1wbGlmeSB0byB1c2UgZ3J1
Yl91dGYxNl90b191dGY4X2FsbG9jKCkKICBmcy9mYXQ6IFNpbXBsaWZ5IHRvIHVzZSBncnViX3V0
ZjE2X3RvX3V0ZjhfYWxsb2MoKQogIGZzL2lzbzk2NjA6IFNpbXBsaWZ5IHRvIHVzZSBncnViX3V0
ZjE2X3RvX3V0ZjhfYWxsb2MoKQogIGZzL250ZnM6IFNpbXBsaWZ5IHRvIHVzZSBncnViX3V0ZjE2
X3RvX3V0ZjhfYWxsb2MoKQoKIGRvY3MvZ3J1Yi50ZXhpICAgICAgICAgICAgICAgICAgICAgICAg
fCA0NyArKysrKysrKysrKystLS0tCiBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAgICAg
ICAgIHwgMTAgKysrKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaXN5c3RhYi5jICB8ICAy
ICstCiBncnViLWNvcmUvY29tbWFuZHMvcHJvYmUuYyAgICAgICAgICAgIHwgODEgKysrKysrKysr
KysrLS0tLS0tLS0tLS0tLS0tCiBncnViLWNvcmUvY29tbWFuZHMvc2VhcmNoLmMgICAgICAgICAg
IHwgNDcgKysrKysrKysrKysrKysrLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaF9wYXJ0bGFi
ZWwuYyB8ICA1ICsrCiBncnViLWNvcmUvY29tbWFuZHMvc2VhcmNoX3BhcnR1dWlkLmMgIHwgIDUg
KysKIGdydWItY29yZS9jb21tYW5kcy9zZWFyY2hfd3JhcC5jICAgICAgfCAxNiArKysrKy0KIGdy
dWItY29yZS9jb21tYW5kcy91c2J0ZXN0LmMgICAgICAgICAgfCAgMiArLQogZ3J1Yi1jb3JlL2Zz
L2YyZnMuYyAgICAgICAgICAgICAgICAgICB8IDI0ICsrLS0tLS0tCiBncnViLWNvcmUvZnMvZmF0
LmMgICAgICAgICAgICAgICAgICAgIHwgMjQgKysrKy0tLS0KIGdydWItY29yZS9mcy9oZnNwbHVz
LmMgICAgICAgICAgICAgICAgfCAgNCArLQogZ3J1Yi1jb3JlL2ZzL2lzbzk2NjAuYyAgICAgICAg
ICAgICAgICB8IDE1ICstLS0tCiBncnViLWNvcmUvZnMvamZzLmMgICAgICAgICAgICAgICAgICAg
IHwgIDMgKy0KIGdydWItY29yZS9mcy9udGZzLmMgICAgICAgICAgICAgICAgICAgfCAxOCArLS0t
LS0KIGdydWItY29yZS9mcy91ZGYuYyAgICAgICAgICAgICAgICAgICAgfCAgMyArLQogZ3J1Yi1j
b3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAgICAgICB8IDE1ICsrKy0tCiBncnViLWNvcmUvbG9h
ZGVyL2VmaS9jaGFpbmxvYWRlci5jICAgIHwgIDIgKy0KIGdydWItY29yZS9sb2FkZXIvaTM4Ni94
bnUuYyAgICAgICAgICAgfCAgMiArLQogZ3J1Yi1jb3JlL29zZGVwL3dpbmRvd3MvaG9zdGRpc2su
YyAgICB8ICAyICstCiBncnViLWNvcmUvcGFydG1hcC9ncHQuYyAgICAgICAgICAgICAgIHwgNzIg
KysrKysrKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUvcGFydG1hcC9tc2Rvcy5jICAgICAg
ICAgICAgIHwgMzIgKysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9jaGFyc2V0LmggICAgICAgICAg
ICAgICAgfCA3MCArKysrKysrKysrKysrKysrKysrKysrLQogaW5jbHVkZS9ncnViL2dwdF9wYXJ0
aXRpb24uaCAgICAgICAgICB8ICA1ICsrCiBpbmNsdWRlL2dydWIvbWlzYy5oICAgICAgICAgICAg
ICAgICAgIHwgIDMgKy0KIGluY2x1ZGUvZ3J1Yi9tc2Rvc19wYXJ0aXRpb24uaCAgICAgICAgfCAg
MyArCiBpbmNsdWRlL2dydWIvc2VhcmNoLmggICAgICAgICAgICAgICAgIHwgIDYgKysKIDI3IGZp
bGVzIGNoYW5nZWQsIDM3OCBpbnNlcnRpb25zKCspLCAxNDAgZGVsZXRpb25zKC0pCiBjcmVhdGUg
bW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2NvbW1hbmRzL3NlYXJjaF9wYXJ0bGFiZWwuYwogY3JlYXRl
IG1vZGUgMTAwNjQ0IGdydWItY29yZS9jb21tYW5kcy9zZWFyY2hfcGFydHV1aWQuYwoKLS0gCjIu
MzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
