Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 69956C54E5D
	for <grub-devel@archiver.kernel.org>; Thu, 14 Mar 2024 09:00:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkgwt-0006t9-76; Thu, 14 Mar 2024 05:00:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simon.rowe@nutanix.com>)
 id 1rkgwr-0006sg-6Z
 for grub-devel@gnu.org; Thu, 14 Mar 2024 05:00:25 -0400
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simon.rowe@nutanix.com>)
 id 1rkgwn-00044Q-Cs
 for grub-devel@gnu.org; Thu, 14 Mar 2024 05:00:24 -0400
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.17.1.24/8.17.1.24) with ESMTP id
 42E8LoC1002631; Thu, 14 Mar 2024 02:00:16 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 from:to:cc:subject:date:message-id:references:in-reply-to
 :content-type:mime-version; s=proofpoint20171006; bh=h4eEJX8EJ51
 /GSJivN0kloa9jUyin6mbea6WO4aK67I=; b=Q2x263S7NaEgiXFMONQTSYb5zXR
 wLp0/ezR/VCY+liOWSDJOmiOq9MObfQGcOl7rRUt6gM6mB/xreYEKLx+Q0uIX8GN
 8kK+vxgObZlk54LASfc+8xsQn0vHefXFN5Sv6rj5PlGJn42vT9BYIj56iOOsHVhQ
 0idFaOhnrf65rQESjrOl3y9hdA6cI/DFpBenvmO3HRfIsZWxjA8pIWlZI3SK01QO
 PdDuN6tak/97Pm00MLA+JKgvlU/NMOUMvtOdiy+ju4y9AK/yl9NkXIISENxHIaYD
 gDXFAVDDj96C3vyGSn7z9Cfjb1PltSS2xy1FGdAKAmVHhUzmJf5aKR0WABQ==
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2041.outbound.protection.outlook.com [104.47.66.41])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 3wrmj9ty02-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 14 Mar 2024 02:00:15 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=R0L1peAFxHuSlSFgyZ6rZ+pt/6ZVO+MG5s9eOdfmZcUZI/m6r+0uaGh4qekANYYq7/6kOQ6JDYA6zTvEsnPNeqacgGmx3UpNbm64Sdor8p5xjhatwe8HYuMFSW+QI60zuR/+XNPNIZSOVoN7cIlG8wM/Rs8P4QEfGQipV3ILk9snfZi+7uotD28KCaB/vZiir4mvVn1mI8FuRf0MhjCtiioBmKJg1ow43GBTmtIlVkdSPzFdIDnOHQfLjPH+m/ztoD7jml65+mNvdUoDfY4iXmOAfbBlDADswOfE5SoEOG4y1AEbKdX2fpH9SLC81iQkKu8z1zAZjiRmppUE7NDRmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h4eEJX8EJ51/GSJivN0kloa9jUyin6mbea6WO4aK67I=;
 b=JV0yj1DG6KnFeYPYkTz7O3hI8nh002Dpatfewx9jZ+Lr00C4qqZOhwjeroHEgrwVQ5ze7TUu1x0UmsK4b0jHu9BdHGuldubDRjz05kAa65QJk5ww80oPJZokBnSwwjmDWKk53AUA9cobGFzm6pwbxD6+LZO6E4w5Y4wMktOWr6yRbr7kphm9v2UxshcSYfShJrIc5WQosTjvaFk9pPcyd4OBzHrX3RuhT/eIh1TpL388Dnlpdzpz/XpscEYsB+kfSH+weMItDsBmAeejIR3TUDdMay/wxWHQ6zzv44/F1wp9gnb7sbu6d2Aw1d1R7BIj8v+U2QVEk64HvOE4BmbZcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h4eEJX8EJ51/GSJivN0kloa9jUyin6mbea6WO4aK67I=;
 b=K1ScQpt6hcUfo3wsBTSwVoaLgM81b4UI3VuvL7J57AVPRVDcntbGg2xvjVa5Kk4dB73SUh7aQ1bC5lCWOotewCw95BW1Q2JGQVlZ40AeP68gUfZcUbgemMPCFLM0cxyyz4w2U9bh0PeZ/d+GJWdnzQ0Bg+YlxDaki/VahTDE58PyfCVNt61njotXY4y9jD9xBlaPvzUe5seqphnxeuyHLUMtFTga2QYlrylcylmjkSUQsw+I4Y+FUCAUvOxzS/v5As0VWJd5NFPGbmy0S27q6WeaU/dQio0uoFb3SplaPlNblnlTpFh3ih7WtH3Mx5xS7NMppPIxh2tSy/D9yIgi7Q==
