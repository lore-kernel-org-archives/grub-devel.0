Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 290BDEE49AE
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:40:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6H-0006JB-9F; Tue, 22 Aug 2023 17:39:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6F-0006IZ-JZ
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:43 -0400
Received: from mail-db3eur04on2114.outbound.protection.outlook.com
 ([40.107.6.114] helo=EUR04-DB3-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6B-0001HJ-PK
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:43 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=OpR8L0O1maOFWzJci807H3Iwf8bEcD3d78Slm1cvvHoCp5ADhStBOYAz6X2wJb9lHOwc/AaJ6J5wBsVEp5msgKoLvqoqL83fAxyRjp4aS/xDPPkulWhEc1FDdggh6lY3zmAuiCEV5LxULiqmdmIwShz2I77bcW8IUUHHX7Amt3Sola3DyPyTPhqCTYcJ+yEQ13OXGK0BlAOTlAL7klrsfsAuICvjgtgbDeqpf0AK/cBeazJ40YN2pQxrJ53yB2C3tMV9meQPOL6XGHD9T+YdhHnqjAa5nE2xJVapBADIfQ4SkAPm9xWv4hWQgaVzRvg5hqhTcsyXia9aOMR1YfFwyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=42vBRUMD3X459ZaIfTeWpW3CN/HzUQ2elvL4CH8mE/E=;
 b=LPM2wu+3Oh1/fvLca/4TDYaCSU1woicaEEypSCSuIuE/FuOgBmAQJKy4taDVQf+UYw7ZVz2siAIeWMi9IBX8IGR1VrjbOxyfAqx60NJr5WVrSW0ASMc53nEhayXHkgjRnryanIonixgyVf/QNaxpw1nsTCKEPrV3ZUdTDM9jAo4AQAwcFM82/DG14/7niiqK0sUtUOCOvT5epcJkfzNtJbazfWjSnz+3s3kUFjl3tzyft9xGRxVpP0kZCLh5Ikf9kGslOBe9aAsBdQPAd+cZDhXPUnO5K8hoJokbCT+9+KgdznF/+fbh4upTPlVwfhdheO/8tZb1fz5/RItlNLmr/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=42vBRUMD3X459ZaIfTeWpW3CN/HzUQ2elvL4CH8mE/E=;
 b=qcDGQTkai7aX3SYCtVXAnBaQ1ScQZnxkeb3PgcL2QOMms1EeePhYbsPwQVzaogmHpCRxQGTp0k2TQv7EHITf10fuPYXaZRdpakhypnI5IZKs9a+igSNWWiFEbP06H3Hl6GW43VckwM5OpwFspcK0SbqxO45pPlCufaAplXAAVEM=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by PAXPR10MB5184.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:287::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.20; Tue, 22 Aug
 2023 21:39:36 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:36 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 11/16] commands/probe: Add command option to display
 partition PARTLABEL
