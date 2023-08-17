Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 38342C2FC04
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 03:12:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWTQ3-0003UN-Qc; Wed, 16 Aug 2023 23:11:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTPx-0003S2-2o
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:11:25 -0400
Received: from mail-he1eur01on2085.outbound.protection.outlook.com
 ([40.107.13.85] helo=EUR01-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTPu-0006Sz-Le
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:11:24 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=fQZh29sXXhX5Ox3FDecgaVmKWIon2hIcknnIQJ903DPt8g5zEMjoLzOLzoSrIFv+D9tM8lLTZNPDfixnEF/YwQNXxN4OtrS+yHOOsjsZiZ9v02W+uu0IxsxSLiJRyMbrPG7Eh7IPBAsH+Osm+7RPJkuhli8Yk9+dgLWwEiWGAWbNWn4SSRvCJ3yT/JLkZasJbhNPLHuHGQ+TxwKQF8ag6LSDBwb3VYBePrETE1g3wqaH6clCAFw+iMFFtZthJBNbgUqON7ehtHPvNI4Obk6euPtC8m3lMYhYtWVr7DvQ/NYMBiP5ceAZEmPd8MgiSt/wAUfqmRVDhwn4qDnnF+uZnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xOoyNaWG4hn1+K/PCIhhMwNPR+y/567TupywAaTUMc=;
 b=gezWqc5VYuGsk5ci0HW8I34aWLIVBsfEu3fGKbNwo2Oxr01hPIb6gjxEuE3Rnx1Rj985vsIL5hpl+e/Y4BWU073PbritTzlp10cBDnnhfzz19ifcaTYKdOaYKUt+Gt60WRu3bJMxCsdyj6KdCcMYZ12KcT44jThY7WUGb61K4Wf4nMYw3S+8VdrsoF4PYOw5ZWLQPC0ez9mkrbr8xIn8xedVzRoEz05D3rDkuA3bgpuaqsmjkwLwWO44i3f+uuJZw5qOwmJyvwIOLxk5UdjwCXsI1sk8JNa9VNWO85sRJOJKEeeeJREr0V+J298B78zzJSHIdtn/bjEarKM9RkXqPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7xOoyNaWG4hn1+K/PCIhhMwNPR+y/567TupywAaTUMc=;
 b=kV4iKQHuJxSAT4CNM6xeq677msnPO+Iho3enpRpH7rY7gBDcmayHruwCckdn19a33g32fpMfCwK5WKLZXkLYJh1iu1EG+G301KQblx0Db70xokUKt6BbkL85KJP9jqrlEA3o/jdlSF1M21kV4N/Fsfxq8sBU3hWWieI0oFyRJPRBWDWyGeWuPX4yp1K195q14XCh3yzQmRJ3v2oBngjBeeblccALlhEbzcWoDCj/3CPgF/byDvapCuegYBz0Qmw4WR7wbRefDzRHl17MFSiGqG3qXd6S3oAouTnEgEUaGbxO2wrojGaEsbqzdN+KpgVYqT6tAZSOIi0knO2BA9JOKg==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PAXPR04MB9074.eurprd04.prod.outlook.com (2603:10a6:102:227::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6678.31; Thu, 17 Aug
 2023 03:11:13 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6678.031; Thu, 17 Aug 2023
 03:11:12 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 05/20] libtasn1: compile into asn1 module
Date: Thu, 17 Aug 2023 11:09:55 +0800
Message-Id: <20230817031010.5299-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230817031010.5299-1-glin@suse.com>
References: <20230817031010.5299-1-glin@suse.com>
X-ClientProxiedBy: TYAPR03CA0018.apcprd03.prod.outlook.com
 (2603:1096:404:14::30) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|PAXPR04MB9074:EE_
X-MS-Office365-Filtering-Correlation-Id: 498f8a88-3144-4812-7c38-08db9ecf9cb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Vlyhxgstr6Ghj7UU1fK8foqcCoYVodsimZANH2otnO6VX4birefoj1+LGBAHwJMXXEarbMeJfbofAz8gb9vGhQB1IkFaFBQkfAi7qGBih8F8LPgQWL6VuLXyIg6s8xaMWXKnuElPOqdOUD8osSBllsxrdhycU7by2SfAVYFdSw41gV0Mr70sjjuUqBPGpEt8Sa6U4IWpO3DsmQU9ia/IFwL4duzj59AaEPMcv0jpZLYqzlPRbF63s2wDOz/QwMuUu9jKNXuCMN3G9c90wXa4E2H4y851/bLlL9ObfXBptZnCVGedwKmYcEzLlTx2SBR2E90GfoK1HJmtt2/Kxc/AFw6EWUr5YRugaRhWPGJ23wHfi9eMfFBE1cJWbtup59JfJ22Wqg8CDzuWi1JFlvf8X5QPvFzJmAEgq2I7SURK4nNovpKRQsAIeWQPtRxfwIb2Wx23JOFlU3T9xHxl9PnZgwOnIRXQy40Vb2FKnRH0T/zLXrSLxZ+J84I5qFQjftaD6B6XQSImkdh07xdkb7YL/NDDp4ehhhbI60AY8S1Wz0uuL5fdS7qJ7jvZe+2rimaInPWC51FV25CnuC2mmLdtkmOoIhO+kYsTkoUvDOV1hb0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(39860400002)(136003)(366004)(346002)(396003)(376002)(186009)(451199024)(1800799009)(54906003)(66476007)(66946007)(66556008)(5660300002)(2616005)(1076003)(41300700001)(478600001)(6916009)(2906002)(316002)(7416002)(8936002)(8676002)(4326008)(6512007)(6666004)(6486002)(6506007)(36756003)(107886003)(83380400001)(38100700002)(86362001)(26005)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0bTbpyQFeLiZFH8TZrsrU+JYTgYfIGva2F3ugTVfn7mJjC2D9lXYHRjSj7HS?=
 =?us-ascii?Q?iinkln1uiDuNxKh9z33b3MVLxzSuioCprRpJkCJt3NnGyVlQaILcj+1vRXZU?=
 =?us-ascii?Q?dUGELVzFxa4WPKInlCesZN/8EVnPyOSvUVqW5KH1svUHPKuIbQBDTGpw9I8U?=
 =?us-ascii?Q?pr7oT533nHYeNhlsW7riIvQMqG3DWcomdpmtxkrhnuo5u8nMtf/oaGJ75dfw?=
 =?us-ascii?Q?R6dq/H+KpV6sPJ7ACSeWiHjUlIk5i+tLl3y+OIbsCl5syYsbx/J04YbbuGnC?=
 =?us-ascii?Q?993gJfCtNJYsOJHvSUvr+vUMXL/htScFjiYLlYaRM293g/Zqzb8jqzSQn/DB?=
 =?us-ascii?Q?B1sahXTk3FYEFeM6DZzk/zU3gzgsk5+6HYfxkGln+DgcRPfMqlOcS3ei2DSa?=
 =?us-ascii?Q?S+IuZNMUZSDAKfBMNq5lmOO3c8j0TJo4pUDxNJeNHSKgh1OUwp2HTOFIkbkL?=
 =?us-ascii?Q?1sHWN7pZwMCYr4DpI+MM3IiR048dSPEq44q64opNfP3FRdF2SQCk3BPt/gc+?=
 =?us-ascii?Q?2IfsNuIHchEvdQTteMaYVK0SFcrbyQ9k+XVKS0RQ9aQHueN/329aHnlHgTC2?=
 =?us-ascii?Q?S0rcI4mrbhHVYIPBFMmpr5RTsLFVnoXup/LbDDavAJ/IYZernI3vMqazBlAO?=
 =?us-ascii?Q?3VmkP5H+Q77h12fznmLbzXjVoElhLRHWW0khk0uIMoszMLRDRjb1MurJ7ZTx?=
 =?us-ascii?Q?mUUx4m4RX5Ky/vDW7s8dCaYRXQt5upiaaPuyLVYdNtkHVd20DvLY0TFgDZwn?=
 =?us-ascii?Q?KQ0ezWEH+RKy3ZMGhls0qKGLL1cBtPx0Cv9N72G7xA40jmnJF8wwyQiZ0RHR?=
 =?us-ascii?Q?alMv+TxT6Ha6jRKIWK3mFSIODBTg/ZJvTjxxRB6POQLZdqbBwF/XQqPavf4+?=
 =?us-ascii?Q?Man30mAy7WrS2Yt9umNYJtWtZtc7mZahIhRKSUQTHsffJDaSdCUq1CPZkYKx?=
 =?us-ascii?Q?0ikqQh3Np4ZgMxPiVBU+gcnr9FvIPhbIOAlNfPa9JuFrUR++qii5tWItKF6c?=
 =?us-ascii?Q?TvJAZL+GLGGTWZUeeVGdtnKMr301V4UKbS8Gobu+bmJROytswGzbI+EzRDoy?=
 =?us-ascii?Q?SnKlxmg254HXL7wgtiJ5U867pTImyoZIkCFLM/sS4qLbL9WEKlw/2hkcvZsZ?=
 =?us-ascii?Q?mTUNcyiHJtVjaawPJBUJb8udGTFi9+uxH4/Xm4HyP9yVPeR5UKCFhcweRQS0?=
 =?us-ascii?Q?EvMzHVjfAle6F8mwmegTsLTFGHGG4OXabzCa1njMkvd8/9FR+BF3SkVWY1+K?=
 =?us-ascii?Q?dAJGY64zD3qZHGB3y2FQaGKSfev7OenXGpwH4rPKyQKu0xnN9DCY6mtRQh7P?=
 =?us-ascii?Q?B5nKJrFambk7IEykufXGVDv07JonLoXcN4q8k/tyj3Tc/h6jgXxmIfdY9Qt2?=
 =?us-ascii?Q?OrnF9prrvig+2HjOCM2xngitByg3+HoSeepTAkU2UBUpazboDfALcuUQNGlr?=
 =?us-ascii?Q?X9ky4kj/8XezooYOMe2ekR2ij3hFsqkRlSuUARCLlmqtpKDD17PHn1LnoIR7?=
 =?us-ascii?Q?qNMgXvC5EuB2scLDU4fxXCESo++ppbsfVDKl3h9dUsNH0PloUMBf0a5K/RDI?=
 =?us-ascii?Q?B9zVlN8j2SG3Pqg0onz6ZK5Nx167TDeUhCKZcHZY?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 498f8a88-3144-4812-7c38-08db9ecf9cb6
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Aug 2023 03:11:12.8954 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3Y/IPzd45WAi72KQQiPfeXN0JkcK8NOGakcc7niZueEnlkTyPhRfOHVBxseK3lP3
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
