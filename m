Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PV-00070t-3H
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34892)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PK-0006sS-R4
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:08 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57628)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P3-0000Nq-T0
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:06 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxxHb180801
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=YTAWGMmAsnza2zV1dMVKPRn/1t/PbrKff4T7FU1WUNQ=;
 b=gG2xKaWA92hrDJ4nxgHoB62FOAdNovMLshYEFafbhZ7WxEHFqf0pjcp68fSuhXcRKEqT
 zVG4WE1DfkkbMfA7Dr8w4vQSeXtlqEVY3J1jCD2ikI3eSjzVKTGCm9pqdG1YBs7FvjFc
 a4t+o1yy10Cu8Pw35a20LcU+03YfikWpugjxGpFSo7U79Y5ZAgibjJ5vWPz8WMGw3MuB
 ZIzsBUrjRqZzZUkxSbu7+xM6FiLjXb68Y8TTu5mTuw8qDLEg8VUQAU7/qJ4EIG4rZEib
 Z7REElVtDhlxBjWcwv0NTApswHfAv0+NPMGpR4uZTsdiXd66yPWLgNVK5zdSGlacbOZ7 dQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 371hhc21ux-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:45 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zik067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:44 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-9
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=O+UMrnVafdzDRsyc7XJGafLbMpsP2WlNCMKMrxvJkY111Q+dd4ugw968nGUg0dUoCx2y3Ujb0RtcT8WlB3MtDBw4e1RkjHADGr6NM6vrXBazTmXuQj1sGk5qSpLie3D/IKrZqKY5broFU3BuPNGaVdhf27AWJ0M9Ia1zfSeC1c+/em3aWFDidSfTjKesf/xLcptECLoRQuApf5SrHi8BXqgXOX6lavuv/EOjJLiEnLfpiLn12m10tV20vsEUqtxrOiBbAxUPj1q1erUgymVuWdyIc1A5nMCT/KFq5tZGjtOCPs+KKcfU2YBd7Rt1ShtZQqkvy6f+3n0mdNmG+YQSMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YTAWGMmAsnza2zV1dMVKPRn/1t/PbrKff4T7FU1WUNQ=;
 b=oBkxeoz9vdtnEBxKhJzpcT7Mlh8+/Ch2jJJbMO2P44jytMzdqXFRhWGBOm3SPanP0HD1oySAnLoDfcp9C4yDuWlH+aMpltrq18RFgBb+5+Z3ZVuhYCEuj9mcgrPze7WG9WDEIeiS05rgJxweqiTke4DFSLlsA6jkogdIRdfFMna6p8iBOGrVssOguOx2p8xdXW3KFkhIZ1OWyzpNTtFGFEyIFsmvI+gU6ZeS1Isv4kbttZlvwT8r611R4/oJtXR8TC5VlCRwA7lh3Uxo0HFH61G5WHdov6G0f5av6vvpgVwQrbaXfHe1sm7bKsrwvh4uLGzSUndSj+b+0MAkgZzUnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YTAWGMmAsnza2zV1dMVKPRn/1t/PbrKff4T7FU1WUNQ=;
 b=J/kGo/CBSIYGe2l946htLikawiRU7Ph0txPNj8pXCUfaqakH9Eg3Ih2RwUKCoYSTuHtopj9Cy17NOyTCl2BQGspyMLPB7OTQ3EQOtSMSE3Gz1zf4vYsUJPsmMcNSrkFwIfRpJEv9fq68X1tPV+TGYICNWpTBYWGh8TOQG93Vr+o=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:41 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:41 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 109/117] util/mkimage: Add an option to import SBAT
 metadata into a .sbat section
