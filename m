Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfNzM-0007hD-Az
	for mharc-grub-devel@gnu.org; Tue, 26 Oct 2021 11:03:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41944)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNzC-0007eu-QE
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:03:36 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:24028)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNzA-0002Pu-EF
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:03:34 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19QEmXEx030703
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version;
 s=corp-2021-07-09; bh=J33BKi4DqZPAsd5QEAXaamV3Ae2JnNz06p03V9m7Jbo=;
 b=tF8mIaby47aIyzgTWio4enpf29etlzvNT33h5onyYrGvA2nrW6f4IFESetjiRc//leb+
 XgseJxQs662g+0ga3ScZiT5JpM4mycrgb3qVWQ9dnqPsgjaYPUyh64nNV8JI9HkxoIOo
 JzOse5LTSvVDPD3Dw2tzblRNfFLTJRoykRLZl5NkIh9S6kUR8wCSAFY5EgBqDiP+ad1P
 NhQ+p5xvbTwE1QTgVchxdVQyfFP1gp2JYs5rMI9QOcG8ytuvmcIcb3CSZfIl+NY65Rzf
 EoDUIzWZUvMALn+E9+ZbaE/S9oygp+PI4VX7wUc4trT+00xO4odCMhehm6xXqi8rp7uH Cw== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bx4fhw37w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:27 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19QEjWPU047707
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:15 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2109.outbound.protection.outlook.com [104.47.55.109])
 by aserp3020.oracle.com with ESMTP id 3bx4gb4sm9-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=P6u7y2ORP5yVc1T/5XKU0Ml3vZEFMc2QOBJ5XpkApzL/ajmwpr3NBjjUG2VjmuZ2lMv+O4KJvdIB4PoVaC/OyzdXbqxv2fICVYdqjjqrsd3aOiq/CcIpTakOX8tPfSBUcl7ROL8xbrsyqr4efNBchS+0+HqPaZsfMJc8XwRSnHdqV/j+/e4YkFos3LN8e9HBO4AQmezLzjkpP0huE/eWB0l32iEK0orlvRQfE/FYtp+ESYuwmnI6AL2UoHtFLEBpHgc0SpIwftjtniWMUEJOcsnyhEy7Fakf31dPzkgnuDySIbYKYE/mSETCrUSvAhRoS5IqtRtY0hD3H5aIZsRIbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J33BKi4DqZPAsd5QEAXaamV3Ae2JnNz06p03V9m7Jbo=;
 b=HyMl+ocw6omG2iG7KeKqW8m76fnFWO5NMdPB6kvOpn3+QINFY+Gz3syvlyBVXtVeIqnVD8uFZSR8odrIT2rAxQY/DgZDqXIIlfhCqJ7epEAqwomUJiflIj8dD+6iDck+ZG/3fVgMtYIAiS84GwkNTQAoRDaRq1IZORmfwglwzDyguvFdZhJp6H//a98e0Cr8oZDeVnkD+Y9WG9nUcjQ5wPibciDyp4EaeRKQzdYALF2hkgG+KVTMmoKSyMxYw/AJNifdsiTYeUvFNPCGXn1VcIacvEAjrPj5vigBjOgNykRMfyLhfRO6Ui0EpCZTcS/vEV6BET2EwgpgdySBS8MKfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J33BKi4DqZPAsd5QEAXaamV3Ae2JnNz06p03V9m7Jbo=;
 b=ECMpDe7m/81R8ycHkdc/pgb63yMMhgK/JukRHVsDAs54mRNfFY+eRKPk26ZirNZth2/MF7M+tt/hPeMXHEHp9qmwaWSXJ+03FTj8FQ6TubqSka9q2eWY+STvWClDuEIIkeottOwkE42CyDTyU+uYxbs7qSpyt+1r7omhqRN8sd0=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by BLAPR10MB5234.namprd10.prod.outlook.com (2603:10b6:208:30c::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4649.14; Tue, 26 Oct
 2021 15:03:13 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4%6]) with mapi id 15.20.4628.020; Tue, 26 Oct 2021
 15:03:13 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 3/6] grub-fstest: Fix resource leaks in cmd_cmp()
Date: Tue, 26 Oct 2021 15:02:37 +0000
Message-Id: <dc50cc989cb6d0226f786b7cb41b657424233e3d.1635260363.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1635260363.git.darren.kenny@oracle.com>
References: <cover.1635260363.git.darren.kenny@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA0PR11CA0195.namprd11.prod.outlook.com
 (2603:10b6:806:1bc::20) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
