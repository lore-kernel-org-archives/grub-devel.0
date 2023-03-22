Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1petdD-0007DK-SJ
	for mharc-grub-devel@gnu.org; Wed, 22 Mar 2023 04:15:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1petdB-0007D7-33
 for grub-devel@gnu.org; Wed, 22 Mar 2023 04:15:37 -0400
Received: from mail-vi1eur02on2062e.outbound.protection.outlook.com
 ([2a01:111:f400:fe16::62e]
 helo=EUR02-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1petd7-0006RQ-72
 for grub-devel@gnu.org; Wed, 22 Mar 2023 04:15:36 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=kTQC+sGztTJn8hI6cFi4O/7oaWlbqo+cXDaFciq5GhHkybMF/mYKmCRPabARUIrWE8WEeb7MduBryjG3+3C4ZMtlmm1m78eIyCuELMhN7FjFQq2WLSlaz44JqIBHM17KPsVIsQkPS038rae8595/TAJSD3FdZ7lBT+mVE6SaTqE+tHFOFIcMp/WjnfdKKKP28XFCbMxkldUHWxBVEnQuNa6yzPamWAqK+Vm7+1ayM1mxcwYFPPLagzkU9oYpdCkHyBv3/Iuced2m8kVRDGgCO96SAMJ5Zsore/x4YPSPcLQqHtQddKT8DLZo+dcF9jEAKxyjWtNbu3MFSjVHDZbqqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rJv6mJqUDJfUUfCW/Ssq55qgoFhnDOAgUO8pfYXUpoc=;
 b=aNtpKmWrqZZQwGHw3Alo1cxsvgtTMwJBLESr2RXfyYubuTy1wAY8mbIrAY6Qm6qBDYiLm3y/w7RdrY8bLsbus4GFfknx7t4NILSfLr9MTOoMV/LhIS4ouA4yj01nehMHfo2mF6CjCJRucVuPj3pVaNOf1g2lXOCUEtu3S1EyHWo4nfq8Utm36+UAdgYe023SI89z+CstCkW6MAzfxYlAOJqRQ5PJOlVNbVmXKo9Vt0q50zzAT7V7hsYOxDBRzsx2YvMqQaNvqvsdgyValZ2BydnF3Z9LLBhdyp5P2RN46vW3l1vwg+VV9CxCk4vPopi5qbc0A8XeCPqw3vK+BEqZFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rJv6mJqUDJfUUfCW/Ssq55qgoFhnDOAgUO8pfYXUpoc=;
 b=zxIz+d6VYzo2lopnClg1MWNWVq/7FI962r7we/1kc2ETSl4H8CgCw7XddcQ0Pg8huJrIDCgGRmjmHFfZDWvm/mflD29oAo1o1twTNPQjddTmgiKOCakMgudZWZbcfG8s0/wgc4H5H8ySHjuf33fAMVnMGQmhTslCXSdq1wTCM9z4vlOAEZDqLJsVXl8zQOxvMZoweAHg9iYWxEWnBr4wqdnlblAyuAhPr9qsvxdyEXbOopBB85+3+dbvB4zLQLp3GeAacC6SO3nrAZwBURLyvAbntKbRTwglhSh8StaKki4Y88SYYJ9/JnC05fKkuxZHjTU+7LT/i7WUCaRh33tjcA==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by VE1PR04MB7360.eurprd04.prod.outlook.com (2603:10a6:800:1a3::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6178.37; Wed, 22 Mar
 2023 08:10:26 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a%6]) with mapi id 15.20.6178.037; Wed, 22 Mar 2023
 08:10:26 +0000
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Subject: [PATCH v2 00/11] Automatic Disk Unlock with TPM2
Date: Wed, 22 Mar 2023 16:10:05 +0800
Message-Id: <20230322081016.12075-1-glin@suse.com>
X-Mailer: git-send-email 2.35.3
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCPR01CA0192.jpnprd01.prod.outlook.com
 (2603:1096:400:2b0::15) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|VE1PR04MB7360:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ee25a58-008a-4631-4a00-08db2aace44e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: DM9PoVL6pfVf/Vv1lmPx/xzoSjJFeKB9woD3UGFy6HtrjxsGCdBXB3h9zUShubeVYnLQYqsKGp86fvYkfApcPsYh7zNEzF2Gbl3f8Qxyf/T7jtr0j+ObO/iqIptV5ujjyFwoS6kXQBJe4TTxjmpPvQ2s17XRwCvmpcYlioUmZ7TiE8d2mRiCLfErH5/1C0nX87Sb/fax1V/fhhC2Dx8B3VwBVlbIt3PhkLQY/x5e9aZVmQzWqt9YICABJSg87bJ4csQIvwoWVoghzTi58StKaeYjq2XtHnB0q6IhQ2Sf1ex/a0fhr3YXgMWSmcFLVyjGgoVcz1KGvcFQcUH38dqKqa6ViomVgHlVc+onleKXthgbr4n/Kba1O7yBiI6tQYCgdYHS6bPp+kTYIn5WRCWr9WCBoK+PmTuKeexKi11LL1eYIWzPF08Ol8nqyIMV5Gut1TvKo8lTuRTAp0SK3R/ZH02uah/6EDk6FG4LuEaHlqoShzMlTE4VqYsQNBAVQnyTKBWCNignhwYNYMglsRP4hrM9kKnj1Q2nkOQlm5tCOEpSuiO/QUp5LIAiauTCfQvfFrFPZtsOLgM2vqem2m7P7WzVIx1MLgX0NqmIIyaL74NXA1A5VX7fUi6CyOvLSVA8aZa1+1NB0GOGuqNBa6v+0LwE6YNK9oTLaY4TTB+vVEk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(366004)(39850400004)(346002)(396003)(136003)(376002)(451199018)(2616005)(6666004)(107886003)(966005)(6512007)(6486002)(186003)(1076003)(26005)(83380400001)(6506007)(54906003)(38100700002)(2906002)(478600001)(86362001)(4326008)(316002)(8676002)(66946007)(8936002)(7416002)(66556008)(66476007)(5660300002)(41300700001)(36756003)(6916009);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6KZhbjubnVd5HBUAPSXOuGVIdwJDNoESEsdq9tWfI3I+N8VL2t77TBvpF5nW?=
 =?us-ascii?Q?iRoakamhsIMdeutcDlhQU4uY85hc4H6J69k2zJI6PQ9NmZ9K0pbka32bFlV8?=
 =?us-ascii?Q?Mcfs5JXc6Ks7tJWoUmFcvwVNWqs3qbuD76mTStGK2Ov6xRZCIf0fUcFJ9hkd?=
 =?us-ascii?Q?c1P0AVPUigfe/TVhIp6LZhMeoLGU2BXsGcYz/0KQi4Q/BR6BgQKtGGujLJdM?=
 =?us-ascii?Q?MUfF12mIvsanjdhZqL5D80lQGSLZC/nyoYhiOe01392+lUZb/IpITt+fjObQ?=
 =?us-ascii?Q?YzsEtiULszVze7Dnff+8lG9hS7syLqpaTUOtGUTdcviRPCFcBIfeJL9xf2DZ?=
 =?us-ascii?Q?AwExb2oloChsBRK+xv9z0WyX4ZEeYygjGAdMXHHDwDNQzlqvhgprX6DvIXo4?=
 =?us-ascii?Q?4Z97PptWAC92iGXTqnaP3RimqVdmFoDJPOngUV/FfiuWupYrNjpc/hw0v1Yj?=
 =?us-ascii?Q?MQdsX3x0rjSKphjMmw3l7Z1FbH+FHvHe56Ju+SsJVNumCMUsZIGSXRj5jg0V?=
 =?us-ascii?Q?vdo2VSA5kQnRe+blv/KtQt330vSjEKm39d0ww+rjX0gDOylVOn5sBEF5maEY?=
 =?us-ascii?Q?huXGY4iqIyQo9QXNW+5mRmMYHqdsnRUgV+ZwByJ4T8KZj/9ztjSXqPkXGMHt?=
 =?us-ascii?Q?EBC5Inw6eYbxZQebzKtDQ9mkXl+HMZuHTPbn7x5ai2/xGYPjITdrXMfIRySP?=
 =?us-ascii?Q?6k8pCRH/ZSqMVb8Qr7B+vlrbBeq9QhjB1r3cBUeItVQcybKkiX13v1Bd91L/?=
 =?us-ascii?Q?Q80452uU0fuP30s9Ibi9zHoXyxqqWeVd/RicrMWzdb1VIRPjGHZxytsebDot?=
 =?us-ascii?Q?ZYsMkdp9nrdn94ckuZqA6BIch6D0jZa6TRUTbISGL/zWq/zjquh/blyB5AZw?=
 =?us-ascii?Q?FFfkoaLvO6cZeOGgwe8mh+IAZm8ZC4btjfiUvQjVMDTdW32At2dCGJnWdMxc?=
 =?us-ascii?Q?GfhhOZsKV4eYIzkKnJa/yJILIGwKN6szPPUkVsryXq8e9q+UbmdBK5AduTsH?=
 =?us-ascii?Q?vJIcY/Eq8ArF6Y5sb23NB5+RqP5uBogbJtw99kNqJarPamdg1WBrkX8N23KR?=
 =?us-ascii?Q?sxGQM3MkSOaApMFImasWBqMCtbeio7i7VfSseiEhindx+cvoE/gbcMllaQtQ?=
 =?us-ascii?Q?E6Qj0NfOuDvztmfgao41xkdomwoNnUhSATK7zBfxBIP9TtQ4Pnyb/xUYJZjB?=
 =?us-ascii?Q?lSM2Zhug8mnm6QsiO50BLJbxSgmIQ/U/fI0XV2oA7YMDD8zqtEcB1OuPT7l0?=
 =?us-ascii?Q?dE0vmWYHvEXj1j85g1FnEY9C3a4NjkSXct8+0H/yHWFeA0U/3G0I3C17fNWG?=
 =?us-ascii?Q?wmCh8BgZlDxQeH2bwLdYapjmfIVNZZJBpAkER2VOwsosS3cd9JUvI/ua/Wkk?=
 =?us-ascii?Q?gURDTwP/NkdYCx6pisE/rLJ626MVkTNA0iZUnPwrWp0Pi5sAK3XS3dvkcvdJ?=
 =?us-ascii?Q?9VaLJ6U+AKNEmK0fytDY0HK7UKKgxNfFXW8DXJymXiyv3TDVA8n6kSfHyIhn?=
 =?us-ascii?Q?ffJv8+aLNf+hqsm0gehOxMD/inJSvseGeQtYGMy1R4qjKxKaXCh8aOHYjbrS?=
 =?us-ascii?Q?fwsw0bz/unFtmp/NnAlS3m+xRo7w3ob8+4pqjzNo?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ee25a58-008a-4631-4a00-08db2aace44e
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Mar 2023 08:10:25.9884 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SI9z6VslhWQlrLGUjA9Q5srZXvIZJ1TarNrPeNk4+ir+IPzibrwmY5gQE9J/riDl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR04MB7360
Received-SPF: pass client-ip=2a01:111:f400:fe16::62e;
 envelope-from=GLin@suse.com;
 helo=EUR02-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Wed, 22 Mar 2023 08:15:37 -0000

