Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q1va3-0004tD-Vp
	for mharc-grub-devel@gnu.org; Wed, 24 May 2023 16:59:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kvlasov@virtuozzo.com>)
 id 1q1va1-0004t3-OF
 for grub-devel@gnu.org; Wed, 24 May 2023 16:59:34 -0400
Received: from mail-vi1eur02on20719.outbound.protection.outlook.com
 ([2a01:111:f400:fe16::719]
 helo=EUR02-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kvlasov@virtuozzo.com>)
 id 1q1vZz-0006k7-I4
 for grub-devel@gnu.org; Wed, 24 May 2023 16:59:33 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=l2XJ0DXiGjtgnmKcqDfXAtlVVHKcU+qzTetoFIZPLHlVn1LaqJpHC8vY0R53/9/vJMMBsXVOK/WPX2QA763DSJwXrberW93gvs5cMHSnpu1MaTPVZBESSRInQkZZsee9GcVH8ZSxvENa1o6rpN2RX7ndDm9ige+zCcFQ4BUoruMav0cn8O5XKG0BbilRnrKSq6mk4gHo3UdH7DVdMcdfZiGzUTFR2kI/7rg/EOolTwS95RlxMW3sVzpaP6aXAFVLYn2bkXJPBTiGKQw0nnOBdu/hu3cYpmp+HJPOXirj498dzJGGwgQQuNke6Izw4jFRcgkW1tbcwCe7cIk0XhBnDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=70KsZkxw1J2MUAI5sCaOiISCYTI29A9oeyDautcZPf4=;
 b=jZntu4eKjnFbsU/CmjYxCNB55pEOTzSUsV+sDyyDwc5COs70KWbrGfhwqQgS0EXl88yfiGoQcuZGEVa0ETpv+pfjSYlInJf/j7zR5zfyrPVU78o/EoQfIjO1d1ofd9SjQm2mZQ6VbfhNKsPWj1jQT8akto8/ziXHWFSv4H3+s+MLhq5PyEnNISAOn6+61B5OMBdXMh4uGK2JjRz4kLiHvhH6wzqyaSz/lCWtw0bRDApxVqNLAz0NrSPcZC6jB+AL3DpmF0p+Pf6gvjpCIks1PJd+qSPjVQ+a88qm48oOE7H/UhhOJQLK7dU/e46H8qU3EfLvug+pF6QFIvFOcRACwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=70KsZkxw1J2MUAI5sCaOiISCYTI29A9oeyDautcZPf4=;
 b=SqlGGwffu8KAJuDiG2sMBd6wXcJhjx561568mR9ejLs/GCW11eFWZQPn9mg37uwGIauSu+zpRqLlCC1jCGRpaN2Jupxu60jFBKetx/CeLhuNTQTEIvK9i26tFH4p3t01hODHOuU3i+aefLwCoPvo/lrfpZMqQum8wl5+VGySy0+aSSZSeECjH384Khe6g2oofi+qo6nSjStUTRJntg2FEORCrcOtZFqZh+Ijt1TA1IDbMIGDrygAqlGOGqT4CUHJc6q2MjgKT+n653tpISEFJHa/xOH5iI92mk21QbXuWxn8k1u/FQLQwVT8F+3zy3gkYBPeJHe03UfOJFXRpsOF7w==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM5PR0802MB2563.eurprd08.prod.outlook.com (2603:10a6:203:a2::7)
 by PAVPR08MB9578.eurprd08.prod.outlook.com (2603:10a6:102:310::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6411.27; Wed, 24 May
 2023 20:54:11 +0000
Received: from AM5PR0802MB2563.eurprd08.prod.outlook.com
 ([fe80::37d5:89cc:dd5e:187e]) by AM5PR0802MB2563.eurprd08.prod.outlook.com
 ([fe80::37d5:89cc:dd5e:187e%9]) with mapi id 15.20.6433.016; Wed, 24 May 2023
 20:54:11 +0000
Date: Wed, 24 May 2023 23:54:01 +0300
From: Konstantin Vlasov <konstantin.vlasov@virtuozzo.com>
Organization: Virtuozzo
Message-ID: <1786154250.20230524235401@virtuozzo.com>
To: grub-devel@gnu.org
Subject: Fix for grub-switch-to-blscfg
Content-Type: multipart/mixed;
 boundary="----------0041250B113644240"
X-ClientProxiedBy: ZR0P278CA0051.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:1d::20) To AM5PR0802MB2563.eurprd08.prod.outlook.com
 (2603:10a6:203:a2::7)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM5PR0802MB2563:EE_|PAVPR08MB9578:EE_
