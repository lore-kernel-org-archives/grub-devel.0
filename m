Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 40C26CA0EE6
	for <grub-devel@archiver.kernel.org>; Tue, 19 Aug 2025 16:12:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uoOwg-00057i-R8; Tue, 19 Aug 2025 12:12:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kancy2333@outlook.com>)
 id 1uoO8M-000133-KQ
 for grub-devel@gnu.org; Tue, 19 Aug 2025 11:20:22 -0400
Received: from mail-japaneastazolkn19012056.outbound.protection.outlook.com
 ([52.103.43.56] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kancy2333@outlook.com>)
 id 1uoO8K-0006bt-1k
 for grub-devel@gnu.org; Tue, 19 Aug 2025 11:20:22 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nnTCKUQzk2XLMtgSQ7usRzIQSN1E2sOO7Zcj7EN+E7V3kdsEaCw6EfENJKwX2oYnAa0mpC4pf8PsdOIAZmeFznG6dtjE+22U2rIwazANkqBPekmVgh/w1B4heTvo6qbdOYskuZk6jqEo/z1APx2djBgOO+FtMEmNP1RuzfLD4x2WBqH0Kudj0QWoh1RDkC8gYXBQeLkpgvWtN8SS9nyLa4cYBFADm741zuac9EQQ/vjALBSbHtcVk7EdtQplPiUngUirrzMb7s/QsIAdaxxq76OLZTGnhvrU5Xs4lERs0/QObMjASK/MoxwlK3Ya5c1OopyldCJ3Xwv/7RioTlkYGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gY0kiwoCcOpMzaBdtsSF0LJlVpAkY//SIdZmAwooPS4=;
 b=QR2r64va9M2IFoJRm7yB8nQyJQ7bNbkrJtoXTK6UkY3FCrVt89w1VWWAxweLLec9nx4o3L4Frmhm9WNLP9mDoFOFQnb58csireW/4hLAR/IGqs+kT6zZ0LS8PWSrtim8WsA5N8/axZBK6kayq7NXjGcXiFga0HO1NKhAvbnWDu2sTlJNG6A+rQexVboSjrtzRGXGpK5mNxA2qTO2u+LpOegm/6uM4W6jRNY9YtNfgtNohvSROHSTH9SyD/dFVA+PnmOt3piOeiJ1hh9CCMGhbk665w/BQErYi/i48kagx6Os3eBUzu5r9LqHKiihERcqBGr7tpftuYcUSOH4n9QPaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gY0kiwoCcOpMzaBdtsSF0LJlVpAkY//SIdZmAwooPS4=;
 b=Mxf/5XiIjKT+h70PKADKsBUdnCdI2QB8gRA9bl6ftLmo7J8nazPB6ySiJ1XuI5h0cqlEqFEhfGNEfUGsgbAmsiJaMpK4UHsy0TKAtzsREwFF+3trSxa8Vyct2r7ciqDPU+W7ffq2M9TILUgI4a4sDBflgLzsf3sYtW7CJIqxam30O2jMhhOJZajwjmWIQriczPXtcjRlZIWloQAUSWX3ZEJBMEZMROTwFpII1ZCBO/PTbsHUHzr058cLuhk+xcHimW1tdnrRqWOaJeRsRFzdLmsL5a/vjZ3mopc/UWMq6BiM/g21bvpTG/dnCBBTQ2MyIHD1RJnc2/xGO7oT8oelDw==
Received: from SEZPR04MB6156.apcprd04.prod.outlook.com (2603:1096:101:98::12)
 by TYSPR04MB8003.apcprd04.prod.outlook.com (2603:1096:405:92::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9031.24; Tue, 19 Aug
 2025 15:15:12 +0000
Received: from SEZPR04MB6156.apcprd04.prod.outlook.com
 ([fe80::8219:ca4b:29c2:708f]) by SEZPR04MB6156.apcprd04.prod.outlook.com
 ([fe80::8219:ca4b:29c2:708f%4]) with mapi id 15.20.9031.023; Tue, 19 Aug 2025
 15:15:12 +0000
From: Kancy Joe <kancy2333@outlook.com>
To: grub-devel@gnu.org
Cc: Kancy Joe <kancy2333@outlook.com>
Subject: [PATCH] efi/console: treat scan_code 0x0102 (suspend) as enter.
Date: Tue, 19 Aug 2025 23:12:03 +0800
Message-ID: <SEZPR04MB6156E5141CDE6F90EDE12622A330A@SEZPR04MB6156.apcprd04.prod.outlook.com>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: TYCP301CA0040.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:380::12) To SEZPR04MB6156.apcprd04.prod.outlook.com
 (2603:1096:101:98::12)