Date: Tue, 22 Aug 2023 23:39:19 +0200
Message-Id: <20230822213924.183321-12-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|PAXPR10MB5184:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e5035a0-2819-4f02-cde8-08dba3584796
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: FLVEQi4HZC+5nWr3jSqhmEicJvOYsZ8/XINogl+mEu5ec+GvjyoT639U5LRuzaVX9yeog+6hI094ujSIndBfZOUPIQhu6GyqO2WQ0RLOPRm8t+n/ka6jkmic+JXUxNhG7+SHEenkEYhvJjymr6Av1kSxGL4cmL5yRcTOQuTJ2wd3L2C1CkUix9vK5VGTwJmjO5Cu8l1kFENSu4dEofnnDKFaPgKy03rZLpXoZkYfkd6EMw6WD/VdEjpfFjeOAFFB3XNFE4TH/UEMQDBbi5e2YsDe2WvdCdSZpRSTeHrUk3QLEsOb4Dru5YWjXuEVnuN+FsMREuWg1HxHgez9LoV+pJPPyBYK4G8JerqBsLdrp/eyd5AAwRWMW9MOA6wQ2OgL3Fzz9M1X9BWTdceHQpB1t5BBPDF9tQksRmdqs2ahvh+XeVs0ygeAAeRkmEplfFX8kV0q8o/SFyRfzH64Wk3yoT947lGM5pypxcOlttOvE/Exaw3epQMKbiznFE+CSv+dd/Hj4lV4ZCivyVXzXLGo1SmXZ0H7OMecVq5n8wuf5P5PV1v+2ZhmJOUgcyN0Vzqc+Gr3tdVwQuG/GCEyx69KUrzioOjojqOdua8CVMqn8ENf/Vkcinyd9X3TaoT2XTph
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(346002)(39830400003)(366004)(376002)(396003)(1800799009)(186009)(451199024)(6666004)(38350700002)(6486002)(6506007)(38100700002)(6512007)(52116002)(83380400001)(1076003)(36756003)(26005)(2616005)(66556008)(66946007)(2906002)(6916009)(316002)(66476007)(5660300002)(41300700001)(86362001)(44832011)(478600001)(8676002)(4326008)(8936002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OujHMtm08GzxNcFZz3E5nVpZmX7YxzZ4tRrqVBjKzR8eq3BxAyfdZunJfYf4?=
 =?us-ascii?Q?mxQ5LYIwZT6xZfpj5mJDO2rRafJUlLCz3DEk+PTvIVFHlhJORftc5tK3Tcb8?=
 =?us-ascii?Q?AyROzpuWKEf97utKFR0ZHRNkaU2xkgrGsg0w5VcmNmVsYmvCYTSrLXvan2du?=
 =?us-ascii?Q?f9WLTYuBq+N8zid4407nodg/Kq0k1ew8R+HqmZ2WZQAIs4ArWViriA3K8bsV?=
 =?us-ascii?Q?LKe0onPJFXEsjfL9nSB1J5BPfX/watzrLqF0Ln8TEHBCeFJ+o4PGr4qiUeMg?=
 =?us-ascii?Q?UTOsGQK8lK8/tysx9NL+yi+h90+y6aV37XsOBacw7T+HfRqS042P0on4lSpy?=
 =?us-ascii?Q?shjxO3D57q5OXPFCIgEVVI/2xAQBVFWKVs8nJF3QgTyEmTTXyL/X+0UgC1fB?=
 =?us-ascii?Q?/HjQbqwDmWaVgl0YY6s4Dc28F6mntqtkq7zuANAPG33pHxMh4hOY1cmEoihJ?=
 =?us-ascii?Q?vCr7gz2xEZCrQXYyHh0dEoaYoaMH2I2nkanjMLJJMAxmB/SNVhkgf/1mfK/P?=
 =?us-ascii?Q?16DuWdbjfFF2cjOAyI0ETIIuyODBWg/QBU80y5nVAQqIt44av+dMzG0yJm8g?=
 =?us-ascii?Q?wVqHmA8/BGrUXhfpgVPUXBHwysyR+qbwvKNsgDho6th95REsY7OvI8gV9voe?=
 =?us-ascii?Q?Xx03mlZJx6dVSCC3mlYpQvVlOubcXrshnbBUv63WrapUZfErQDntFiHE4KvJ?=
 =?us-ascii?Q?d3FTn7qVvIh+AbWBSpIxtxqUdYRaNMVlOKf93SI0UzuHdnvgQYbUWeu6FVhT?=
 =?us-ascii?Q?FDOJXSbp4KoPsoG0gYrz6tg9kmWEgbXbmpq2y2+CYzOZmSW3qvqaG4v614BL?=
 =?us-ascii?Q?6RUnx6DUgLmwDNKOx4iwPCV7FmjY9pXjK47vf/8c8SDnWlkUvSWhkomC1zdH?=
 =?us-ascii?Q?CyauRWOScV5RIHaiSPUGoPeC9f0M6NGMthyZTVpRTSxB+TZ0vD5xNH25nENa?=
 =?us-ascii?Q?+bOlfHzsiQ7VA5FcpeSstqWXEjWRoO2q073mo1UrEVOdpizjPvBU0N+ezUrD?=
 =?us-ascii?Q?xWOZQKaUlWdlLeUZRGA9ZMhODp7vjtrIOIaOIowJ+YY9GNe10iWg8F7Q6k9k?=
 =?us-ascii?Q?KTFnWgyOlskk1WyHLQ/unbMvSiR1wmGMpVbOnrLxuRlxdmZUcKnaDvRWf5RZ?=
 =?us-ascii?Q?/gu1MXggWcxQfZkRMZcQkuwKH9+g7EO1H7oHOiE9vTFxUfCzQB5hhcxmVVgZ?=
 =?us-ascii?Q?23fdMXIYFLPGFwBQoxg1x1drTov11mCzbrhAG5yVJf2ABZQsNIjo6sL0y800?=
 =?us-ascii?Q?q7EkKt/RfXeAdXxttXUAgEaHa3JJ5iES7wRyPxGWSb4M4jbbW8aNSiDBctGs?=
 =?us-ascii?Q?LTW98MqGnHp0k0Mc6KZSefEH6uT/VL0bkbdlRWlFGKfYni4YuZizwfSk66mb?=
 =?us-ascii?Q?uZD75+WfOX1/IrblaJrTaRAhx6afvm1ewyZ10x+a15e5oEMITtOI2MRKtZCm?=
 =?us-ascii?Q?xqRZfRs8EcKbZqY5w4eQDXl73KReiB9prCTNSaQsza/WTE35sdu2lUu6OTrk?=
 =?us-ascii?Q?pSXNO9aO97Tlm0bGvqDLcXnQbaQAaTW6fVW6motJtT075xgW0qvYgHSPt66L?=
 =?us-ascii?Q?DhRDvyXCpYXoktJo4m/Zf9+3LQr3/9UchRTNXgsfhjqGt7NsKZUlnLGbif4g?=
 =?us-ascii?Q?eQ=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e5035a0-2819-4f02-cde8-08dba3584796
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:35.7261 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ReSYJTvS8j93eX8l0GZQXtc+wAMCDrZPa7yFWGlYPeA19o0OfqVi2uVPxQ1sKrJoem4iJbMCjSlWHECK0yqZBF4+oOhpeGRTWhlgKQBkuk8=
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

SW1wcm92ZSAncHJvYmUnIGdydWItc2hlbGwgY29tbWFuZCB3aXRoIGZ1bmN0aW9uYWxpdHkgdG8g
cmVhZCBhbmQKZGlzcGxheSBhIHBhcnRpdGlvbiBQQVJUTEFCRUwgc3RyaW5nLCB3aGljaCBpcyBr
bm93biBhcyBHUFQgcGFydGl0aW9uCm5hbWUgb24gR1BUIGZvcm1hdHRlZCBkaXNrcy4KClNpZ25l
ZC1vZmYtYnk6IFZpdGFseSBLdXptaWNoZXYgPHZpdGFseS5rdXptaWNoZXZAcnRzb2Z0LmRlPgot
LS0KIGdydWItY29yZS9jb21tYW5kcy9wcm9iZS5jIHwgMjIgKysrKysrKysrKysrKysrKysrKysr
KwogMSBmaWxlIGNoYW5nZWQsIDIyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvY29tbWFuZHMvcHJvYmUuYyBiL2dydWItY29yZS9jb21tYW5kcy9wcm9iZS5jCmluZGV4IDA1
YWVkMjI5NS4uMWE1ZmMzMGEyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvcHJvYmUu
YworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvcHJvYmUuYwpAQCAtNDgsNiArNDgsNyBAQCBzdGF0
aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiBvcHRpb25zW10gPQogICAgIHsiZnMtdXVp
ZCIsCQkndScsIDAsIE5fKCJEZXRlcm1pbmUgZmlsZXN5c3RlbSBVVUlELiIpLCAwLCAwfSwKICAg
ICB7ImxhYmVsIiwJCSdsJywgMCwgTl8oIkRldGVybWluZSBmaWxlc3lzdGVtIGxhYmVsLiIpLCAw
LCAwfSwKICAgICB7InBhcnQtdXVpZCIsCTAsICAgMCwgTl8oIkRldGVybWluZSBwYXJ0aXRpb24g
VVVJRC4iKSwgMCwgMH0sCisgICAgeyJwYXJ0LWxhYmVsIiwJMCwgICAwLCBOXygiRGV0ZXJtaW5l
IHBhcnRpdGlvbiBsYWJlbC4iKSwgMCwgMH0sCiAgICAgezAsIDAsIDAsIDAsIDAsIDB9CiAgIH07
CiAKQEAgLTEyNCw2ICsxMjUsMjcgQEAgZ3J1Yl9jbWRfcHJvYmUgKGdydWJfZXh0Y21kX2NvbnRl
eHRfdCBjdHh0LCBpbnQgYXJnYywgY2hhciAqKmFyZ3MpCiAgICAgICBncnViX2ZyZWUgKHBhcnRf
dXVpZCk7CiAgICAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKICAgICB9CisgIGlmIChzdGF0ZVs3
XS5zZXQpCisgICAgeworICAgICAgY2hhciAqcGFydF9sYWJlbDsKKworICAgICAgcGFydF9sYWJl
bCA9IGdydWJfZ3B0X3BhcnRpdGlvbl9nZXRfbGFiZWwgKGRldik7CisgICAgICBpZiAoIXBhcnRf
bGFiZWwgJiYgZ3J1Yl9lcnJubykKKwl7CisJICBncnViX2Vycm9yX3B1c2ggKCk7CisJICBncnVi
X2RldmljZV9jbG9zZSAoZGV2KTsKKwkgIGdydWJfZXJyb3JfcG9wICgpOworCSAgcmV0dXJuIGdy
dWJfZXJybm87CisJfQorCisgICAgICBpZiAoc3RhdGVbMF0uc2V0KQorCWdydWJfZW52X3NldCAo
c3RhdGVbMF0uYXJnLCBwYXJ0X2xhYmVsID8gcGFydF9sYWJlbCA6ICJub25lIik7CisgICAgICBl
bHNlCisJZ3J1Yl9wcmludGYgKCIlcyIsIHBhcnRfbGFiZWwgPyBwYXJ0X2xhYmVsIDogIm5vbmUi
KTsKKyAgICAgIGdydWJfZGV2aWNlX2Nsb3NlIChkZXYpOworICAgICAgZ3J1Yl9mcmVlIChwYXJ0
X2xhYmVsKTsKKyAgICAgIHJldHVybiBHUlVCX0VSUl9OT05FOworICAgIH0KICAgZnMgPSBncnVi
X2ZzX3Byb2JlIChkZXYpOwogICBpZiAoISBmcykKICAgICB7Ci0tIAoyLjM0LjEKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
