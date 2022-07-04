Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o8Jtw-0003zF-KI
	for mharc-grub-devel@gnu.org; Mon, 04 Jul 2022 07:06:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34700)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1o8Jtu-0003xw-RS
 for grub-devel@gnu.org; Mon, 04 Jul 2022 07:05:58 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:5252)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1o8Jts-0003EH-Kc
 for grub-devel@gnu.org; Mon, 04 Jul 2022 07:05:58 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 2648Q3Eo006304
 for <grub-devel@gnu.org>; Mon, 4 Jul 2022 11:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-transfer-encoding : content-type :
 mime-version; s=corp-2021-07-09;
 bh=J2e9h5EmRb2wVbqPyh6jhPbZWn9ifbX9Ve6STycjn68=;
 b=IyfdPOB3QjvscN4wzHRt1Pmy89p/u2GoN2NzIagF0wqwdkAZ0cNGTdcF9qk5Y+0uHKj/
 QBs1UDcyaAhzdHQ4eaw3jfPeqQRyE2RRyiyb7aarpCe4IQv5TYlf9gAvdHs2MeddENaM
 o4bMA4f31ABXVi1exJJPBQkML148c5dZIb9X1DcDwxYtO7/CC9uBYpeTede/VJSlhzFg
 0v4+mtFwWjktJbpelPXfqaMZqgkU1NgVIt+wEHObSvWpREb5h4P5nokvWYdpS5HaVBWV
 dVYjTUgk1XOvjAIgYZMzkhXKmkl6UdNKOT+C0KbynATvkZnmoWJ4g+oE07M7UViUs+KV YQ== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3h2cm0k9fe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 04 Jul 2022 11:05:53 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 264AsqLU018953
 for <grub-devel@gnu.org>; Mon, 4 Jul 2022 11:05:51 GMT
Received: from nam04-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam04lp2169.outbound.protection.outlook.com [104.47.73.169])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3h32mhf46w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 04 Jul 2022 11:05:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=fMnDf6tG98zu4mvYspeMahUqXlEJDlkC4OaYRQ9hcZZErg2cXDR3jhwrLBoxwCWmLk8vuv8aQ5ryWRtjXQB9dvJe72YCUoYBdd/1Lbucd9NalHaB3DjmBKCr9/rzj71m988ElmoQv15Uk3buffRfEumq32M1FpUpFoyIQM3VvbFJpgejO8qkCgq9Hsd3+NCKYER+E96OBLzrP+6dHv4Kvzv2YUB5resQRmr5FmCik0gm0FUJPwxaD+iQiQ0QGgtMkH7hr4bpbI1jPmqd8eljXU8tvSNhojRZ6pOLd2DyEEUKkvJHtdWjlla8FL2j1RkTP3jxyg6kCIsm9O53pRytOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J2e9h5EmRb2wVbqPyh6jhPbZWn9ifbX9Ve6STycjn68=;
 b=UdCMznTUsqAdu4Bf2Ziz8HiFEB1DjbFG1rb0QWwFSpT/ZH8rqa2/kfzyYujMezoepw4mshuK+JSDmShYDb8LCH2XGWL+eyMSRhqNL4srim9s/K53kD/EWwTKOeWGwVmy+ZtBSBDwjbUacvqtKwX3mK3ZsN7yY3x59Y7ka1tzK13R/QbOpc1BceBESA5MnQ4kiYor1h4Oseh4oRd337qACpf9QxhVsWRdkaciJj6ZH+szqvxCcQ/Rz1IFgNEuMvs09BtbNvlNEqbN70A+zcddiPDbWr9tdE/v28XfBmC6ZViD8dQUDeSYnuBtpDhI5phP9S8vFOTB4jacyz3P74rgKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J2e9h5EmRb2wVbqPyh6jhPbZWn9ifbX9Ve6STycjn68=;
 b=ECaZXauWtlJpX4QR1IpNCOIxbXAA8uvADHiN2s3WzxgtNXzSAtWwikqoyVWg6Az/RQ1ZNPzxBUNxZUP74XoT9VuXkYAAHb137VCr84vXTiob/C46ZRw5jL+813ngd5eKu2SH4wXVGffYHnH1nHqTAyUka+5SUXmg6xU8Hn1Zxto=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by DM4PR10MB6064.namprd10.prod.outlook.com (2603:10b6:8:bd::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5395.15; Mon, 4 Jul
 2022 11:05:49 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0%7]) with mapi id 15.20.5395.020; Mon, 4 Jul 2022
 11:05:48 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH v2 1/1] mkfont: Fix tainted loop boundary issues with
 substitutions
