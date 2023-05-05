Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1puuGY-0005IT-79
	for mharc-grub-devel@gnu.org; Fri, 05 May 2023 08:10:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nagyakos@outlook.com>)
 id 1puuGW-00056d-Lv
 for grub-devel@gnu.org; Fri, 05 May 2023 08:10:24 -0400
Received: from mail-db8eur05acsn20808.outbound.protection.outlook.com
 ([2a01:111:f400:7e1a::808]
 helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nagyakos@outlook.com>)
 id 1puuGT-0004et-Ox
 for grub-devel@gnu.org; Fri, 05 May 2023 08:10:24 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bC33LSyHkfVKY7HBe4H5ywsH7Dy3UAnfyYCrf6YjRO4wfxANes+x78bhmA2P/uEBKpU7OE/8pkAW/6E1mbP2R8/p8dii//UpEHBbSZn68BOo1IvD0Cay8pjWE0XsxYFKCFqT2gCF/7dskemj1dthmZN/6iEP/Uams+Ub0yMyOCUrJ38QKemUhEqz4eroWfj/w4hBel4LMuC+5SzAKwOoZAVJgwXvnR+bAhHaynk8gKWK6MI6kBa7wHW9TUAfg80Xu+aNm/cExfK2X8HxZDCJNhgQN5PE1PKGAHYZ2bSKdS22O5dROzQeWpkY490o2fzDF+Zr2WjYM2iIrB3BVdx64Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LD4c+ti5jKMvXjAt0P18zVLutxWTjaj/6DBS56uHUyI=;
 b=L4iQ1PjuINaS0oZYDTAToP3usK4MGU8T5/SO0e+jNMcecyNrewi8LjkLiHIqTjwGKB7+0Kras4Jv9E2CjD0w2D381bmg9wsjWmX2e8qp4BYa9NI1pGcrSK8QXqm4UmGGX+bYU2+InG+0KL6zbi5oUutwiwpFOhtc5gLDMK4QItEk0pGRCwVA9U6eA4swHzNsxCjomS9CoSGUdf8zhHtGNv79YKOL+or9EDDprD0jYogIPgyN0EQ87IVV0ZocFUGG46/WT+YzxvkawRZupR7s9/fbayW8QEpdxQdVNgEhJxbdUQykCafJUxwUJ9/0Z48VdblQQ92pbDJ7vmBO8kpBCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LD4c+ti5jKMvXjAt0P18zVLutxWTjaj/6DBS56uHUyI=;
 b=KFyqNalbPsAhIEdQ0BwBi8H1pvPA7g7yKbL3O0kjlZjETDtbSvg3sS8X2/wjwaU+wBzwJVJ5eO+THerD3+zH6VMPn1ihShVFXxPqMFQfPi+dsvgBvNyYreIRW3uEkzmaGFn2Ndw4qPZB+s3N4ksa4kcF/KB+zKFaPMme93pll/Ztjvh2vmZlg8KtCmaJXZ7WeYx+N3tZICP4Q2paRyKsbc3bbQn5FLpksCl5+7/n7TxcMfjsymMuwKmdaE33OhBwjpB3zT058tTasl+yGZDd2JIQwUlLDsZ0Jnb+r/2b7MCTLPor+LKA2sbfAniH86BDdKDoXdCCcld9HnbF3jVsKQ==
Received: from VI1P191MB0624.EURP191.PROD.OUTLOOK.COM (2603:10a6:800:137::7)
 by VE1P191MB0845.EURP191.PROD.OUTLOOK.COM (2603:10a6:800:16a::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6363.26; Fri, 5 May
 2023 12:05:18 +0000
Received: from VI1P191MB0624.EURP191.PROD.OUTLOOK.COM
 ([fe80::3653:e9dc:b6eb:50a]) by VI1P191MB0624.EURP191.PROD.OUTLOOK.COM
 ([fe80::3653:e9dc:b6eb:50a%6]) with mapi id 15.20.6363.027; Fri, 5 May 2023
 12:05:18 +0000
From: =?UTF-8?q?=C3=81kos=20Nagy?= <nagyakos@outlook.com>
To: grub-devel@gnu.org
Subject: [PATCH] grub-install-common: Fix the key of the --core-compress option
Date: Fri,  5 May 2023 14:04:28 +0200
Message-ID: <VI1P191MB0624A518342BDC5F186C36A8DB729@VI1P191MB0624.EURP191.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.40.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TMN: [u1c5I/m7T48K8xk9MbeFHAy4Un3spIjM]
X-ClientProxiedBy: VI1PR0501CA0006.eurprd05.prod.outlook.com
 (2603:10a6:800:92::16) To VI1P191MB0624.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:800:137::7)
