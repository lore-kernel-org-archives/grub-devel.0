Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pUj8s-0006xQ-9k
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2023 02:02:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pUj8i-0006uI-19
 for grub-devel@gnu.org; Wed, 22 Feb 2023 02:02:08 -0500
Received: from mail-am6eur05on2057.outbound.protection.outlook.com
 ([40.107.22.57] helo=EUR05-AM6-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pUj8f-0006lx-00
 for grub-devel@gnu.org; Wed, 22 Feb 2023 02:02:07 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=c26h3AhZNgltDIckoSGqSYGtXpFk8NtFxjov6CUYKXIqI8N6slaee1xhnb6aQtEVlFpIkyfzAJ9q+asHXeWu4nMSFX2PwtPUAG1uYTghKjjTu18iSpFTuYKpLMtk5hWdCeU626VjLclJTlXMAFrccnfrBGe3njPDlK34qNsQKhebEqIkZTUaN379ON4TzxYhw5RS3oDiaOmZ1oM74kNEiko6xoWUO5kiuNMyazq9x4O7J/C5y74fdbA16T2ln5rCM9Rv4SevT88Rnu+eiQyA3ecM0QLy5W/UFZXJ6u66FYpF5T3ITU/VmrjfDYCn1ZOBr9gwIEk3tBnl8DhJP967TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XqLfKyDnwUW4yyzLyQtOAU1GXyJCCsMOoRLVelL/U+k=;
 b=XUWwATgrZ2KKUshk+2uma0U09Vb5FwbZVudUzbGakaHTmtnalgOwBhW0tATgauW6mpEpaN8zsam1kqBwh1IcklXBGlgHfX5T7lQU4Vw8Sr8smfMvbllmwUZpxzRM5bmf0QQdKILwAxbF+ZmFJKorERXe4v87+ZxeHm0mUANcBKpOJRdx5SP/S0oiA5n9qypR+T3ds1lWPafftrhc7wRSFHMf0jd5iwmiptKipSYMKoqehszQk1gfkggEE1sUWnKTdA9nk6GZMD6qa5dufBpC6dcCpfP7oIwfS0oU5HpA3/A4iH4eVrLvoRz/xWDC3xXun4Gp/a8y4gIGeTUlWr3UEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XqLfKyDnwUW4yyzLyQtOAU1GXyJCCsMOoRLVelL/U+k=;
 b=Vpp8IPKL+5vKh5lAsMsobcap3DUbyvOjB22QiPFkmex/ejhhwQL4xwzpupi55zxsbgxd+GDvdLQsDwPH5DpVlBaPQKQNflaE5SMgdz8p8lvuNmV1I2/n9nVAQa7gAsDp5XiuupN6zVT6qX20ud2dcmUVqCtrnWFCh/M1XfvWvjUkjmsQ290JzzI6rXn8R6aJnNyMX4YkeggaAtzOu0eSYzY8VzOH+wgpLQ6GvPt+pdY49gh2oxNMPHqxstwIRcPXu3mxYNVf+ysvHKadO2+vwhZ6pu9OSuVqFxgu32Hid+XoZP6VsCXGGkgowU4BV7S46RPHGP6JIxglgbwLPi1fGA==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by DBBPR04MB7980.eurprd04.prod.outlook.com (2603:10a6:10:1f0::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6134.19; Wed, 22 Feb
 2023 07:01:45 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a%6]) with mapi id 15.20.6111.021; Wed, 22 Feb 2023
 07:01:45 +0000
From: Gary Lin <glin@suse.com>
To: grub-devel@gnu.org
Cc: 'Hernan Gatta ' <hegatta@linux.microsoft.com>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Subject: [PATCH 09/14] tpm2: declare the input arguments of TPM2 functions as
 const