Received: from DM8PR02MB8121.namprd02.prod.outlook.com (2603:10b6:8:1a::12) by
 LV8PR02MB10287.namprd02.prod.outlook.com (2603:10b6:408:1fa::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7386.21; Thu, 14 Mar
 2024 09:00:13 +0000
Received: from DM8PR02MB8121.namprd02.prod.outlook.com
 ([fe80::2a41:7c5e:a9c8:4f97]) by DM8PR02MB8121.namprd02.prod.outlook.com
 ([fe80::2a41:7c5e:a9c8:4f97%4]) with mapi id 15.20.7362.035; Thu, 14 Mar 2024
 09:00:13 +0000
From: Simon Rowe <simon.rowe@nutanix.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
CC: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] Support dropin files for Linux kernel parameters
Thread-Topic: [PATCH] Support dropin files for Linux kernel parameters
Thread-Index: AQHaa+9EFzijWET9zk2zsKy8JCS3xbE3BAXB
Date: Thu, 14 Mar 2024 09:00:12 +0000
Message-ID: <DM8PR02MB8121015528017D57F80010E493292@DM8PR02MB8121.namprd02.prod.outlook.com>
References: <20240301154350.149056-1-simon.rowe@nutanix.com>
In-Reply-To: <20240301154350.149056-1-simon.rowe@nutanix.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM8PR02MB8121:EE_|LV8PR02MB10287:EE_
x-ms-office365-filtering-correlation-id: 76fa0453-5e6b-41fe-424f-08dc440528ce
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: RkGBDdVo7sz9ndOQdBWVg4cXQkCxF23RUULWYKp+OajTrAXeJ2ka92eNX+tF5UgR2OgQdPSxGMcVKQqPI+0Y6A8vjc+9tuK4Pg2DKnbVgalx9SuCWbNuGxUh5b96CdFi/yGjlUma9GBaYxCzT/xDG5bTFDtcl5cUUwJympcBWCdzXjKN/06Dqdp0KI70jZ106Ls5IGpRRTgXbcJiuzYGj/O64dQQQl6gQ9GIaFdi9Z9hX5s2UP2FouD6ky+MZzcH//FxRLMuGkhIxBPn1S2BLllCUAShgQqy6JVm2hu+yzFdetsmDcg4cH7nbDawMuByl38zT0U6LINLj0701W2RZpzWmaVRyyVQUAmBcCyHZLbVmNJUk08qKMrqQhiuACxmG9/vSh8KL4ALRd6VkMcoV/eYP3iwbb1+yJ4g5Su9R8N7iavWiuXabMu11nhMp6ClrB8fj2T/29Snq5u4T/B6IfNdWzNgKyWsfYseaTyTW1hb6ihWjvZ3eIrUOG2Xh0vbr/dtyXWGVP1Mz+6LDvfppkKuuixY5ylpOTX86S0s0gMVmoyBk8ivKAriu8jWPwuqYgqUSsjyZHSxoTNiVp5lUZRMhibwUqxEcMWWd2ROzGJ+QAfYMpndlrI+DahFwiY7aNC/aBDjI40DIRZdaUWgz+S/nmHnt7eX2BElmdW6isp8joKbhjHW5/kfSL6iUkU3Hd9i/wuxkMInZaf23sj7F/uHI+r3OxXD8x2R8w9yISM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM8PR02MB8121.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376005)(1800799015)(38070700009); DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?95Y+J8NHny70fv/1Dtm1xeHtKEzGnkK/DK33hr4fENHnNEdc4puMUlHOFV8E?=
 =?us-ascii?Q?B9lTzfvSr+OVkxuIEQlPH5zJfwOkn2PMFe9gNNB2wlNcuClfYgmua0fm8UwI?=
 =?us-ascii?Q?B+wV8nglaawcWVyCP1/jdV3L0fXXeNu+jqAGWAiUdWqFIFVxkCdQcQBHxol3?=
 =?us-ascii?Q?nvJTMSWI2FKg8jGv5Ja3FNPSNAdS6zSO2+VRLZOwLjlkkbQUJk4NieY6QBDg?=
 =?us-ascii?Q?xKgjAJWUjiQocARh35IOZs/Q/RWxz/DL45mVsxT+Bdj6l06sZM6Aouag4v7X?=
 =?us-ascii?Q?gq2fooEHxqim4t2L2RVTJNeBlh+iLfOnM13mf7756Iz/ysL4OZBaQJl9QwKO?=
 =?us-ascii?Q?WhxccVHE18wf1NmBWuKOAyvMwLbpLiWi7rH/6mQQr2kfqsX0bUhMcgRJYq/u?=
 =?us-ascii?Q?1ZrKIlYCe4d6MQ3yn4T9lsK6RIJVKVWZAPxUl56EDkxly7+LhM+FLr1yoA4c?=
 =?us-ascii?Q?PpqCrSkTVz1XZVq8YXU8Y+H2kNciLv7fEKHWlZl9IQodhl2EmN/PSUqN50RX?=
 =?us-ascii?Q?6wIQscTaQsA7BT2d8zemmm2phUqp41/vOPkbyfj/KA2Z2k4tUC4CNPSHCVhL?=
 =?us-ascii?Q?3BLW2ZYWzmxKXB1h/bpg3h+Vcah+/A9CiluAruwFH4wWb2Yj/jsEeSXxdCrQ?=
 =?us-ascii?Q?sbOQIpq0La4M2e0Bkk/6VTcqDbKg3oICawFLj7y2zKvuadYsrgOXV3ylcWzj?=
 =?us-ascii?Q?Vn27jWktUVRMCbnIs6qcO5+agAbUQ+/AoDXkjfkWhN1j5e3bN/Cx74jePA7D?=
 =?us-ascii?Q?HvYbDL1KT+VxS3GpdSuSnMFnhcY3LqOaB0doHRF2dmk8EePPLokdaOk1OGCp?=
 =?us-ascii?Q?DLH8eg/kzD+nrAla2onKoshWm2u4BAtRJv92AcGNvff+mjuy4SueKPy7nPpQ?=
 =?us-ascii?Q?RSPZ8EmvY9qMqfrHbGMXSeyJ8XOfNYSAAbah6USfAwbPeuyAAHkUMpqVRTQI?=
 =?us-ascii?Q?7PWmwaap7F3FgHWMuV68iuLHEOFC0E0XNhs2sq8H/RmZLyVIyZLEGvHC/xY6?=
 =?us-ascii?Q?/1kp74XE6Up1opYI+EQQ1y/5IO4217Ttpsi7Y/sB8Rh63NZhHSFknlb03V7M?=
 =?us-ascii?Q?jAXu0GVkl0nSvrrm1cydjTqf7pq+wAUhTBUwcD2ZJ2fcM6DHqgkvgvf4ijog?=
 =?us-ascii?Q?Jsv935o8R3um1g9cfb8mGFXuSwSlrn1V3hQEwBtG5bReTTA6L6nkElWV5FDG?=
 =?us-ascii?Q?vENuIE/WEzO6iuepM34oeVxN1gbbbWretviGSlLHMcjI23wwbLfREKy9ZuD6?=
 =?us-ascii?Q?cheafIdYWMz2tAYawQ33pJ+/uJ0DnGfmvEbCb42XywRPpMcgSwCfMrz3Tq+a?=
 =?us-ascii?Q?FHMEC4fofNddGSNdb/KPvfNz0T1AibqMTVhrT7GNWrNC90ORik7K9MtDRNsF?=
 =?us-ascii?Q?nwe+AUcElQ+v3wmR+y5nvn9at5nCH5ydYfVWbaJ71zz1A7ENk0/pvFlCZB8l?=
 =?us-ascii?Q?RNm/PRVz1XbfS9ilbuuYn4dtEcrTJzzvSC80rP3wWlOPY3hZ9paBliM1aIOl?=
 =?us-ascii?Q?lP7aaAjMoDd4/WGs8cCYTvIDUitVdPB7dvVaZwV/kb89Vf0IL6+ixIllA2zA?=
 =?us-ascii?Q?S3DPneO1iawMfcWdThBs6UUNRIWHDQtY4rGRnjVDO9TRxscXVgsPyeVYd32R?=
 =?us-ascii?Q?9w=3D=3D?=