X-Microsoft-Original-Message-ID: <20230505120428.68201-1-nagyakos@outlook.com>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: VI1P191MB0624:EE_|VE1P191MB0845:EE_
X-MS-Office365-Filtering-Correlation-Id: 23dffd06-e70d-4722-e874-08db4d60fe4e
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Ju+ZKfuMHyfLmdCoCB/HHA5Ho8eS6M2fAvEy0z+WvM9vh6KuS/SGHo4cg3jHYzviGurMTRcEQB2nB7UI2udYYc8uEWrYV79MGdItrSyU9ojpgY1uMZ7HkAm+OM9PnjOHGaRJIzvpaUG6QTkIf5pr4pPIRUcuPWHn4yfE0wuACFNY3I15VF2MsBVce+DlTBjWZc94wqzBJZjO8uu/xNGsuza6sC56LOvsyGFt1nBi5/WULx7JQcYK393xi42/+2u8ctBqSKYRk+JUdrk+MY9qS6l+JbaGjHC0jFVchXczMFY/XHZM5Mk4i4fLU7wwy3FPMvh7WCWmwwoSUzHTENpY5dM95M1QmCiryIHx67HwiaqD2VETRb1RMYN1pYveA5mwE4xrI/cQT7UPfK8Up9pD3fRFi5cfT9Y0mxiIzZx35EQ8pDaV5ehNSvPKzRPmiPxKNd3tuij8LpIZdOoBYV5pIH8u9+VmGUmFe/QlbymGaml6r//JkzaLSHpI0pcNgRGj3iVTxplamaaIH9fYbICyncuHY/+nNEBMa7lXi9tx3zKkEuxAYFM21xTJkoU5hZM9
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THpOTlhFcS9XWHpWRFJDRWdSd3l6aDZMeVkyZTFQSWExVy80Wk03a0NuNHAy?=
 =?utf-8?B?Q3hEcjZla2x5bEdoeW02Nk5XYkdwSWdIOG5FaUFaLzRhUnh4NE9NNjVkUy8x?=
 =?utf-8?B?bElpa0k4UHI0b2FGTmIxTmFIU1h0cXk5MDdhTHJ0blpLL1JZQlUyWE9HeDdo?=
 =?utf-8?B?NTZ6MkRXdXRsQjFxNE0vaE1udENDWHBsYW40Q0Z0MkxjUnY1SGxGTFQ1b0xZ?=
 =?utf-8?B?emJDV0ptRSszanVYL2g4dWVhT1p6Q1lUT1Zwc0krMzEwaFMvNkNNRWZ0bkNW?=
 =?utf-8?B?ak9lajB1OUNpSzNmU1YyWDRaK1NZS0MwSnJBemdjUXk4RmhnQ3gvZ2t1aVg2?=
 =?utf-8?B?K20reDl0VTRHTFYzd2hGY1Y0S2lOQ09GaFc5UFF6WjhDZGh3dWg3YU1BQ0JC?=
 =?utf-8?B?TVp1VmovdkFnN0V5SVh1UXNKd0JiMkFtQlVUR2JGMm1iV0JOZlJrQS9VMndC?=
 =?utf-8?B?b29aTUc5OVJIb2NkVGNKTXJYZWZoMWFIT0JaVjNBZFNaTm5lc09BRGZXWEVz?=
 =?utf-8?B?eEVPa2RDTnpNM3A0NDBzOUJVTDM5azRTelIxTzRHaXVmNk5lZ0RMUWZOeXkz?=
 =?utf-8?B?aVorc2FwbUJhUnVjWU5xRDNlNi82aUlXK0RHNk9xc1g2enoveXFNOUxxZ0c2?=
 =?utf-8?B?aVNsdjE0K1paa253a2hQS0hBcnd5MDJnR3Fic0JNa0VFWUFRNWxIZnBCeXFt?=
 =?utf-8?B?NlhFaEJTUWlGMFlpbHI1ODQvQ0NRRytJOTA1aWNYYTFFaXN2cVRCU3Y5dHor?=
 =?utf-8?B?Y1FETzNvbVg5c200Y2NEUlM1SkxuWWhFb2RYajJpbnRhejROWXNtc2s1UnVG?=
 =?utf-8?B?Wk1ReE1NWVhwOXRkRVRVQW1qRHpTZi9VaXhoWDJNWUlmSXBkaWgvUUtYQXB0?=
 =?utf-8?B?NE0xc1BiMGFPMS8ybUU0YnVNcVhscnQvOVdITHNzRmtBUHh6SW0xMjdoZjlG?=
 =?utf-8?B?YWFrc3FSck40Y3YyZGRkdElRRDZjUktLaGVRd3B2c3IxNVRXRmhqbVI2NDB3?=
 =?utf-8?B?b0kwMFVBaXpFZXVncTh6aFJDNXcyU2VlbkZPSEczM04xa0swYlh6UWhJNERC?=
 =?utf-8?B?VW5oMnNyVjNVT1RuaXROMFMxYmJOZ09KdVRqaUFXYVM3T1U0cktnRWFsRnRN?=
 =?utf-8?B?T0tWOTlJVEg1UXRrTjVhWWFuV211SG1OdytLUHduTE9kWWN1MWxuUmtqZi9H?=
 =?utf-8?B?b2FPOEt5eWcvaEswK0FFVGUzMzBnV3l2dXdxbldGbkxNWGdUTWxUaTRWQ2kv?=
 =?utf-8?B?UTVpNXN5S3BvZFkyVEZLT3NSVWFJTUlqY1dLRlRnUklTVXdIS2JGVHVzeXZm?=
 =?utf-8?B?Sm5yY0JIMHlpTHB3aVg0MzJudktJdXFEaWhEcU9IVmNwbzM5MDVlNFlwZ3A3?=
 =?utf-8?B?SlFTcGw4UElNQnNtcFR3enNxMjdncks4djY0OXBlQ25yelVYUmVQaXpMRW1P?=
 =?utf-8?B?OGIwYnNoZ1o3K0RGL0puNjQySDJjQitEeG4xT3JRelA0RXljRVMvcEg0ZXpj?=
 =?utf-8?B?N25oTVRvbmNzQjdadXY3enNNa0t0dG01RHBmb2IzVTJMUEcyaGZaTUs2QWR1?=
 =?utf-8?B?azVjVjhXTXNNdGthMk5ESktjYW1aT0pyRXVSZW0ySDY2QVlJZ0wzMXRkSW9L?=
 =?utf-8?B?ZHZDNUloZC91UEJhTnVoWFU2dk9BeGc9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23dffd06-e70d-4722-e874-08db4d60fe4e
