Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0FZ-00012g-ML
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0FX-0000xP-2I
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:31 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0FU-0007KV-JM
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:30 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFFqWmG023851
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=SthtH8UxeoN/2WKazTUKr93TBcN8cjsxjeYSWv2rBwU=;
 b=aV63puNeg+d23Tu+Q7EzgFQ9NKV1MAxAoDPm8Afk54mY6f5Iq1W0jNuwntVBgRooGmA6
 drukcd/3fBTUp2qDi/nM4U8U3rInFdaRS9FkSnGVGZxLAtAlPvv9DYYmUUFbaSk5YVEy
 VWzThju+JSMHXprjLcWPIBYf6BVSRs9Y72trI0ABTowtr+boZD9qHsEZ3ENV7a3hQI+O
 IweDZs0OwHw/tG5B5oNuB25rFXSwiDtQngH/8+rv7gqbTfF8r17906iMm8ettHmyVD1P
 yj8wx7qx9voDsPLl6qA99ggqKrnKIn4w+0KpDeXjRUfJWWaSoEqDuYDXcPVZoSG3Tv8F dA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3hdt59a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:26 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFHwYaI010329
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:26 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2174.outbound.protection.outlook.com [104.47.59.174])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3kt1xce6rm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=V7tZs57zFfXW2FWQSy1m/hREDqznxIorZUQcfh53fRfYbSkeTl1E6t2c/vzPdrEcuAI7vKyBPfa1lc3IEugHHCL5N93jlAh6rHg3ifi3Js/51yG6fd2Xm/dYoUaz5vpe5v0FoWK12jtW8TU1orlqK47UTfQntziVOKVZcsBPnJUobSrTIC2yoitoOTOiM9RgHZeV6WZfRanqbI1Q4DXBMy8p/ssWC5Tq33XjtxdhDj7sA+c9aMIOe/MTtF+fVCMhP6W0mVrcQOVg4QUeUf0tz79P937z17BIuBuqD2k/jjTzEdEyNcSNfo7AuumLcAZ7MUuWTEoXlhoAHZXpR7gE2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SthtH8UxeoN/2WKazTUKr93TBcN8cjsxjeYSWv2rBwU=;
 b=Gq4bO/OJTvRad0RrM3mwZv1I1rq5EWMkjT2tvtELHsXlF14MUa4LOyn0VAgtVxxV0OgHy5nQy+DBagNBm1u46A80YNRbeRH34h16ON7XsY9eouj6pzGVeGJLNt2/QdA9Q+uhRPUOlU1l2N7g5Febg1qWGS/v2P/ElWWpZJ92Ok9zhYup99HXqQ/9zA0BZspOZgWitjG9u3Sazsg0Q2QS5h3T2gkOJhkGVn6oUTlMoVwVcm/JeswacaDH5OLifqdcSUr8ri8nXfUb9XbPnUj+DFMT5wHaMKN97t9kpjWOji0oPoRArc+xBcQFa3JtDPhtfnEpp0yfJEyeUMH0N29Gfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SthtH8UxeoN/2WKazTUKr93TBcN8cjsxjeYSWv2rBwU=;
 b=WpxVV/mcpQs9WDOBqws+ag4iHzo1sXQdoPg0qk+rbb/bYDmLxywySWe//RaWxKu2eXBtX9464oQ2J/VJXoVpijE4wS5rbwBSDosSXe9XOClMqPoZ5OD8IWsSZOBFbbN0TcYtVkW7TJiHR8bJZ8JEdlO7jwsoiT1Gt32nbNQZteg=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5583.namprd10.prod.outlook.com (2603:10b6:a03:3df::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:01:23 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:01:23 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 03/13] font: Fix several integer overflows in
 grub_font_construct_glyph()