This patch series is based on "Automatic TPM Disk Unlock"(*1) posted by
Hernan Gatta to introduce the key protector framework and TPM2 stack
to GRUB2, and this could be a useful feature for the systems to
implement full disk encryption.

To support TPM 2.0 Key File format(*2), patch 1~6 are grabbed from
Daniel Axtens's "appended signature secure boot support" (*3) to import
libtasn1 into grub2. Besides, the libtasn1 version is upgraded to
4.19.0 instead of 4.16.0 in the original patch.

Patch 7~11 are Hernan Gatta's patches with the follow-up fixes:
- Converting 8 spaces into 1 tab
- Merging the minor build fix from Michael Chang
  - Replacing "lu" with "PRIuGRUB_SIZE" for grub_dprintf
  - Adding "enable = efi" to the tpm2 module in grub-core/Makefile.core.def
- Rebasing "cryptodisk: Support key protectors" to the git master
- Removing the measurement on the sealed key
  - Based ont the patch from Olaf Kirch <OKir@suse.com>
- Adjusting the input parameters of TPM2_EvictControl to match the order
  in "TCG TPM2 Part3 Commands"
- Declaring the input arguments of TPM2 functions as const
- Resending TPM2 commands on TPM_RC_RETRY
- Adding checks for the parameters of TPM2 commands
- Packing the missing authorization command for TPM2_PCR_Read
- Tweaking the TPM2 command functions to allow some parameters to be
  NULL
