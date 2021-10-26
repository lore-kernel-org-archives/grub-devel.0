Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfGcD-0002mn-TM
	for mharc-grub-devel@gnu.org; Tue, 26 Oct 2021 03:11:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57222)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mfGc8-0002k9-Hl
 for grub-devel@gnu.org; Tue, 26 Oct 2021 03:11:16 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.111.102]:23505)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mfGc2-0008B4-9f
 for grub-devel@gnu.org; Tue, 26 Oct 2021 03:11:15 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1635232266;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=9vHybe7V54D+tj7fjSAvT0kEt5YIKAC9+wJoaXi91OM=;
 b=OBSeeKOIX7ULnoD2JoteqDBHd1J+iPPNjuOd2z3VjNiI+rdxpVmvjND8ZiNoFV86vQlh1G
 VJw1kov1FGvtVbWrsvUita0OQy5DgXHsPa4F9FY/yUook66kTaJ1ovxCkXJXhovJGPDTkh
 PikG/3dLn3fFe6wvYDBkVeAMtoteQms=
Received: from EUR03-VE1-obe.outbound.protection.outlook.com
 (mail-ve1eur03lp2054.outbound.protection.outlook.com [104.47.9.54]) (Using
 TLS) by relay.mimecast.com with ESMTP id
 de-mta-36-3Fi5KBfEP0qmQoZ2Fyhxwg-1; Tue, 26 Oct 2021 09:11:05 +0200
X-MC-Unique: 3Fi5KBfEP0qmQoZ2Fyhxwg-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=mqpsxyOjciViudvbFizS1W6acWqV1eAFZF/yJ9f2+6SRFilYlThxPaX2DGEzSH3qyZOKgzKBKD/vP6tLl8Do7JlAeRdAKCklsks8v+vrnjawrVYlcEoVMNLKDqWS1E8zBX5YlOIAOOjnA2oEL7oKbUwR12crr4tA+zhZWgEvPPol0Q3q/240kq4yaISb7U2r/YGRb3ZCd9gEBv0m51eHJlYppnrgT19m9IsxK4WxpqeKKnJbFPwVIG0dbvxMR64QA2ZfzVlsTAeKqcq5PQ8nWbFnor1Km5FSTLPyhCx2twrD4M+GARmsdoW32Tw4115iSg1PfsqE+AsDcqYJS20nWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SFDS3Ir38OYdOthtyDHx66bML8a3RhHJx0zN1dnFDv8=;
 b=N3ciGRgUpT7c3nZIzYTDWblg8axiDtI5jCoAM3Gm5iFE6bHCvR+tbjr+kO/qzy94XwNe7orbtCNDFXzOVu0lzi3nV3jcLryK9kPnP406yWEeQshGEgADzYnqPAQegFos+O8+xoUAtLyir7sCfr6MFCNlbmvU0QN7zIb3km0eizioK1ldH9X9YBVUt3L4p1Rjgf5lftaflafeslWxIoZYZO3EBWotYehURhZEokTRgpm7rSVZtOefAAqLYpCgSRlVXYRMoUPJR1uMndKhW3wg6iciLypL5V9xt1gXpPsA1seby8D5iywRj8b0eGdUoV3OK3UffhpQnLmHFxkXx4MnoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com (2603:10a6:10:2df::21)
 by DU2PR04MB8933.eurprd04.prod.outlook.com (2603:10a6:10:2e0::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4628.18; Tue, 26 Oct
 2021 07:11:04 +0000
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::7c78:3729:f82b:6802]) by DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::7c78:3729:f82b:6802%8]) with mapi id 15.20.4628.020; Tue, 26 Oct 2021
 07:11:04 +0000
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] Filter out POSIX locale for translation
Date: Tue, 26 Oct 2021 15:11:00 +0800
Message-ID: <20211026071100.29357-1-mchang@suse.com>
X-Mailer: git-send-email 2.31.1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: AM6P191CA0058.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:7f::35) To DU2PR04MB8648.eurprd04.prod.outlook.com
 (2603:10a6:10:2df::21)
MIME-Version: 1.0
Received: from localhost (2001:b011:30d0:1f66:6600:6aff:fe77:a7be) by
 AM6P191CA0058.EURP191.PROD.OUTLOOK.COM (2603:10a6:209:7f::35) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4628.18 via Frontend Transport; Tue, 26 Oct 2021 07:11:03 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 9f48492d-a4c1-450c-f045-08d9984fc5e2
