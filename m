Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbD-0007oQ-N1
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37434)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb4-0007fn-3T
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:26 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:4214)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycay-0005RH-7Q
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:25 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F90dS018341
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=74IW+QpL3UqUbkLBnKSK7CXpPmPPqrXtcfUPbSPM5Ww=;
 b=iPdARmsaUDHD9LQNpEKn/WsKqyiWQhdnq5BGPtkLVezVV3YLn4xWts9esKUH8T0iCKJZ
 cMKkUdvjQnL23cg27GmKCO3fWJiXQxLJ5wYMi/VL2QcG2UZ9KGJfJbqqj4OeZMP+KBzI
 n1AjPQYJt9h5+Y0h7vi2e/ht5Qk30J+f3Rns4g9yobRAM5aW04V9H1bPFB1oXHZq7etT
 DQ/t14ynjCb36KXnSmDUF2qZsbABlaysL6C0BHZQIFaTXH2SYuHLug6p1+hUfsWUda2C
 Gh8UY9ToXFfVYrGTiv9M2V2Nm9GwVS0j8r24UGsvwGHOFW7sE2nAbdVeItxK1jazv/vW WA== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfyeke9t4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:19 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1vP2026760
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:17 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2101.outbound.protection.outlook.com [104.47.70.101])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu37xgt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FqafaO/Vjjrc9N8d3Ym+aOtd+EJJ6EvBp9FvSYGetUpQ566YmSjHrg1gWh5LHKOcoa5oRGh09Z681PME8pi7ZvfZoroD+2itVYOGug9R4ih+KTJbXVdVIz9u6DOMKb6yQYgI0M+Cm73AFHLIx8Qm/dLKj32uJdWhEcTYE0aIVLeaYwUac6IJcnxBPRCXDv6TiUEtrdNIoTTUy2mFenGkrx5L6yzKZZ/gisHP/PMLTJx+WCT1BeypByn/zlxzgbnUiTiyDIVe/bOCejbniy1J136WsL1wCFEtInv7iEOJxzFCTPbNPfUvKimJ9ey0on31WNXWOdQm5x1ns70AS+TKFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=74IW+QpL3UqUbkLBnKSK7CXpPmPPqrXtcfUPbSPM5Ww=;
 b=ayHD3dkCVnMdKn4h5KOmLzA0YD6jmegt+nNsv+K5a9ZO38uE2oMRJ1MSLExpUuibopbdMFyoZ/0115+vU1PoOa/v1K7PYAXazhENyb2ylGKOYHsoJSwBGyYGgMUd3rSTvhUXs2g7yy9eJf8Gd4E2Tiqq+ZZCQZVsQiCF5xptkyygO+fPIFgubbJ5inibSy5bgHM3DPi1BRDsIHlx+XacgyXeKqd0o1dpog6OCxL5kAgohOAuIwtq61HE/I7avCrexncej5VIJYmae0YneGH9qwrwBvJvWkFZl6xc/4TT50QAezPpBoVDVJDYKf5nIVKeNYu7Gy6AjLRQb628B1V3jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=74IW+QpL3UqUbkLBnKSK7CXpPmPPqrXtcfUPbSPM5Ww=;
 b=NwUs09Qxx0Gymuw5JFvnVhBEDaC1TDUlY0Y882ZP9rmbTLKxvkal/gfmttEwMWQHU48YavCpajO1eR6ZoNAFgTGuYOsH3u5hWVpx6ozEMlhs2gbK9iQTNmnw5Bj+Nlw98xzf+mlBFSPnSjPscMAExSxHP96yDZD6mBQbKPvHtTc=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BY5PR10MB4020.namprd10.prod.outlook.com (2603:10b6:a03:1b5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.15; Tue, 7 Jun
 2022 17:02:06 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:06 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 05/30] kern/file: Do not leak device_name on error in
 grub_file_open()