Date: Tue,  2 Mar 2021 19:01:56 +0100
Message-Id: <20210302180204.23887-109-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:13 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 4be6cb99-2f99-46a1-03c8-08d8dda596c8
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-MinimumUrlDomainAge: github.com#4893
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB4887ED4C79FBD13CE4DEFCE9E3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:741;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: LXcGRoFVoBUuS6I+hNaj2Wyn8Uh6Tj9KuABtiw+dUrQGaGqNX3Z6dZruDmiHKMjwLVZeXM1+KeBirY+ZAJhZBOnR5sFqlgo1GGvvuL/4ld5es7V0t7PKwrX2pyZeABrpsd8LRh6qC1yhrXr60dG7mg96Fqqq1Xr4q+lD5k/PeHQFIomX73ZXtwUFqgEFiHA7lDR6ofpbbjrs2v1AnnYSt1vwmFOWePipVvF9FOu6XQRHL3sm1DQnO1yiBoHE6uJTWz9plOBlG8bRZpy7Tp5NLdrfzjDyzGuxBcbRgkFKxIUrTPXnVUTLjkzepTKODlPEWBKV0uveMuiRZ4ieliIU6jnGJ/G3nmdsdJcz9zbiSXIFk1v21XdTM5nU8wsg5PQ21FB5AHbufI54fCqZvoVQPlgIvcB2BeWj3lR38vF7cXoZK+9OVDahFfJkHGcez+0Nd+QwxHl79o+a/UpQzkXtIWVFwUz1KHLd8xEpt7xeYgMFXKuvuwkjjMhU16SixjlHFoatjJHUTBJ9yJfiQLI1mxPxZYzaBJ20iXSzbre4rYD7jMvi0t9A0JSKmdCDOrbcvKgCLRpip5FeO9gHShDPxe6zaowuLy9JQpgg/qSTGdeU8UB04LO4Eb+IB4xi8xGCKbdmWJiHv9xdvDKVjjgOWw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002)(15650500001)(142923001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?CR3HI//AYcUElbtgmG+mkB6P78GMtwL7NHKdD+xDsZOG1kZXk3dED/QextWQ?=
 =?us-ascii?Q?f+tZpyhs3EgJzH8b/PQNDI9ZE/Yay2yHHNc9W5gv/WGYKtKCPiXLtuaCsmRi?=
 =?us-ascii?Q?+4CwhP9rXdJsHLDWSLo98xjXhiFKaxuFPe//wbpEFmh0Xcw/o/hd5T3to4XY?=
 =?us-ascii?Q?GpB9pgCgz//vv50xS1LxGy5DMQ7d+hUZXC5w1kosQhyICjd/IBtF04omqfSD?=
 =?us-ascii?Q?czkDFtHx7mK+IL1/vkiTr4W16KbxCfxEld/Cr+W+BKQCZBEQzv2l/0SEl//D?=
 =?us-ascii?Q?k63D7GnDYAVAqGqir0ElTNVEeBx8ZcapEcozPRQTVDkmX9NlJ36fBn8FC7N6?=
 =?us-ascii?Q?xtMT1h5oTicTIAQP9AtuCrykXhnm99YcWRtVw47QEYEFpQQEQvak3JNHy06C?=
 =?us-ascii?Q?PgORCoXNMlFJDpSBmXa7oAWizJC7T0vAAb/+HHJ87zuKgsZwUDUxumG3lrJT?=
 =?us-ascii?Q?EjPYlFkTu2NdVh7Rdihjb1e/AXqtpazFFxL482v7zRvZyHLmqfzlGWcCFf9x?=
 =?us-ascii?Q?jiybIfLly+Tq503F/GYpzCoyBplXqGIAUbPY2z/cBPMmrGEO5dzZej3eRNRc?=
 =?us-ascii?Q?o5FrBqnVOL4uXpxGyNI22W2t8SVpDIbGOiRAT21KienDQXjXghpHOFwZOAS8?=
 =?us-ascii?Q?fNhtQSpvHcjE6b4k12gU9AqN1WODwK5zHFAFPsc/4BVOyv1MBJjCtGNce8uq?=
 =?us-ascii?Q?yrcaitslLuF7KX1TdXUZYTuW2VZ7MEszQfiH6Ohr3oDH+ciVkoeJkJOV07kF?=
 =?us-ascii?Q?rKyQa404cvdetne01WgxaJG8rT9TgZGfWvvCvcY3GxZ/TO77evTpBDFqx5Pv?=
 =?us-ascii?Q?2jsjPGymt+mnDVJLFFGTUa2XGOqy0Wgu/Eu3WffmBujdu4i6caDYGI0mooRM?=
 =?us-ascii?Q?VZuSkNbBiOBQosBc0V+UPg36gGlZy83PZc15BSEDw7iGgm2hX3ldqRbhn3hu?=
 =?us-ascii?Q?vmpJ6+bjHZWfkTLqXZ/pTaCobOM1vgIRt8+lMSK/1LaTuw+yvHvv/kvcR6Qm?=
 =?us-ascii?Q?1kxtGRy1WQsISCp9vNGFQ/YUf6u4SEfNQwWIA5//av1EVTxXH0qhuAxCS4NK?=
 =?us-ascii?Q?AjlbdmXFbQG/9kuMrWKhePcy7ksQTuKGqU/aAxYyMSXauOxuBDGtqnK0Tsjz?=
 =?us-ascii?Q?/LJCMefwtUXso8FKhMimbpaU4A9hwpCSFhhTltTOfgXk17XimZLPMJ6+MZoM?=
 =?us-ascii?Q?femdghwEHRJQbJoAS1f5znVvIUbhdFM8kvVS0B3/eVLtOaKjWPm9uOJEjliC?=
 =?us-ascii?Q?ovj8peQLi79i9eiNlEWv7YTMymZPpr0Dkum2YzBaPHnz3B0/gXg5EzjOOKyl?=
 =?us-ascii?Q?C7OL/a+Ll/rZVvqFZejiV2Tx?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4be6cb99-2f99-46a1-03c8-08d8dda596c8
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:14.3127 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: avy7DYAS4bIFGsFJ/76lWkSZ/ypfQs6+NpgZglm9nEZmSp7v9AjPyG5c/xL7pjNiWOx+7WYRNXY0m3Es4go+Cw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4887
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1015
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:06:09 -0000

From: Peter Jones <pjones@redhat.com>

Add a --sbat option to the grub-mkimage tool which allows us to import
an SBAT metadata formatted as a CSV file into a .sbat section of the
EFI binary.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 docs/grub.texi              | 19 +++++++++++++++++++
 include/grub/util/install.h |  3 ++-
 include/grub/util/mkimage.h |  1 +
 util/grub-install-common.c  |  2 +-
 util/grub-mkimage.c         | 15 ++++++++++++++-
 util/mkimage.c              | 43 ++++++++++++++++++++++++++++++++++++-------
 6 files changed, 73 insertions(+), 10 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index c5fc3904f..81b90947a 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -5784,6 +5784,7 @@ environment variables and commands are listed in the same order.
 * Authentication and authorisation:: Users and access control
 * Using digital signatures::         Booting digitally signed code
 * UEFI secure boot and shim::        Booting digitally signed PE files
+* Secure Boot Advanced Targeting::   Embedded information for generation number based revocation
 * Measured Boot::                    Measuring boot components
 * Lockdown::                         Lockdown when booting on a secure setup
 @end menu
@@ -5958,6 +5959,24 @@ and @command{memrw} will not be available when the UEFI secure boot is enabled.
 This is done for security reasons and are enforced by the GRUB Lockdown mechanism
 (@pxref{Lockdown}).
 
+@node Secure Boot Advanced Targeting
+@section Embedded information for generation number based revocation
+
+The Secure Boot Advanced Targeting (SBAT) is a mechanism to allow the revocation
+of components in the boot path by using generation numbers embedded into the EFI
+binaries. The SBAT metadata is located in an .sbat data section that has set of
+UTF-8 strings as comma-separated values (CSV). See
+@uref{https://github.com/rhboot/shim/blob/main/SBAT.md} for more details.
+
+To add a data section containing the SBAT information into the binary, the
+@option{--sbat} option of @command{grub-mkimage} command should be used. The content
+of a CSV file, encoded with UTF-8, is copied as is to the .sbat data section into
+the generated EFI binary. The CSV file can be stored anywhere on the file system.
+
+@example
+grub-mkimage -O x86_64-efi -o grubx64.efi -p '(tftp)/grub' --sbat sbat.csv efinet tftp
+@end example
+
 @node Measured Boot
 @section Measuring boot components
 
diff --git a/include/grub/util/install.h b/include/grub/util/install.h
index 8cbbc4139..3736a16aa 100644
--- a/include/grub/util/install.h
+++ b/include/grub/util/install.h
@@ -183,7 +183,8 @@ grub_install_generate_image (const char *dir, const char *prefix,
 			     char *config_path,
 			     const struct grub_install_image_target_desc *image_target,
 			     int note,
-			     grub_compression_t comp, const char *dtb_file);
+			     grub_compression_t comp, const char *dtb_file,
+			     const char *sbat_path);
 
 const struct grub_install_image_target_desc *
 grub_install_get_image_target (const char *arg);
diff --git a/include/grub/util/mkimage.h b/include/grub/util/mkimage.h
index ba9f568f6..3819a6744 100644
--- a/include/grub/util/mkimage.h
+++ b/include/grub/util/mkimage.h
@@ -24,6 +24,7 @@ struct grub_mkimage_layout
   size_t exec_size;
   size_t kernel_size;
   size_t bss_size;
+  size_t sbat_size;
   grub_uint64_t start_address;
   void *reloc_section;
   size_t reloc_size;
diff --git a/util/grub-install-common.c b/util/grub-install-common.c
index 08d3eb668..56dcb52bf 100644
--- a/util/grub-install-common.c
+++ b/util/grub-install-common.c
@@ -536,7 +536,7 @@ grub_install_make_image_wrap_file (const char *dir, const char *prefix,
   grub_install_generate_image (dir, prefix, fp, outname,
 			       modules.entries, memdisk_path,
 			       pubkeys, npubkeys, config_path, tgt,
-			       note, compression, dtb);
+			       note, compression, dtb, NULL);
   while (dc--)
     grub_install_pop_module ();
 }