X-Microsoft-Original-Message-ID: <20250819151203.1602389-1-kancy2333@outlook.com>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SEZPR04MB6156:EE_|TYSPR04MB8003:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fb0548c-cca8-4d43-6068-08dddf33316e
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|8060799015|19110799012|5072599009|461199028|41001999006|23021999003|15080799012|5062599005|40105399003|440099028|52005399003|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?6/MpjZrw3aEgTR40KBW1JAV3/qxlsuiWCTUUu01rwfX4pb4J7Zb3X9L0N2Yh?=
 =?us-ascii?Q?vcNN69fICVx4YBtX8VEZflkDbNxDXThFv8FtUd1vOTlBbuPd+0OQOjMxNXu9?=
 =?us-ascii?Q?grIdpLRj5IxS2xsHFdF+l07gsdMWHBTyCg6eTVN3MJ94jm75F49ScWxFEZVL?=
 =?us-ascii?Q?hj9xmsy4yqU0PV6chO/RgVyKbRWq5TbvU3hVlyiVipeDE01pgXwKs88882GT?=
 =?us-ascii?Q?EVFqfSd0t4BLJ0Q6sigvzUJldn+D04pqIFPhRkkBLbJ3E5pamvKxkVqIrEyG?=
 =?us-ascii?Q?ogjtrFVvsYECPhVQKSR/HlHBKxR67N/Y3qymyZYuJ7Tum2FTuelhKL+hEhNy?=
 =?us-ascii?Q?b//8UWHAF7rSZVi8a8918mLPALfgQcY5RoE/FvYtV091mX6PFTQKshdOH1xY?=
 =?us-ascii?Q?aZvsJLEoV/XDHw7CgL2bky+/uKoHPWil7RMrge7JXVIfzC18dzWXkWoA1m2H?=
 =?us-ascii?Q?umn9ibWr9bFZKdQ4E0C2fvUEN3NmPKHLygvSfUT2XQLx2TWs3Rp9k6SLPXbv?=
 =?us-ascii?Q?Mwo6PBrYiVjxN5mrwJWaJekf8Ld+4X7JjrY+4fFcyORHwQCe/rit7p1QTo9e?=
 =?us-ascii?Q?5mtxiE0xewkr7ch69SqB+vlC3wSwBKMH35MpK9gpCN+HI0kedltEAJMjpwsk?=
 =?us-ascii?Q?E8DsFSa4APHPMSF3RuiXkcjbU/J6f3qSt/PX4D7A6oG+tHn0JV91pJM62Dl2?=
 =?us-ascii?Q?fZEpyKhNHLOUK56k2G6ZOJ6bA0VeULHtdDQh8tF2g71fuMVUe9iefJ92tPAf?=
 =?us-ascii?Q?9rQknMyHFP7wmj5T5cQrPe8u23fnZdt1fbHi37zU3y+WK9671Ea+h/jX9i7P?=
 =?us-ascii?Q?EaaUHaff7c7CzBljvoBSXkhO1yu3MwjZvoqNfImO5tUCD0ThrhVl4D7Pm+lU?=
 =?us-ascii?Q?/YQyKZEGJdpu9AbGGx4MGzsKC8qacrdbdK0iqXBzDh6j/DWwai1EWLuaJojH?=
 =?us-ascii?Q?y+DQaUTYPKm36wCcUAG4aC5LrMRNiMvJZrj9XCtVOLf+A9GslQdmir9MZwE9?=
 =?us-ascii?Q?36feKakoxN2CxSAGxvl0KRfNnQYhceln/rEcZWL7H2DIgLa5iqwyRsK1EqQt?=
 =?us-ascii?Q?vvw8iAbyfDfA7LlEPPzqyKBEmaEMWs5JM/OjC1H+hjKA4SsRh7KBr7poYyjv?=
 =?us-ascii?Q?UeW/opGcpORCp23GDnsPw6I7nuhuaV38Ljw/gQbnuj1QnNe31skf5WD3SGRp?=
 =?us-ascii?Q?/0MsKYHQzuG+rdGXYZaZp+DqJQUYrcUee281yAssiSBRY4JRqMRRbrpKOMGp?=
 =?us-ascii?Q?w125CkZ2ZQxtxigZwdrljAbq7oKt4QTjX3sLKcWyBQ=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OxvPAKnshLQeC4cCDq5Ol08DJHs/KyGQxBD2+w8xtqFzfZJngQEPab8lg4IX?=
 =?us-ascii?Q?2atMNJCels8Z86rx06lcVeVoWfvYRsVesvdRm45qGCg8ymR7df5UgiaBHoCf?=
 =?us-ascii?Q?fE/mQ0OdH6Ub3rLaGdjnmkd+Jf7oqzH3tnWZx7Whr0JF2phF4haU+5d6Zaqc?=
 =?us-ascii?Q?6ibG+TTDNTSVf++zfoRqHwhFPjMYQDehE6xe/TjdEHETv2M6tDRN7NNlF3tF?=
 =?us-ascii?Q?W7CCSaXYRw0kresrsG6bXRIRc3Pwl2hsxeSjhj/zWtTH6ZDeWLnfUBy/MEce?=
 =?us-ascii?Q?Pcl6Wye41JjJfer0j6+rfjWoNeHIQsXhHZaEYxG3hkeR6cipv98HFfBX8c+8?=
 =?us-ascii?Q?ch0G+C0sL8w4iNhoAxst6F6areU2X0FYSPIVcvtU7XJlmqaA+ZjU+r6x8Lsw?=
 =?us-ascii?Q?0M6wFVa7F5l6/QfQKZ9COk7YsgSioYqAIxbmRasnHgS4U2FoD5khV+i5AOkx?=
 =?us-ascii?Q?QZ08/+A1vehAOcPW6CZglDg0ebdmfO7zYeCYZweQNbNV09kaNOx2Oz1lNb77?=
 =?us-ascii?Q?NgT22h3IEHg3fAya2rnlcTCTmV79qghVE6z9FkFZwwomst1MxjnNdnlmHUuo?=
 =?us-ascii?Q?t+yYGOqxWLHzGIgV8wdhcb1W/5mxe+fw9SDlbFY9m0elpgjavHZj9CnaWgE2?=
 =?us-ascii?Q?3EVkj/KE5tx9SE3wCAVA8edUm0j/FGIeLusIIS9NlUDabGcTquErU4k2HWuV?=
 =?us-ascii?Q?h1dFAco3DBdQxWC+csiAJfznBHdmoxQ6by7/KFBNYtP+wSEDLaIDRA9PsM3s?=
 =?us-ascii?Q?S5NGWOF8lR3YaLZkAWX+mzsONWWYG6bAoM3bS0jU5P/+30r8nW2xokCdd1je?=
 =?us-ascii?Q?FcNEGkfh9mj8e78ymtyGs6aZODLrwuho1TNXitr0pX6dgWoxG9Dm9bUG2vYY?=
 =?us-ascii?Q?mNXzsDy4Vw3eyO+Vjdl8zzoklEPyDbe/khUoRVnh9sqC/ikqu/FOZxWrY1Ym?=
 =?us-ascii?Q?tRCndPqZgJBp8DJZnmbmNrT+4gU7Lr8DnfD766zX69sI3gwgu3dDiJfffsgg?=
 =?us-ascii?Q?JyuOVykTVXU9Ij9Cz/22jamFIkKB2f1SeErJI2HPgWEfyzyPMXUTj/VF8YwP?=
 =?us-ascii?Q?1ERfvTBrVpmdEUjD/tGDsO8lJ2kwj7cmnwsMd6vRJ4XMkHMHD8rwtutd8+0F?=
 =?us-ascii?Q?83Ac/mG6DM0EYoupEPtIvaL51mIuuyobgVVCkf0KITbXcfQPNT+hMukgdS8R?=
 =?us-ascii?Q?NS7MnKoPwpO0bIL0pGY0fHLbkEueWV2WKbpS5fFUOAf/5J05sHZ5+TSdmME?=
 =?us-ascii?Q?=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fb0548c-cca8-4d43-6068-08dddf33316e
