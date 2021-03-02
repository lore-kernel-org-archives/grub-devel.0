Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PY-00079U-3s
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34972)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PT-0006vZ-6Y
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:15 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54494)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PD-0000Q1-TF
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:14 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxBEH041344
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Y+ChWq632UY8SoFyNysyPpGxm1I3+XqSGGUN3Ts2bPM=;
 b=C2uzC3tQOHqL4lXiC9ugYXXwCtcy7ypo/6J/D30Y27ZZDts148nkv4AeQOtEgRgFlLup
 E5yUK9PNLquz8Ytorwg/wbXzq1rxidYYu3ahQCaKev1RI/ySgqmGfV6MNYAowvxLNndH
 Q/YvMpmApxXhG+P2noDmtpdbgGRlO7eDU4fIdVv0dQUU7Y6i+TCBJllsKwtwsceS4Ux+
 4kvZnvYl5e4TT9hQf6W5f4OglN8ei3UCaG0E5k/YdIGBTKJZh8FD8l0Btt7jNb31IM5z
 fa6tVcOHKYgg/PBUi/ttNjQv21ZDz6z83z1nWXe9r6LfUXAmtanckV9H1WZnTal6jhqP JQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r5r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:47 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I54Jl190152
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:47 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2108.outbound.protection.outlook.com [104.47.58.108])
 by userp3030.oracle.com with ESMTP id 37000xc33w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JjT9kyBbynjWd3ISTdU0j9ZaY7vOD+rdlcKj+PdYRy78Dwr2pZCYBGPYMvKOiuaZaOlxge2/yKsAZNP+uO99YVkeQDQ3DhpzwJA8ABeXAr9PuNIX2SbG6Gfjgh/C+r/joxtrmKnHo/hlZLNPBQu6oYOM1C2OL4+4XdM8lptXa2DjERaUtGT2GGy9u19mD1Ox915+nIwswaKm9W/AmmgVgfrzHYIRGG2kRoUUEkwRZ9c9juARU/GrvA0udSyqDzprceLVGDf+/yqbvAYZ89W0n9l+2t+W6n8ABD0c/dU+jRhuT1NRVaQiJ3oeQ6E3avCj3pAaP/MkfRAfIuoG+k9lfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y+ChWq632UY8SoFyNysyPpGxm1I3+XqSGGUN3Ts2bPM=;
 b=MRkgBXaOXxcvFJcpqkfnDPwVSnMcp9vBByKylKbCPRCi4hkn1HJ7XZIdIxfnIucvamfg6vKbtxtfuljxQMGFrWHDC2ymUKO8I13Xets/4fPTI5e/5L/HlBb5tgKYcGccKA1c4psvqn+LyhlWbBZZ1YEl1+DWWeRhkH3ChfRPON0GxNXFQqY+fXV9dgD9zsdGZwpgqp3nnDZ74MYHRW8Ymm6v2wouNX4Ds2zDXhVIzCUZQ/8GgTihkKUzBNzo0Qz2vg2PqgQcQs4yeSJ01D37oMD8ZDTVZjHQryjgAmjeTyCUEEKRYQHCkldp5Wek8g+vyjT5RVDwjyiWcdXRJlShwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y+ChWq632UY8SoFyNysyPpGxm1I3+XqSGGUN3Ts2bPM=;
 b=s/w+/1StLabLZgBySTH90nKcbJgxFqmimSIpsSforutM+C2LQJANPW9lPWMG2kQec5L+i60n+U/g8BJrkAhZtw4E/CBpCsVlPhhhoKAWhAv8q+z5yCSIdO0HAx8xSijc4ohiXRRT9CkxhKrTprmx3IYrQIr6NPMHIAp3SYv2+dc=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1380.namprd10.prod.outlook.com
 (2603:10b6:404:45::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:05:44 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:44 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 117/117] kern/mm: Fix grub_debug_calloc() compilation
 error