Date: Wed, 22 Feb 2023 15:00:49 +0800
Message-Id: <20230222070054.5122-10-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230222070054.5122-1-glin@suse.com>
References: <20230222070054.5122-1-glin@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR0P281CA0006.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:15::11) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|DBBPR04MB7980:EE_
X-MS-Office365-Filtering-Correlation-Id: 66a83433-d149-4aae-fcce-08db14a2a8db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 0SWgkLdYBi0sE44W1YuKwy+Mj0Lxz5S1eXk1oRe4XmDmMO8vyf752JM7pBP9ySxn2A3+Ap3FWEYsP3XswONTZy0yT+BirlLRzSeGSuvz8dW8sFr6a9xBCzbvdeGuJU4K1A4+TvBas/i4qIEZi+yFUKl3UjpojgEGncbAYRDuVWlpwVZb7MkvB9noeLK0xPkUjVTtrGyEkIESoVnuI62mChHtKkZotGmigMd9Vs2uomCGZCrVAez3emXbxzvN4XAX2be3hiyfNdvTX0ulikTFVTJfmpNGBizHs1t/5yROzkBmwDz6RVvpwmc1elBsiJJXqDBJ8tTyDWmGdH7pluV1hkSOWE4xlm1bYblieqD03BWdntz9aZgXikwn5VAKdi3lLCvmwy2M8UuGyFVFYgSja+VGugsbguuoeyO0QAKNOUTaSUNTRyrPJBveE2EuQN4VzyUeKcw/t9DvgOR5+Kx+dxyzbVAo+G3cPX9Y4n3vllEyy8d9GaPnbNJgNrFnWWstXT83Xf+aM+/qCKY+x+pI0fjA8uN+xviaAPTQ/FG41lUDbgHuP39284gP8tXh4f5QI35KbzSCUlcSa3jXX7LMrV4INzZeLxx580Wm7YmSJyBVjYhyrFMLeG/rG8XQr3EPMRezmnAL308Ms5N8o7nHQA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(376002)(396003)(346002)(366004)(39860400002)(136003)(451199018)(316002)(83380400001)(19627235002)(54906003)(478600001)(38100700002)(36756003)(2906002)(86362001)(30864003)(66946007)(66556008)(66476007)(6916009)(4326008)(8676002)(41300700001)(8936002)(5660300002)(7416002)(2616005)(6486002)(26005)(186003)(6512007)(6506007)(1076003)(107886003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3sIotjZT+zX1KPbR7EwWD9rh3rYsXOwY/T4TNeRdxAqBCEm7/Xz7sMV4MBj7?=
 =?us-ascii?Q?o9Osf40DBKGbsMl3KU1gU+pFaDxWcLW4Cg0OIfIpBrmvIbZ21bXAWJpOboFa?=
 =?us-ascii?Q?jpSpOuPjvSRSLdso2LSDtAOoUnAG4s1BwkE/D86HCIaVIwGZedEKzziW/HgO?=
 =?us-ascii?Q?tVYqiXrhu3t+Bt+YpTdSADdxN4wYghz3kMMz/zXT6VwPt8FJV78q8DqU8tHL?=
 =?us-ascii?Q?kTwvxTQ6XkwZSHCCgLZraK1OGo4dAtqEOc2QmJnTfyOi6NVUVl190Yn4gvHs?=
 =?us-ascii?Q?LxYq4mONChQ/flM+/nYXEUyMJDJdx9KtIkdyyFbbqXJb1uSelafY+GU2JIXz?=
 =?us-ascii?Q?IS5FAOadAFgCWWXNdXumSypNrq6qu1xA8jQ/nYX85rkO7guWoWZqa9Ad1iOi?=
 =?us-ascii?Q?upEyc3mF1ixIv27S4MJIsJJ/XIVivv+JSBtWcPG2dRyFSeK/3A/TnJm+nZ5T?=
 =?us-ascii?Q?afp1wYn8fLdHoHUJBheCjO6QsxumX2xX3En0e3KrEeskg1+jCvGTDNSN9iTG?=
 =?us-ascii?Q?ozn3XyjapnHPlRrZ1rCJnuk07/O1/OTKGf01+GtC6SqSlMHzg5SyR+Wpml9a?=
 =?us-ascii?Q?oS5gaEZuQUFgLbihHD0N7Jn/w074If1TztnY3Ou5e1CHPl+YRc8CZGPbCg9G?=
 =?us-ascii?Q?A5NcNpbd4tF9h0UodUoizH34VcC5mIQdpD1Vm2ABUf0mp7bmwndWIxEVj9uY?=
 =?us-ascii?Q?bbEhq2oGafS2QQTt54Gvjc0Sl+uC3bg0ZySNNRKFMmoQUPWFjwkiprGpdVk9?=
 =?us-ascii?Q?rg9oKYk9HIHuBdGa7HOQ1i51TTgbfXFJ0Pxwr8yngnp7+m6K6UptSYK8mMMN?=
 =?us-ascii?Q?WCpCyizipcvaXyFF1q4gvSArxwwlUBVmiPSllFKzbufVgM5F0Eh6rLyL7+2n?=
 =?us-ascii?Q?gno1+lHLcPUBYyJVJk1S+0KIHAamPWw85rBdkhahXvQg28JL3wW0J28AmUWr?=
 =?us-ascii?Q?8hhfM8n/v5vp/Zre+nr1vZRB/gXeHFaztv2duqg7mOVciTUno6Kewb33zPxT?=
 =?us-ascii?Q?2jogkNNeZJUagCck9FkZSAxouWntg48zEH5r1frhzEe/+fuubTf4jLpCfnDE?=
 =?us-ascii?Q?0YMDEw/4oQUDZ5A9da1Jv6ebBdSeoYtUVCfmgoBijl/qFEEg27wv83Jjx+Qw?=
 =?us-ascii?Q?yW6/ffFMy+ESVDwZGQpj4PtBDNZPvnM7R9KWY2msDHOtgPq91MVEEiXCPh/7?=
 =?us-ascii?Q?LSIKloySJ3JaZr1NfhMe5eJsTR4UFS8yZlaGMxAsFv6IyS17lq40By6DKfHx?=
 =?us-ascii?Q?m1Drt+yA8mc3wZrtVCBXhW7qgj0ZTBl4U1XXU93YH7VPyoeBeH+v+pVENqyv?=
 =?us-ascii?Q?MT/iYMhcEbMQGMpJ4soCKQ7Re1Dlp916OF4eVmN2th6efDfYZxNd74CJaeN2?=
 =?us-ascii?Q?KMzhPJsnJa0Bt5nABnajt4NM65gAOQksXSYHCSI27bOEtQY/bPzE1Or9gZkF?=
 =?us-ascii?Q?PuVbs24aP1y30MSlKSTfHbb7pqQNgoUuDyFO83d3wG3JdgpB3O4Nee8l6kWu?=
 =?us-ascii?Q?REz+ZP1QM4lr8ZGp4KCT7avf+j71BYNN6bSEHg0zapKxHSfgO4ZPfYY4F/lk?=
 =?us-ascii?Q?fS+2XTHSUWlnL25p0gEc5y0XYpgw3NLqIAEtrmZh?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66a83433-d149-4aae-fcce-08db14a2a8db
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Feb 2023 07:01:45.7053 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: urEiNIbRhjuEyvZ0/6O3+TGOsxn9/LFT6VF0VC+y8TuPGiNOXIyg7pvens8mxFlO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7980
Received-SPF: pass client-ip=40.107.22.57; envelope-from=GLin@suse.com;
 helo=EUR05-AM6-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Wed, 22 Feb 2023 07:02:08 -0000

The arguments, except the buffer, of the marshal functions are the pure
inputs. Also, the TPM2 command parameters are supposed not changed by
the command. Declare those arguments as 'const' so that the compiler can
help to detect the undesired change on those arguments. Besides, when
looking up the TPM2 command functions, it's easier to tell which arguments
are the command parameters (the constant arguments) and which are the
response parameters.

Signed-off-by: Gary Lin <glin@suse.com>
---
 grub-core/tpm2/mu.c                    | 64 ++++++++++++------------
 grub-core/tpm2/tpm2.c                  | 68 +++++++++++++-------------
 include/grub/tpm2/internal/functions.h | 64 ++++++++++++------------
 include/grub/tpm2/mu.h                 | 64 ++++++++++++------------
 4 files changed, 130 insertions(+), 130 deletions(-)

diff --git a/grub-core/tpm2/mu.c b/grub-core/tpm2/mu.c
index 2492f1305..60907abfa 100644
--- a/grub-core/tpm2/mu.c
+++ b/grub-core/tpm2/mu.c
@@ -49,7 +49,7 @@ grub_tpm2_mu_TPMS_AUTH_COMMAND_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPM2B_Marshal (grub_tpm2_buffer_t buffer,
-			    grub_uint16_t size,
+			    const grub_uint16_t size,
 			    const grub_uint8_t* b)
 {
   grub_tpm2_buffer_pack_u16 (buffer, size);
@@ -60,8 +60,8 @@ grub_tpm2_mu_TPM2B_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMU_SYM_KEY_BITS_Marshal (grub_tpm2_buffer_t buffer,
-					TPMI_ALG_SYM_OBJECT algorithm,
-					TPMU_SYM_KEY_BITS *p)
+					const TPMI_ALG_SYM_OBJECT algorithm,
+					const TPMU_SYM_KEY_BITS *p)
 {
   switch (algorithm)
     {
@@ -78,8 +78,8 @@ grub_tpm2_mu_TPMU_SYM_KEY_BITS_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMU_SYM_MODE_Marshal (grub_tpm2_buffer_t buffer,
-				    TPMI_ALG_SYM_OBJECT algorithm,
-				    TPMU_SYM_MODE *p)
+				    const TPMI_ALG_SYM_OBJECT algorithm,
+				    const TPMU_SYM_MODE *p)
 {
   switch (algorithm)
     {
@@ -96,7 +96,7 @@ grub_tpm2_mu_TPMU_SYM_MODE_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMT_SYM_DEF_Marshal (grub_tpm2_buffer_t buffer,
-				   TPMT_SYM_DEF *p)
+				   const TPMT_SYM_DEF *p)
 {
   grub_tpm2_buffer_pack_u16 (buffer, p->algorithm);
   grub_tpm2_mu_TPMU_SYM_KEY_BITS_Marshal (buffer, p->algorithm, &p->keyBits);
@@ -134,7 +134,7 @@ grub_tpm2_mu_TPMA_OBJECT_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMS_SCHEME_XOR_Marshal (grub_tpm2_buffer_t buffer,
-				      TPMS_SCHEME_XOR *p)
+				      const TPMS_SCHEME_XOR *p)
 {
   grub_tpm2_buffer_pack_u16 (buffer, p->hashAlg);
   grub_tpm2_buffer_pack_u16 (buffer, p->kdf);
@@ -142,15 +142,15 @@ grub_tpm2_mu_TPMS_SCHEME_XOR_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMS_SCHEME_HMAC_Marshal (grub_tpm2_buffer_t buffer,
-				       TPMS_SCHEME_HMAC *p)
+				       const TPMS_SCHEME_HMAC *p)
 {
   grub_tpm2_buffer_pack_u16 (buffer, p->hashAlg);
 }
 
 void
 grub_tpm2_mu_TPMU_SCHEME_KEYEDHASH_Marshal (grub_tpm2_buffer_t buffer,
-					    TPMI_ALG_KEYEDHASH_SCHEME scheme,
-					    TPMU_SCHEME_KEYEDHASH *p)
+					    const TPMI_ALG_KEYEDHASH_SCHEME scheme,
+					    const TPMU_SCHEME_KEYEDHASH *p)
 {
   switch (scheme)
     {
@@ -170,7 +170,7 @@ grub_tpm2_mu_TPMU_SCHEME_KEYEDHASH_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMT_KEYEDHASH_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
-					    TPMT_KEYEDHASH_SCHEME *p)
+					    const TPMT_KEYEDHASH_SCHEME *p)
 {
   grub_tpm2_buffer_pack_u16 (buffer, p->scheme);
   grub_tpm2_mu_TPMU_SCHEME_KEYEDHASH_Marshal (buffer, p->scheme, &p->details);
@@ -178,14 +178,14 @@ grub_tpm2_mu_TPMT_KEYEDHASH_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMS_KEYEDHASH_PARMS_Marshal (grub_tpm2_buffer_t buffer,
-					   TPMS_KEYEDHASH_PARMS *p)
+					   const TPMS_KEYEDHASH_PARMS *p)
 {
   grub_tpm2_mu_TPMT_KEYEDHASH_SCHEME_Marshal (buffer, &p->scheme);
 }
 
 void
 grub_tpm2_mu_TPMT_SYM_DEF_OBJECT_Marshal (grub_tpm2_buffer_t buffer,
-					  TPMT_SYM_DEF_OBJECT *p)
+					  const TPMT_SYM_DEF_OBJECT *p)
 {
   grub_tpm2_buffer_pack_u16 (buffer, p->algorithm);
   grub_tpm2_mu_TPMU_SYM_KEY_BITS_Marshal (buffer, p->algorithm, &p->keyBits);
@@ -194,8 +194,8 @@ grub_tpm2_mu_TPMT_SYM_DEF_OBJECT_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMU_ASYM_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
-				       TPMI_ALG_RSA_DECRYPT scheme,
-				       TPMU_ASYM_SCHEME *p __attribute__ ((unused)))
+				       const TPMI_ALG_RSA_DECRYPT scheme,
+				       const TPMU_ASYM_SCHEME *p __attribute__ ((unused)))
 {
   switch (scheme)
     {
@@ -210,7 +210,7 @@ grub_tpm2_mu_TPMU_ASYM_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMT_RSA_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
-				      TPMT_RSA_SCHEME *p)
+				      const TPMT_RSA_SCHEME *p)
 {
   grub_tpm2_buffer_pack_u16 (buffer, p->scheme);
   grub_tpm2_mu_TPMU_ASYM_SCHEME_Marshal (buffer, p->scheme, &p->details);
@@ -218,7 +218,7 @@ grub_tpm2_mu_TPMT_RSA_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMS_RSA_PARMS_Marshal (grub_tpm2_buffer_t buffer,
-				     TPMS_RSA_PARMS *p)
+				     const TPMS_RSA_PARMS *p)
 {
   grub_tpm2_mu_TPMT_SYM_DEF_OBJECT_Marshal (buffer, &p->symmetric);
   grub_tpm2_mu_TPMT_RSA_SCHEME_Marshal (buffer, &p->scheme);
@@ -228,14 +228,14 @@ grub_tpm2_mu_TPMS_RSA_PARMS_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMS_SYMCIPHER_PARMS_Marshal (grub_tpm2_buffer_t buffer,
-					   TPMS_SYMCIPHER_PARMS *p)
+					   const TPMS_SYMCIPHER_PARMS *p)
 {
   grub_tpm2_mu_TPMT_SYM_DEF_OBJECT_Marshal (buffer, &p->sym);
 }
 
 void
 grub_tpm2_mu_TPMT_ECC_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