X-MS-TrafficTypeDiagnostic: DU2PR04MB8933:
X-Microsoft-Antispam-PRVS: <DU2PR04MB893378716C87D3595243A00EAB849@DU2PR04MB8933.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7691;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: BVdRSEshIMbmR8HlANHJi4ao90d+3FxeODp1n/v5/lNuM9BE2IhAli+na/c2mZEjC9B0KCK3iKsAI8LpFkVLm9jCa2ajMO6JNtOAlFToPClFkNJbfgF9FfH0fPCYBOumSJZGQirhRE8+THC6fpTqL1byLYSBjkgxvGjPGZDkSfrIhkPGI2zybnWpjuObJfWwpziwvOUy8hXPacrK+XTMHnZ8k4Qdt1ucEZ/T/145U90GUWqjBum9xHJDQL99XAYy93OQL0teE1ZcLFzqeWCXRSteoBgd9b/j5+n0S7ZfjBXLJetNqa+K9YkbDbMMFJe9tJPKvSt5fu3qxiRF6k2NN4GNjeU6Tgb0vsUB+WmA7nqAFz4UAvCPFvxTGnmE0Wcrhwqdz0ew/Yqbbu9pnd6UzHaQdEikrBMsqvcI+5X8hvKWC2noY5FyJZ6rTnDDXis1NFfJSd/DV2xp10dZK5sK7HHV2mQgHp/oqpITQv+DS1Vmc9dHaXYH9pMDQ6o2QI2bwhKW1nPbeMV1UIMc17IPRZ5fSAphmSeQ8eBFy9vNMgwcJRKXuxTNE/7zsWyhOFzhlYSFx+zAOuHjCtxMRWTifHSgGvCq966f7Je4nhsxPp78d24XZWzpoUhJYCgb8W2BblUSjnF89URT0oWp8T5Mgg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB8648.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(2906002)(83380400001)(5660300002)(6916009)(86362001)(8676002)(316002)(508600001)(4744005)(186003)(2616005)(66476007)(66946007)(6496006)(38100700002)(6486002)(36756003)(66556008)(8936002)(1076003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NZQD3iM9SJVYVb0exvwUaBzaTPR9HDGxx5LHjvprb9zgO1f5/G3atCq4Q7q9?=
 =?us-ascii?Q?Lr62CFwNU5nZy16EVM3tKgCaCVGwdk+9i/H+lT+y2qCQEiC6rVx7amPl5EZu?=
 =?us-ascii?Q?s8kHCS6yyzhmqgeLi/uFs7tL4PgkjNOxCfmabnTP6NrSA895vFRkoGJFOvCM?=
 =?us-ascii?Q?dVlCquRpVrm38AQ7ZKtQZ69yC6ahT/pKj213wjlQIYKxQbCZ04S6bce+RhCq?=
 =?us-ascii?Q?d5nxfHeOBFa+c5+dVn383k2VLHUa4gzg1xOYHZZqPdihCS+T5V1SniH+ci2H?=
 =?us-ascii?Q?qUFD2XUlErjpqwtpycSynuEAQwaMcDfwMSygwBjILAuT4Wt6kW57WyQpevZ0?=
 =?us-ascii?Q?Ylnlw4PnZNAIwC8o6c2WL5Y69iQboYLWuQUas76VTMFmae2graDv7S1f+v22?=
 =?us-ascii?Q?mv1l9LZJ7AgWdG2Rffi4ttVVCZ/ZEuF42oaNKOb262qSIe6AKYScPe2dkE1C?=
 =?us-ascii?Q?+2PEA43kgf7tQdw5eNw+bpNp3o/d6VOwk0kTf2AdxWehgw8K6Tkc4cpoFG59?=
 =?us-ascii?Q?VtgKCRmfykH2bIvka3fE5JoZdDCZbD8pLDK+2JwxcjSHCzVw3Kwrr3auRkBT?=
 =?us-ascii?Q?kwhVYxo5TUIwDfxNx5TL6LrEm4yxgnGxIE5uJhUV9sng4bHF6yR3EDRHueLq?=
 =?us-ascii?Q?qN2EzalNYYkVggm14EnFiVo6/zsWrOr4zpPQjfJaVje4nYfJyiWCbGUHaslR?=
 =?us-ascii?Q?ArRgFQXDxcRfoH+kRfodID8fXLBpZd3lET2LNq+zAMz3x8bYvR2lzOrZIZO/?=
 =?us-ascii?Q?7JpfmKB5fikZ96vFPXijjqE0CcX07HKGKxfni5OJ+SSPyzrXTirSkUOs1QSg?=
 =?us-ascii?Q?UfeVtGMbHcwf037KiZRKlf+Cwn1sws3Ot6pD0+0L02/I6ukUi2QK4FQBgDnK?=
 =?us-ascii?Q?/9K9NS2/5bgz7K8IxLGfCxiVzOlKOpBcBYtli2ncGh+7CG3te0la+pv1LMUU?=
 =?us-ascii?Q?PeCtST1FILO4wn7CbJM4qaaZO9m+WSEGtxDSs2lXeVZcDkSdNPx9QWZMEoeG?=
 =?us-ascii?Q?L/Tr8bwP/xnt+daiW7Cy4VEteAeHFrt0UPhkbbO3HTfV0tzgZxW2GpY+Uowu?=
 =?us-ascii?Q?yy5Wbt4HTOhnSz1fmcPmL07182ZPMnr2ZLQQnXqonXJAwOleMFVOXesE7Xj5?=
 =?us-ascii?Q?7opNrYMXkIAFZmCVdfe3XUU1CwqR2IYARj8gyx1/vjQRKfVFujACCxEsxb80?=
 =?us-ascii?Q?1pj5WFjKLFAz3pVZDiRABKMZDqobQSSJ/fogpgRx0DuSDk/t4bj6JNQNIqgr?=
 =?us-ascii?Q?OP9Y3RruYqMZWHPwCTP4cJNgRE4dJJ7Kc9cGFQutSeZ8bQgIL6Ed+XODApWV?=
 =?us-ascii?Q?nuiPmkyZJKgA4Gz4aekt7udG5EBEAJycJ7AaI/85Z/JLtze6LEQSfrH1e8x6?=
 =?us-ascii?Q?iXnpjORK2uGmUYTTzAVOouW1awUbuJbYHGoCvLT+sHzI1ztcprMryG1UMAWa?=
 =?us-ascii?Q?PPSW/EzAS3EJMRh7++KzbYWnHB9BBu4ZT5ZzdOv4yY+RYR7IiDGxcG0j+kbR?=
 =?us-ascii?Q?sdiTlqDMVjqVr4iaEy2uSS76wFywJCwm7JqxOl4i1lfL5am4CvggOkrV/Y+x?=
 =?us-ascii?Q?VX7jxB7yQTEQZHo/P6rs5pHsJvT33OgUH/uEPCW4ae+QMto6HdrN+LpXupqT?=
 =?us-ascii?Q?qPnsMI/Ize3GfpO4V2TS6Ws=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f48492d-a4c1-450c-f045-08d9984fc5e2
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB8648.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Oct 2021 07:11:04.0613 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xBze/17Q9fZ5JZyBdOUT1xjgESBmNWhW+RADFHUohC4K2/c7GipIAeK9Wi+dG92V
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8933
Received-SPF: pass client-ip=194.104.111.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 26 Oct 2021 07:11:17 -0000

The POSIX locale is default or native operating system's locale
identical to the C locale, so no translation to human speaking languages
provided.

For this reason we should filter out LANG=3DPOSIX as well as LANG=3DC upon
generating grub.cfg to avoid looking up for it's gettext's message
catalogs that will consequently result in the unpleasant message.

error: file `/boot/grub/locale/POSIX.gmo' not found

Signed-off-by: Michael Chang <mchang@suse.com>
---
 util/grub.d/00_header.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub.d/00_header.in b/util/grub.d/00_header.in
index 93a90233e..f74c2a4c6 100644
--- a/util/grub.d/00_header.in
+++ b/util/grub.d/00_header.in
@@ -191,7 +191,7 @@ EOF
 EOF
=20
 # Gettext variables and module
-if [ "x${LANG}" !=3D "xC" ] &&  [ "x${LANG}" !=3D "x" ]; then
+if [ "x${LANG}" !=3D "xC" ] && [ "x${LANG}" !=3D "xPOSIX" ] && [ "x${LANG}=
" !=3D "x" ]; then
   cat << EOF
   set locale_dir=3D\$prefix/locale
   set lang=3D${grub_lang}
--=20
2.31.1