X-MS-Office365-Filtering-Correlation-Id: dc8f2c7a-ab37-41b0-d6f3-08db5c990685
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: OXipI7ROq2GCDBI1OCs03z+lahdO2iu7rH7jXzcFyXRU6D6H2OQW+BxlfcmC0PSsN7cEZDuWjajGcxDBuWe/HLKQHilwpdieOE0N5BjoOnthx9wiM3FcCIjf7RWpou3iXg1prCQaYYJHkK7hux7vrbsdPgPczZKr/0az+2bY7MJ5cp6zwZs3l2ev504ytk1gtU5iIsVNfmFQXJFUcCP2NZzAoaUv9iIdkTb7q9er9lGWfF9LHsBNkVNqJ56DYe9e3REO/PIdkeiC9aaeTSx5mmNXNmFRpx8tU67PksJJoZ+bZecqN8K+IX+vXmqaFOcLgGZdXYOKg/KhnE4LT7Hc+wWfQUZZPlFZkcSAvT61MRqvSWw6KoCInTmq3NKvAfNO9AWLhNW7r2xyEplu6YVIyHkHKzxIuTaG05KvlUKuOImTCmJsjVD+pkqhnuzQBpSPopKcGZt0Y9JnDdUNn/e/v1wBc1BmoeDyOI7FmIJioBqRzmK1uvy02slHhJU+ICFH0X+SuKbGTlHEn7twej06yiT/aSniPvOGWqchJBizO4Ljnw8U4b6m9cO+tRipX/O/
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM5PR0802MB2563.eurprd08.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(4636009)(39850400004)(136003)(346002)(396003)(366004)(376002)(451199021)(6916009)(66556008)(66476007)(66946007)(36916002)(6666004)(6486002)(2616005)(6512007)(6506007)(26005)(186003)(478600001)(2906002)(8676002)(8936002)(235185007)(5660300002)(44832011)(36756003)(41300700001)(38100700002)(316002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8blaBwzDaUKvklnkrPywXwAsd9j7NFbnhPx2fZ8SaYUn51ifl8q6ehGz1qoE?=
 =?us-ascii?Q?j9eU4Uhv4vNi1j07cPebjVeZ96JtCdUadDUkDGVKqWDX7VkY+I2/PUDvANzq?=
 =?us-ascii?Q?atrrmoZdY79+O5sKPdEmqpaF/7ogZ8aQupxX3IxDb5/75Wm+fceQGUZE1cR0?=
 =?us-ascii?Q?0Tz/O1mWlr4iqa+HEUDBgAHE4dPbgUbU2Bhq8jwhNJP8JwIMYDV8EtSP4DOE?=
 =?us-ascii?Q?YwR3VlCW3A3Kw1vPY357+47hMqeRB7yLAz5qPz6Et5n9hbHCGEqmnpoIWey5?=
 =?us-ascii?Q?A0mgaiNmjGwXvHUUVW1CGrggD97J8Ifbmu7rldOM5mAX+xJkJjKtp5zFvlAf?=
 =?us-ascii?Q?dlpfzI5KHfswf2Bf8RHDXYg+1LtQiRJduWHopnDxR0w5I6IUtQ6ktc3gVRrc?=
 =?us-ascii?Q?bTtBTR6Y0mdacJmSFxw49vjaQBrHapbLDv/i+cwVmrT+mnWEA0JB0k12K//P?=
 =?us-ascii?Q?rU1ax/PqZ/3pksT3tlG+JW1aMwRTvmZ8uqlm2S2R+A4oCLiHUDvXclT95p4K?=
 =?us-ascii?Q?Lj2w41rMgCc7WAUMqyO2ip4lygP2Zuy3JBsQYp/sl82/eTis9+FV4bkAq0Ns?=
 =?us-ascii?Q?pZyxnYG+QVJRZMN39Mh5cDN1xFqLB8BWpQur+0TD/W4p42NVVnAoWnvmKhBS?=
 =?us-ascii?Q?4YhfMTNmY34N0T/cQJNQvu0yhwWCuVjS2qhTRRxkUQzQEL+Z+yBsJVoSP/mc?=
 =?us-ascii?Q?J1JxfFOrqvGULTRwf2RRBs9HFWqtHn1DaB2t9Pk6lR8K8mb74Bg/ZH9s7ar2?=
 =?us-ascii?Q?RAXSKFaqfuwoN/TUFTU8TW4c2nei47dR5hhK+LmEoBtN6JLjDN3Jpj3AU47E?=
 =?us-ascii?Q?NToKKhAvm5m23N8BH7UsdA4uTDB2BdksBOukjqSMIXlVED88832J6Q8DJy/b?=
 =?us-ascii?Q?EWP58Do8qQ1Uc5jGDM7RTcXnDivz2hVryHm4qSrHiT6i4a+dV0EkaGXwrDOE?=
 =?us-ascii?Q?yvuWmhXuvQ/QD1G4FnQSGo6l2UGlw49hl06gqybOB3nJjGZD+tgcmdKSAufE?=
 =?us-ascii?Q?C0niq7KM14Fq4Pg+PIN+CcWt2IXkzRKI+wHbNAVQsjCSX4bTwy8CYD49D1NR?=
 =?us-ascii?Q?vZYexkvkXsxRVl5uv04rlifkD8W9Tf5BAsMkKqdZnAhoQFzCqBb0xo35f0rZ?=
 =?us-ascii?Q?ZBzuSgtwBLX/A0AwWXTELyWXZ950EsuU/7nUHe2tN+rZ5ol/2Y9M5X7k9uEq?=
 =?us-ascii?Q?QV91FOyxf31o4mSgr1gDvai51DZmk/jXcfIhZXR7QRDGFVNITuMuq7t4I57z?=
 =?us-ascii?Q?6FPnGAkpyfGN9oDHZdfdaZdjDakL0B6kN90x8O8gKl81HVdoYFFD20p/7TZ+?=
 =?us-ascii?Q?jjAT1vT+Sne1w8eec7WJyS+J9BZdX69wGFTIzZcpGNp0fAlih413TD+66DWo?=
 =?us-ascii?Q?+z5Q6gLXF7JGyXDMndT9bkhAEpw+3k0p0LfHB2gf4DBeHcei/NeGBzlBU/jW?=
 =?us-ascii?Q?hvt0QAi628Wi4CXpLzmCmLVJE1/7Zkx+4qb5GBOnWBpTHrCVEgG//UNmIJWR?=
 =?us-ascii?Q?50wsQYh/p3Y0niew8PJdovpqLequ+cBy62dk6AkmWwTs9Rv6U5R1Y59LQuO9?=
 =?us-ascii?Q?G41EbYgY+DZnrh7GkGwvu/m8RnhLP53Iokk3Q1EB?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc8f2c7a-ab37-41b0-d6f3-08db5c990685
X-MS-Exchange-CrossTenant-AuthSource: AM5PR0802MB2563.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 May 2023 20:54:11.4286 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xRrNbzObfJ+eVHUmIyJf57J9+mhoCmewxIFquQVP4UlV91lkXSqCUtSIprCIJ+6HeulUcUEtUpggQeSw51ZxOg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR08MB9578
Received-SPF: pass client-ip=2a01:111:f400:fe16::719;
 envelope-from=kvlasov@virtuozzo.com;
 helo=EUR02-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 24 May 2023 20:59:34 -0000

------------0041250B113644240
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi,

We've discovered that there are some inconsistencies in the 
grub-switch-to-blscfg tool, that lead to generating invalid BLS configs, when 
/boot is not a separate partition.

The attached patch fixes it.


P. S. There is also a secondary issue, which this patch also fixes: the broken 
"options" line generated by mkbls(). But it's automatically replaced with the 
correct one by the subsequent call to "grub2-mkconfig" in the main code, so it's 
more for the purity of the code, rather than out of practical necessity.


-- 
Best regards,
 Konstantin                          mailto:konstantin.vlasov@virtuozzo.com
------------0041250B113644240
Content-Type: text/plain;
 name="0001-Fixed-grub-switch-to-blscfg.patch"
Content-transfer-encoding: base64
Content-Disposition: attachment;
 filename="0001-Fixed-grub-switch-to-blscfg.patch"

RnJvbSA2Yzk0YzAyMDIwNWRhMzQ0NWE5ZTcxODIxMGNkOWE2M2RlOTBhNGU3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBLb25zdGFudGluIFZsYXNvdiA8a3ZsYXNvdkB2aXJ0dW96em8u
Y29tPgpEYXRlOiBXZWQsIDI0IE1heSAyMDIzIDE5OjE2OjMxICswMzAwClN1YmplY3Q6IFtQQVRD
SF0gRml4ZWQgZ3J1Yi1zd2l0Y2gtdG8tYmxzY2ZnCgpUd28gaXNzdWVzIGFyZSBmaXhlZDoKCjEu
IG1rYmxzKCkgYWx3YXlzIHB1dHMgdm1saW51eiBhbmQgaW5pdHJkIGluIHRoZSBwYXJ0aXRpb24n
cyByb290LCB3aGljaCBtYXkgbm90CmJlIHRoZSBjYXNlIHdoZW4gc2VwYXJhdGUgL2Jvb3QgaXMg
bm90IHVzZWQuCgoyLiBta2JscygpIGlzIGNhbGxlZCB0d2ljZSwgYW5kIGJvdGggdGltZXMgaW5j
b3JyZWN0bHkuIEl0IGV4cGVjdHMgMyBhcmd1bWVudHMsCm5hbWVseTogYGtlcm5lbHZlcmAsIGBk
YXRldGltZWAsIGBrZXJuZWxvcHRzYC4gQnV0IHRoZSBmaXJzdCB0aW1lIChmb3IgdGhlIG1haW4K
ZW50cnkpIGl0J3MgY2FsbGVkIHdpdGggYWRkaXRpb25hbCBgYm9vdHByZWZpeGAgYXJndW1lbnQg
aW5zZXJ0ZWQgYmV0d2VlbiB0aGUKMm5kIGFuZCAzcmQ7IGFuZCB0aGUgc2Vjb25kIHRpbWUgKGZv
ciB0aGUgcmVzY3VlIGVudHJ5KSBpdCdzIGNhbGxlZCB3aXRoIDMKYXJndW1lbnRzLCBidXQgM3Jk
IGJlaW5nIGBib290cHJlZml4YCBpbnN0ZWFkIG9mIGtlcm5lbCBvcHRpb25zLgotLS0KIHV0aWwv
Z3J1Yi1zd2l0Y2gtdG8tYmxzY2ZnLmluIHwgNyArKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgNCBp
bnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1zd2l0
Y2gtdG8tYmxzY2ZnLmluIGIvdXRpbC9ncnViLXN3aXRjaC10by1ibHNjZmcuaW4KaW5kZXggYTg1
MTQyNC4uOTA4MWU0YiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLXN3aXRjaC10by1ibHNjZmcuaW4K
KysrIGIvdXRpbC9ncnViLXN3aXRjaC10by1ibHNjZmcuaW4KQEAgLTE5MCw2ICsxOTAsNyBAQCBm
aQogbWtibHMoKSB7CiAgICAgbG9jYWwga2VybmVsdmVyPSQxICYmIHNoaWZ0CiAgICAgbG9jYWwg
ZGF0ZXRpbWU9JDEgJiYgc2hpZnQKKyAgICBsb2NhbCBib290cHJlZml4PSQxICYmIHNoaWZ0CiAg
ICAgbG9jYWwga2VybmVsb3B0cz0kMSAmJiBzaGlmdAogCiAgICAgbG9jYWwgZGVidWduYW1lPSIi
CkBAIC0yMDksOCArMjEwLDggQEAgbWtibHMoKSB7CiAgICAgICAgIGNhdCA8PEVPRgogdGl0bGUg
JHtOQU1FfSAoJHtrZXJuZWx2ZXJ9KSAke1ZFUlNJT059JHtkZWJ1Z25hbWV9CiB2ZXJzaW9uICR7
a2VybmVsdmVyfSR7ZGVidWdpZH0KLWxpbnV4IC92bWxpbnV6LSR7a2VybmVsdmVyfQotaW5pdHJk
IC9pbml0cmFtZnMtJHtrZXJuZWx2ZXJ9LmltZworbGludXggJHtib290cHJlZml4fS92bWxpbnV6
LSR7a2VybmVsdmVyfQoraW5pdHJkICR7Ym9vdHByZWZpeH0vaW5pdHJhbWZzLSR7a2VybmVsdmVy
fS5pbWcKIG9wdGlvbnMgJHtrZXJuZWxvcHRzfQogZ3J1Yl91c2VycyBcJGdydWJfdXNlcnMKIGdy
dWJfYXJnIC0tdW5yZXN0cmljdGVkCkBAIC0yNTIsNyArMjUzLDcgQEAgY29weV9ibHMoKSB7CiAg
ICAgZG9uZQogCiAgICAgaWYgWyAtZiAiL2Jvb3Qvdm1saW51ei0wLXJlc2N1ZS0ke01BQ0hJTkVf
SUR9IiBdOyB0aGVuCi0JbWtibHMgIjAtcmVzY3VlLSR7TUFDSElORV9JRH0iICIwIiAiJHtib290
cHJlZml4fSIgPiIke2Jsc2Rpcn0vJHtNQUNISU5FX0lEfS0wLXJlc2N1ZS5jb25mIgorCW1rYmxz
ICIwLXJlc2N1ZS0ke01BQ0hJTkVfSUR9IiAiMCIgIiR7Ym9vdHByZWZpeH0iICIke2NtZGxpbmV9
IiA+IiR7YmxzZGlyfS8ke01BQ0hJTkVfSUR9LTAtcmVzY3VlLmNvbmYiCiAgICAgZmkKIH0KIAot
LSAKMi4yNC40Cgo=

------------0041250B113644240--