- Only enabling grub-protect for "efi" since the TPM2 stack currently
  relies on the EFI TCG2 protocol to send TPM2 commands
- Using grub_cpu_to_be*() in the TPM2 stack instead grub_swap_bytes*()
  for the marshal functions
- Changing the short name of "--protector" of "cryptomount" from "-k" to
  "-P" to avoid the conflict with "--key-file"
- Adding the primitive support for TPM 2.0 Key File Format besides the
  raw sealed key
- Adding the external libtasn1 dependency for grub-protect since
  "asn1_write_value()" is disabled in the embedded libtasn1

To utilize the TPM2 key protector to unlock the encrypted partition
(sdb1), here are the sample steps:

1. Add an extra random key for LUKS (luks-key)
   $ dd if=/dev/urandom of=luks-key bs=1 count=32
   $ sudo cryptsetup luksAddKey /dev/sdb1 luks-key --pbkdf=pbkdf2

2. Seal the key
   $ sudo grub-protect --action=add \
                       --protector=tpm2 \
                       --tpm2key \
                       --tpm2-keyfile=luks-key \
                       --tpm2-outfile=/boot/efi/boot/grub2/sealed.tpm

3. Unseal the key with the proper commands in grub.cfg:
   tpm2_key_protector_init --tpm2key=(hd0,gpt1)/boot/grub2/sealed.tpm
   cryptomount -u SDB1_UUID -P tpm2