Date: Mon,  4 Jul 2022 11:05:39 +0000
Message-Id: <76acb41ac248e20242267ec7e1e582fec3aeda52.1656932664.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.31.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA0PR11CA0018.namprd11.prod.outlook.com
 (2603:10b6:806:d3::23) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: b03203ca-e36d-4a47-e340-08da5dad26c5
X-MS-TrafficTypeDiagnostic: DM4PR10MB6064:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: /j3BywebIGgAvxKY8oA6IS9aDWSPFXaCUwXWVe5vARoPQDPMpWMIC09ReFay67cYQj3XAE4S6TAAhy+nuiLedqKvv77UdS/D5CARIkqhZ9IgoEAlziANQtP83GD+Z0armm/uzm1ntSBjHp9Q3SdVrDrPDhIPievI3oxhRsoIKY7x1bQBSV8tXiDH54jgCFEGtknTa3Qaph1rFgNH4Qvi6rxUyvdwsvWHOnQaC8D5MczJBDIWWr1SPznG45cfhjWHphwLcefALF6Gzt2wo72FqePOaGugJ0BG8+DSAQTO/1NXHDsfTQ5IHhPBtshMdhjgqHDYle7A2yTxxnpRRQwF84/xDV/SNsC2AW8A2sixjFwTKaDvib0066n0KvxRgRrQfJByMsYcChgzVsgy0zQeuVfIJVGDLTLiNzUD4y6GMn2eRq5tjeYcGreycGrc6Kt9J43xvYI8cOR/GqZiXjnI5a4wDk2jRwDIUzUujtahf5YdGGNUZ6BG3yPOa6a4iIJxSvyqotpSszRD5YOUWP5NcW+9jYZOXvpKNvOIWRB3EeRHkMXK1kRuB0utAKJgIJK4y2fuDqDghsV4GVZ0DJWO8TQH5SOr1Nm3whMkNLLooBo4Mn7YdQmcSwtMspUsK/VTTtD6vny5rSwvemkSaXhLpDapjoFxNjHvcHFySxr7wXevkqAOCMubaBi52v+H+FRsiGmTNUb4S+WUyX8Suau7tPRy56UgWznW9NyoBsHCyNFEgRcLI2PxKjG7vgFMzIDqZ9tVJ1luwKoxuHAkMrh4djLNgzf1anWItF0W1NQzd/YDUAv0L8atIRKtlt4umAGk
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(346002)(39860400002)(376002)(136003)(366004)(396003)(5660300002)(8936002)(6486002)(52116002)(44832011)(66946007)(66556008)(38350700002)(66476007)(36756003)(41300700001)(6506007)(26005)(6512007)(316002)(38100700002)(6666004)(83380400001)(8676002)(4326008)(186003)(478600001)(2616005)(6916009)(86362001)(107886003)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pVjZeiwk/fXAjpTPJnzdMPmp3qKaMgESU/1mI92L615Kh6J/WA0A1743JVYv?=
 =?us-ascii?Q?N36Cd7gdUnwkw9DRLp9Rz8cHxiRNw+I71rtTVqbp6lQpoQbfFkTUQEaMPufq?=
 =?us-ascii?Q?QyqH0r9H9gNbmB35Ah/LOMPsaIODAX2WcrLqKPWlNTb7Avwyoob6c/+2aRDB?=
 =?us-ascii?Q?zadP5vktUgE1G/YbZ8axEum4FAHlWMPKReHDObeWl5J0Dk/Qs+uuxJKFppt4?=
 =?us-ascii?Q?rqpOHA/xB4wqbYkYqylOtJ15m/VCvXERP+LjOTs8g162iVv1vV0+OLsjKf7d?=
 =?us-ascii?Q?Pmc+aVntFsDDaSrWoZJgZ2nKNYDOddTUrLJCS1jFaVdHmqZn0EQivywXxc/x?=
 =?us-ascii?Q?IcTC6x7wONcZqRa9iXkEmzlTTTDQ68yyUBPvhyOr0Qc3KqZKxov23F8CD/46?=
 =?us-ascii?Q?yGJ0Uxuqx52wk+wFQ/Z6VoGxvyxMcD/cdl11/4FEcgZu1EA46tJc7seUW5S0?=
 =?us-ascii?Q?9oybtOO3WinoXBmXuAmBoU2i2x3qGnSVXJfKGSF1+wVxE/fiqeB0REiMhVeE?=
 =?us-ascii?Q?QL9D/yIA6r2WGwhOsgpym9v8ktgD2eEtNfdjiPXbtb24P6NoTdfnhTSJ/Kww?=
 =?us-ascii?Q?qsdOT8Z5GTt0mhEl44uMV25kmTk5XiQIcFZgrmWlbHthfofIr0ocCNBV1TJq?=
 =?us-ascii?Q?7wXe+0QUQIQjkzo1pCo76SPjA8Ir6WDJPxMImZARFmtALjPwVeu1ZE1Pmffx?=
 =?us-ascii?Q?b8lRQs7B9/KC58uDijyJc9kC/IRSbZL7aH+KOFTCDyHDvwu3qixZGoqJOCtg?=
 =?us-ascii?Q?sAL8AUgiNI4lhtnsSsPjeFbel2NDceU1EMtL15u0CqK48upWkejlkEzwJjMp?=
 =?us-ascii?Q?m/r4BH57vaTF8MwwU9nDGop9H/UH9fYvK6gpM2EyL3slZE9u2GYUCjxxAwOc?=
 =?us-ascii?Q?XH4KGRpJaSaEwk/lqoS1fGxq+uOH2vkDY7/zToNglP+nB30lKFboYo1Z/HnB?=
 =?us-ascii?Q?9KMos+ii6M5/Lq9AirmpmHPcrg+BW5J0qoTEHqXSdwKY6KfWc/5fq4DtVdmJ?=
 =?us-ascii?Q?VOWijrW117ZpwaAr2FP91lSLWKKD7gVrUTX2tVKA1/iXZLLmWPTbQ9opllIw?=
 =?us-ascii?Q?o/uzNBVANvB9g5jaVSeYISVGBye5NAvyyHac78l5a/Ux4XykOFT1Z2zbRibS?=
 =?us-ascii?Q?FfpVfPcD16oupwjThMXgwSQ2wJQBhaIdzGVqWBggYKrvjq3CYwU67J2jLDNF?=
 =?us-ascii?Q?1/PPPHhIztVAvwrw+E6ZiWhwEzLqXmmTb4E4KGByOMmHeFi1HBS6+MMyfqRJ?=
 =?us-ascii?Q?63iuIfuk6T2VLOaEFHPOKij43G7qZa100oY+WqRxn8m12n2z/lgDGN3Ny3BT?=
 =?us-ascii?Q?dw7bJBnWl/ywfOfZuWEuifNnDLhzct6QBjwBY6gX6bTa5M/yTrjgCeFfoRYR?=
 =?us-ascii?Q?7G6BFz0xoco9TEqpJxi9YMezBawfvLwGMzr/wVby1WLXKiRz23kWOXTj9muM?=
 =?us-ascii?Q?OFAm3FcBPYkD4GCR9XxCHHxzgAmwi53feqA2Jhrodu4ZkVJVhJ3UDIm4doTc?=
 =?us-ascii?Q?hkIscjbKsNc/ZRiiiIxPpcEFTTWJhmPytAfbT6Ah/atvie4FazYlN4gZ35iT?=
 =?us-ascii?Q?MgQTSxzAD+bHh2D0Vya/DW845RS0ETHH2bPksJpAlQcX+5m4IxGg34jkYOC2?=
 =?us-ascii?Q?0A=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b03203ca-e36d-4a47-e340-08da5dad26c5
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Jul 2022 11:05:48.9138 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a32uda1/ZLhn9a6acIefLc9M1JFEn6rt4N5RteE6MbcPh1JOTMLyxZQOi36E29nCQEiGRoeDB5xnjCHBcwznrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6064
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.883
 definitions=2022-07-04_09:2022-06-28,
 2022-07-04 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=936
 malwarescore=0 phishscore=0 adultscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2207040047
