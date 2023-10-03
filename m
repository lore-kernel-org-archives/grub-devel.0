Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A1035E75434
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 08:41:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnawm-00028O-5e; Tue, 03 Oct 2023 04:40:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnawh-00026U-LK
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:39:59 -0400
Received: from mail-vi1eur05on2046.outbound.protection.outlook.com
 ([40.107.21.46] helo=EUR05-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnawf-0002As-R4
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:39:59 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GASGqPh01RVNKJFPocZs/muEkLjzFZ+WTMWRKzvWrHX+M71eFn61Yby92xP5zFi6FyM63m8mcFwJrUIm63MYovUlngm3XZqnKGFZVzAZ2azfbu0j/r1FQDPjR9nT2qLsCKDBlud/mnjTPTGcFAho96QcWtliRiHXK4UkCWKe0N9fbuxCMPdu8z6QGny4xFEyJnyCZ9utWcIo7xmblfatBkNQI75Ki+sQbFovAejoHytgXMz2R2Yt3S9Jl3kQ+PTWwGbxje/oA5hinxxovTNxVR1Ok5OiSx7hA5iIl/DNp9cfdyZzEAnsBkse4PgfBduhbQmabGhO+CDktdRtHfZijw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xOoyNaWG4hn1+K/PCIhhMwNPR+y/567TupywAaTUMc=;
 b=D9qGr+yq1cANK1hNSUIDqfZib9Ux4ZSfD7BYz76uTAt4kz++cVxw0cNWFOXQU9iB8KmJaQIEOyylMpfIzA3igI4EGYQ0Y9gxrGQpxOIW7g+xjj3buvYiOfekkWQ2ehcSZoQjQkGyIxnlmxRIHi/+9mcsHY+OGowbsHTkQeWm5mGyN5kyEHeHTrxQleh/ZYGO3VmdynuYT9ycC+28ndZinTPBlmXDDgWXq+4PzXfjjACDJfq3n7U8ABKJ1fsYCxjvRsFlO/GYEoBi+7c0HH1nWSBpRM3NW4hGDyOTHwbP+y9PAhYy/WzAyXCH1nAwaYIjv8vZatXe8nTpUHK+vDDNfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7xOoyNaWG4hn1+K/PCIhhMwNPR+y/567TupywAaTUMc=;
 b=D2ulkKDRb4rByvNvIvNNPq2AFqVhRA0DpXjTWtiqsNhqYpihCB5xEW9lqMZaPp4xuVhhGZmErQTxZYex8n0kRocTe34N/gG8yRNdCfa+hTF0WlzlnrUXlLKurVx+3Gm3/awov6SiylqVL8YGID471kgCHaFB4E+j8AXFKLIf8G2xSrkQWCY+5VnaPJ5/I6HDXBG69WG+1NcimJjBqmSlkc54H9cAcVJKSY36La149VfKmgTVNyZCQ1f+8Z2ygAHkaxf9zBoeYtlmMlWCGxTDbkcdrwmCibaUdjKp0C1gl0bgOQug5xpjU0o4CykC3UhlBe0jbEhnY9yPclpmZhWpkA==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by AM9PR04MB8196.eurprd04.prod.outlook.com (2603:10a6:20b:3e9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.28; Tue, 3 Oct
 2023 08:39:55 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6838.016; Tue, 3 Oct 2023
 08:39:55 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 05/20] libtasn1: compile into asn1 module
Date: Tue,  3 Oct 2023 16:38:36 +0800
Message-Id: <20231003083851.30111-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231003083851.30111-1-glin@suse.com>
References: <20231003083851.30111-1-glin@suse.com>
X-ClientProxiedBy: TYAPR01CA0150.jpnprd01.prod.outlook.com
 (2603:1096:404:7e::18) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|AM9PR04MB8196:EE_
X-MS-Office365-Filtering-Correlation-Id: 32c32653-6b76-4b59-d5ed-08dbc3ec5149
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 05lbJe3g2LR+OYeub+dCkSann58PoGfAXc64pGj9rkOf9veshwZyUc738mESVhloM2APbODH1sCofgpI41HWdce/WN3/2a8Fidr4H9DDUhZd4gnSmXySGTattihNF7YC7ypzs79NrMhpHjWqEYGNzhNNfRd0+UshKYKVmDQ8j4r2UjQhPFQUXdbfeaKY5c1zkGrZnQtdev4tFTmWiG584k1tA/yydExJOCRy9ZJfznyIDyWCqDfIT7dBUy9AWUW4MgMOnIgZgaJI4LofdcLzHSCcM98ukWgBNz3d8CaEhShbnaQ74co+32/EcEzhWDbh3Ax6TT9q3DGk2yZAFU0VG3xd4VhuQuFxOWI3/eEmsHcU0FxJpDjXpD/U+ZAm6MFoAUx5696KQcvj0Ufy3CMIm+KKXZxJ5ymmlI+VUJnH4LBfmXSxR/A4PLSm2jhL1WvElniel+P0xaHbObi4TgR6NB7kDWckEYtp66rpb6k6y6Xj540zOzo4xHDFK7ez0JDzqXF/SX3vhk8XGKtkWxI9xsZ6xRTnAEdMWQPEXCUoVT7YDIDiu4Vr2svBydRZb3XvcB8Cret5kYH6zntKcwdkqgqOdACULf52XnDduQUHpAE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(396003)(136003)(346002)(376002)(39860400002)(230922051799003)(451199024)(186009)(1800799009)(64100799003)(2906002)(38100700002)(5660300002)(4326008)(7416002)(86362001)(36756003)(6486002)(26005)(478600001)(6512007)(83380400001)(6666004)(6506007)(107886003)(1076003)(2616005)(66476007)(66556008)(54906003)(6916009)(316002)(41300700001)(8936002)(66946007)(8676002)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5N9ZW0O2zKwGQmikMftiGHaAmQBSGEgslIH62lxrY+X776pMSULjAfmrNSVt?=
 =?us-ascii?Q?bRHKu8QHRLkpkv/5FR3UXRtUJI8kXDeJY0QMo+PbbEhrA6K+Y/fNr8AlugSS?=
 =?us-ascii?Q?TNguii+7j3cE498lDGTWF1/72/BiAedJpKX0CNNfo0gBhfbULyrM/qLY1kkm?=
 =?us-ascii?Q?kIEbPcf0ShT9IRsCrjNb/zgfj/oJBkGBvz+NVjrWq0YfoA0bO663E7HawNxy?=
 =?us-ascii?Q?JsulJkeYUICIjv7w9huVXuhJcl9Irbs8SXzZgAkpAbaCxYduvcRMgtlftRY6?=
 =?us-ascii?Q?PdjznmKQkaHahl1qHW5tuLZULDj4XJ8/NxjcpNhW9uvi0ObfusEAq/9FV1HT?=
 =?us-ascii?Q?THgbdhPAjLQ2lE7la5BP0bs0g+nMGIkxM9zltC05/Ci3XFOSrUiRQgizX12G?=
 =?us-ascii?Q?1Tvjhh+Wch3NP2FnbYcnmc7MikBwS3I70AiEvl7cNwyDRUb8/1QUf12HWEbW?=
 =?us-ascii?Q?Hs5+O2F/5QiUNDaR2bXQdFu008OizdkTV6Kb30WM4qAseYGxCqGrSytPEzuo?=
 =?us-ascii?Q?KoURYtIwFK5jSEFhru5gRCM/fGXxkM7kf8Kuq5o0a/MtlDtLP3x02f6lDi8W?=
 =?us-ascii?Q?ziW6AwGRUAHWsUDB32Be8UF4nMySqiqKidqm4TVQ/fcFazp6naVhfUD4bVQf?=
 =?us-ascii?Q?/sESEFV+tmaC2roUpj+MNE8wpASCnGXFiTibaaDLpzou49p/ytuc05QnYLWQ?=
 =?us-ascii?Q?8RcX5K4hY2+V1Rv6TEMdiNYO2e1JPzCD5tsHCsPhaJtqaQeSGpv9PzTI+UVJ?=
 =?us-ascii?Q?4G//HgUkQ3Xr7zfU/McjoVkDeoH56VZhdzHZZZ3giqvyV1mJvNCd6vI0vy9+?=
 =?us-ascii?Q?89FYcGwvUZuRNXj7q9XdQcz6LnDPwjh1k3u40MVexSTjeIfgEHzcY9V7TiL+?=
 =?us-ascii?Q?NXYLdezIyKR7nWKTyC30ww93cmELW6FdXYnvodCnFty13DLOvKJCrU3M0npb?=
 =?us-ascii?Q?QqNfrnupCSGLloFehRdf24ev8TLZxh77aduuScFVirkEfUNaDazh2byaFeln?=
 =?us-ascii?Q?nyNPFuvyyFol4YvxSPrG6CpG3/8S9rDESfBcN2XRlKBJEatSO6B3FO+MzZvt?=
 =?us-ascii?Q?wkyBbhcrZ1AngKx1cQR22LD8vIah51k6ffzSLIiX1ZCzEaOxQu5lLLA/7awL?=
 =?us-ascii?Q?Uqb5yOE+T46mfKHpQqM8sZ1ZKzocwcrF0doY4HSDbCTSe7b5RebTKRDfZe95?=
 =?us-ascii?Q?c8J0Ercx7to8lhyk5jgOJeTN24U9h4Uj1+7oPUFEzViXjQ/YHvh0rxpF/h46?=
 =?us-ascii?Q?DLd7H+IYbtNtqBGmUjPPQM4PKN+jXOaKk3w3mrFZHlr7PbqJIux2uiJdaFao?=
 =?us-ascii?Q?71ldzF+4IIju/WJ/rCGGQwvlqN/wp9ONdztbt1AP5Bk/56x/dZLRjvMkA3Gx?=
 =?us-ascii?Q?YPQ0KmbcCKvI3mxsrYZcGkMzT97/JZ4RqpH+uRhqQKP9Ud6gBWJvNuwZEF15?=
 =?us-ascii?Q?rccstTitMs1qvYWQyK1ErMTD65fXHgPtaUb/mlQM6Qr7OaIC1cgNoCgJVf9F?=
 =?us-ascii?Q?T2RAgT13QOHpNg6G7STu39w0rbHS7qOr65TES9cpnzTb+m37JzMOIKhuQT0t?=
 =?us-ascii?Q?eN/WsfjCvaspJniabco=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32c32653-6b76-4b59-d5ed-08dbc3ec5149
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 08:39:54.9892 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hO1eaRsmCrHyKhKUzj1UMeTrjDyTH/rZURir3Aub58zRcc/KOdr7vKJ2EppJg50/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8196
Received-SPF: pass client-ip=40.107.21.46; envelope-from=GLin@suse.com;
 helo=EUR05-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.587, SPF_HELO_PASS=-0.001,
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpDcmVhdGUgYSB3cmFwcGVyIGZp
bGUgdGhhdCBzcGVjaWZpZXMgdGhlIG1vZHVsZSBsaWNlbnNlLgpTZXQgdXAgdGhlIG1ha2VmaWxl
IHNvIGl0IGlzIGJ1aWx0LgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVu
cy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdydWIt
Y29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgfCAxNSArKysrKysrKysrKysrKysKIGdydWIt
Y29yZS9saWIvbGlidGFzbjFfd3JhcC93cmFwLmMgfCAyNiArKysrKysrKysrKysrKysrKysrKysr
KysrKwogMiBmaWxlcyBjaGFuZ2VkLCA0MSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYwoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRl
eCBkMmNmMjk1ODQuLjhhNWNhNTUxYSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNv
cmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtMjU5NSwzICsyNTk1
LDE4IEBAIG1vZHVsZSA9IHsKICAgZWZpID0gY29tbWFuZHMvYmxpLmM7CiAgIGVuYWJsZSA9IGVm
aTsKIH07CisKK21vZHVsZSA9IHsKKyAgbmFtZSA9IGFzbjE7CisgIGNvbW1vbiA9IGxpYi9saWJ0
YXNuMS9saWIvZGVjb2RpbmcuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xL2xpYi9jb2Rpbmcu
YzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xL2xpYi9lbGVtZW50LmM7CisgIGNvbW1vbiA9IGxp
Yi9saWJ0YXNuMS9saWIvc3RydWN0dXJlLmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS9saWIv
cGFyc2VyX2F1eC5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEvbGliL2dzdHIuYzsKKyAgY29t
bW9uID0gbGliL2xpYnRhc24xL2xpYi9lcnJvcnMuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24x
X3dyYXAvd3JhcC5jOworICBjZmxhZ3MgPSAnJChDRkxBR1NfUE9TSVgpICQoQ0ZMQUdTX0dOVUxJ
QiknOworICAvLyAtV25vLXR5cGUtbGltaXRzIGNvbWVzIGZyb20gbGlidGFzbjEncyBjb25maWd1
cmUuYWMKKyAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19QT1NJWCkgJChDUFBGTEFHU19HTlVMSUIp
IC1JJChzcmNkaXIpL2xpYi9saWJ0YXNuMS9saWIgLVduby10eXBlLWxpbWl0cyc7Cit9OwpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYyBiL2dydWItY29yZS9s
aWIvbGlidGFzbjFfd3JhcC93cmFwLmMKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAw
MDAwLi42MjJiYTk0MmUKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24x
X3dyYXAvd3JhcC5jCkBAIC0wLDAgKzEsMjYgQEAKKy8qCisgKiAgR1JVQiAgLS0gIEdSYW5kIFVu
aWZpZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAyMCBJQk0gQ29ycG9yYXRpb24K
KyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBh
bmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3Vy
IG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQg
aW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkg
V0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICogIE1FUkNI
QU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUK
KyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAq
ICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3
LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaW5jbHVkZSA8Z3J1Yi9kbC5oPgorCisvKgor
ICogbGlidGFzbjEgaXMgcHJvdmlkZWQgdW5kZXIgTEdQTDIuMSssIHdoaWNoIGlzIGNvbXBhdGli
bGUKKyAqIHdpdGggR1BMMysuIEFzIEdydWIgYXMgYSB3aG9sZSBpcyB1bmRlciBHUEwzKywgdGhp
cyBtb2R1bGUKKyAqIGlzIHRoZXJlZm9yZSB1bmRlciBHUEwzKyBhbHNvLgorICovCitHUlVCX01P
RF9MSUNFTlNFICgiR1BMdjMrIik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