-				      TPMT_ECC_SCHEME *p)
+				      const TPMT_ECC_SCHEME *p)
 {
   grub_tpm2_buffer_pack_u16 (buffer, p->scheme);
   grub_tpm2_mu_TPMU_ASYM_SCHEME_Marshal (buffer, p->scheme, &p->details);
@@ -243,8 +243,8 @@ grub_tpm2_mu_TPMT_ECC_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMU_KDF_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
-				      TPMI_ALG_KDF scheme,
-				      TPMU_KDF_SCHEME *p)
+				      const TPMI_ALG_KDF scheme,
+				      const TPMU_KDF_SCHEME *p)
 {
   switch (scheme)
     {
@@ -270,7 +270,7 @@ grub_tpm2_mu_TPMU_KDF_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMT_KDF_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
-				      TPMT_KDF_SCHEME *p)
+				      const TPMT_KDF_SCHEME *p)
 {
   grub_tpm2_buffer_pack_u16 (buffer, p->scheme);
   grub_tpm2_mu_TPMU_KDF_SCHEME_Marshal (buffer, p->scheme, &p->details);
@@ -278,7 +278,7 @@ grub_tpm2_mu_TPMT_KDF_SCHEME_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMS_ECC_PARMS_Marshal (grub_tpm2_buffer_t buffer,
-				     TPMS_ECC_PARMS *p)
+				     const TPMS_ECC_PARMS *p)
 {
   grub_tpm2_mu_TPMT_SYM_DEF_OBJECT_Marshal (buffer, &p->symmetric);
   grub_tpm2_mu_TPMT_ECC_SCHEME_Marshal (buffer, &p->scheme);
@@ -288,8 +288,8 @@ grub_tpm2_mu_TPMS_ECC_PARMS_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMU_PUBLIC_PARMS_Marshal (grub_tpm2_buffer_t buffer,
-					grub_uint32_t type,
-					TPMU_PUBLIC_PARMS *p)
+					const grub_uint32_t type,
+					const TPMU_PUBLIC_PARMS *p)
 {
   switch (type)
     {
@@ -313,7 +313,7 @@ grub_tpm2_mu_TPMU_PUBLIC_PARMS_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMS_ECC_POINT_Marshal (grub_tpm2_buffer_t buffer,
-				     TPMS_ECC_POINT *p)
+				     const TPMS_ECC_POINT *p)
 {
   grub_tpm2_mu_TPM2B_Marshal (buffer, p->x.size, p->x.buffer);
   grub_tpm2_mu_TPM2B_Marshal (buffer, p->y.size, p->y.buffer);
@@ -321,8 +321,8 @@ grub_tpm2_mu_TPMS_ECC_POINT_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMU_PUBLIC_ID_Marshal (grub_tpm2_buffer_t buffer,
-				     TPMI_ALG_PUBLIC type,
-				     TPMU_PUBLIC_ID *p)
+				     const TPMI_ALG_PUBLIC type,
+				     const TPMU_PUBLIC_ID *p)
 {
   switch(type)
     {
@@ -344,7 +344,7 @@ grub_tpm2_mu_TPMU_PUBLIC_ID_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMT_PUBLIC_Marshal (grub_tpm2_buffer_t buffer,
-				  TPMT_PUBLIC *p)
+				  const TPMT_PUBLIC *p)
 {
   grub_tpm2_buffer_pack_u16 (buffer, p->type);
   grub_tpm2_buffer_pack_u16 (buffer, p->nameAlg);
@@ -356,7 +356,7 @@ grub_tpm2_mu_TPMT_PUBLIC_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPM2B_PUBLIC_Marshal (grub_tpm2_buffer_t buffer,
-				   TPM2B_PUBLIC *p)
+				   const TPM2B_PUBLIC *p)
 {
   grub_uint32_t start;
   grub_uint16_t size;
@@ -377,7 +377,7 @@ grub_tpm2_mu_TPM2B_PUBLIC_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPMS_SENSITIVE_CREATE_Marshal (grub_tpm2_buffer_t buffer,
-					    TPMS_SENSITIVE_CREATE *p)
+					    const TPMS_SENSITIVE_CREATE *p)
 {
   grub_tpm2_mu_TPM2B_Marshal (buffer, p->userAuth.size, p->userAuth.buffer);
   grub_tpm2_mu_TPM2B_Marshal (buffer, p->data.size, p->data.buffer);
@@ -385,7 +385,7 @@ grub_tpm2_mu_TPMS_SENSITIVE_CREATE_Marshal (grub_tpm2_buffer_t buffer,
 
 void
 grub_tpm2_mu_TPM2B_SENSITIVE_CREATE_Marshal (grub_tpm2_buffer_t buffer,
-					     TPM2B_SENSITIVE_CREATE *sensitiveCreate)
+					     const TPM2B_SENSITIVE_CREATE *sensitiveCreate)
 {
   grub_uint32_t start;
   grub_uint16_t size;
diff --git a/grub-core/tpm2/tpm2.c b/grub-core/tpm2/tpm2.c
index 85bd4ef23..6c476ff31 100644
--- a/grub-core/tpm2/tpm2.c
+++ b/grub-core/tpm2/tpm2.c
@@ -25,8 +25,8 @@
 #include <grub/types.h>
 
 static TPM_RC
-grub_tpm2_submit_command (TPMI_ST_COMMAND_TAG tag,
-			  TPM_CC commandCode,
+grub_tpm2_submit_command (const TPMI_ST_COMMAND_TAG tag,
+			  const TPM_CC commandCode,
 			  TPM_RC *responseCode,
 			  const struct grub_tpm2_buffer *in,
 			  struct grub_tpm2_buffer *out)
@@ -76,12 +76,12 @@ grub_tpm2_submit_command (TPMI_ST_COMMAND_TAG tag,
 }
 
 TPM_RC
-TPM2_CreatePrimary (TPMI_RH_HIERARCHY primaryHandle,
+TPM2_CreatePrimary (const TPMI_RH_HIERARCHY primaryHandle,
 		    const TPMS_AUTH_COMMAND *authCommand,
-		    TPM2B_SENSITIVE_CREATE *inSensitive,
-		    TPM2B_PUBLIC *inPublic,
-		    TPM2B_DATA *outsideInfo,
-		    TPML_PCR_SELECTION *creationPCR,
+		    const TPM2B_SENSITIVE_CREATE *inSensitive,
+		    const TPM2B_PUBLIC *inPublic,
+		    const TPM2B_DATA *outsideInfo,
+		    const TPML_PCR_SELECTION *creationPCR,
 		    TPM_HANDLE *objectHandle,
 		    TPM2B_PUBLIC *outPublic,
 		    TPM2B_CREATION_DATA *creationData,
@@ -165,14 +165,14 @@ TPM2_CreatePrimary (TPMI_RH_HIERARCHY primaryHandle,
 }
 
 TPM_RC
-TPM2_StartAuthSession (TPMI_DH_OBJECT tpmKey,
-		       TPMI_DH_ENTITY bind,
+TPM2_StartAuthSession (const TPMI_DH_OBJECT tpmKey,
+		       const TPMI_DH_ENTITY bind,
 		       const TPMS_AUTH_COMMAND *authCommand,
-		       TPM2B_NONCE *nonceCaller,
-		       TPM2B_ENCRYPTED_SECRET *encryptedSalt,
-		       TPM_SE sessionType,
-		       TPMT_SYM_DEF *symmetric,
-		       TPMI_ALG_HASH authHash,
+		       const TPM2B_NONCE *nonceCaller,
+		       const TPM2B_ENCRYPTED_SECRET *encryptedSalt,
+		       const TPM_SE sessionType,
+		       const TPMT_SYM_DEF *symmetric,
+		       const TPMI_ALG_HASH authHash,
 		       TPMI_SH_AUTH_SESSION *sessionHandle,
 		       TPM2B_NONCE *nonceTpm,
 		       TPMS_AUTH_RESPONSE *authResponse)
@@ -235,10 +235,10 @@ TPM2_StartAuthSession (TPMI_DH_OBJECT tpmKey,
 }
 
 TPM_RC
-TPM2_PolicyPCR (TPMI_SH_POLICY policySessions,
+TPM2_PolicyPCR (const TPMI_SH_POLICY policySessions,
 		const TPMS_AUTH_COMMAND *authCommand,
-		TPM2B_DIGEST *pcrDigest,
-		TPML_PCR_SELECTION *pcrs,
+		const TPM2B_DIGEST *pcrDigest,
+		const TPML_PCR_SELECTION *pcrs,
 		TPMS_AUTH_RESPONSE *authResponse)
 {
   TPM_RC rc;
@@ -285,7 +285,7 @@ TPM2_PolicyPCR (TPMI_SH_POLICY policySessions,
 }
 
 TPM_RC
-TPM2_ReadPublic (TPMI_DH_OBJECT objectHandle,
+TPM2_ReadPublic (const TPMI_DH_OBJECT objectHandle,
 		 const TPMS_AUTH_COMMAND* authCommand,
 		 TPM2B_PUBLIC *outPublic)
 {
@@ -322,10 +322,10 @@ TPM2_ReadPublic (TPMI_DH_OBJECT objectHandle,
 }
 
 TPM_RC
-TPM2_Load (TPMI_DH_OBJECT parent_handle,
-	   TPMS_AUTH_COMMAND const *authCommand,
-	   TPM2B_PRIVATE *inPrivate,
-	   TPM2B_PUBLIC *inPublic,
+TPM2_Load (const TPMI_DH_OBJECT parent_handle,
+	   const TPMS_AUTH_COMMAND *authCommand,
+	   const TPM2B_PRIVATE *inPrivate,
+	   const TPM2B_PUBLIC *inPublic,
 	   TPM_HANDLE *objectHandle,
 	   TPM2B_NAME *name,
 	   TPMS_AUTH_RESPONSE *authResponse)
@@ -383,7 +383,7 @@ TPM2_Load (TPMI_DH_OBJECT parent_handle,
 }
 
 TPM_RC
-TPM2_Unseal (TPMI_DH_OBJECT itemHandle,
+TPM2_Unseal (const TPMI_DH_OBJECT itemHandle,
 	     const TPMS_AUTH_COMMAND *authCommand,
 	     TPM2B_SENSITIVE_DATA *outData,
 	     TPMS_AUTH_RESPONSE *authResponse)
@@ -434,7 +434,7 @@ TPM2_Unseal (TPMI_DH_OBJECT itemHandle,
 }
 
 TPM_RC
-TPM2_FlushContext (TPMI_DH_CONTEXT handle)
+TPM2_FlushContext (const TPMI_DH_CONTEXT handle)
 {
   TPM_RC rc;
   struct grub_tpm2_buffer in;
@@ -465,7 +465,7 @@ TPM2_FlushContext (TPMI_DH_CONTEXT handle)
 
 TPM_RC
 TPM2_PCR_Read (const TPMS_AUTH_COMMAND *authCommand,
-	       TPML_PCR_SELECTION  *pcrSelectionIn,
+	       const TPML_PCR_SELECTION  *pcrSelectionIn,
 	       grub_uint32_t *pcrUpdateCounter,
 	       TPML_PCR_SELECTION *pcrSelectionOut,
 	       TPML_DIGEST *pcrValues,
@@ -524,7 +524,7 @@ TPM2_PCR_Read (const TPMS_AUTH_COMMAND *authCommand,
 }
 
 TPM_RC
-TPM2_PolicyGetDigest (TPMI_SH_POLICY policySession,
+TPM2_PolicyGetDigest (const TPMI_SH_POLICY policySession,
 		      const TPMS_AUTH_COMMAND *authCommand,
 		      TPM2B_DIGEST *policyDigest,
 		      TPMS_AUTH_RESPONSE *authResponse)
@@ -576,12 +576,12 @@ TPM2_PolicyGetDigest (TPMI_SH_POLICY policySession,
 }
 
 TPM_RC
-TPM2_Create (TPMI_DH_OBJECT parentHandle,
+TPM2_Create (const TPMI_DH_OBJECT parentHandle,
 	     const TPMS_AUTH_COMMAND *authCommand,
-	     TPM2B_SENSITIVE_CREATE *inSensitive,
-	     TPM2B_PUBLIC *inPublic,
-	     TPM2B_DATA *outsideInfo,
-	     TPML_PCR_SELECTION *creationPCR,
+	     const TPM2B_SENSITIVE_CREATE *inSensitive,
+	     const TPM2B_PUBLIC *inPublic,
+	     const TPM2B_DATA *outsideInfo,
+	     const TPML_PCR_SELECTION *creationPCR,
 	     TPM2B_PRIVATE *outPrivate,
 	     TPM2B_PUBLIC *outPublic,
 	     TPM2B_CREATION_DATA *creationData,
@@ -660,10 +660,10 @@ TPM2_Create (TPMI_DH_OBJECT parentHandle,
 }
 
 TPM_RC
-TPM2_EvictControl (TPMI_RH_PROVISION auth,
-		   TPMI_DH_OBJECT objectHandle,
+TPM2_EvictControl (const TPMI_RH_PROVISION auth,
+		   const TPMI_DH_OBJECT objectHandle,
 		   const TPMS_AUTH_COMMAND *authCommand,
-		   TPMI_DH_PERSISTENT persistentHandle,
+		   const TPMI_DH_PERSISTENT persistentHandle,
 		   TPMS_AUTH_RESPONSE *authResponse)
 {
   struct grub_tpm2_buffer in;
diff --git a/include/grub/tpm2/internal/functions.h b/include/grub/tpm2/internal/functions.h
index f88ea2dfe..9380f26a2 100644
--- a/include/grub/tpm2/internal/functions.h
+++ b/include/grub/tpm2/internal/functions.h
@@ -22,12 +22,12 @@
 #include <grub/tpm2/internal/structs.h>
 
 TPM_RC
-TPM2_CreatePrimary (TPMI_RH_HIERARCHY primaryHandle,
+TPM2_CreatePrimary (const TPMI_RH_HIERARCHY primaryHandle,
 		    const TPMS_AUTH_COMMAND *authCommand,
-		    TPM2B_SENSITIVE_CREATE *inSensitive,
-		    TPM2B_PUBLIC *inPublic,
-		    TPM2B_DATA *outsideInfo,
-		    TPML_PCR_SELECTION *creationPCR,
+		    const TPM2B_SENSITIVE_CREATE *inSensitive,
+		    const TPM2B_PUBLIC *inPublic,
+		    const TPM2B_DATA *outsideInfo,
+		    const TPML_PCR_SELECTION *creationPCR,
 		    TPM_HANDLE *objectHandle,
 		    TPM2B_PUBLIC *outPublic,
 		    TPM2B_CREATION_DATA *creationData,
@@ -37,69 +37,69 @@ TPM2_CreatePrimary (TPMI_RH_HIERARCHY primaryHandle,
 		    TPMS_AUTH_RESPONSE *authResponse);
 
 TPM_RC
-TPM2_StartAuthSession (TPMI_DH_OBJECT tpmKey,
-		       TPMI_DH_ENTITY bind,
+TPM2_StartAuthSession (const TPMI_DH_OBJECT tpmKey,
+		       const TPMI_DH_ENTITY bind,
 		       const TPMS_AUTH_COMMAND *authCommand,
-		       TPM2B_NONCE *nonceCaller,
-		       TPM2B_ENCRYPTED_SECRET *encryptedSalt,
-		       TPM_SE sessionType,
-		       TPMT_SYM_DEF *symmetric,
-		       TPMI_ALG_HASH authHash,
+		       const TPM2B_NONCE *nonceCaller,
+		       const TPM2B_ENCRYPTED_SECRET *encryptedSalt,
+		       const TPM_SE sessionType,
+		       const TPMT_SYM_DEF *symmetric,
+		       const TPMI_ALG_HASH authHash,
 		       TPMI_SH_AUTH_SESSION *sessionHandle,
 		       TPM2B_NONCE *nonceTpm,
 		       TPMS_AUTH_RESPONSE *authResponse);
 
 TPM_RC
-TPM2_PolicyPCR (TPMI_SH_POLICY policySession,
+TPM2_PolicyPCR (const TPMI_SH_POLICY policySession,
 		const TPMS_AUTH_COMMAND *authCommand,
-		TPM2B_DIGEST *pcrDigest,
-		TPML_PCR_SELECTION *pcrs,
+		const TPM2B_DIGEST *pcrDigest,
+		const TPML_PCR_SELECTION *pcrs,
 		TPMS_AUTH_RESPONSE *authResponse);
 
 TPM_RC
-TPM2_ReadPublic (TPMI_DH_OBJECT objectHandle,
+TPM2_ReadPublic (const TPMI_DH_OBJECT objectHandle,
 		 const TPMS_AUTH_COMMAND* authCommand,
 		 TPM2B_PUBLIC *outPublic);
 
 TPM_RC
-TPM2_Load (TPMI_DH_OBJECT parent_handle,
-	   TPMS_AUTH_COMMAND const *authCommand,
-	   TPM2B_PRIVATE *inPrivate,
-	   TPM2B_PUBLIC *inPublic,
+TPM2_Load (const TPMI_DH_OBJECT parent_handle,
+	   const TPMS_AUTH_COMMAND *authCommand,
+	   const TPM2B_PRIVATE *inPrivate,
+	   const TPM2B_PUBLIC *inPublic,
 	   TPM_HANDLE *objectHandle,
 	   TPM2B_NAME *name,
 	   TPMS_AUTH_RESPONSE *authResponse);
 
 TPM_RC
-TPM2_Unseal (TPMI_DH_OBJECT item_handle,
+TPM2_Unseal (const TPMI_DH_OBJECT item_handle,
 	     const TPMS_AUTH_COMMAND *authCommand,
 	     TPM2B_SENSITIVE_DATA *outData,
 	     TPMS_AUTH_RESPONSE *authResponse);
 
 TPM_RC
-TPM2_FlushContext (TPMI_DH_CONTEXT handle);
+TPM2_FlushContext (const TPMI_DH_CONTEXT handle);
 
 TPM_RC
 TPM2_PCR_Read (const TPMS_AUTH_COMMAND *authCommand,
-	       TPML_PCR_SELECTION  *pcrSelectionIn,
+	       const TPML_PCR_SELECTION *pcrSelectionIn,
 	       grub_uint32_t *pcrUpdateCounter,
 	       TPML_PCR_SELECTION *pcrSelectionOut,
 	       TPML_DIGEST *pcrValues,
 	       TPMS_AUTH_RESPONSE *authResponse);
 
 TPM_RC
-TPM2_PolicyGetDigest (TPMI_SH_POLICY policySession,
+TPM2_PolicyGetDigest (const TPMI_SH_POLICY policySession,
 		      const TPMS_AUTH_COMMAND *authCommand,
 		      TPM2B_DIGEST *policyDigest,
 		      TPMS_AUTH_RESPONSE *authResponse);
 
 TPM_RC
-TPM2_Create (TPMI_DH_OBJECT parentHandle,
+TPM2_Create (const TPMI_DH_OBJECT parentHandle,
 	     const TPMS_AUTH_COMMAND *authCommand,
-	     TPM2B_SENSITIVE_CREATE *inSensitive,
-	     TPM2B_PUBLIC *inPublic,
-	     TPM2B_DATA *outsideInfo,
-	     TPML_PCR_SELECTION *creationPCR,
+	     const TPM2B_SENSITIVE_CREATE *inSensitive,
+	     const TPM2B_PUBLIC *inPublic,
+	     const TPM2B_DATA *outsideInfo,
+	     const TPML_PCR_SELECTION *creationPCR,
 	     TPM2B_PRIVATE *outPrivate,
 	     TPM2B_PUBLIC *outPublic,
 	     TPM2B_CREATION_DATA *creationData,
@@ -108,10 +108,10 @@ TPM2_Create (TPMI_DH_OBJECT parentHandle,
 	     TPMS_AUTH_RESPONSE *authResponse);
 
 TPM_RC
-TPM2_EvictControl (TPMI_RH_PROVISION auth,
-		   TPMI_DH_OBJECT objectHandle,
+TPM2_EvictControl (const TPMI_RH_PROVISION auth,
+		   const TPMI_DH_OBJECT objectHandle,
 		   const TPMS_AUTH_COMMAND *authCommand,
-		   TPMI_DH_PERSISTENT persistentHandle,
+		   const TPMI_DH_PERSISTENT persistentHandle,
 		   TPMS_AUTH_RESPONSE *authResponse);
 
 #endif /* ! GRUB_TPM2_INTERNAL_FUNCTIONS_HEADER */
diff --git a/include/grub/tpm2/mu.h b/include/grub/tpm2/mu.h
index 4cf80386b..c545976db 100644
--- a/include/grub/tpm2/mu.h
+++ b/include/grub/tpm2/mu.h
@@ -28,22 +28,22 @@ grub_tpm2_mu_TPMS_AUTH_COMMAND_Marshal (grub_tpm2_buffer_t buf,
 
 void
 grub_tpm2_mu_TPM2B_Marshal (grub_tpm2_buffer_t buf,
-			    grub_uint16_t size,
+			    const grub_uint16_t size,
 			    const grub_uint8_t* buffer);
 
 void
 grub_tpm2_mu_TPMU_SYM_KEY_BITS_Marshal (grub_tpm2_buffer_t buf,
-					TPMI_ALG_SYM_OBJECT algorithm,
-					TPMU_SYM_KEY_BITS *p);
+					const TPMI_ALG_SYM_OBJECT algorithm,
+					const TPMU_SYM_KEY_BITS *p);
 
 void
 grub_tpm2_mu_TPMU_SYM_MODE_Marshal (grub_tpm2_buffer_t buf,
-				    TPMI_ALG_SYM_OBJECT algorithm,
-				    TPMU_SYM_MODE *p);
+				    const TPMI_ALG_SYM_OBJECT algorithm,
+				    const TPMU_SYM_MODE *p);
 
 void
 grub_tpm2_mu_TPMT_SYM_DEF_Marshal (grub_tpm2_buffer_t buf,
-				   TPMT_SYM_DEF *p);
+				   const TPMT_SYM_DEF *p);
 
 void
 grub_tpm2_mu_TPMS_PCR_SELECTION_Marshal (grub_tpm2_buffer_t buf,
@@ -59,92 +59,92 @@ grub_tpm2_mu_TPMA_OBJECT_Marshal (grub_tpm2_buffer_t buf,
 
 void
 grub_tpm2_mu_TPMS_SCHEME_XOR_Marshal (grub_tpm2_buffer_t buf,
-				      TPMS_SCHEME_XOR *p);
+				      const TPMS_SCHEME_XOR *p);
 
 void
 grub_tpm2_mu_TPMS_SCHEME_HMAC_Marshal (grub_tpm2_buffer_t buf,
-				       TPMS_SCHEME_HMAC *p);
+				       const TPMS_SCHEME_HMAC *p);
 
 void
 grub_tpm2_mu_TPMU_SCHEME_KEYEDHASH_Marshal (grub_tpm2_buffer_t buf,
-					    TPMI_ALG_KEYEDHASH_SCHEME scheme,
-					    TPMU_SCHEME_KEYEDHASH *p);
+					    const TPMI_ALG_KEYEDHASH_SCHEME scheme,
+					    const TPMU_SCHEME_KEYEDHASH *p);
 
 void
 grub_tpm2_mu_TPMT_KEYEDHASH_SCHEME_Marshal (grub_tpm2_buffer_t buf,
-					    TPMT_KEYEDHASH_SCHEME *p);
+					    const TPMT_KEYEDHASH_SCHEME *p);
 
 void
 grub_tpm2_mu_TPMS_KEYEDHASH_PARMS_Marshal (grub_tpm2_buffer_t buf,
-					   TPMS_KEYEDHASH_PARMS *p);
+					   const TPMS_KEYEDHASH_PARMS *p);
 
 void
 grub_tpm2_mu_TPMT_SYM_DEF_OBJECT_Marshal (grub_tpm2_buffer_t buf,
-					  TPMT_SYM_DEF_OBJECT *p);
+					  const TPMT_SYM_DEF_OBJECT *p);
 
 void
 grub_tpm2_mu_TPMU_ASYM_SCHEME_Marshal (grub_tpm2_buffer_t buf,
-				       TPMI_ALG_RSA_DECRYPT scheme,
-				       TPMU_ASYM_SCHEME *p);
+				       const TPMI_ALG_RSA_DECRYPT scheme,
+				       const TPMU_ASYM_SCHEME *p);
 
 void
 grub_tpm2_mu_TPMT_RSA_SCHEME_Marshal (grub_tpm2_buffer_t buf,
-				      TPMT_RSA_SCHEME *p);
+				      const TPMT_RSA_SCHEME *p);
 
 void
 grub_tpm2_mu_TPMS_RSA_PARMS_Marshal (grub_tpm2_buffer_t buf,
-				     TPMS_RSA_PARMS *p);
+				     const TPMS_RSA_PARMS *p);
 
 void
 grub_tpm2_mu_TPMS_SYMCIPHER_PARMS_Marshal (grub_tpm2_buffer_t buf,
-					   TPMS_SYMCIPHER_PARMS *p);
+					   const TPMS_SYMCIPHER_PARMS *p);
 
 void
 grub_tpm2_mu_TPMT_ECC_SCHEME_Marshal (grub_tpm2_buffer_t buf,
-				      TPMT_ECC_SCHEME *p);
+				      const TPMT_ECC_SCHEME *p);
 
 void
 grub_tpm2_mu_TPMU_KDF_SCHEME_Marshal (grub_tpm2_buffer_t buf,
-				      TPMI_ALG_KDF scheme,
-				      TPMU_KDF_SCHEME *p);
+				      const TPMI_ALG_KDF scheme,
+				      const TPMU_KDF_SCHEME *p);
 
 void
 grub_tpm2_mu_TPMT_KDF_SCHEME_Marshal (grub_tpm2_buffer_t buf,
-				      TPMT_KDF_SCHEME *p);
+				      const TPMT_KDF_SCHEME *p);
 
 void
 grub_tpm2_mu_TPMS_ECC_PARMS_Marshal (grub_tpm2_buffer_t buf,
-				     TPMS_ECC_PARMS *p);
+				     const TPMS_ECC_PARMS *p);
 
 void
 grub_tpm2_mu_TPMU_PUBLIC_PARMS_Marshal (grub_tpm2_buffer_t buf,
-					grub_uint32_t type,
-					TPMU_PUBLIC_PARMS *p);
+					const grub_uint32_t type,
+					const TPMU_PUBLIC_PARMS *p);
 
 void
 grub_tpm2_mu_TPMS_ECC_POINT_Marshal (grub_tpm2_buffer_t buf,
-				     TPMS_ECC_POINT *p);
+				     const TPMS_ECC_POINT *p);
 
 void
 grub_tpm2_mu_TPMU_PUBLIC_ID_Marshal (grub_tpm2_buffer_t buf,
-				     TPMI_ALG_PUBLIC type,
-				     TPMU_PUBLIC_ID *p);
+				     const TPMI_ALG_PUBLIC type,
+				     const TPMU_PUBLIC_ID *p);
 
 void
 grub_tpm2_mu_TPMT_PUBLIC_Marshal (grub_tpm2_buffer_t buf,
-				  TPMT_PUBLIC *p);
+				  const TPMT_PUBLIC *p);
 
 void
 grub_tpm2_mu_TPM2B_PUBLIC_Marshal (grub_tpm2_buffer_t buf,
-				   TPM2B_PUBLIC *p);
+				   const TPM2B_PUBLIC *p);
 
 void
 grub_tpm2_mu_TPMS_SENSITIVE_CREATE_Marshal (grub_tpm2_buffer_t buf,
-					    TPMS_SENSITIVE_CREATE *p);
+					    const TPMS_SENSITIVE_CREATE *p);
 
 void
 grub_tpm2_mu_TPM2B_SENSITIVE_CREATE_Marshal (grub_tpm2_buffer_t buf,
-					     TPM2B_SENSITIVE_CREATE *sensitiveCreate);
+					     const TPM2B_SENSITIVE_CREATE *sensitiveCreate);
 
 void
 grub_tpm2_mu_TPM2B_Unmarshal (grub_tpm2_buffer_t buf,
-- 
2.35.3