MIME-Version: 1.0
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM8PR02MB8121.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76fa0453-5e6b-41fe-424f-08dc440528ce
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Mar 2024 09:00:12.9271 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DMo/H9GM0W2njojgHlWkQBTKlHqQU4BbE9rHkyzWlZ8LyVP4RYeJ2XD7s+gguEwCZZigKce6ci3wxNWqd1oG5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR02MB10287
X-Proofpoint-GUID: mLGNzRW4x1_HoIanWnb1Y-D0Lv15oOm4
X-Proofpoint-ORIG-GUID: mLGNzRW4x1_HoIanWnb1Y-D0Lv15oOm4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-03-14_07,2024-03-13_01,2023-05-22_02
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=simon.rowe@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.971,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============4328759441398440624=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4328759441398440624==
Content-Language: en-GB
Content-Type: multipart/alternative;
	boundary="_000_DM8PR02MB8121015528017D57F80010E493292DM8PR02MB8121namp_"

--_000_DM8PR02MB8121015528017D57F80010E493292DM8PR02MB8121namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Ping?

On 01/03/2024, 15:43, "Simon Rowe" <simon.rowe@nutanix.com> wrote:

Kernel parameters actually cover a range of purposes, including
userspace like systemd. They also need setting for a variety of
reasons:

  * as distro defaults
  * to provide configuration for a package
  * for an admin to set desired behaviour