X-MS-Exchange-CrossTenant-AuthSource: VI1P191MB0624.EURP191.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 May 2023 12:05:18.4374 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1P191MB0845
Received-SPF: pass client-ip=2a01:111:f400:7e1a::808;
 envelope-from=nagyakos@outlook.com;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 05 May 2023 12:10:25 -0000

Commit f23bc6510 ("Transform -C option to grub-mkstandalone to
--core-compress available in all grub-install flavours.") declared a new
long option for specifying the compression method to use for the core
image.

However, the option key has not been replaced in the parser function, it
still expects the old one formerly used by grub-mkstandalone. Because of
this the option is not recognized by any of the utils for which it is
listed as supported.

Signed-off-by: Ákos Nagy <nagyakos@outlook.com>
---
 util/grub-install-common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub-install-common.c b/util/grub-install-common.c
index e45fb2903..383626d5a 100644
--- a/util/grub-install-common.c
+++ b/util/grub-install-common.c
@@ -472,7 +472,7 @@ grub_install_parse (int key, char *arg)
 {
   switch (key)
     {
-    case 'C':
+    case GRUB_INSTALL_OPTIONS_INSTALL_CORE_COMPRESS:
       if (grub_strcmp (arg, "xz") == 0)
 	{
 #ifdef HAVE_LIBLZMA
-- 
2.40.1