diff --git a/util/grub-mkimage.c b/util/grub-mkimage.c
index 912564e36..75b884710 100644
--- a/util/grub-mkimage.c
+++ b/util/grub-mkimage.c
@@ -81,6 +81,7 @@ static struct argp_option options[] = {
   {"output",  'o', N_("FILE"), 0, N_("output a generated image to FILE [default=stdout]"), 0},
   {"format",  'O', N_("FORMAT"), 0, 0, 0},
   {"compression",  'C', "(xz|none|auto)", 0, N_("choose the compression to use for core image"), 0},
+  {"sbat", 's', N_("FILE"), 0, N_("SBAT metadata"), 0},
   {"verbose",     'v', 0,      0, N_("print verbose messages."), 0},
   { 0, 0, 0, 0, 0, 0 }
 };
@@ -123,6 +124,7 @@ struct arguments
   size_t npubkeys;
   char *font;
   char *config;
+  char *sbat;
   int note;
   const struct grub_install_image_target_desc *image_target;
   grub_compression_t comp;
@@ -224,6 +226,13 @@ argp_parser (int key, char *arg, struct argp_state *state)
       arguments->prefix = xstrdup (arg);
       break;
 
+    case 's':
+      if (arguments->sbat)
+	free (arguments->sbat);
+
+      arguments->sbat = xstrdup (arg);
+      break;
+
     case 'v':
       verbosity++;
       break;
