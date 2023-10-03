Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A96EAE75434
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 08:40:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnawn-00028n-UD; Tue, 03 Oct 2023 04:40:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnawa-000202-S8
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:39:52 -0400
Received: from mail-he1eur01on2047.outbound.protection.outlook.com
 ([40.107.13.47] helo=EUR01-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnawZ-00024s-9a
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:39:52 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PSvuPdqRhUqInxY290inS8niP113kw7SkQgGSKWhfZFSIQelFil/MPK2hC1bR8gY7eJRU6LQ0UTEGy+acxV/AD2UWKneNoWX2IvxCxXqJNumWTWAcUgLR0oP79P23m6XsfdBglAKpi2J3GjLGf8dTYwGrk1znLJLpzD5h5L/BirXKzOHwvg5LZof10P/UtxOrk8CoRlXP629xv7M+Er0Bqh0Fgz1eWrzPu8yZuo4mY7L8nburlPi7WoAhfVuprAFs9SvWazH+6AlDZlIs7LIULesnrSA9v4I5vsujdIjiTnp9ZXSZJpD67NNaNO8VpXfFNwXPqBk1vBdDJz+TxBhNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=atyNcncebyX9Qi7C4WswmlRzKMoI1LdmOrESgcKjd/E=;
 b=YjIIzdRd+r5wDAClbvJP1Ww9JYQ3/911rP+BfNjg6c2Y8EbV/1oWltzNB1M5UGiIZDac5kpWIuTI+hCRsZowCzMlmPO+D7gXEHFu7al9PgrpiMlTA3BdVjAMnc30ZzWVQ7jKmB5Z99ALYmOGDC4aG9hu0Cwt8RIPAU6E1RxLfd8qQjJ0BVDkADZ/2z+EmGFvGOGuCJh/lI7Al9xHVmtsrTZik2Nmp7c5c2qijWe7IF7TH/CYfgRbtcDV+Z7gcNBU+Qp7SEDwDUQWJn5MFhaux6oA2+AU1ytHOQ4TqtzNtqI51mzjM13ala1ogGZ45L4nZy433qbYbe1hgukP9/8raA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=atyNcncebyX9Qi7C4WswmlRzKMoI1LdmOrESgcKjd/E=;
 b=HYuv6QRnyY0KtQDP4fhVzzw/xTZd6hQg2d7uRKAEYjtn3YojuvOxZz+gTkG4biewxIIAC4pwY1xbnwIF932nZ/7qaRVX0rYKXdHSwJWAuE6Lp+/YkBNb79eK+Kd5wdZSzGPIWjuzPFyRRfLcstq5UGbQd6tFKU+57OHUTSvJVKBFlL3k4gybnPlB51+exbG0/Zu4hl+QeLMVlwacM/tkDYZuv4GDsuavdy1Cy9DtIwjLTHdVPCm9gD2zboGDiDg9olwCVbjYfxjM3UVmY/vwJUmm2cyhqIX4SYXMeD0XP7/MQ/Z1QCipMnpN3SEraKwyBxl8vo4DULhlE+kM1wHRCA==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by DBBPR04MB7898.eurprd04.prod.outlook.com (2603:10a6:10:1ed::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6792.26; Tue, 3 Oct
 2023 08:39:13 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6838.016; Tue, 3 Oct 2023
 08:39:13 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 01/20] posix_wrap: tweaks in preparation for libtasn1
Date: Tue,  3 Oct 2023 16:38:32 +0800
Message-Id: <20231003083851.30111-2-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231003083851.30111-1-glin@suse.com>
References: <20231003083851.30111-1-glin@suse.com>
X-ClientProxiedBy: TYAPR01CA0160.jpnprd01.prod.outlook.com
 (2603:1096:404:7e::28) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|DBBPR04MB7898:EE_
X-MS-Office365-Filtering-Correlation-Id: 57f3ecc4-3488-41f0-64e0-08dbc3ec38b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: pVXQDIn++neMmnHiisLSQvs9usxEUXAVSELxOr6G4Ew1porfEi98sTjQZOp/zueLdsAWNqVTGLYWQjVjzHpkZjHcNii4hfueGGNz1t+d3GZ2EWU9VEi6pTrp9fRtqCwJyDYv9DOiNh00E43+0FYk1/75+fJND2dM5QlHirFXPlneVr51Q76/7EtTmBNM9mZMLX4zmqrk/dlholwE6xZp40qfuzxm858tcZsKvKWp7G5MVMwIP5W44/4rKK01FwPUJySrNn3w9BgWzXB0sEeeg5PhyCR1FVypGyKN+U+W9DcFmkn0C/KYw6diMWXtWFdu/5BkzID7L5Xs3N3sxmmy4n/Np3bdLnL4FCbUfvmgcpjv8+IEY/gIPiHLfOQ4zn5xR1oEDuKysHBmEKccVWep54O4r3Ay9CmpzAlGOQ2YWBVeBNg+ZjfcUlSo1CmEGnCVW9+7cjmcZ2RL8za1Zho1EiPbukH6f4ijI5vRpVdSfK9uz4x9UMjJQEmeq4ZhB/SsWF6cei+i+FQXJmak6b3zAoSlS6TtI9W0P535Xv1cQdbfX/nKwPiIQt8Fvm7idvtR
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(39860400002)(396003)(376002)(346002)(366004)(136003)(230922051799003)(64100799003)(186009)(451199024)(1800799009)(1076003)(2616005)(107886003)(6506007)(6486002)(478600001)(316002)(41300700001)(6916009)(6666004)(26005)(66476007)(66946007)(8936002)(6512007)(5660300002)(54906003)(4326008)(66556008)(8676002)(38100700002)(83380400001)(7416002)(2906002)(36756003)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lBt08ruIuMV88ok1WCrOZWiXhiGmNwjUvq/+kLqarj+kmblpMit5c56wyVcN?=
 =?us-ascii?Q?hkvNcyoaiScDhXSblfVsGsnGeZY9afWox2z47lKd+4lzs9OL+lDufiVGJ4Sj?=
 =?us-ascii?Q?+sxHmETDv8TkVAzEPDwKME0Lav6dkac5KeoGRPT+Dfj5m9cGZRLSBOSFKJm1?=
 =?us-ascii?Q?Y91K5a0KUhKsIpK+k2FjrM4EcMg8/i8N0f2Je4+KUEwIQW9mwIRnnx1Oih/1?=
 =?us-ascii?Q?Lrac1xRWX2+bcJPfWOd8aTZBb4QOw6ZwRnamiV6rTNKYrYApe6VigBwRwIkP?=
 =?us-ascii?Q?b+PQdBeMCTBq40PsNTmFbjGRezvEBuCVzJZYxGpFYWX3MYwB4quPxbQkmL5E?=
 =?us-ascii?Q?KbJz6718msWeNki8UbhXMIZG/hX3Ms0wPTRl8o/C2T4j4LX/e3ioJBORavo8?=
 =?us-ascii?Q?p3BOG/yiP4pp5ztiyYlUWNCFFkhtWyjcBovdP0EsDll9gdQ9JayGw9e0T0co?=
 =?us-ascii?Q?opGND1uFZFfLSJvTMJuJLzZZgid6yZbw8+nKcMAFAoaCtecOpn/Xoy55KY/k?=
 =?us-ascii?Q?/E18NZqE91i0HppvJQd9Tc9PEOQgXVNlqeCwNdsE04jBngf9DBg2BlwpvpSX?=
 =?us-ascii?Q?6conqmNSIQlZ9Oc4gopLCxhtYnwRcTv2lfu2G5GGToTN2e9h5kWKxwathTsy?=
 =?us-ascii?Q?ARtxiYdnx93TmZBZVaqJriz0NK6te566qVPiBPpihVOs65Lapi7eUjvcXfVO?=
 =?us-ascii?Q?3O97Rtl6m2K6qolIVURiNJUIfP7PZrXJHwVBy2NRBiDHDuzeyeKGYa2F1HYU?=
 =?us-ascii?Q?fK4sOcWdym3SrwqgKpe0Il2hdSDCAQ1a0etsJ4bXvtuarxJ3X5LlyE1XnI0Y?=
 =?us-ascii?Q?fM0RDBh+n5G7k4/5HOHkMNF7fG+rNK4n0us4cDIkNYjg0hw5C39Dle69wH/b?=
 =?us-ascii?Q?Ze7nMhzLTQWEhnxy/9Jj2iDUAtx3lbyAkPNfeTPocPH/TYFdGehQOg+gTEMu?=
 =?us-ascii?Q?qZUm0RsuShrATkaCmmgUZYEHM2MAqRhwj12cHDAw3oJ15T4LPeDSNZTUPJ6N?=
 =?us-ascii?Q?v92vujDjSeM9hErZlCic2zkWVZ58Xf2vB0W90pcOAQ2cA+tS5uKfp5kngkyZ?=
 =?us-ascii?Q?l3tFfCOVEdq7m5GJ8vOpSa33Ji50fbmDt6NhNulIcNk2ExN9EfzN3ieJjb5b?=
 =?us-ascii?Q?pq2fOHLP4K1BluVLdjFdoWv4REtQRQNTiTBm1KMlkUMTo5Eom91M6OFVnOxA?=
 =?us-ascii?Q?CCF7jeiOakoOp12BwfSY9WIShe+nIKxspbmcSaCE1BquJ3yEfo76jUkLcq/O?=
 =?us-ascii?Q?XPBTmT39VQpfuAA6T9PVtTn4S73ruzYcePnqUt6O6YEJtQzgJhKOTW2XKEdq?=
 =?us-ascii?Q?E/hZUlBgIoVTCpEjJaKvRLaXe5Ups/g84BQAZP9HS0kGs3Hr/o5Y+cjJ3PBe?=
 =?us-ascii?Q?FCjpBwH4Lj1wm01wTZFM6p+2H2OsbraNDaeXzoxAIqrzm70GAp6kXpB86Zwi?=
 =?us-ascii?Q?vy0VJdTN1Jl1AqMIAMMHaCJnLG3CXBDCiiUt5uaZWFF13Z+JEZSY+6MNZj/W?=
 =?us-ascii?Q?CQ9TPSngXHUfQ9IgEtbhWNpTbwjIY5fc+lJ6sXAa3mcw7+v7qF2RxRQTRWjp?=
 =?us-ascii?Q?K7bCQXdP/8Z09au7CC8=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57f3ecc4-3488-41f0-64e0-08dbc3ec38b6
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 08:39:13.7538 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QvLe1lgIz6Ol2+I474wgQgJYL0DYlTPOn04AvNXirAEXNwvFaieCaGJqGYOr2otS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7898
Received-SPF: pass client-ip=40.107.13.47; envelope-from=GLin@suse.com;
 helo=EUR01-HE1-obe.outbound.protection.outlook.com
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