X-MS-Exchange-CrossTenant-AuthSource: SEZPR04MB6156.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Aug 2025 15:15:12.5925 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR04MB8003
Received-SPF: pass client-ip=52.103.43.56; envelope-from=kancy2333@outlook.com;
 helo=TYPPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 19 Aug 2025 12:12:20 -0400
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

U29tZSBRdWFsY29tbS1iYXNlZCBVRUZJIHBsYXRmb3JtcyBvbmx5IHByb3ZpZGUKdm9sdW1lIHVw
LCB2b2x1bWUgZG93biwgYW5kIHBvd2VyIGtleXMuIFRoZSB2b2x1bWUga2V5cyBhcmUgYWxyZWFk
eSBtYXBwZWQgdG8KU0NBTl9VUCBhbmQgU0NBTl9ET1dOLCB3aGlsZSB0aGUgcG93ZXIga2V5IGlz
IG1hcHBlZCB0byBTQ0FOX1NVU1BFTkQgKHNjYW5fY29kZSAweDAxMDIpLgoKT24gc3VjaCBkZXZp
Y2VzLCB0aGUgcG93ZXIga2V5IGlzIGNvbW1vbmx5IHVzZWQgYXMgdGhlICJFbnRlciIgKGNvbmZp
cm0pIGJ1dHRvbiwKc2luY2Ugbm8gZGVkaWNhdGVkIEVudGVyIGtleSBleGlzdHMuIFRoaXMgcGF0
Y2ggdHJlYXRzIHNjYW5fY29kZSAweDAxMDIKYXMgRW50ZXIgdG8gaW1wcm92ZSB1c2FiaWxpdHkg
b24gdGhlc2UgcGxhdGZvcm1zLgoKU2lnbmVkLW9mZi1ieTogS2FuY3kgSm9lIDxrYW5jeTIzMzNA
b3V0bG9vay5jb20+Ci0tLQogZ3J1Yi1jb3JlL3Rlcm0vZWZpL2NvbnNvbGUuYyB8IDMgKysrCiAx
IGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3Rl
cm0vZWZpL2NvbnNvbGUuYyBiL2dydWItY29yZS90ZXJtL2VmaS9jb25zb2xlLmMKaW5kZXggMjU4
YjUyNzM3Li44MzMyMmYxMjggMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90ZXJtL2VmaS9jb25zb2xl
LmMKKysrIGIvZ3J1Yi1jb3JlL3Rlcm0vZWZpL2NvbnNvbGUuYwpAQCAtMjE5LDYgKzIxOSw5IEBA
IGdydWJfZWZpX3RyYW5zbGF0ZV9rZXkgKGdydWJfZWZpX2lucHV0X2tleV90IGtleSkKICAgICAg
IGVsc2UKIAlyZXR1cm4ga2V5LnVuaWNvZGVfY2hhcjsKICAgICB9CisgIC8qIFNvbWUgZGV2aWNl
cyB1c2UgcG93ZXIga2V5IChzY2FuX2NvZGUgMHgwMTAyLCBzdXNwZW5kKSBhcyBlbnRlci4gKi8K
KyAgZWxzZSBpZiAoa2V5LnNjYW5fY29kZSA9PSAweDAxMDIpCisgICAgcmV0dXJuICdccic7CiAg
IC8qIFNvbWUgZGV2aWNlcyBzZW5kIGVudGVyIHdpdGggc2Nhbl9jb2RlIDB4MGQgKEYzKSBhbmQg
dW5pY29kZV9jaGFyIDB4MGQuICovCiAgIGVsc2UgaWYgKGtleS5zY2FuX2NvZGUgPT0gJ1xyJyAm
JiBrZXkudW5pY29kZV9jaGFyID09ICdccicpCiAgICAgcmV0dXJuIGtleS51bmljb2RlX2NoYXI7
Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