Date: Tue,  7 Jun 2022 19:01:14 +0200
Message-Id: <20220607170139.19968-5-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5fab48bb-aa3b-4a58-bb5f-08da48a7737b
X-MS-TrafficTypeDiagnostic: BY5PR10MB4020:EE_
X-Microsoft-Antispam-PRVS: <BY5PR10MB40209C554D1518F1EFA92118E3A59@BY5PR10MB4020.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Wcbdss4z9q/WZ6NUcHl1ymFf7eSSlV61SyHWpfbt+JXsfqz2VRBpN2Rqhjt0vfuca+9/1076ADbtBydBGmBigXE2sc+QW+8q99QRPN9WJSfZPdxDxT1nw+PbIrOzs52RmPLQe4eRn0OkaRDV38brwvLEpKt2SV2JHTUZK/1IzGOJnd3/o49WkSgUIk2m4Lye1o7tk1TC6CFSIOXt6cy49IbYyWli/4ZzllO8aAk4fTnzKEUm7+1HZIkHWXiP2B+l3hFlfkk7oKU+Fx1GbjJ2/Y8kDsvxQtrvYID8txWsuKyGe7BTprTfsuN28dSzJ1Doq39djJ9UzyDX98d2lKLnucdvemaPGU7PY3FYBkenPRPco6GsPz/K/hZORzKyIsW2hIkyKufszFdalWxHjTn7NhoHWWfDO6k3EmflLfktPOzHoKIHNoJfcQRFIMp3Tj54rJapzlNef0E3wSYf4LbDtt9tr5FLwK3Vi6hhU+3SuRs/GtxutdsFaTnjqfLBXXn5t9jbrb7ema0BLeoAKWuArCrQhjMRMS92IsJiEC0YeUJukKgdbadM0nlrlVwb3y6rJcLfcHBt1pVk2hDD0fSQJgOYu2V+gAuL+i8rfXxbFYyshP647yT2+184/VBsOT7VFXQ8PnfN1VjBkhS97sL6PAy/ajT6KPqr7Qa/HBWNH9fRKYlXLZZ9bCA+pYFmAfqlcfTKp+jK2DUH65kcncRWzQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(66476007)(2616005)(2906002)(38100700002)(1076003)(86362001)(6506007)(52116002)(6666004)(316002)(6916009)(26005)(6512007)(66556008)(66946007)(4744005)(186003)(36756003)(8676002)(83380400001)(6486002)(508600001)(5660300002)(44832011)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?F+g2zYz7920uYWny6k8idYL5aDnrqFTBdZ2yBsE6eKWSiJ649mnk5O8nxd7W?=
 =?us-ascii?Q?zd8hKg94jVQHhWpw2Euenj41DdoFXL8gLh562AcS4rjAOJoAl4HPyMmrx1m+?=
 =?us-ascii?Q?Fox7lnRFD7dd7gSN9JCBHcvfo/Zv9z224Z+rWBc6npnQ5hlYlgAaoiYuD561?=
 =?us-ascii?Q?AzZLJ6bdFOXu1NXgRndYndz86WFd3UAsQE8UGPz9qjrcqI+76JxBmBC78HNZ?=
 =?us-ascii?Q?YN7JZMhwAIETnhqTnB9baIhjCS02MTKyiw7fZ7rfP8SzcB4YeXsXsIWF+H1b?=
 =?us-ascii?Q?714RZqW9vJuJ6mzZ0hKpMs/XnSTRIk51aQUI2Qb7HdEsMj5MP7UJLYKXJ9oO?=
 =?us-ascii?Q?g/NW+V+yZPN4WkfBeBcwd6na5qmKt06r9Zq2q7+1OlEPmtvfnE/c25w6+/Nn?=
 =?us-ascii?Q?xQRrWM4QXY5pQfYOSvJ7ywMAkL4MpIbJeyle+JokjHyYrMLWIWZheb/7B03Z?=
 =?us-ascii?Q?APbRWH1v6/DRxCeC6twF8Db6LcNLtATCmuULamwhemnOEWRGhutfKM16yTHY?=
 =?us-ascii?Q?/SN6+LOxsTWPvawKNpoojAEO4D0qFXnOGLFXb2RXPdlwnvXagbgqo7GKPnGb?=
 =?us-ascii?Q?5UlyspXOt3uw8TPG2n1R4qau1F1nVSadUyb5xUxLbODLy0qW1mGq7Yq1yqkS?=
 =?us-ascii?Q?IVMsHEMODEBGT7vkPYlWbghoYf1iFzPk7R06zs+MCEZ9FDhEmnvT5AGHSi8S?=
 =?us-ascii?Q?imLkvNo1nDA9RlMGRYorvoVRG60NU7iIvqhIMS4qCJXGazTBQb2GTnFrjeG+?=
 =?us-ascii?Q?eDMSRnti0XnbXVxU3HsmY/+XOsxVmKGAdfKsslNrwOuDyQ8dB2XgKorbIWMr?=
 =?us-ascii?Q?ZfarRyjKr+ervTyPD6CKp2cuDYQALfVAY4ycTxlEbBkYKBJpw7NZa95Y2xv8?=
 =?us-ascii?Q?fdSSSGrfVSJBA+816EJ+jyqDTcXcUjzpJv4AZaA4tBh5XwqQNZgItyVXoeSd?=
 =?us-ascii?Q?2JTjSqaH5EyARjbgxOCbBPwALbnfufwslXtbLWRF26WanxhfGDgsp4DdKoOR?=
 =?us-ascii?Q?dfoZjPQLadVgPMcQt0cZHWZq+n3MUDBUbQMjr/2Il+9ANn4v+NVx0PGYpTGR?=
 =?us-ascii?Q?h3qbX7ILme/h8Mt0Enks4R1uPtoJgIQ1GX1b1w/ZVgr5Lw1q3IbjzoCXFc2E?=
 =?us-ascii?Q?faoprDwxasOXyhQ+ZYo6RYPZAk6frWwIPpFoVAivzVS4cJTR7ZQxsTI3LqLy?=
 =?us-ascii?Q?/CZ+6D+j0oN7rJ5ddbajtfSEPy4RZlRm2XmhB7DzQZgSqR0GZ2cav9jftsp0?=
 =?us-ascii?Q?mK2gvD6foDed5kH9F8PeOl6Ik17dBkbRPyjJTHf4v3We1BB2sgdkv8U+XHOa?=
 =?us-ascii?Q?Vc4oz+e64o6tr1jlCl9b5ZBOe7aq+qOivYLyrauK2FPx573LuOml3MYcydH3?=
 =?us-ascii?Q?eXhCMHtUI/KtKIH1El0BODK4RLfa2IXwI9i/z0SeIUiBAhh6u3o/JPqGwl1n?=
 =?us-ascii?Q?9RUKfBwUJhjhurt1G0O4CmAJ2ZC6++DvO9lcAB1gJQJyPmHtBQR3YXaDEqlC?=
 =?us-ascii?Q?v4veLCauS5ZljOkv+nLTinUHeJJa0Fix5ko0F0EmCKxDMN7pEaHvdPA8TYU5?=
 =?us-ascii?Q?hhTfVJ11kj9awBtEhBHTAS09h3p+kKFIEnm5HzUYFCiQ6JU6ZPHw8u7qe4Bl?=
 =?us-ascii?Q?scrMm9Hy5sQHTF6A8++eVgegfWsDPWiVbbbRCAIx+G3+zde1k2gbv8iEQmoH?=
 =?us-ascii?Q?d+gj8xigoqY/7v60virdVFop1oKXmKO70+CaQPemD/lU4GJofx4n3AsjjJmV?=
 =?us-ascii?Q?YEEJ8dsSoA=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fab48bb-aa3b-4a58-bb5f-08da48a7737b
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:06.3073 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AMzBollS718twWGE7hBkjY1PhfwBB3hs5+9Dv5YRW++i2mtBr5gkdbfsfsREnF683dSdkpb6a2Rjs/5kSSElew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4020
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 bulkscore=0
 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: a05rBZ39Uf4gmPyZMONuW6l0vjgcJeU5
X-Proofpoint-ORIG-GUID: a05rBZ39Uf4gmPyZMONuW6l0vjgcJeU5
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:26 -0000

From: Daniel Axtens <dja@axtens.net>

If we have an error in grub_file_open() before we free device_name, we
will leak it.

Free device_name in the error path and null out the pointer in the good
path once we free it there.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/file.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/kern/file.c b/grub-core/kern/file.c
index df24c1fd4..8d48fd50d 100644
--- a/grub-core/kern/file.c
+++ b/grub-core/kern/file.c
@@ -79,6 +79,7 @@ grub_file_open (const char *name, enum grub_file_type type)
 
   device = grub_device_open (device_name);
   grub_free (device_name);
+  device_name = NULL;
   if (! device)
     goto fail;
 
@@ -131,6 +132,7 @@ grub_file_open (const char *name, enum grub_file_type type)
   return file;
 
  fail:
+  grub_free (device_name);
   if (device)
     grub_device_close (device);
 
-- 
2.11.0