Date: Tue,  2 Mar 2021 19:02:04 +0100
Message-Id: <20210302180204.23887-117-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:04:20 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ddfc10eb-824b-4f07-7a60-08d8dda59ae5
X-MS-TrafficTypeDiagnostic: BN6PR10MB1380:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1380FE9C3DE5685B10016E01E3999@BN6PR10MB1380.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:339;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: MKhiYIj8ULMfVa/SjXzbBCCabcg10MBI4kY8YZ7rRFMiCkbCN65wnfIqSl3mH1E2tcqo4LTCL0YlXVLWZCpiU2F/i/az6in9MwV3gS9j1Iwlep7uE7b20BQa2Y1o/MZm/UB85wTCLLS5Upho9RgPfne5kdveeJiFP6SuNQoGgz5aqCdWqgo7EYUeMK1+hGPcxxqnHNg9Twu4FFlVDdkS9zaI+SdczufpfOaxYDLAhIwCRk8Ooc93BpnQ0wJ96Tc71OHUo0IPIWI8vdYcMjFFqEdBhizcgGihuwLXnUxWVS7k+5WzJ7R/2pO/bCZ0bQdPbqoJFH4NXqKi/bVzqGmhGdWf2MHwwWxrCchfXf6X6zyBn6Xs/pahnO3Kg3BR2LO2V1khsi+Qq9ejDdIp5F7ni6ROL1R/gdYAhevdU0+xz51N8wCnlsedzMqQ50G1uWmHuo3faR0t5Zsa6Bi64neGcT1sw2s3PVfaKOKW651B86t7S9zVluvh3dnjdZ8xVqpJZTsVQKDCXZHVUI+JTekPFw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(136003)(39860400002)(366004)(956004)(6486002)(6666004)(2616005)(16526019)(86362001)(6512007)(186003)(83380400001)(6506007)(26005)(52116002)(44832011)(478600001)(6916009)(316002)(8676002)(66946007)(4744005)(36756003)(1076003)(5660300002)(66556008)(66476007)(8936002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?R7hHh14v9ZJwc/0gYSc3egGwDA4LvkghtyKYFr+p/bfY5MT7glBgupsMDTqj?=
 =?us-ascii?Q?a/HLm6fx7PiheKWeqSHQkb4+vJklSgtkK0NpH16WuEQiPd6aNp7UC2WHyz/K?=
 =?us-ascii?Q?wXjmWUHHQEC16wmu+up09OKudgvN8Y/DOjUOuWFyJQlGN5JwdgwAsNKB3k1c?=
 =?us-ascii?Q?jO3Dcw/Hr6ZuRprDoN3qqZMe/QcWgIKORgo3cnFT05SU6+ml7/uXmiL15MGr?=
 =?us-ascii?Q?NKs17atz5NsCEOgjWDVxVHcBCdtD1zNW3reGLmEFGeCig/I9uMfHnhIJkF73?=
 =?us-ascii?Q?y6N/ZjugfmrusD25Kr3U8/5jBP5B9+/MemNy29tlN6xjDWBPkuXpHHALTZJ6?=
 =?us-ascii?Q?OwmkTP8dzTIsI1Hww0JDVcS/X7IFmAYZamLvLGpz7WEBKLn8keP25aSOSVGM?=
 =?us-ascii?Q?UjVw7jtwqOYXZMTf+MEW38c0K/AwkX/HNgn7ksmv4cMApqkA9fGo2ExpAEpd?=
 =?us-ascii?Q?AhE4rGuJVBS1+MmcEAHvoY6XgawUlSG6pItnGTpiKRRX4qkljShvLBUkrzMk?=
 =?us-ascii?Q?rziu9YqrHio/zoN9/FRJPBJECWacFgUoljJGog+hfKyg6A7QEafvWqhyNYWg?=
 =?us-ascii?Q?PAfcRDCgxUEZjvLoNfC7UKGTLhoTPQ+QSyhCOK+jhCD2tMGtSYd7C9YWOYsO?=
 =?us-ascii?Q?6psSqOu9JKGHceiU57/pMvkgZO5psZM9gOb8twOr3JJHIpB9mpcvL6+UpeZt?=
 =?us-ascii?Q?rmlavE3teUz/PvuIX5ym+h7J+nVW+ZKBAixnr2ZCx1csKP5LFSggX2c6jrTX?=
 =?us-ascii?Q?Y5k0kRsdu16qBRIk5zEcuYSSwdtScD7vQGLG1nhViokTYHrVDLRB2jFko4jm?=
 =?us-ascii?Q?LSwluqkEgZTtQaz5p+opXD5CVhcT/+TG56f6BrAhFXtjOc0BVX8XqwP1ibip?=
 =?us-ascii?Q?zz4V5FSuHa624lKKI9GO6wWlnEE3yXQQlgHcURT2uw2OIM+77ZKpL3XfW+kd?=
 =?us-ascii?Q?FSoxLhSVEsEzR7dWWs0WoRy0NXOCmWNKSuj4hlBKANNMPrNUgrKp3P3Y08o4?=
 =?us-ascii?Q?FXAsUP7GR+QLVcuVmonugJUanYMSTKwUpD03F7sw3Nozd0/rR4Tp2j0jYjM9?=
 =?us-ascii?Q?m44DJCV6R4MH3CorPXtPeiJpuMduVnuHiJ82n7Q+Vrqff1IIWXtrEC8/0+v7?=
 =?us-ascii?Q?s9G5lqMRsdekiCMBkpP6cQCpneavI769oGuGFg8glh/tK5CaKlO7SdfZ/NWw?=
 =?us-ascii?Q?nIRa5qcdnvOl+5ukRedF17l9CSsD2bei8w91Lwep8cpelpFQDemH4uiG9tZR?=
 =?us-ascii?Q?K4lPILTxb4RhfE4omGg4jsjff3/wR/QkVdOx5d4MgrRqM7wBrOYtJ8nGLbBL?=
 =?us-ascii?Q?R29b9sCPcG3cY8ly2n+NKEb+?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ddfc10eb-824b-4f07-7a60-08d8dda59ae5
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:21.3016 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5F1iKP3isrAsV587/YdPADOky3vLaZ1KE8tqNYyq3x2v0dhAEN6Dg6bnh2N9yv4LL8tnu4v3Mh6NREJzOP0WtA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1380
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 mlxscore=0 lowpriorityscore=0
 clxscore=1015 mlxlogscore=999 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 02 Mar 2021 18:06:15 -0000

From: Marco A Benatto <mbenatto@redhat.com>

Fix compilation error due to missing parameter to
grub_printf() when MM_DEBUG is defined.

Fixes: 64e26162e (calloc: Make sure we always have an overflow-checking calloc() available)

Signed-off-by: Marco A Benatto <mbenatto@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/mm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
index f2822a836..c070afc62 100644
--- a/grub-core/kern/mm.c
+++ b/grub-core/kern/mm.c
@@ -594,7 +594,7 @@ grub_debug_calloc (const char *file, int line, grub_size_t nmemb, grub_size_t si
 
   if (grub_mm_debug)
     grub_printf ("%s:%d: calloc (0x%" PRIxGRUB_SIZE ", 0x%" PRIxGRUB_SIZE ") = ",
-		 file, line, size);
+		 file, line, nmemb, size);
   ptr = grub_calloc (nmemb, size);
   if (grub_mm_debug)
     grub_printf ("%p\n", ptr);
-- 
2.11.0