Having these all combined in a single line (like GRUB_CMDLINE_LINUX)
is unwieldy, it is hard to make changes without impacting another
usecase.

Add optional support for dropin files in the directories:

  * /usr/lib/kernel.d/
  * /etc/kernel.d/

where the contents of each file with the '.conf' suffix is evaluated
(excluding comments) and appended to any other kernel parameters
defined via GRUB_CMDLINE_LINUX etc. Files in /etc/kernel.d/ completely
replace those of the same name in /usr/lib/kernel.d/. This allows a
distro or installer to set parameters but then for an admin to
override them.

Signed-off-by: Simon Rowe <simon.rowe@nutanix.com>
---
 util/grub-mkconfig_lib.in   | 18 ++++++++++++++++++
 util/grub.d/10_linux.in     |  8 +++++---
 util/grub.d/20_linux_xen.in |  8 +++++---
 3 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
index 08953287c..7aaa747f1 100644
--- a/util/grub-mkconfig_lib.in
+++ b/util/grub-mkconfig_lib.in
@@ -348,3 +348,21 @@ grub_add_tab () {
   sed -e "s/^/$grub_tab/"
 }

+kernel_params_from_files () {
+  # Read Linux kernel parameters from dropin files.
+
+  file_bases=3D""
+
+  for f in /etc/kernel.d/*.conf /usr/lib/kernel.d/*.conf; do
+    [ -r $f ] || continue
+    file_bases=3D"$file_bases $(basename $f)"
+  done
+
+  for b in $(echo $file_bases | tr ' ' '\n' | sort -u); do
+    if [ -r /etc/kernel.d/$b ]; then
+      grep -v '^#' /etc/kernel.d/$b | tr '\n' ' '
+    elif [ -r /usr/lib/kernel.d/$b ]; then
+      grep -v '^#' /usr/lib/kernel.d/$b | tr '\n' ' '
+    fi
+  done
+}
diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
index cc393be7e..fba3775f9 100644
--- a/util/grub.d/10_linux.in
+++ b/util/grub.d/10_linux.in
@@ -275,6 +275,8 @@ for linux in ${reverse_sorted_list}; do
     fi
   fi

+  extra_kernel_params=3D$(kernel_params_from_files)
+
   # The GRUB_DISABLE_SUBMENU option used to be different than others since=
 it was
   # mentioned in the documentation that has to be set to 'y' instead of 't=
rue' to
   # enable it. This caused a lot of confusion to users that set the option=
 to 'y',
@@ -285,7 +287,7 @@ for linux in ${reverse_sorted_list}; do

   if [ "x$is_top_level" =3D xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" !=3D x=
true ]; then
     linux_entry "${OS}" "${version}" simple \
-    "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}"
+    "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT} ${extra_kernel_pa=
rams}"

     submenu_indentation=3D"$grub_tab"

@@ -298,10 +300,10 @@ for linux in ${reverse_sorted_list}; do
   fi

   linux_entry "${OS}" "${version}" advanced \
-              "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}"
+              "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT} ${extra=
_kernel_params}"
   if [ "x${GRUB_DISABLE_RECOVERY}" !=3D "xtrue" ]; then
     linux_entry "${OS}" "${version}" recovery \
-                "${GRUB_CMDLINE_LINUX_RECOVERY} ${GRUB_CMDLINE_LINUX}"
+                "${GRUB_CMDLINE_LINUX_RECOVERY} ${GRUB_CMDLINE_LINUX} ${ex=
tra_kernel_params}"
   fi
 done

diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
index 94dd8be13..089f6de43 100644
--- a/util/grub.d/20_linux_xen.in
+++ b/util/grub.d/20_linux_xen.in
@@ -336,6 +336,8 @@ for current_xen in ${reverse_sorted_xen_list}; do
             fi
         fi

+       extra_kernel_params=3D$(kernel_params_from_files)
+
         # The GRUB_DISABLE_SUBMENU option used to be different than others=
 since it was
         # mentioned in the documentation that has to be set to 'y' instead=
 of 'true' to
         # enable it. This caused a lot of confusion to users that set the =
option to 'y',
@@ -346,7 +348,7 @@ for current_xen in ${reverse_sorted_xen_list}; do

         if [ "x$is_top_level" =3D xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" =
!=3D xtrue ]; then
             linux_entry "${OS}" "${version}" "${xen_version}" simple \
-               "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}" "${GR=
UB_CMDLINE_XEN} ${GRUB_CMDLINE_XEN_DEFAULT}"
+               "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}" "${GR=
UB_CMDLINE_XEN} ${GRUB_CMDLINE_XEN_DEFAULT} ${extra_kernel_params}"

             submenu_indentation=3D"$grub_tab$grub_tab"

@@ -360,10 +362,10 @@ for current_xen in ${reverse_sorted_xen_list}; do
         fi

         linux_entry "${OS}" "${version}" "${xen_version}" advanced \
-           "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}" "${GRUB_C=
MDLINE_XEN} ${GRUB_CMDLINE_XEN_DEFAULT}"
+           "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}" "${GRUB_C=
MDLINE_XEN} ${GRUB_CMDLINE_XEN_DEFAULT} ${extra_kernel_params}"
         if [ "x${GRUB_DISABLE_RECOVERY}" !=3D "xtrue" ]; then
             linux_entry "${OS}" "${version}" "${xen_version}" recovery \
-               "${GRUB_CMDLINE_LINUX_RECOVERY} ${GRUB_CMDLINE_LINUX}" "${G=
RUB_CMDLINE_XEN}"
+               "${GRUB_CMDLINE_LINUX_RECOVERY} ${GRUB_CMDLINE_LINUX}" "${G=
RUB_CMDLINE_XEN} ${extra_kernel_params}"
         fi
     done
     if [ x"$is_top_level" !=3D xtrue ]; then
--
2.22.3

--_000_DM8PR02MB8121015528017D57F80010E493292DM8PR02MB8121namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:o=3D"urn:schemas-microsoft-com:office:office" xmlns:w=3D"urn:sc=
hemas-microsoft-com:office:word" xmlns:m=3D"http://schemas.microsoft.com/of=
fice/2004/12/omml" xmlns=3D"http://www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Aptos;
	panose-1:2 11 0 4 2 2 2 2 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	font-size:12.0pt;
	font-family:"Aptos",sans-serif;}
span.EmailStyle19
	{mso-style-type:personal-reply;
	font-family:"Aptos",sans-serif;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;
	mso-ligatures:none;}
@page WordSection1
	{size:612.0pt 792.0pt;
	margin:72.0pt 72.0pt 72.0pt 72.0pt;}
div.WordSection1
	{page:WordSection1;}
--></style>
</head>
<body lang=3D"EN-GB" link=3D"#467886" vlink=3D"#96607D" style=3D"word-wrap:=
break-word">
<div class=3D"WordSection1">
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;mso-fareast-language=
:EN-US">Ping?<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;mso-fareast-language=
:EN-US"><o:p>&nbsp;</o:p></span></p>
<div id=3D"mail-editor-reference-message-container">
<div>
<div>
<p class=3D"MsoNormal">On 01/03/2024, 15:43, &quot;Simon Rowe&quot; &lt;sim=
on.rowe@nutanix.com&gt; wrote:<o:p></o:p></p>
</div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt"><o:p>&nbsp;</o:p></=
span></p>
<div>
<p class=3D"MsoNormal" style=3D"margin-bottom:12.0pt"><span style=3D"font-s=
ize:11.0pt">Kernel parameters actually cover a range of purposes, including=
<br>
userspace like systemd. They also need setting for a variety of<br>
reasons:<br>
<br>
&nbsp; * as distro defaults<br>
&nbsp; * to provide configuration for a package<br>
&nbsp; * for an admin to set desired behaviour<br>
<br>
Having these all combined in a single line (like GRUB_CMDLINE_LINUX)<br>
is unwieldy, it is hard to make changes without impacting another<br>
usecase.<br>
<br>
Add optional support for dropin files in the directories:<br>
<br>
&nbsp; * /usr/lib/kernel.d/<br>
&nbsp; * /etc/kernel.d/<br>
<br>
where the contents of each file with the '.conf' suffix is evaluated<br>
(excluding comments) and appended to any other kernel parameters<br>
defined via GRUB_CMDLINE_LINUX etc. Files in /etc/kernel.d/ completely<br>
replace those of the same name in /usr/lib/kernel.d/. This allows a<br>
distro or installer to set parameters but then for an admin to<br>
override them.<br>
<br>
Signed-off-by: Simon Rowe &lt;simon.rowe@nutanix.com&gt;<br>
---<br>
&nbsp;util/grub-mkconfig_lib.in&nbsp;&nbsp; | 18 ++++++++++++++++++<br>
&nbsp;util/grub.d/10_linux.in&nbsp;&nbsp;&nbsp;&nbsp; |&nbsp; 8 +++++---<br=
>
&nbsp;util/grub.d/20_linux_xen.in |&nbsp; 8 +++++---<br>
&nbsp;3 files changed, 28 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in<br>
index 08953287c..7aaa747f1 100644<br>
--- a/util/grub-mkconfig_lib.in<br>
+++ b/util/grub-mkconfig_lib.in<br>
@@ -348,3 +348,21 @@ grub_add_tab () {<br>
&nbsp;&nbsp; sed -e &quot;s/^/$grub_tab/&quot;<br>
&nbsp;}<br>
&nbsp;<br>
+kernel_params_from_files () {<br>
+&nbsp; # Read Linux kernel parameters from dropin files.<br>
+<br>
+&nbsp; file_bases=3D&quot;&quot;<br>
+<br>
+&nbsp; for f in /etc/kernel.d/*.conf /usr/lib/kernel.d/*.conf; do<br>
+&nbsp;&nbsp;&nbsp; [ -r $f ] || continue<br>
+&nbsp;&nbsp;&nbsp; file_bases=3D&quot;$file_bases $(basename $f)&quot;<br>
+&nbsp; done<br>
+<br>
+&nbsp; for b in $(echo $file_bases | tr ' ' '\n' | sort -u); do<br>
+&nbsp;&nbsp;&nbsp; if [ -r /etc/kernel.d/$b ]; then<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grep -v '^#' /etc/kernel.d/$b | tr '\n' ' '=
<br>
+&nbsp;&nbsp;&nbsp; elif [ -r /usr/lib/kernel.d/$b ]; then<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grep -v '^#' /usr/lib/kernel.d/$b | tr '\n'=
 ' '<br>
+&nbsp;&nbsp;&nbsp; fi<br>
+&nbsp; done<br>
+}<br>
diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in<br>
index cc393be7e..fba3775f9 100644<br>
--- a/util/grub.d/10_linux.in<br>
+++ b/util/grub.d/10_linux.in<br>
@@ -275,6 +275,8 @@ for linux in ${reverse_sorted_list}; do<br>
&nbsp;&nbsp;&nbsp;&nbsp; fi<br>
&nbsp;&nbsp; fi<br>
&nbsp;<br>
+&nbsp; extra_kernel_params=3D$(kernel_params_from_files)<br>
+<br>
&nbsp;&nbsp; # The GRUB_DISABLE_SUBMENU option used to be different than ot=
hers since it was<br>
&nbsp;&nbsp; # mentioned in the documentation that has to be set to 'y' ins=
tead of 'true' to<br>
&nbsp;&nbsp; # enable it. This caused a lot of confusion to users that set =
the option to 'y',<br>
@@ -285,7 +287,7 @@ for linux in ${reverse_sorted_list}; do<br>
&nbsp;<br>
&nbsp;&nbsp; if [ &quot;x$is_top_level&quot; =3D xtrue ] &amp;&amp; [ &quot=
;x${GRUB_DISABLE_SUBMENU}&quot; !=3D xtrue ]; then<br>
&nbsp;&nbsp;&nbsp;&nbsp; linux_entry &quot;${OS}&quot; &quot;${version}&quo=
t; simple \<br>
-&nbsp;&nbsp;&nbsp; &quot;${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAUL=
T}&quot;<br>
+&nbsp;&nbsp;&nbsp; &quot;${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAUL=
T} ${extra_kernel_params}&quot;<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp; submenu_indentation=3D&quot;$grub_tab&quot;<br>
&nbsp;&nbsp;&nbsp;&nbsp; <br>
@@ -298,10 +300,10 @@ for linux in ${reverse_sorted_list}; do<br>
&nbsp;&nbsp; fi<br>
&nbsp;<br>
&nbsp;&nbsp; linux_entry &quot;${OS}&quot; &quot;${version}&quot; advanced =
\<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp; &quot;${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp; &quot;${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT} ${extra_kern=
el_params}&quot;<br>
&nbsp;&nbsp; if [ &quot;x${GRUB_DISABLE_RECOVERY}&quot; !=3D &quot;xtrue&qu=
ot; ]; then<br>
&nbsp;&nbsp;&nbsp;&nbsp; linux_entry &quot;${OS}&quot; &quot;${version}&quo=
t; recovery \<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &quot;${GRUB_CMDLINE_LINUX_RECOVERY} ${GRUB_CMDLINE_LINUX}=
&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &quot;${GRUB_CMDLINE_LINUX_RECOVERY} ${GRUB_CMDLINE_LINUX}=
 ${extra_kernel_params}&quot;<br>
&nbsp;&nbsp; fi<br>
&nbsp;done<br>
&nbsp;<br>
diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in<br>
index 94dd8be13..089f6de43 100644<br>
--- a/util/grub.d/20_linux_xen.in<br>
+++ b/util/grub.d/20_linux_xen.in<br>
@@ -336,6 +336,8 @@ for current_xen in ${reverse_sorted_xen_list}; do<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fi=
<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fi<br>
&nbsp;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; extra_kernel_params=3D$(kernel_params=
_from_files)<br>
+<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # The GRUB_DISABLE_SUBMENU=
 option used to be different than others since it was<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # mentioned in the documen=
tation that has to be set to 'y' instead of 'true' to<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # enable it. This caused a=
 lot of confusion to users that set the option to 'y',<br>
@@ -346,7 +348,7 @@ for current_xen in ${reverse_sorted_xen_list}; do<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if [ &quot;x$is_top_level&=
quot; =3D xtrue ] &amp;&amp; [ &quot;x${GRUB_DISABLE_SUBMENU}&quot; !=3D xt=
rue ]; then<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; li=
nux_entry &quot;${OS}&quot; &quot;${version}&quot; &quot;${xen_version}&quo=
t; simple \<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; &quot;${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}&quot; =
&quot;${GRUB_CMDLINE_XEN} ${GRUB_CMDLINE_XEN_DEFAULT}&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; &quot;${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}&quot; =
&quot;${GRUB_CMDLINE_XEN} ${GRUB_CMDLINE_XEN_DEFAULT} ${extra_kernel_params=
}&quot;<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; su=
bmenu_indentation=3D&quot;$grub_tab$grub_tab&quot;<br>
&nbsp;&nbsp;&nbsp;&nbsp; <br>
@@ -360,10 +362,10 @@ for current_xen in ${reverse_sorted_xen_list}; do<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fi<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; linux_entry &quot;${OS}&qu=
ot; &quot;${version}&quot; &quot;${xen_version}&quot; advanced \<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;${GRUB_=
CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}&quot; &quot;${GRUB_CMDLINE_XEN=
} ${GRUB_CMDLINE_XEN_DEFAULT}&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;${GRUB_=
CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}&quot; &quot;${GRUB_CMDLINE_XEN=
} ${GRUB_CMDLINE_XEN_DEFAULT} ${extra_kernel_params}&quot;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if [ &quot;x${GRUB_DISABLE=
_RECOVERY}&quot; !=3D &quot;xtrue&quot; ]; then<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; li=
nux_entry &quot;${OS}&quot; &quot;${version}&quot; &quot;${xen_version}&quo=
t; recovery \<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; &quot;${GRUB_CMDLINE_LINUX_RECOVERY} ${GRUB_CMDLINE_LINUX}&quot;=
 &quot;${GRUB_CMDLINE_XEN}&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; &quot;${GRUB_CMDLINE_LINUX_RECOVERY} ${GRUB_CMDLINE_LINUX}&quot;=
 &quot;${GRUB_CMDLINE_XEN} ${extra_kernel_params}&quot;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fi<br>
&nbsp;&nbsp;&nbsp;&nbsp; done<br>
&nbsp;&nbsp;&nbsp;&nbsp; if [ x&quot;$is_top_level&quot; !=3D xtrue ]; then=
<br>
-- <br>
2.22.3<o:p></o:p></span></p>
</div>
</div>
</div>
</div>
</body>
</html>

--_000_DM8PR02MB8121015528017D57F80010E493292DM8PR02MB8121namp_--


--===============4328759441398440624==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4328759441398440624==--

