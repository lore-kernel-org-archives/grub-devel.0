Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pRZJW-00031H-Cf
	for mharc-grub-devel@gnu.org; Mon, 13 Feb 2023 08:56:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nasastry@in.ibm.com>)
 id 1pRYPm-0001BE-9o
 for grub-devel@gnu.org; Mon, 13 Feb 2023 07:58:38 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nasastry@in.ibm.com>)
 id 1pRYPk-00010n-1R
 for grub-devel@gnu.org; Mon, 13 Feb 2023 07:58:37 -0500
Received: from pps.filterd (m0098396.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 31DCTpWu020443; Mon, 13 Feb 2023 12:58:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : references : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=GkU0dEMTOo35OXAeYsi3aRczGW/OG9NB4eEOKz3RcFM=;
 b=UPQg2T7MJMjvAkiruzR+WFsDwlokxo2pR1GKIxhINW7lrMfRneNCJwt/39f5PToQmasU
 UTx3qaj69Qok9qlW8A3+a5FUrTQaYIHZjX7AQ9EieLmMZo6klNQ2T2vCCyR+NM5M189L
 YU7qUh8T0bwwnolzUNKs2VbSzyJie1q1bZNW/jCSfttpE69fivIFW1v3D6DsZTMEKntO
 R1TI4h/N7SCFTfcO2qZKSsl6A3jIh+/R3/T+UFGVGkwgxaj6VFoIXsieK8Jz88Nv0vah
 7fhCbd5imathpHPKXONUpFgSVTWunBtGuy4L1dkmxKdi4/AKNVjbCO3snfemEPmbQxxy gg== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3nqn8y0mfy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 13 Feb 2023 12:58:25 +0000
Received: from m0098396.ppops.net (m0098396.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 31DCUL9f024076;
 Mon, 13 Feb 2023 12:58:25 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2173.outbound.protection.outlook.com [104.47.56.173])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3nqn8y0mfu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 13 Feb 2023 12:58:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=noTOAYxJXfCl3/zDVLoOh60EobVKJocVN9HjJo+gci7Af06ETrXvgpJesy/+b45UF+fAQljBFlNvjXt0BHhx35jQ33C6Nc6NEuIC0jpLuRhb6Qe3xEdDF/NR2Ke4G/X/b+u+q0l1M0778NIfG6uO8LDQnW9hxYjjwCSNpoEnt4u8V6gjaDef/02Aea5YN2hzPkeC8S7XLch3jRdgods1sab0Mh/sHFlZFiL001AmI8lrQ7ctl1PoqVNHBYo8Ok8Nqn/WdJmyHTBbbFgfAqfAf2QbxC0iE11iAgisHN51UkO8Hj8EhDkNkOS/a8P1sNIL04uNg0j3c1VnO+n3m7JRiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D5x8u3cgkSrTVa/3d4NG4zdb1QZM9CZJ3JqHASydKQ0=;
 b=GnB5FHjulxGZmypohK4GTlEheoLpXB2osEzlxvOo0hsXIaqhtLFS81UcKdho4fJXU2xTOi0wHzO3u6tB9Zw/0IcBRvuod0LHEwfI7aezNA2huRTKXpPQTgmITtEUD8j3GtOmJ95fFwRN8cgEaheumNGRXwawRvqItp31RJ0LSR9gAyGYn4mv5g/9nVxcOs9rcAykEJMe0z+EkDIfBJuKwGgM1LjYg/MrAlKChdAH+n6e1/Qo5Lf7ahcmZeTFxJ7YXrmGvfEbvh4lvfkbcZWLTwumRyXFbmWt6zLafgRL2EltbhsKRh4wAOSiJetJOEussmIacBCLNnSeBUms6ry3Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=in.ibm.com; dmarc=pass action=none header.from=in.ibm.com;
 dkim=pass header.d=in.ibm.com; arc=none
Received: from PH0PR15MB5238.namprd15.prod.outlook.com (2603:10b6:510:14c::13)
 by DS0PR15MB5723.namprd15.prod.outlook.com (2603:10b6:8:145::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6086.24; Mon, 13 Feb
 2023 12:58:23 +0000
Received: from PH0PR15MB5238.namprd15.prod.outlook.com
 ([fe80::973a:caab:a94c:b87c]) by PH0PR15MB5238.namprd15.prod.outlook.com
 ([fe80::973a:caab:a94c:b87c%5]) with mapi id 15.20.6086.021; Mon, 13 Feb 2023
 12:58:23 +0000
From: Nageswara R Sastry <nasastry@in.ibm.com>
To: Stefan Berger <stefanb@linux.ibm.com>, "grub-devel@gnu.org"
 <grub-devel@gnu.org>, "dkiper@net-space.pl" <dkiper@net-space.pl>
CC: "development@efficientek.com" <development@efficientek.com>,
 "dja@axtens.net" <dja@axtens.net>, "sudhakar@linux.ibm.com"
 <sudhakar@linux.ibm.com>, "avnish@imap.linux.ibm.com"
 <avnish@imap.linux.ibm.com>, Robbie Harwood <rharwood@redhat.com>
Subject: Re: [PATCH v4 0/6] Dynamic allocation of memory regions and IBM vTPM
 2.0
Thread-Topic: [PATCH v4 0/6] Dynamic allocation of memory regions and IBM vTPM
 2.0
Thread-Index: AQHZOjwvYfyIP4BQ806WXGhOXOxq1q7M3+V4
Date: Mon, 13 Feb 2023 12:58:23 +0000
Message-ID: <PH0PR15MB523893978C2C4A42AEE48730EBDD9@PH0PR15MB5238.namprd15.prod.outlook.com>
References: <20230206150325.3756840-1-stefanb@linux.ibm.com>
In-Reply-To: <20230206150325.3756840-1-stefanb@linux.ibm.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR15MB5238:EE_|DS0PR15MB5723:EE_
x-ms-office365-filtering-correlation-id: d790ff18-e0bb-4aff-dd47-08db0dc1fd49
x-ld-processed: fcf67057-50c9-4ad4-98f3-ffca64add9e9,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: nEdP8s1JGEjFowhhRjP3rkZtyZX9WkZEuMNR6atH9p6bW7zG3xXGUNTCHMnfYvlcCihYaTKmuDdCS2L1FsrNXmcYTv0D2jqPQwqEhcgutLGK13zBDe+oRxirUuoO9FbWHMU+0sQoZbU0qLg4QKK6q6NLN3wttCDXcutE0appkhp0uDV0RAu3K5gX/7DXG+re4k58swJRInzvSqqxxFmvZcGy6hAN0KxsHF3EdU1P55hVTqFMYXJ5xXKLGeKZDSuTqCeyliqpFiqJxjOHZqwpoBiSjxZAZhMvXLDcC5xWLUjVyc1L1IHaREvARYPEI5ZKoNL2v0lggMJjhARLfp0+y+i5JVw0C50Yvj+zmFhKUV7u1SqII3TjQbllk6htI5Q/W1wZVYPzlauCW8HGe3gEvhphOzg7QwbIW3iXUTxYypfiEHlO0+dpi2pZK6coT7bmvuIY4RBz1p9xFnneyesfhJP1OX8jdBu0P4GuYSQu1kEQxqKENHY7a8YeO75h4ehPs1RmXAstj3HcW6k3lx1V2n+JUcxCknyHh+BQQ1RKtDl/FLrAmOrT5l2WYkdHD560RJB0ORkTvceT6bdnlE5ZVv2as2ynaWY9V83AyYdpgnojN/hnXed3QV8DPqncV/9WDAWQUdmMYL3MnSkttIDNcOjLE7cqow23BnGxDAqZK3TrJHSroXPI7PfS8fXnmcdZHKDK1qf1MVBowPRzfT+giqNX6VwC1stW2AstP314JLY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR15MB5238.namprd15.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(376002)(346002)(39860400002)(366004)(396003)(136003)(451199018)(33656002)(86362001)(122000001)(54906003)(316002)(110136005)(66946007)(8676002)(4326008)(91956017)(76116006)(71200400001)(83380400001)(7696005)(478600001)(2906002)(41300700001)(66556008)(64756008)(8936002)(66446008)(5660300002)(52536014)(66476007)(38100700002)(38070700005)(55016003)(26005)(55236004)(186003)(9686003)(6506007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?jrqNiW1/lnmqyA9umYd8RbLML3FKHrulBT+O8lp8B9Ulyu4MOGB3oyaWLp?=
 =?iso-8859-1?Q?M9EtODW0afd2OWLbWxb7/RWrpvioG9ycD2k+Bd6HMaEMPej7GhIUSGFI5b?=
 =?iso-8859-1?Q?aX8OvVLXSiOgO2jK87+4lGWCgFEPq7QF3zMJf06GYlrBgqVXjl/XZ7Gbvh?=
 =?iso-8859-1?Q?Xv7sLgbLAHRLzMohMReZx860zl1g0SsbtIyJ7NuI/QAVZylccTkaV1Ud8w?=
 =?iso-8859-1?Q?X4X2LmECwPs1viD4Qk8mWO/VvdOOE2iC3KCPb6jksvz93QiObZ6N5y3puQ?=
 =?iso-8859-1?Q?8KEV7dN1IOb775EpN2fXLEAAFN4VgPqiWVEjgyTiNqWL1wWlcmLngjqNG7?=
 =?iso-8859-1?Q?l3/PylnOJVwVFA5XZfOjawOmFpNvTHH5Vyozta/jeEGtX56VdXl+C17ITK?=
 =?iso-8859-1?Q?Xtr18V/CuQNcvZJv7gMolDhxttZu7IqxC3mdIY0i93IycDyHmp99pwyKxp?=
 =?iso-8859-1?Q?lySUHa50eHUkY7fNtNlbMYmDTtPjq5C2sVvflYHCVN4FPCUPx6RPshpz5S?=
 =?iso-8859-1?Q?56LJ0nqur/l6EHh1LN+oai9WkaCuH8255zwZFtBp+Di+BLg6c3b0IEuIxG?=
 =?iso-8859-1?Q?klpGUV3VWlGVRRpKBOk+k7YA9wxV4hE/NK7qohJrdxnnPlPg935hVz4hrx?=
 =?iso-8859-1?Q?D6cTMRIaq3VHpExU3xRahBoY3W6nU1e31Xo446hFMIRyybZ8l3fZV0fFCq?=
 =?iso-8859-1?Q?WQZ4fcLGvM5lBA7QFgazFEAvqTTcykAq0WdbeAovzyH8B4RuaEdUblYZgr?=
 =?iso-8859-1?Q?Lkiz5vocalS8x8+qAhRra0GvzaGO99LzdmlFXsSXhI/EKYCxGLqdVR6+29?=
 =?iso-8859-1?Q?IREjTFUxZi1P0WRdH8HcAOWmP9RgOqp8Q4Am3LyRMQkPj/Beq0zd9q2HX1?=
 =?iso-8859-1?Q?raapKG3M8UMgLoVL1Q71tLot9IFdzk3IhXZ/8YSsA1ZPwe1CuzokU6ttVu?=
 =?iso-8859-1?Q?HM7n3sDyQhx+grWNaopQQ4ZgjxZvRlDpNM3i1MlpPkHbO4evmdEaW6rW6A?=
 =?iso-8859-1?Q?WzRn6nwMm9KlmMggs4GkvWX7Nc4WLoQYSCxj4T4JU4PMYn5fbmgnLsycQM?=
 =?iso-8859-1?Q?O7mQEYviTW0fTuSPWvaIUbJS/b/xQ4TZp+ssXIcgwykjw37MWuGB/3oZVE?=
 =?iso-8859-1?Q?w0+M26eo6Aej2Dj2EHt4as3WB4TVUiKQ1I6xX2vBjs9tiimPln3krI4asK?=
 =?iso-8859-1?Q?ygzzMHzMxvAWNWP8+KQJiwxjnE88TBuirQSN+WH2b9EmG2eh/dACipja+7?=
 =?iso-8859-1?Q?FqgKBSvhWbx4vplXLVKh194MAxEzQbvRto9k/67kyS4AMp6Y3x48kjXNrY?=
 =?iso-8859-1?Q?98oaHz07lo3RWeYa4m1Ux/gEqywm3X4L7ggAouJTS69yUj1VEY+DQjIXG0?=
 =?iso-8859-1?Q?bv0Rjg4yI8wR6BiWHIkICjlkIE2lZki1/1obgtRk22dJOTajgLlx5m3Muq?=
 =?iso-8859-1?Q?F3HryyzDH7WnKTYuw2pGbQrfmFdZVvVUi0cMh1JpS3GzAuhB+sd429StWe?=
 =?iso-8859-1?Q?3WuhJMR+41ojSCJs9dK/lu0pQkWBvlKCywskqDUKdAB+tyCbFWbhnVcZFQ?=
 =?iso-8859-1?Q?GD6eYTI49m5ElhJeyfDBysukL9HhfQzc2SHlqOAZceuPw2zuYBzAdX3Q08?=
 =?iso-8859-1?Q?m26xNBpHe8NTAdofrctehFVTVaFI3W9n6N?=
Content-Type: text/plain; charset="iso-8859-1"
X-OriginatorOrg: in.ibm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR15MB5238.namprd15.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d790ff18-e0bb-4aff-dd47-08db0dc1fd49
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Feb 2023 12:58:23.2070 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fcf67057-50c9-4ad4-98f3-ffca64add9e9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CrTVMnu8oOt6nVkze3y3jpVqSn0EjQ61c6fvuZJ7RN0gJULQFzgJ7VOzKuo+gT4GFXEZNZPOYvTDOqGPiIm+ww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR15MB5723
X-Proofpoint-GUID: 1hm29hfwqaaDrJI8zDos-Imb7XkKwlgT
X-Proofpoint-ORIG-GUID: M9SP3_G-xqoVbikFyiKms7Euhf3J-r_n
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.930,Hydra:6.0.562,FMLib:17.11.170.22
 definitions=2023-02-13_07,2023-02-13_01,2023-02-09_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 mlxlogscore=999 phishscore=0 spamscore=0 adultscore=0 clxscore=1011
 mlxscore=0 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2212070000 definitions=main-2302130112
Received-SPF: pass client-ip=148.163.156.1; envelope-from=nasastry@in.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 13 Feb 2023 08:56:13 -0500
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
X-List-Received-Date: Mon, 13 Feb 2023 12:58:38 -0000


Tested this patch series with different values of initrd/initramfs and when=
 vTPM is enabled.

Not seen any 'Grub OOM' with 541MB (total of initrd + vmlinux). Beyond I co=
uldn't test due to disk space issues.

Thank You.=20

Tested-by: Nageswara R Sastry <rnsastry@linux.ibm.com>

...

Hello,

This is an addition to the series sent from Daniel Axtens
(https://lists.gnu.org/archive/html/grub-devel/2022-04/msg00064.html).

Patch 'ieee1275: request memory with ibm,client-architecture-support'
implements vectors 1-4 of client-architecture-support negotiation
However, during some tests, we found this can be a problem if:

- we have more than 64 CPUs
- Hardware Management Console (HMC) is configured to minimum of CPUs >64 (f=
or
example, min of 200 CPUs)
- Grub needs to request memory.

If vector 5 is not implemented, Power Hypervisor will consider the default
value for vector 5 and 64 will bet set as the maximum  number of CPUs
supported by the OS, causing the machine to fail to init. Today we support
256 CPUs (max) on Power, so we need to implement vector 5 and set the MAX
CPUs bits to this value.

Add an IBM/ieee1275 vTPM 2.0 driver that requires the preceeding memory
patches due to the grub's TPM subsystem needing large chunks of memory for
hashing of files such as initrd and kernel.

  Stefan

v4:
  - Removed #ifdef MM_DEBUG's from memtool module
  - Using latest vec5 from Avnish

v3:
  - Added #if defined(__powerpc__) [1/6]
  - Address possible integer underlow [3/6]
  - Added comment why tpm_init() function cannot be called from GRUB_MOD_IN=
IT()
  - Added Reviewed-by tags to {1,2,5,6}/6

v2:
  - Followed Daniel K.'s list of suggestions checking the list more than
    twice and adjusted formatting, line breaks, etc. in all patches
  - Conditional compilation of ppc64-specific code using #ifdef __powerpc__
  - Fixing of installation of memtool; adding of warning message for
    __powerpc__ since it requires a reboot after running memory stress test
  - Tested it on i386-pc and PowerKVM

Daniel Axtens (4):
  ieee1275: request memory with ibm, client-architecture-support
  ieee1275: drop len -=3D 1 quirk in heap_init
  ieee1275: support runtime memory claiming
  Add memtool module with memory allocation stress-test

Diego Domingos (1):
  ieee1275: implement vec5 for cas negotiation

Stefan Berger (1):
  ibmvtpm: Add support for trusted boot using a vTPM 2.0

 configure.ac                          |   1 +
 docs/grub-dev.texi                    |   7 +-
 docs/grub.texi                        |   3 +-
 grub-core/Makefile.core.def           |  13 +
 grub-core/commands/ieee1275/ibmvtpm.c | 155 +++++++++
 grub-core/commands/memtools.c         | 152 +++++++++
 grub-core/kern/ieee1275/cmain.c       |   5 +
 grub-core/kern/ieee1275/init.c        | 445 +++++++++++++++++++++++++-
 grub-core/kern/mm.c                   |   4 +
 include/grub/ieee1275/ieee1275.h      |  13 +
 10 files changed, 781 insertions(+), 17 deletions(-)
 create mode 100644 grub-core/commands/ieee1275/ibmvtpm.c
 create mode 100644 grub-core/commands/memtools.c

--
2.25.1