Received: from darrenk-20210928-1216.osdevelopm1lhr.oraclevcn.com
 (141.143.213.44) by SA0PR11CA0195.namprd11.prod.outlook.com
 (2603:10b6:806:1bc::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4649.13 via Frontend
 Transport; Tue, 26 Oct 2021 15:03:12 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d90a1812-b5c6-4da3-32ed-08d99891bb74
X-MS-TrafficTypeDiagnostic: BLAPR10MB5234:
X-Microsoft-Antispam-PRVS: <BLAPR10MB523431FAD06D7DA01E4293A4F4849@BLAPR10MB5234.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5797;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: annPYsSX3w+FrNYOUo+XAW8JP+ok0k/icLL5WuBUUlONJqo+3XeytQWUmusAQX+gQVn2o/pwQJT1wXJq+qiQXKBbRekn4AJW45LUZFyWrNjg0ezT3bp7+PMbPcEDaYGWtcM1ghexOf7RWsRbZxlLacThpIXJbFrUgHhPj6oAvBvewxskFDv6CK11FwOTLTJRFnqJ1YC4jvxELB6nQvad7CV+POwIpP3pZea7/m86xIR8SqEk1tDmmtGF74Xf3TvT6Y+ms01fKUgnCSl/azQjbCHZ928dsyYD0eNJbRvON24kGfcsRxPOH1+baa+wtfbUinbZFVVqqyye0O5plEmHoAnFoTebggy8E0xYEypLcdTCzPVsQrQV0kVo3fUN38ut9slCGvC5lqTr8dS3R8lrk/s023hM4JC9xDO5GuCN7skTwxzcNtQRxcOLOPVRFbW3YrocSw8L0WTk63cKwPLTN7cLAaCaxnc3ea2MJ+HR68gy2A/7gTVjZQhLcOfLeaajj2QDQ088QKThGOg59kggUjJionfpJdFi9bw6CE5c/bulh1XiCSMFdB76738hpShttAKrJVgJ+fc1bLXn1jYNuGDpdl+e3FMEskOPIRmG+Pd74Ae1o+ESD3OKTvye9ezWUAzmYbnCzFyUhL8D6gbSUWZ7CrFfEEseiszQZ+tSiOEjRrGOcR07ByZYT+je0vDM8trDu5MR+Ssk1Y6SqgKpnw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(36756003)(2906002)(6666004)(83380400001)(52116002)(26005)(956004)(6506007)(2616005)(86362001)(44832011)(4744005)(316002)(6512007)(6916009)(186003)(66946007)(66476007)(66556008)(38100700002)(4326008)(8936002)(107886003)(6486002)(8676002)(5660300002)(508600001)(38350700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?u+4N0QGbRQBfp9gyzSOBgDJqaYTwOfV63CYMbYyKUDYPyry3lRd18Q+ZlE6T?=
 =?us-ascii?Q?a2GUmnn6YliYZrS1ju0SRlVYrBggpfVYXCi9/lAYnPKWcgDWfxH9aiYZYBrg?=
 =?us-ascii?Q?tUXWXdQ1P00YfmCaavNOCaKbUvel/AIw7pnViphPi/x09jP32c3ghNP+gUIB?=
 =?us-ascii?Q?6oUR7398axyOWjxL1YmiKzddkC/SDic7wyPLqWK9MBUNC1r1tnBvsfEMfyNz?=
 =?us-ascii?Q?Pi+1v1Pkm8jsh9kWmNK8323+1OhiyY6aB1iz4tBQbI0oL4DkJVwMpocZzof8?=
 =?us-ascii?Q?7Ehy7tF1YxV+zmFS3gqx96+/1v9jdugSxc3A4HCgQW+IrgP8SsnWSLXuTCyP?=
 =?us-ascii?Q?tLx8s7fFFFqu4dYgZohmhTSC0aaw3S6a4VezSohE4UN+Buyg5HPCnulDkEVS?=
 =?us-ascii?Q?ZhnvUvEcRg6XcXjE1kM2DQWV2qUn2VMP22OkEKrkmO+Zwl/aZkbzouviYlxj?=
 =?us-ascii?Q?dM6sow6QcFE7u4sH3xOsT6A9aMgk+GGwKr3omqA++fbtAZ072KS0kcgsNbuU?=
 =?us-ascii?Q?w36NHupQuZYG8nuOkE0rYPaja3JJU4XfbjyU9uPoY69wo7z4W1VP/QOAJA0/?=
 =?us-ascii?Q?GhqTuZuUdITbMPNEFygdhz80EiRCTCNEVCVfWO/QG05X7Q5tXkISkHn5F/jm?=
 =?us-ascii?Q?nMTJkEfWcROFWc0Kvo5DF0hiWPXwpdv7KgRs2hAhmLWZMCWhY674LrqYhB+A?=
 =?us-ascii?Q?iP1aKpHsJYVTLD5S1w5yEp2oTF67hxJ7jVIFei78wvqiWhAZYIEofFg7zrbc?=
 =?us-ascii?Q?9NSzbVkngKgMXYSooQhuecbu1eYbJ3Fp0Dq2oI6A4v02G0vekgV1cs59lmrU?=
 =?us-ascii?Q?BQRmuav73DVYh5IbBqEsnmRVVkh1+fnz7/p+ypU2/gNoGX1mdBO8/SOqdySm?=
 =?us-ascii?Q?KOtcfQ6IP2aUelxfOnJK7TGgNAogiP9wJ/6acLmNmOTlKKV66sRCwtshe8nU?=
 =?us-ascii?Q?Syo9jbPb5jsMFJjEi0oQYlXAR2jmiKUEamAsA8+UuL5bbWqIWqzk1aSuNFV0?=
 =?us-ascii?Q?DD3/jJkc8lG9aOUkEjrHUlyF31cRYcsmuLUDrzBNB7d6UE3q2rbIS3X/L8+j?=
 =?us-ascii?Q?2V7SC4gSbDlNlfg+zFs4c/7nJRzY4KrBrYbp1S/Q0sxLpeHYZDYz+t3C1J8z?=
 =?us-ascii?Q?UjUWVgh2XbtlWTPIuls3CdSh7iJSARgHVVvZXfyixABwbNU9GBsrU1Fe0J4l?=
 =?us-ascii?Q?4bUZuZF6lT18dXu1j6g3JB8nVW3MtHPDgcwhGwVFrtJ76jEnfg8qvl0+HR72?=
 =?us-ascii?Q?FDgCHCYMKsWg3F3paVUDMnzKI655nzWsAjzbkVWZBTa3BqSFjmJ9osl5GeH/?=
 =?us-ascii?Q?2neyK6OzARko8ivQdV9QjfEC1A6rmVJdwD4KvrEejuLzHgW0CkI85O1SBcrC?=
 =?us-ascii?Q?X8B9MFAn2f7fHP0DshMo+idr8GnV/ldear8FbRuudv7lCEDPpvV9fafURzuz?=
 =?us-ascii?Q?Ic0BhoBFW+NCgf/j1jr2A08eDp1Vs2ge2nUW2TRPat6A6t48DV0uo7rJBU9s?=
 =?us-ascii?Q?g6ZWy7lXPWHxZBis25VdMk25p45XyKevX6+qM8iQ+SygYJ6kPFtkxKz9lXNQ?=
 =?us-ascii?Q?itoemxOAplnDT4ygAmKJfyHA5l+FfozdD4zGfyCCv5Y8lhJuT2Dn22Efdu+q?=
 =?us-ascii?Q?KQljPBdOZvhskcZuOdEE+YU=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d90a1812-b5c6-4da3-32ed-08d99891bb74
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Oct 2021 15:03:13.6252 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jhNhEUL1pFXPYj7cWSKD5nGdRvxcvEnA85STcFR7cFji0hjfH1MJZsBUJRNLEgm6yDrIyV3AAEbvV07TYDcFcw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5234
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10149
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxlogscore=999
 bulkscore=0 phishscore=0 mlxscore=0 spamscore=0 adultscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2110150000 definitions=main-2110260085
X-Proofpoint-ORIG-GUID: C41WzcjYv9b1A-6VdUExrZkQ9TlLuPh2
X-Proofpoint-GUID: C41WzcjYv9b1A-6VdUExrZkQ9TlLuPh2
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 26 Oct 2021 15:03:36 -0000

In the function cmd_cmp() within the while loop, srcnew and destnew are
being allocated but are never freed either before leaving scope or in
the recursive calls being made to cmd_cmp().

Fixes: CID 314032
Fixes: CID 314045

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 util/grub-fstest.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/util/grub-fstest.c b/util/grub-fstest.c
index 838656420098..da0751222f88 100644
--- a/util/grub-fstest.c
+++ b/util/grub-fstest.c
@@ -299,10 +299,15 @@ cmd_cmp (char *src, char *dest)
 	  *ptr++ = '/';
 	  strcpy (ptr, entry->d_name);
 
-	  if (grub_util_is_special_file (destnew))
+	  if (grub_util_is_special_file (destnew)) {
+	    free(srcnew);
+	    free(destnew);
 	    continue;
+	  }
 
 	  cmd_cmp (srcnew, destnew);
+	  free(srcnew);
+	  free(destnew);
 	}
       grub_util_fd_closedir (dir);
       return;
-- 
2.27.0