Date: Tue, 15 Nov 2022 19:01:00 +0100
Message-Id: <20221115180110.26303-3-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BE0P281CA0035.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:14::22) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SJ0PR10MB5583:EE_
X-MS-Office365-Filtering-Correlation-Id: c4eba4e9-736f-4654-87e7-08dac7336830
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: icVpETCn1X70wSoefVk3d7z9e1zt2hUC08IXKgmV1brJs/edYPmuv3g8CCPBM25PSiYO3kGg8MsoB6IHAXlNfq/qZDDZoeqymgT3QVNZbuh/UgYR12o2hn9Lp5ziv/HJkUE5PYMF0PIjywESIxyV6A+iTU4s9m7hIrUy/A7XjMQOSUPky0GQUngZRoigHD9EOfA7Ol1kEtvxoTczEfZQAq8ITsrjT3au+twhQveugJH5ZXSbJ0+qMzTuE9HhAp+dpoyvmZ0QrOQRXY8aSyCrTDby7iXL+6wYMJmGy35IJTujhkW+zEOAquyB9p811tlpu3BOouGtWmj/kXHz38WyIO1RGlBZHd5OR1DeDUndMAhU/+03x96J18yE1LC7k3wIe6spHfIIOCO+oUosWqkt/Z0RXs/7AlZrT54tN0sCyZscYR/o7G1VHunvz48736YW9yDKE7Ike/a1/aO68Bj2DeFpcKxdZXw6dkojRDLvYKijp7hc/l2ejuXbkRDf4uyWFRIa41xCY4CPYJHHa1eYYj4zqdigw6BUsT3qN65e/Im1fSm9gxA54UobEUEOjV89fZiELt0sJ/RfEleI0+XDVLCFSQK81ky9+cqEgaq4ZPporN/+h2WlhVyDnmD6sYHMLSVgrqf7POyY60EiQ6r1A5GoMrXuhmP9U2QHgh1S89EoCxnHRhhnjJOU4Nb7dgYBdBkyAu4+q/gfrvAfSsYtAg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(396003)(366004)(346002)(376002)(136003)(39860400002)(451199015)(2906002)(44832011)(66946007)(66476007)(66556008)(5660300002)(8936002)(8676002)(41300700001)(6666004)(6486002)(83380400001)(2616005)(36756003)(6512007)(26005)(316002)(6916009)(1076003)(186003)(478600001)(6506007)(86362001)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yey6oS4K1iLERgC80eRNLzT7mRSBvbEACnvZ1xorZGgibpm5cRBtl1G5ay70?=
 =?us-ascii?Q?Ub5MzQwWqzF3CdsZdlGzf7ifpD3yhyJ15+/Q5K5PXDMsbRGC4BrXg3ZuAn4b?=
 =?us-ascii?Q?Hm4UsboUiU2eO1Fsw9RlxtS2xeqYnaPomzD8n4JBWgX9ouwTJ7IScVfiKxBe?=
 =?us-ascii?Q?1zf4KPAciYlnybOtYw227YknvVuH1AVu2tUlpbXLGnMe8cM7AO3ttUCYv8KN?=
 =?us-ascii?Q?/O4jtDIV4/SlgQZQcwbxpvQElZu/3xPmkbEojdYEXuBcUzR7JG8yw3cFV37+?=
 =?us-ascii?Q?bH5MMnUybrhVu1IzfoDdGWUebGTtBnBal+4B42O1bBpRrk236E3H8oQzV8rg?=
 =?us-ascii?Q?hsXOFSCg3ExFN/blUotpzimkO2yUU6/Fxwn1dk75o3CgvUVOe1WRQyqK0QEi?=
 =?us-ascii?Q?XCB454N/3V7LeMUXyGtncEoqXTLNcm1gyFkCcxskj5HwSGF5yVH7ifAhR+5J?=
 =?us-ascii?Q?00T+ow7DFv6Iz3VuIpE84sqraucI6pb6ggu8JVfCvnK0Jqip+LsAyFuOqr6C?=
 =?us-ascii?Q?rVWJnSOyBRsn4ojgOGMzejhbjxCOOGSEkgtVSDFuxDr+YTA8DJYDpiefCDVO?=
 =?us-ascii?Q?3rFXlKPKP4JsJ7DWrxbryIGgj0VfXgzdiXE2SYt8ice9XeORy48FbTUQ3MYE?=
 =?us-ascii?Q?gmxYnm+o/VV+FYrjKA29//rCrlaIHAa9AvnppzHlktpfHEzTH3063YT/XZhr?=
 =?us-ascii?Q?LSCvm/vWjhA7b4dtZrmdZ8dv5xrf/1zFvm+4CbHxBOBagD71f43MYNIgdVuy?=
 =?us-ascii?Q?VM8KfTJjkFELSvngri+VOptM7SMQJ8MFVP52LGUcTjqOCkKzFE2vOgxkjUvR?=
 =?us-ascii?Q?6DR1HFT+9GIeSAEjYeh6RcXsdIyg6n49UsC5rsSuhLHq+MVie9y1wFNLpOEE?=
 =?us-ascii?Q?kDhkHWNXxi0qKJMxH6Pgg19BIU0EOUvXLQSSr3yEOE14SAsh40oYgE7Ikx7d?=
 =?us-ascii?Q?d+QJaoPa+ObvolsVOwIwHRmt8hDOOHpeGz9Twac+EkkMq8eOTj8N8deMevK5?=
 =?us-ascii?Q?vHExULwnh5/fI36xMLE+io45CLVn3YjxmADroLMj8QfmPr8+Xo2/ECyowzuV?=
 =?us-ascii?Q?R/Q4dJ8v7lqzeD7rklYA4vj0RtyQDUFLpBhaxAK3UjiJa+KzzqCGTaSW+RaR?=
 =?us-ascii?Q?PD33ermXnshKcEbfiuvPNvia8e2lnu2n3SJKDTzUYtNZ/40xFiCWKqIDOJza?=
 =?us-ascii?Q?JH0gbDIDKfduu/g4dgRauq8/KChljfd7zKlmTfE92pZRSIgmR7v/S4HiYQBY?=
 =?us-ascii?Q?UDpr8B8wMgOZvAkdOxZncX+43Dkvp4pT/7EgpL60jG7vJDoofvKQffkVuG6p?=
 =?us-ascii?Q?NeetNlLOge8042WCu6X7SEPiAYEW/FxqDc9BueIopekRMfD5c3T8CwKyzkfR?=
 =?us-ascii?Q?tM+FnKkBWBTTzKXSFjCAFZc+DZHMKtAuEusWLN0tMr9oicITodwG6hD4dZdP?=
 =?us-ascii?Q?6H3nOZfMqHOZx1I5BAB2Xoz9HZ73QrO0ehP3Nrh9E1mEErCJ6tgUYxPkP604?=
 =?us-ascii?Q?75raVrVH8hOnxQPqLvr9zHwYOTGAUNQM3tgvl04LFhEEjbzuJ0jfbCtxZDSu?=
 =?us-ascii?Q?pB3ypCv+VgEcwj5KZBxOI68reONkks12QXxeEjuK?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: UE79Shn6JTN2nfL80dDSf7OkIsjaH3TcbcEt8OUs92wG6lHcEImPaOGUwJiCiz7RTzhOSwzhcFOLGBVAVgMjLfIecfuQoh0IhqjyLZO8CjRSgLUxXrWs2ui+oXPbna3gOtCmk7wrwKjCk/7bVSP14y5etaOarV4bziOAnh0IdratR9H3o3qd39CYHQTSRNPgc4Irl8USY3zp7DlkkPfD/Nwhf/VBeWwxuFJRbCCsx0kKYueUC1VNbylXApZh+vFSK+QPsRA0AdluuQWnrFwIza/7p+/hX1YnzpSKObyIK0Z4/bsP1Mz2b3UfkkG4BGf1C0kh6rgug3xYDoDSA+BKgjPGqbqq1dUuTz0xUrEzPurpBRzMGrqhUmrcLLO+5NxQ6Ixj3T/ITZMyaL+NcVxmSZrb0ooi6NLbiBfFldR7ZSHoJiGd8XLYp3Yf2zKIDPb9pmzR07iGASG9/O52vFOqKnaDosQ/VfD2I1ei5nXNF819KYI7vpNC9M+p6zUIRq38qE/YY5v8s6E0F2XJ3+WtcLY3Ry6Ik2rOkzE7w1N42RnSwITrRy/3rc8q2/6OMw/avWb/2qv8zjGpfRFOEX2W9muH1WEy3w25SLGjBKCgJphAV0C+XtF8v+5ylP/h17KyKl0UnbiQhiR/Ld7CV1P7Pj7JxihYh64Mbhx61kLAyy0Ta/0D7fE5cL/ZTBvEMxMOqB0eKioTM5VljHYj0PfXvyKctP6qb0BHOroPK9MHeRHi9LxpoqOv6L2eAXQO2RWA
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4eba4e9-736f-4654-87e7-08dac7336830
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:01:23.2397 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BDKe8n6kbY1i4uCdrF9O/MhxMYNO9MpE+0nDOQx2/xSfyECbSq2/FNUjFT4O5kkYm2S1VpSyvO3wA1RX9DOkSA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5583
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=962
 bulkscore=0 mlxscore=0
 phishscore=0 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-ORIG-GUID: tHHJSoiRTZE9yzRSBMapbe1Y2QuTHpaT