@@ -309,7 +318,8 @@ main (int argc, char *argv[])
 			       arguments.memdisk, arguments.pubkeys,
 			       arguments.npubkeys, arguments.config,
 			       arguments.image_target, arguments.note,
-			       arguments.comp, arguments.dtb);
+			       arguments.comp, arguments.dtb,
+			       arguments.sbat);
 
   if (grub_util_file_sync (fp) < 0)
     grub_util_error (_("cannot sync `%s': %s"), arguments.output ? : "stdout",
@@ -328,5 +338,8 @@ main (int argc, char *argv[])
   if (arguments.output)
     free (arguments.output);
 
+  if (arguments.sbat)
+    free (arguments.sbat);
+
   return 0;
 }
diff --git a/util/mkimage.c b/util/mkimage.c
index 8b475a691..b354ec1d9 100644
--- a/util/mkimage.c
+++ b/util/mkimage.c
@@ -869,12 +869,13 @@ grub_install_generate_image (const char *dir, const char *prefix,
 			     char *memdisk_path, char **pubkey_paths,
 			     size_t npubkeys, char *config_path,
 			     const struct grub_install_image_target_desc *image_target,
-			     int note, grub_compression_t comp, const char *dtb_path)
+			     int note, grub_compression_t comp, const char *dtb_path,
+			     const char *sbat_path)
 {
   char *kernel_img, *core_img;
   size_t total_module_size, core_size;
   size_t memdisk_size = 0, config_size = 0;
-  size_t prefix_size = 0, dtb_size = 0;
+  size_t prefix_size = 0, dtb_size = 0, sbat_size = 0;
   char *kernel_path;
   size_t offset;
   struct grub_util_path_list *path_list, *p;
@@ -925,6 +926,9 @@ grub_install_generate_image (const char *dir, const char *prefix,
       total_module_size += dtb_size + sizeof (struct grub_module_header);
     }
 
+  if (sbat_path != NULL && image_target->id != IMAGE_EFI)
+    grub_util_error (_(".sbat section can be embedded into EFI images only"));
+
   if (config_path)
     {
       config_size = ALIGN_ADDR (grub_util_get_image_size (config_path) + 1);
@@ -1289,8 +1293,9 @@ grub_install_generate_image (const char *dir, const char *prefix,
       break;
     case IMAGE_EFI:
       {
-	char *pe_img, *header;
+	char *pe_img, *pe_sbat, *header;
 	struct grub_pe32_section_table *section;
+	size_t n_sections = 4;
 	size_t scn_size;
 	grub_uint32_t vma, raw_data;
 	size_t pe_size, header_size;
@@ -1305,8 +1310,15 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	  header_size = EFI64_HEADER_SIZE;
 
 	vma = raw_data = header_size;
+
+	if (sbat_path != NULL)
+	  {
+	    sbat_size = ALIGN_ADDR (grub_util_get_image_size (sbat_path));
+	    sbat_size = ALIGN_UP (sbat_size, GRUB_PE32_FILE_ALIGNMENT);
+	  }
+
 	pe_size = ALIGN_UP (header_size + core_size, GRUB_PE32_FILE_ALIGNMENT) +
-          ALIGN_UP (layout.reloc_size, GRUB_PE32_FILE_ALIGNMENT);
+          ALIGN_UP (layout.reloc_size, GRUB_PE32_FILE_ALIGNMENT) + sbat_size;
 	header = pe_img = xcalloc (1, pe_size);
 
 	memcpy (pe_img + raw_data, core_img, core_size);
@@ -1321,7 +1333,10 @@ grub_install_generate_image (const char *dir, const char *prefix,
 					      + GRUB_PE32_SIGNATURE_SIZE);
 	c->machine = grub_host_to_target16 (image_target->pe_target);
 
-	c->num_sections = grub_host_to_target16 (4);
+	if (sbat_path != NULL)
+	  n_sections++;
+
+	c->num_sections = grub_host_to_target16 (n_sections);
 	c->time = grub_host_to_target32 (STABLE_EMBEDDING_TIMESTAMP);
 	c->characteristics = grub_host_to_target16 (GRUB_PE32_EXECUTABLE_IMAGE
 						    | GRUB_PE32_LINE_NUMS_STRIPPED
@@ -1383,7 +1398,8 @@ grub_install_generate_image (const char *dir, const char *prefix,
 				   GRUB_PE32_SCN_MEM_READ);
 
 	scn_size = ALIGN_UP (layout.kernel_size - layout.exec_size, GRUB_PE32_FILE_ALIGNMENT);
-	PE_OHDR (o32, o64, data_size) = grub_host_to_target32 (scn_size +
+	/* ALIGN_UP (sbat_size, GRUB_PE32_FILE_ALIGNMENT) is done earlier. */
+	PE_OHDR (o32, o64, data_size) = grub_host_to_target32 (scn_size + sbat_size +
 							       ALIGN_UP (total_module_size,
 									 GRUB_PE32_FILE_ALIGNMENT));
 
@@ -1394,7 +1410,7 @@ grub_install_generate_image (const char *dir, const char *prefix,
 				   GRUB_PE32_SCN_MEM_READ |
 				   GRUB_PE32_SCN_MEM_WRITE);
 
-	scn_size = pe_size - layout.reloc_size - raw_data;
+	scn_size = pe_size - layout.reloc_size - sbat_size - raw_data;
 	section = init_pe_section (image_target, section, "mods",
 				   &vma, scn_size, image_target->section_align,
 				   &raw_data, scn_size,
@@ -1402,6 +1418,19 @@ grub_install_generate_image (const char *dir, const char *prefix,
 				   GRUB_PE32_SCN_MEM_READ |
 				   GRUB_PE32_SCN_MEM_WRITE);
 
+	if (sbat_path != NULL)
+	  {
+	    pe_sbat = pe_img + raw_data;
+	    grub_util_load_image (sbat_path, pe_sbat);
+
+	    section = init_pe_section (image_target, section, ".sbat",
+				       &vma, sbat_size,
+				       image_target->section_align,
+				       &raw_data, sbat_size,
+				       GRUB_PE32_SCN_CNT_INITIALIZED_DATA |
+				       GRUB_PE32_SCN_MEM_READ);
+	  }
+
 	scn_size = layout.reloc_size;
 	PE_OHDR (o32, o64, base_relocation_table.rva) = grub_host_to_target32 (vma);
 	PE_OHDR (o32, o64, base_relocation_table.size) = grub_host_to_target32 (scn_size);
-- 
2.11.0