X-Proofpoint-GUID: r86g8EJBxx09DUPhf3vS8UNNm4K_PfGO
X-Proofpoint-ORIG-GUID: r86g8EJBxx09DUPhf3vS8UNNm4K_PfGO
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 04 Jul 2022 11:05:59 -0000

With gsub substitutions the offsets should be validated against the
the number of glyphs in a font face and the memory allocated for the gsub
substitution data.

Both the number of glyphs and the last address in the allocated data are
passed in to process_cursive(), where the number of glyphs validates the end
of the range.

Enabling memory allocation validation uses two macros, one to simply check the
address against the allocated space, and the other to check that the number of
items of a given size doesn't extend outside of the allocated space.

Fixes: CID 73770
Fixes: CID 314040

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
[Fixes issue in v1 where had declarations out of order]

 util/grub-mkfont.c | 62 +++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 53 insertions(+), 9 deletions(-)

diff --git a/util/grub-mkfont.c b/util/grub-mkfont.c
index d0e5ec564f03..90538788e0e9 100644
--- a/util/grub-mkfont.c
+++ b/util/grub-mkfont.c
@@ -67,6 +67,11 @@
 
 #define GRUB_FONT_RANGE_BLOCK		1024
 
+#define GSUB_PTR_VALID(x, end)	assert((grub_uint8_t*)(x) <= end)
+
+#define GSUB_ARRAY_SIZE_VALID(a, sz, end) \
+    assert((sz) >= 0 && ((sz) <= (end - (grub_uint8_t*)(a)) / sizeof(*(a))))
+
 struct grub_glyph_info
 {
   struct grub_glyph_info *next;
@@ -487,16 +492,22 @@ subst (const struct gsub_substitution *sub, grub_uint32_t glyph,
 static void
 process_cursive (struct gsub_feature *feature,
 		 struct gsub_lookup_list *lookups,
-		 grub_uint32_t feattag)
+		 grub_uint32_t feattag,
+		 grub_uint32_t num_glyphs,
+		 grub_uint8_t *gsub_end)
 {
   int j, k;
   int i;
+  int lookup_count = grub_be_to_cpu16 (feature->lookupcount);
   struct glyph_replace **target = NULL;
   struct gsub_substitution *sub;
 
-  for (j = 0; j < grub_be_to_cpu16 (feature->lookupcount); j++)
+  GSUB_ARRAY_SIZE_VALID(feature->lookupindices, lookup_count, gsub_end);
+
+  for (j = 0; j < lookup_count; j++)
     {
       int lookup_index = grub_be_to_cpu16 (feature->lookupindices[j]);
+      int sub_count;
       struct gsub_lookup *lookup;
       if (lookup_index >= grub_be_to_cpu16 (lookups->count))
 	{
@@ -538,7 +549,12 @@ process_cursive (struct gsub_feature *feature,
 	  target = &subst_medijoin;
 	  break;
 	}
-      for (k = 0; k < grub_be_to_cpu16 (lookup->subtablecount); k++)
+
+      sub_count = grub_be_to_cpu16 (lookup->subtablecount);
+
+      GSUB_ARRAY_SIZE_VALID(lookup->subtables, sub_count, gsub_end);
+
+      for (k = 0; k < sub_count; k++)
 	{
 	  sub = (struct gsub_substitution *)
 	    ((grub_uint8_t *) lookup + grub_be_to_cpu16 (lookup->subtables[k]));
@@ -559,18 +575,33 @@ process_cursive (struct gsub_feature *feature,
 	  if (covertype == GSUB_COVERAGE_LIST)
 	    {
 	      struct gsub_coverage_list *cover = coverage;
+	      int count = grub_be_to_cpu16 (cover->count);
 	      int l;
-	      for (l = 0; l < grub_be_to_cpu16 (cover->count); l++)
+
+	      GSUB_ARRAY_SIZE_VALID(cover->glyphs, count, gsub_end);
+
+	      for (l = 0; l < count; l++)
 		subst (sub, grub_be_to_cpu16 (cover->glyphs[l]), target, &i);
 	    }
 	  else if (covertype == GSUB_COVERAGE_RANGE)
 	    {
 	      struct gsub_coverage_ranges *cover = coverage;
+	      int count = grub_be_to_cpu16 (cover->count);
 	      int l, m;
-	      for (l = 0; l < grub_be_to_cpu16 (cover->count); l++)
-		for (m = grub_be_to_cpu16 (cover->ranges[l].start);
-		     m <= grub_be_to_cpu16 (cover->ranges[l].end); m++)
-		  subst (sub, m, target, &i);
+
+	      GSUB_ARRAY_SIZE_VALID(cover->ranges, count, gsub_end);
+
+	      for (l = 0; l < count; l++)
+		{
+		  grub_uint16_t start = grub_be_to_cpu16 (cover->ranges[l].start);
+		  grub_uint16_t end = grub_be_to_cpu16 (cover->ranges[l].end);
+
+		  if (start > end || end > num_glyphs) 
+		    grub_util_error ("%s", _("invalid font range"));
+
+		  for (m = start; m <= end; m++)
+		    subst (sub, m, target, &i);
+		}
 	    }
 	  else
 	    /* TRANSLATORS: most font transformations apply only to
@@ -589,6 +620,7 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
 {
   struct gsub_header *gsub = NULL;
   FT_ULong gsub_len = 0;
+  grub_uint8_t *gsub_end = NULL;
 
   if (!FT_Load_Sfnt_Table (face, TTAG_GSUB, 0, NULL, &gsub_len))
     {
@@ -600,6 +632,9 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
 	  gsub_len = 0;
 	}
     }
+
+  gsub_end = (grub_uint8_t *) gsub + gsub_len;
+
   if (gsub)
     {
       struct gsub_features *features
@@ -610,6 +645,11 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
 				       + grub_be_to_cpu16 (gsub->lookups_off));
       int i;
       int nfeatures = grub_be_to_cpu16 (features->count);
+
+      GSUB_PTR_VALID(features, gsub_end);
+      GSUB_PTR_VALID(lookups, gsub_end);
+      GSUB_ARRAY_SIZE_VALID(features->features, nfeatures, gsub_end);
+
       for (i = 0; i < nfeatures; i++)
 	{
 	  struct gsub_feature *feature = (struct gsub_feature *)
@@ -617,6 +657,9 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
 	     + grub_be_to_cpu16 (features->features[i].offset));
 	  grub_uint32_t feattag
 	    = grub_be_to_cpu32 (features->features[i].feature_tag);
+
+	  GSUB_PTR_VALID(feature, gsub_end);
+
 	  if (feature->params)
 	    fprintf (stderr,
 		     _("WARNING: unsupported font feature parameters: %x\n"),
@@ -636,7 +679,8 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
 	    case FEATURE_FINA:
 	    case FEATURE_INIT:
 	    case FEATURE_MEDI:
-	      process_cursive (feature, lookups, feattag);
+	      process_cursive (feature, lookups, feattag,
+			       face->num_glyphs, gsub_end);
 	      break;
 
 	    default:
-- 
2.31.1