X-Proofpoint-GUID: tHHJSoiRTZE9yzRSBMapbe1Y2QuTHpaT
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 15 Nov 2022 18:01:31 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

This patch fixes several integer overflows in grub_font_construct_glyph().
Glyphs of invalid size, zero or leading to an overflow, are rejected.
The inconsistency between "glyph" and "max_glyph_size" when grub_malloc()
returns NULL is fixed too.

Fixes: CVE-2022-2601

Reported-by: Zhang Boyang <zhangboyang.id@gmail.com>
Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/font/font.c | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/grub-core/font/font.c b/grub-core/font/font.c
index e781521a7..e6548892f 100644
--- a/grub-core/font/font.c
+++ b/grub-core/font/font.c
@@ -1517,6 +1517,7 @@ grub_font_construct_glyph (grub_font_t hinted_font,
   struct grub_video_signed_rect bounds;
   static struct grub_font_glyph *glyph = 0;
   static grub_size_t max_glyph_size = 0;
+  grub_size_t cur_glyph_size;
 
   ensure_comb_space (glyph_id);
 
@@ -1533,29 +1534,33 @@ grub_font_construct_glyph (grub_font_t hinted_font,
   if (!glyph_id->ncomb && !glyph_id->attributes)
     return main_glyph;
 
-  if (max_glyph_size < sizeof (*glyph) + (bounds.width * bounds.height + GRUB_CHAR_BIT - 1) / GRUB_CHAR_BIT)
+  if (grub_video_bitmap_calc_1bpp_bufsz (bounds.width, bounds.height, &cur_glyph_size) ||
+      grub_add (sizeof (*glyph), cur_glyph_size, &cur_glyph_size))
+    return main_glyph;
+
+  if (max_glyph_size < cur_glyph_size)
     {
       grub_free (glyph);
-      max_glyph_size = (sizeof (*glyph) + (bounds.width * bounds.height + GRUB_CHAR_BIT - 1) / GRUB_CHAR_BIT) * 2;
-      if (max_glyph_size < 8)
-	max_glyph_size = 8;
-      glyph = grub_malloc (max_glyph_size);
+      if (grub_mul (cur_glyph_size, 2, &max_glyph_size))
+	max_glyph_size = 0;
+      glyph = max_glyph_size > 0 ? grub_malloc (max_glyph_size) : NULL;
     }
   if (!glyph)
     {
+      max_glyph_size = 0;
       grub_errno = GRUB_ERR_NONE;
       return main_glyph;
     }
 
-  grub_memset (glyph, 0, sizeof (*glyph)
-	       + (bounds.width * bounds.height
-		  + GRUB_CHAR_BIT - 1) / GRUB_CHAR_BIT);
+  grub_memset (glyph, 0, cur_glyph_size);
 
   glyph->font = main_glyph->font;
-  glyph->width = bounds.width;
-  glyph->height = bounds.height;
-  glyph->offset_x = bounds.x;
-  glyph->offset_y = bounds.y;
+  if (bounds.width == 0 || bounds.height == 0 ||
+      grub_cast (bounds.width, &glyph->width) ||
+      grub_cast (bounds.height, &glyph->height) ||
+      grub_cast (bounds.x, &glyph->offset_x) ||
+      grub_cast (bounds.y, &glyph->offset_y))
+    return main_glyph;
 
   if (glyph_id->attributes & GRUB_UNICODE_GLYPH_ATTRIBUTE_MIRROR)
     grub_font_blit_glyph_mirror (glyph, main_glyph,
-- 
2.11.0