(*1) https://lists.gnu.org/archive/html/grub-devel/2022-02/msg00006.html
(*2) https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html
(*3) https://lists.gnu.org/archive/html/grub-devel/2021-06/msg00044.html

Daniel Axtens (6):
  posix_wrap: tweaks in preparation for libtasn1
  libtasn1: import libtasn1-4.19.0
  libtasn1: disable code not needed in grub
  libtasn1: changes for grub compatibility
  libtasn1: compile into asn1 module
  test_asn1: test module for libtasn1

Hernan Gatta (5):
  protectors: Add key protectors framework
  tpm2: Add TPM Software Stack (TSS)
  protectors: Add TPM2 Key Protector
  cryptodisk: Support key protectors
  util/grub-protect: Add new tool

 .gitignore                                    |    2 +
 Makefile.util.def                             |   29 +
 configure.ac                                  |    9 +
 grub-core/Makefile.am                         |    1 +
 grub-core/Makefile.core.def                   |   42 +
 grub-core/disk/cryptodisk.c                   |  175 +-
 grub-core/kern/protectors.c                   |   75 +
 grub-core/lib/libtasn1/COPYING                |   16 +
 grub-core/lib/libtasn1/README.md              |   98 +
 grub-core/lib/libtasn1/lib/coding.c           | 1433 ++++++++++
 grub-core/lib/libtasn1/lib/decoding.c         | 2504 +++++++++++++++++
 grub-core/lib/libtasn1/lib/element.c          | 1110 ++++++++
 grub-core/lib/libtasn1/lib/element.h          |   42 +
 grub-core/lib/libtasn1/lib/errors.c           |  103 +
 grub-core/lib/libtasn1/lib/gstr.c             |   74 +
 grub-core/lib/libtasn1/lib/gstr.h             |   50 +
 grub-core/lib/libtasn1/lib/int.h              |  221 ++
 grub-core/lib/libtasn1/lib/parser_aux.c       | 1179 ++++++++
 grub-core/lib/libtasn1/lib/parser_aux.h       |  172 ++
 grub-core/lib/libtasn1/lib/structure.c        | 1227 ++++++++
 grub-core/lib/libtasn1/lib/structure.h        |   46 +
 .../tests/CVE-2018-1000654-1_asn1_tab.h       |   32 +
 .../tests/CVE-2018-1000654-2_asn1_tab.h       |   36 +
 .../libtasn1_wrap/tests/CVE-2018-1000654.c    |   61 +
 .../lib/libtasn1_wrap/tests/Test_overflow.c   |  138 +
 .../lib/libtasn1_wrap/tests/Test_simple.c     |  207 ++
 .../lib/libtasn1_wrap/tests/Test_strings.c    |  150 +
 .../libtasn1_wrap/tests/object-id-decoding.c  |  116 +
 .../libtasn1_wrap/tests/object-id-encoding.c  |  120 +
 .../lib/libtasn1_wrap/tests/octet-string.c    |  211 ++
 .../lib/libtasn1_wrap/tests/reproducers.c     |   81 +
 grub-core/lib/libtasn1_wrap/wrap.c            |   26 +
 grub-core/lib/libtasn1_wrap/wrap_tests.c      |   75 +
 grub-core/lib/libtasn1_wrap/wrap_tests.h      |   38 +
 grub-core/lib/posix_wrap/limits.h             |    1 +
 grub-core/lib/posix_wrap/stdlib.h             |    8 +
 grub-core/lib/posix_wrap/sys/types.h          |    1 +
 grub-core/tpm2/args.c                         |  129 +
 grub-core/tpm2/buffer.c                       |  145 +
 grub-core/tpm2/module.c                       |  833 ++++++
 grub-core/tpm2/mu.c                           |  807 ++++++
 grub-core/tpm2/tcg2.c                         |  143 +
 grub-core/tpm2/tpm2.c                         |  761 +++++
 grub-core/tpm2/tpm2key.asn                    |   31 +
 grub-core/tpm2/tpm2key.c                      |  218 ++
 grub-core/tpm2/tpm2key_asn1_tab.c             |   34 +
 include/grub/cryptodisk.h                     |   14 +
 include/grub/libtasn1.h                       |  645 +++++
 include/grub/protector.h                      |   48 +
 include/grub/tpm2/buffer.h                    |   65 +
 include/grub/tpm2/internal/args.h             |   39 +
 include/grub/tpm2/internal/functions.h        |  117 +
 include/grub/tpm2/internal/structs.h          |  675 +++++
 include/grub/tpm2/internal/types.h            |  372 +++
 include/grub/tpm2/mu.h                        |  292 ++
 include/grub/tpm2/tcg2.h                      |   34 +
 include/grub/tpm2/tpm2.h                      |   38 +
 include/grub/tpm2/tpm2key.h                   |   40 +
 tests/test_asn1.in                            |   12 +
 util/grub-protect.c                           | 1472 ++++++++++
 60 files changed, 16841 insertions(+), 32 deletions(-)
 create mode 100644 grub-core/kern/protectors.c
 create mode 100644 grub-core/lib/libtasn1/COPYING
 create mode 100644 grub-core/lib/libtasn1/README.md
 create mode 100644 grub-core/lib/libtasn1/lib/coding.c
 create mode 100644 grub-core/lib/libtasn1/lib/decoding.c
 create mode 100644 grub-core/lib/libtasn1/lib/element.c
 create mode 100644 grub-core/lib/libtasn1/lib/element.h
 create mode 100644 grub-core/lib/libtasn1/lib/errors.c
 create mode 100644 grub-core/lib/libtasn1/lib/gstr.c
 create mode 100644 grub-core/lib/libtasn1/lib/gstr.h
 create mode 100644 grub-core/lib/libtasn1/lib/int.h
 create mode 100644 grub-core/lib/libtasn1/lib/parser_aux.c
 create mode 100644 grub-core/lib/libtasn1/lib/parser_aux.h
 create mode 100644 grub-core/lib/libtasn1/lib/structure.c
 create mode 100644 grub-core/lib/libtasn1/lib/structure.h
 create mode 100644 grub-core/lib/libtasn1_wrap/tests/CVE-2018-1000654-1_asn1_tab.h
 create mode 100644 grub-core/lib/libtasn1_wrap/tests/CVE-2018-1000654-2_asn1_tab.h
 create mode 100644 grub-core/lib/libtasn1_wrap/tests/CVE-2018-1000654.c
 create mode 100644 grub-core/lib/libtasn1_wrap/tests/Test_overflow.c
 create mode 100644 grub-core/lib/libtasn1_wrap/tests/Test_simple.c
 create mode 100644 grub-core/lib/libtasn1_wrap/tests/Test_strings.c
 create mode 100644 grub-core/lib/libtasn1_wrap/tests/object-id-decoding.c
 create mode 100644 grub-core/lib/libtasn1_wrap/tests/object-id-encoding.c
 create mode 100644 grub-core/lib/libtasn1_wrap/tests/octet-string.c
 create mode 100644 grub-core/lib/libtasn1_wrap/tests/reproducers.c
 create mode 100644 grub-core/lib/libtasn1_wrap/wrap.c
 create mode 100644 grub-core/lib/libtasn1_wrap/wrap_tests.c
 create mode 100644 grub-core/lib/libtasn1_wrap/wrap_tests.h
 create mode 100644 grub-core/tpm2/args.c
 create mode 100644 grub-core/tpm2/buffer.c
 create mode 100644 grub-core/tpm2/module.c
 create mode 100644 grub-core/tpm2/mu.c
 create mode 100644 grub-core/tpm2/tcg2.c
 create mode 100644 grub-core/tpm2/tpm2.c
 create mode 100644 grub-core/tpm2/tpm2key.asn
 create mode 100644 grub-core/tpm2/tpm2key.c
 create mode 100644 grub-core/tpm2/tpm2key_asn1_tab.c
 create mode 100644 include/grub/libtasn1.h
 create mode 100644 include/grub/protector.h
 create mode 100644 include/grub/tpm2/buffer.h
 create mode 100644 include/grub/tpm2/internal/args.h
 create mode 100644 include/grub/tpm2/internal/functions.h
 create mode 100644 include/grub/tpm2/internal/structs.h
 create mode 100644 include/grub/tpm2/internal/types.h
 create mode 100644 include/grub/tpm2/mu.h
 create mode 100644 include/grub/tpm2/tcg2.h
 create mode 100644 include/grub/tpm2/tpm2.h
 create mode 100644 include/grub/tpm2/tpm2key.h
 create mode 100644 tests/test_asn1.in
 create mode 100644 util/grub-protect.c

-- 
2.35.3


