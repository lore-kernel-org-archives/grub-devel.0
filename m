Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3ECEEC83F34
	for <grub-devel@archiver.kernel.org>; Thu, 17 Jul 2025 17:16:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ucSCK-0004KC-44; Thu, 17 Jul 2025 13:15:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ucPde-00073d-UK
 for grub-devel@gnu.org; Thu, 17 Jul 2025 10:31:13 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ucPdX-0004s4-4W
 for grub-devel@gnu.org; Thu, 17 Jul 2025 10:31:09 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56HCTRrh007169;
 Thu, 17 Jul 2025 14:30:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=psGZF91Mt5mzn++dYen5XFaA+I8fWE
 vrKNDtfxSNtJU=; b=QCkJ+HR2dIDrAuvR6XFNEMiOS1cZ/Hr5bGvT0uuoX+VrWi
 uoeMBrqTbq0cATQ7oVkQ+IexpSBd3ZBM16cQ7vJ3QnuCPE9YG/tLShcGse3Q9nT2
 0kMGOTPPu77b7EiNMGeHxylOGZiZOTiX4EvqPzYhQeKZ9ToQbdLGJ7QbMCzjbRMJ
 tnxVH6tSDVDtPLqTxC/gLC4WovadheV4GnA96Vgt3P/qlpIhyLfvf9HH3WCPRDdD
 2otlsv+6/Sv5gAyjtDN2rMtl5ncTDe5hAGjtTIps0H5I9jySNBo5cETIobTy9VmW
 kFFNSJrgGWaFRNH8USqVjJTuJKpV8w71Q8Mdm/xQ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47xh904qva-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 17 Jul 2025 14:30:55 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56HC52L9031904;
 Thu, 17 Jul 2025 14:30:54 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 47v21ucupb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 17 Jul 2025 14:30:53 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56HEUnKt50069786
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 17 Jul 2025 14:30:50 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B97DF20043;
 Thu, 17 Jul 2025 14:30:49 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F3DF120040;
 Thu, 17 Jul 2025 14:30:46 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.219.199])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 17 Jul 2025 14:30:46 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Message-Id: <8288402E-D7DA-41D0-990C-B5ACCBE1F74D@linux.ibm.com>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH v5 15/21] ieee1275: Read the DB and DBX secure boot
 variables
Date: Thu, 17 Jul 2025 20:00:35 +0530
In-Reply-To: <20250717135554.mev6sz3osikuahao@tomti.i.net-space.pl>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
To: Daniel Kiper <dkiper@net-space.pl>
References: <20250714173513.68324-1-sudhakar@linux.ibm.com>
 <20250714173513.68324-16-sudhakar@linux.ibm.com>
 <20250717135554.mev6sz3osikuahao@tomti.i.net-space.pl>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: B8xqoCUNb6PeAV2fTqTA4ZZLHZFIUbmy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzE3MDEyNiBTYWx0ZWRfX3fjCcqYJcQIW
 cvrd7QNTq3Szi43u215yATPkeQT4T6xDcrQPvRd76Ba3f5Y2PFzCKTutJ9efS00ALA/4bSdMql5
 dK2ssW0I2KSvBFA1BSp0q6trbV3X7laN2OhhIeTDH3KBxAAmwyjEO3qetbvR+cbQiu1a0q4Ek4m
 KkYcYZbs7Ax6cGC5cgZUmId5RupuSr69Tpe3Y8WzcZUIy/w8fDqXij6xH+Mipk9d48hLFdJYrfH
 bMNR//iJOoYO8OeGTxcZvrl2dlszLSF7JhFENXb5bGuQoTYrtQq0dkhIR9nxkdy6RbHYsFmGN+w
 sqBQJLLG92Lj67mSTj5bMCS/p1/4GDDlfLi1+dEuoQCyOZJH/hWHtPfSrLIPjr8c62P4grFecrY
 O+dG3vFYfn3cXhTAi8g5ui2Ftm6hn2Z7rYy2xiAF5/HuRMWXpXk2TopDP2IM5bdoaCpDGYUo
X-Proofpoint-GUID: B8xqoCUNb6PeAV2fTqTA4ZZLHZFIUbmy
X-Authority-Analysis: v=2.4 cv=C43pyRP+ c=1 sm=1 tr=0 ts=6879091f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=NEAV23lmAAAA:8 a=VnNF1IyMAAAA:8
 a=FDInwRMp8P_YcOBAKYgA:9 a=QEXdDO2ut3YA:10
 a=z8lmEu4mvqHdPgPL_kwA:9 a=lqz5XDKrRbaaMFaF:21 a=_W_S_7VecoQA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-07-17_01,2025-07-17_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0
 impostorscore=0 malwarescore=0 mlxlogscore=999 mlxscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 bulkscore=0
 adultscore=0 spamscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507170126
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============4886586017637446554=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============4886586017637446554==
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_74EC7D9E-BC9D-4FAA-BA2D-0D7F8EA3FF73"


--Apple-Mail=_74EC7D9E-BC9D-4FAA-BA2D-0D7F8EA3FF73
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On 17 Jul 2025, at 7:25=E2=80=AFPM, Daniel Kiper <dkiper@net-space.pl> =
wrote:
>=20
> On Mon, Jul 14, 2025 at 11:05:07PM +0530, Sudhakar Kuppusamy wrote:
>> Enhancing the infrastructure to enable the Platform Keystore (PKS) =
feature,
>> which provides access to the SB VERSION, DB, and DBX secure boot =
variables
>> from PKS.
>>=20
>> If secure boot is enabled with PKS, it will read secure boot =
variables
>> such as db and dbx from PKS and extract ESL's from it.
>> The ESL's would be saved in the platform keystore buffer, and
>> the appendedsig (module) would read it later to extract
>> the certificate's details from ESL.
>>=20
>> In the following scenarios, static key mode will be activated:
>> 1. When Secure Boot is enabled with static keys
>> 2. When SB Version is unavailable but Secure Boot is enabled
>> 3. When PKS support is unavailable but Secure Boot is enabled
>>=20
>> Note:-
>>=20
>> SB Version - Secure Boot mode
>> 1 - PKS
>> 0 - static key (embeded key)
>=20
> I think "static key" mode should be explained in the commit message =
too.
> Additionally, I think it is worth explaining key differences between =
two
> modes. I do not mention these should be put into GRUB documentation=E2=80=
=A6
Will do it.
>=20
>> Signed-off-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
>> ---
>> grub-core/Makefile.am                         |   2 +
>> grub-core/Makefile.core.def                   |   2 +
>> grub-core/kern/ieee1275/ieee1275.c            |   1 -
>> grub-core/kern/ieee1275/init.c                |  18 +-
>> grub-core/kern/powerpc/ieee1275/ieee1275.c    | 139 +++++++
>> .../kern/powerpc/ieee1275/platform_keystore.c | 343 =
++++++++++++++++++
>> include/grub/ieee1275/ieee1275.h              |   3 +
>> include/grub/powerpc/ieee1275/ieee1275.h      |  21 ++
>> .../grub/powerpc/ieee1275/platform_keystore.h | 126 +++++++
>> 9 files changed, 651 insertions(+), 4 deletions(-)
>> create mode 100644 grub-core/kern/powerpc/ieee1275/ieee1275.c
>> create mode 100644 =
grub-core/kern/powerpc/ieee1275/platform_keystore.c
>> create mode 100644 include/grub/powerpc/ieee1275/platform_keystore.h
>=20
> [...]
>=20
>> diff --git a/grub-core/kern/powerpc/ieee1275/platform_keystore.c =
b/grub-core/kern/powerpc/ieee1275/platform_keystore.c
>> new file mode 100644
>> index 000000000..3af1ea28a
>> --- /dev/null
>> +++ b/grub-core/kern/powerpc/ieee1275/platform_keystore.c
>> @@ -0,0 +1,343 @@
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2024  Free Software Foundation, Inc.
>> + *  Copyright (C) 2022, 2023, 2024, 2025 IBM Corporation
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as =
published by
>> + *  the Free Software Foundation, either version 3 of the License, =
or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public =
License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#include <grub/mm.h>
>> +#include <grub/types.h>
>> +#include <grub/misc.h>
>> +#include <grub/lockdown.h>
>> +#include <grub/ieee1275/ieee1275.h>
>> +#include <grub/powerpc/ieee1275/ieee1275.h>
>> +#include <grub/powerpc/ieee1275/platform_keystore.h>
>> +
>> +/* PKS consumer type for firmware. */
>> +#define PKS_CONSUMER_FW      ((grub_uint8_t) 1)
>> +
>> +/* PKS read object lable for secure boot version. */
>> +#define SB_VERSION_KEY_NAME  ((grub_uint8_t *) "SB_VERSION")
>> +#define SB_VERSION_KEY_LEN   ((grub_size_t) 10)
>> +
>> +/* PKS read secure boot variable request type for db and dbx. */
>> +#define DB                   ((grub_uint8_t) 1)
>> +#define DBX                  ((grub_uint8_t) 2)
>> +
>> +static grub_size_t pks_max_object_size;
>> +grub_uint8_t grub_pks_use_keystore =3D 0;
>> +
>> +/* Platform Keystore. */
>> +grub_pks_t grub_pks_keystore =3D { .db =3D NULL, .dbx =3D NULL, =
.db_entries =3D 0, .dbx_entries =3D 0 };
>> +
>> +/* Convert the esl data into the ESL. */
>> +static grub_esl_t *
>> +convert_to_esl (const grub_uint8_t *esl_data, const grub_size_t =
esl_data_size)
>=20
> This does not convert anything. Just validate sizes and change data
> types. And this function is called once. So, please put its code where
> it belongs....

Will do it.
>=20
>> +{
>> +  grub_esl_t *esl =3D NULL;
>> +
>> +  if (esl_data_size < sizeof (grub_esl_t) || esl_data =3D=3D NULL)
>> +    return esl;
>> +
>> +  esl =3D (grub_esl_t *) esl_data;
>> +
>> +  return esl;
>> +}
>> +
>> +/*
>> + * Import the GUID, esd, and its size into the pks sd buffer and
>> + * pks sd entries from the EFI signature list.
>> + */
>> +static grub_err_t
>> +esd_from_esl (const grub_uint8_t *esl_data, grub_size_t esl_size,
>> +              const grub_size_t signature_size, const =
grub_packed_guid_t *guid,
>> +              grub_pks_sd_t **pks_sd, grub_size_t *pks_sd_entries)
>> +{
>> +  grub_esd_t *esd;
>> +  grub_pks_sd_t *signature =3D *pks_sd;
>> +  grub_size_t entries =3D *pks_sd_entries;
>> +  grub_size_t data_size, offset =3D 0;
>> +
>> +  /* Reads the esd from esl. */
>> +  while (esl_size > 0)
>> +    {
>> +      esd =3D (grub_esd_t *) (esl_data + offset);
>> +      data_size =3D signature_size - sizeof (grub_esd_t);
>> +
>> +      signature =3D grub_realloc (signature, (entries + 1) * sizeof =
(grub_pks_sd_t));
>> +      if (signature =3D=3D NULL)
>> +        return grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of =
memory.");
>> +
>> +      signature[entries].data =3D grub_malloc (data_size * sizeof =
(grub_uint8_t));
>> +      if (signature[entries].data =3D=3D NULL)
>> +        {
>> +          /*
>> +           * Allocated memory will be freed by
>> +           * grub_free_platform_keystore.
>> +           */
>> +          *pks_sd =3D signature;
>> +          *pks_sd_entries =3D entries + 1;
>> +          return grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of =
memory.");
>> +        }
>> +
>> +      grub_memcpy (signature[entries].data, esd->signature_data, =
data_size);
>> +      signature[entries].data_size =3D data_size;
>> +      signature[entries].guid =3D *guid;
>> +      entries++;
>> +      esl_size -=3D signature_size;
>> +      offset +=3D signature_size;
>> +    }
>> +
>> +  *pks_sd =3D signature;
>> +  *pks_sd_entries =3D entries;
>> +
>> +  return GRUB_ERR_NONE;
>> +}
>> +
>> +/* Extract the esd after removing the esl header from esl. */
>> +static grub_err_t
>> +esl_to_esd (const grub_uint8_t *esl_data, grub_size_t *next_esl,
>> +            grub_pks_sd_t **pks_sd, grub_size_t *pks_sd_entries)
>> +{
>> +  grub_packed_guid_t guid;
>> +  grub_esl_t *esl;
>> +  grub_size_t offset, esl_size,
>> +              signature_size, signature_header_size;
>> +
>> +  esl =3D convert_to_esl (esl_data, *next_esl);
>> +  if (esl =3D=3D NULL)
>> +    return grub_error (GRUB_ERR_BUG, "invalid ESL.");
>> +
>> +  esl_size =3D grub_le_to_cpu32 (esl->signature_list_size);
>> +  signature_header_size =3D grub_le_to_cpu32 =
(esl->signature_header_size);
>> +  signature_size =3D grub_le_to_cpu32 (esl->signature_size);
>> +  grub_memcpy (&guid, &esl->signature_type, sizeof =
(grub_packed_guid_t));
>> +
>> +  if (esl_size < sizeof (grub_esl_t) || esl_size > *next_esl)
>> +    return grub_error (GRUB_ERR_BUG, "invalid ESL size (%u)\n", =
esl_size);
>> +
>> +  *next_esl =3D esl_size;
>> +  offset =3D sizeof (grub_esl_t) + signature_header_size;
>> +  esl_size =3D esl_size - offset;
>> +
>> +  return esd_from_esl (esl_data + offset, esl_size, signature_size, =
&guid,
>> +                       pks_sd, pks_sd_entries);
>> +}
>> +
>> +/*
>> + * Import the EFI signature data and the number of esd from the esl
>> + * into the pks sd buffer and pks sd entries.
>=20
> Could you be more consistent with using abbreviations, i.e. their =
case?
> Most of them should be all upper case. And what are esd/ESD" and "sd"?

Will do it.=20

EFI signature data (ESD) and Signature Data (SD).
>=20
>=20
>> + */
>> +static grub_err_t
>> +pks_sd_from_esl (const grub_uint8_t *esl_data, grub_size_t esl_size,
>> +                 grub_pks_sd_t **pks_sd, grub_size_t =
*pks_sd_entries)
>> +{
>> +  grub_err_t rc;
>> +  grub_size_t next_esl =3D esl_size;
>> +
>> +  do
>> +    {
>> +      rc =3D esl_to_esd (esl_data, &next_esl, pks_sd, =
pks_sd_entries);
>> +      if (rc !=3D GRUB_ERR_NONE)
>> +        break;
>> +
>> +      esl_data +=3D next_esl;
>> +      esl_size -=3D next_esl;
>> +      next_esl =3D esl_size;
>> +    }
>> +  while (esl_size > 0);
>> +
>> +  return rc;
>> +}
>> +
>> +/*
>> + * Read the secure boot version from PKS as an object.
>> + * caller must free result.
>> + */
>> +static grub_err_t
>> +read_sbversion_from_pks (grub_uint8_t **out, grub_size_t *outlen, =
grub_size_t *policy)
>> +{
>> +  int rc;
>> +
>> +  *out =3D grub_malloc (pks_max_object_size);
>> +  if (*out =3D=3D NULL)
>> +    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory.");
>> +
>> +  rc =3D grub_ieee1275_pks_read_object (PKS_CONSUMER_FW, =
SB_VERSION_KEY_NAME,
>> +                                      SB_VERSION_KEY_LEN, *out, =
pks_max_object_size,
>> +                                      outlen, policy);
>> +  if (rc !=3D 0)
>> +    return grub_error (GRUB_ERR_READ_ERROR, "SB version read failed =
(%d)\n", rc);
>> +
>> +  return GRUB_ERR_NONE;
>> +}
>> +
>> +/*
>> + * Reads the secure boot variable from PKS.
>> + * caller must free result.
>=20
> s/caller/Caller/
Will do it.
>=20
>> + */
>> +static grub_err_t
>> +read_sbvar_from_pks (const grub_uint8_t sbvarflags, const =
grub_uint8_t sbvartype,
>> +                     grub_uint8_t **out, grub_size_t *outlen)
>> +{
>> +  int rc;
>> +
>> +  *out =3D grub_malloc (pks_max_object_size);
>> +  if (*out =3D=3D NULL)
>> +    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory.");
>> +
>> +  rc =3D grub_ieee1275_pks_read_sbvar (sbvarflags, sbvartype, *out, =
pks_max_object_size, outlen);
>> +  if (rc =3D=3D (int) IEEE1275_CELL_NOT_FOUND)
>=20
> This cast suggests the rc should be defined as different type=E2=80=A6
Will do it.
>=20
>> +    return grub_error (GRUB_ERR_UNKNOWN_COMMAND, "secure boot =
variable %s not found (%d)",
>> +                       (sbvartype =3D=3D DB ? "db" : "dbx"), rc);
>> +  else if (rc !=3D 0)
>=20
> If you look at the code of the grub_ieee1275_pks_read_sbvar() then you
> will see you return "-1" in case of an error. So, I think you should =
do
> "rc < 0" check here=E2=80=A6
Will do it.
>=20
>> +    return grub_error (GRUB_ERR_READ_ERROR, "secure boot variable %s =
reading (%d)",
>> +                       (sbvartype =3D=3D DB ? "db" : "dbx"), rc);
>> +
>> +  return GRUB_ERR_NONE;
>> +}
>> +
>> +/* Test the availability of PKS support. */
>> +static grub_err_t
>> +is_support_pks (void)
>> +{
>> +  int rc;
>> +  grub_ieee1275_cell_t missing =3D 0;
>> +
>> +  rc =3D grub_ieee1275_test ("pks-max-object-size", &missing);
>> +  if (rc !=3D 0 || missing =3D=3D IEEE1275_CELL_INVALID)
>=20
> Ditto...
>=20
>> +    grub_error (GRUB_ERR_BAD_FIRMWARE, "firmware doesn't have PKS =
support.\n");
>> +  else
>> +    {
>> +      rc =3D grub_ieee1275_pks_max_object_size =
(&pks_max_object_size);
>> +      if (rc !=3D 0)
>=20
> Ditto... Please fix this problem everywhere=E2=80=A6
Will do it.
>=20
>> +        grub_error (GRUB_ERR_BAD_NUMBER, "PKS support is there but =
it has zero objects.\n");
>> +    }
>> +
>> +  return GRUB_ERR_NONE;
>> +}
>> +
>> +/*
>> + * Retrieve the secure boot variable from PKS, unpacks it, read the =
esd
>> + * from ESL, and store the information in the pks sd buffer.
>=20
> Please be consistent with case...
>=20
>> + */
>> +static grub_err_t
>> +read_secure_boot_variables (const grub_uint8_t sbvarflags, const =
grub_uint8_t sbvartype,
>> +                            grub_pks_sd_t **pks_sd, grub_size_t =
*pks_sd_entries)
>> +{
>> +  grub_err_t rc;
>> +  grub_uint8_t *esl_data =3D NULL;
>> +  grub_size_t esl_data_size =3D 0;
>> +
>> +  rc =3D read_sbvar_from_pks (sbvarflags, sbvartype, &esl_data, =
&esl_data_size);
>> +  if (rc =3D=3D GRUB_ERR_NONE && esl_data_size !=3D 0)
>> +    rc =3D pks_sd_from_esl ((const grub_uint8_t *) esl_data, =
esl_data_size,
>> +                          pks_sd, pks_sd_entries);
>> +  grub_free (esl_data);
>> +
>> +  return rc;
>> +}
>> +
>> +/*
>> + * Reads secure boot version (SB_VERSION) and it supports following.
>> + * SB_VERSION
>> + * 1 - PKS
>> + * 0 - static key (embeded key)
>=20
> Same comment as for commit message. We need more info here=E2=80=A6
Will do it
>=20
>> + */
>> +static grub_err_t
>> +get_secure_boot_version (void)
>> +{
>> +  grub_err_t rc;
>> +  grub_uint8_t *data =3D NULL;
>> +  grub_size_t len =3D 0, policy =3D 0;
>> +
>> +  rc =3D read_sbversion_from_pks (&data, &len, &policy);
>> +  if (rc =3D=3D GRUB_ERR_NONE && (len !=3D 1 || (*data >=3D 2)))
>> +    rc =3D grub_error (GRUB_ERR_BAD_NUMBER, "found unexpected SB =
version (%d)\n", *data);
>> +
>> +  if (rc !=3D GRUB_ERR_NONE)
>> +    {
>> +      grub_printf ("switch to static key.\n");
>> +      if (grub_is_lockdown () =3D=3D GRUB_LOCKDOWN_ENABLED)
>> +        grub_fatal ("secure boot locked down.");
>=20
> s/secure boot locked down./Secure boot locked down/
>=20
> However, first of all I think it should be explained here why the
> lockdown cannot be enabled here=E2=80=A6
Will do it.
>=20
>> +    }
>> +  else
>> +    grub_pks_use_keystore =3D *data;
>=20
> Why do you assign version number to grub_pks_use_keystore which looks
> like a flag? Probably the name of variable is wrong or its type.
Will change to boolean type.
>=20
>> +  grub_free (data);
>> +
>> +  return rc;
>> +}
>> +
>> +/* Free allocated memory. */
>> +void
>> +grub_pks_free_keystore (void)
>> +{
>> +  grub_size_t i;
>> +
>> +  for (i =3D 0; i < grub_pks_keystore.db_entries; i++)
>> +    grub_free (grub_pks_keystore.db[i].data);
>> +
>> +  for (i =3D 0; i < grub_pks_keystore.dbx_entries; i++)
>> +    grub_free (grub_pks_keystore.dbx[i].data);
>> +
>> +  grub_free (grub_pks_keystore.db);
>> +  grub_free (grub_pks_keystore.dbx);
>> +  grub_memset (&grub_pks_keystore, 0, sizeof (grub_pks_t));
>> +}
>> +
>> +/* Initialization of the Platform Keystore. */
>> +grub_err_t
>> +grub_pks_keystore_init (void)
>> +{
>> +  grub_err_t rc;
>> +
>> +  grub_dprintf ("ieee1275", "trying to load Platform Keystore.\n");
>> +
>> +  rc =3D is_support_pks ();
>> +  if (rc !=3D GRUB_ERR_NONE)
>> +    {
>> +      grub_printf ("switch to static key.\n");
>=20
> s/grub_printf/grub_dprintf/?
Will do it.
>=20
>> +      return rc;
>> +    }
>> +
>> +  /* Read SB_VERSION from PKS. */
>> +  rc =3D get_secure_boot_version ();
>> +  if (rc !=3D GRUB_ERR_NONE)
>> +    return rc;
>> +
>> +  if (grub_pks_use_keystore)
>=20
> This looks like a flag. Should not it be defined as bool?
>=20
>> +    {
>> +      grub_memset (&grub_pks_keystore, 0, sizeof (grub_pks_t));
>> +      /* Read DB from PKS. */
>> +      rc =3D read_secure_boot_variables (0, DB, =
&grub_pks_keystore.db, &grub_pks_keystore.db_entries);
>> +      if (rc =3D=3D GRUB_ERR_NONE)
>> +        {
>> +          /* Read DBX from PKS. */
>> +          rc =3D read_secure_boot_variables (0, DBX, =
&grub_pks_keystore.dbx, &grub_pks_keystore.dbx_entries);
>> +          if (rc =3D=3D GRUB_ERR_UNKNOWN_COMMAND)
>> +            {
>> +              grub_dprintf ("ieee1275", "dbx is not found in =
PKS.\n");
>> +              rc =3D GRUB_ERR_NONE;
>> +            }
>> +        }
>> +
>> +    }
>> +
>> +  if (rc !=3D GRUB_ERR_NONE)
>> +    grub_pks_free_keystore ();
>> +
>> +  return rc;
>> +}
>> diff --git a/include/grub/ieee1275/ieee1275.h =
b/include/grub/ieee1275/ieee1275.h
>> index c445d0499..3965c5fc6 100644
>> --- a/include/grub/ieee1275/ieee1275.h
>> +++ b/include/grub/ieee1275/ieee1275.h
>> @@ -24,6 +24,9 @@
>> #include <grub/types.h>
>> #include <grub/machine/ieee1275.h>
>>=20
>> +#define IEEE1275_CELL_INVALID          ((grub_ieee1275_cell_t) -1)
>> +#define IEEE1275_CELL_NOT_FOUND        ((grub_ieee1275_cell_t) -7)
>> +
>> #define GRUB_IEEE1275_CELL_FALSE       ((grub_ieee1275_cell_t) 0)
>> #define GRUB_IEEE1275_CELL_TRUE        ((grub_ieee1275_cell_t) -1)
>>=20
>> diff --git a/include/grub/powerpc/ieee1275/ieee1275.h =
b/include/grub/powerpc/ieee1275/ieee1275.h
>> index 4eb207018..1772d1f6d 100644
>> --- a/include/grub/powerpc/ieee1275/ieee1275.h
>> +++ b/include/grub/powerpc/ieee1275/ieee1275.h
>> @@ -28,4 +28,25 @@ typedef grub_uint32_t grub_ieee1275_cell_t;
>> #define PRIxGRUB_IEEE1275_CELL_T	PRIxGRUB_UINT32_T
>> #define PRIuGRUB_IEEE1275_CELL_T	PRIuGRUB_UINT32_T
>>=20
>> +#ifdef __powerpc__
>> +
>> +extern int
>> +EXPORT_FUNC (grub_ieee1275_test) (const char *name,
>> +                                  grub_ieee1275_cell_t *missing);
>> +
>> +extern int
>> +grub_ieee1275_pks_max_object_size (grub_size_t *result);
>> +
>> +extern int
>> +grub_ieee1275_pks_read_object (grub_uint8_t consumer, grub_uint8_t =
*label,
>> +                               grub_size_t label_len, grub_uint8_t =
*buffer,
>> +                               grub_size_t buffer_len, grub_size_t =
*data_len,
>> +                               grub_uint32_t *policies);
>> +
>> +extern int
>> +grub_ieee1275_pks_read_sbvar (grub_uint8_t sbvarflags, grub_uint8_t =
sbvartype,
>> +                              grub_uint8_t *buffer, grub_size_t =
buffer_len,
>> +                              grub_size_t *data_len);
>=20
> It seems to me at least some of these functions should not be =
exported.
> If they are used in following patches then they should be exported =
when
> a given patch adds calls to these functions.
Will do it.
>=20
>> +#endif
>> +
>> #endif /* ! GRUB_IEEE1275_MACHINE_HEADER */
>> diff --git a/include/grub/powerpc/ieee1275/platform_keystore.h =
b/include/grub/powerpc/ieee1275/platform_keystore.h
>> new file mode 100644
>> index 000000000..d48c60200
>> --- /dev/null
>> +++ b/include/grub/powerpc/ieee1275/platform_keystore.h
>> @@ -0,0 +1,126 @@
>> +/*
>> + * Copyright (c) 2006 - 2015, Intel Corporation. All rights =
reserved. This
>> + * program and the accompanying materials are licensed and made =
available
>> + * under the terms and conditions of the 2-Clause BSD License which
>> + * accompanies this distribution.
>> + *
>> + * Redistribution and use in source and binary forms, with or =
without
>> + * modification, are permitted provided that the following =
conditions are met:
>> + *
>> + * 1. Redistributions of source code must retain the above copyright =
notice,
>> + * this list of conditions and the following disclaimer.
>> + *
>> + * 2. Redistributions in binary form must reproduce the above =
copyright
>> + * notice, this list of conditions and the following disclaimer in =
the
>> + * documentation and/or other materials provided with the =
distribution.
>> + *
>> + * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND =
CONTRIBUTORS "AS IS"
>> + * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED =
TO, THE
>> + * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A =
PARTICULAR PURPOSE
>> + * ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR =
CONTRIBUTORS BE
>> + * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, =
OR
>> + * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT =
OF
>> + * SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR =
BUSINESS
>> + * INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, =
WHETHER IN
>> + * CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR =
OTHERWISE)
>> + * ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF =
ADVISED OF THE
>> + * POSSIBILITY OF SUCH DAMAGE.
>> + *
>> + * https://github.com/tianocore/edk2-staging (edk2-staging repo of =
tianocore),
>> + * the ImageAuthentication.h file under it, and here's the copyright =
and license.
>> + *
>> + * MdePkg/Include/Guid/ImageAuthentication.h
>> + *
>> + * Copyright 2022, 2023, 2024, 2025 IBM Corp.
>> + */
>> +
>> +#ifndef __PLATFORM_KEYSTORE_H__
>> +#define __PLATFORM_KEYSTORE_H__
>> +
>> +#include <grub/symbol.h>
>> +#include <grub/mm.h>
>> +#include <grub/types.h>
>> +
>> +#if __GNUC__ >=3D 9
>> +#pragma GCC diagnostic ignored "-Waddress-of-packed-member"
>> +#endif
>=20
> This probably should not be in the header file=E2=80=A6
Will take care.
>=20
>> +#define GRUB_MAX_HASH_SIZE 64
>> +
>> +/* Secure Boot Mode. */
>> +#define SB_DISABLED        0
>> +#define SB_ENFORCED        2
>> +
>> +/*
>> + * It is derived from EFI_SIGNATURE_DATA
>> + * =
https://github.com/tianocore/edk2-staging/blob/master/MdePkg/Include/Guid/=
ImageAuthentication.h
>> + *
>> + * The structure of an EFI signature database (ESD).*/
>=20
> Aha... Here it is... So, you should use correct ESD abbreviation
> everywhere...
>=20
> And missing space after "." here and below...

Will do it.
>=20
>> +struct grub_esd
>> +{
>> +  /*
>> +   * An identifier which identifies the agent which added
>> +   * the signature to the list.
>> +   */
>> +  grub_packed_guid_t signature_owner;
>> +  /* The format of the signature is defined by the SignatureType.*/
>> +  grub_uint8_t signature_data[];
>> +} GRUB_PACKED;
>> +
>=20
> Please drop this empty line...
>=20
>> +typedef struct grub_esd grub_esd_t;
>> +
>> +/*
>> + * It is derived from EFI_SIGNATURE_LIST
>> + * =
https://github.com/tianocore/edk2-staging/blob/master/MdePkg/Include/Guid/=
ImageAuthentication.h
>> + *
>> + * The structure of an EFI signature list (ESL).*/
>> +struct grub_esl
>> +{
>> +  /* Type of the signature. GUID signature types are defined in =
below.*/
>> +  grub_packed_guid_t signature_type;
>> +  /* Total size of the signature list, including this header.*/
>> +  grub_uint32_t signature_list_size;
>> +  /*
>> +   * Size of the signature header which precedes
>> +   * the array of signatures.
>> +   */
>> +  grub_uint32_t signature_header_size;
>> +  /* Size of each signature.*/
>> +  grub_uint32_t signature_size;
>> +} GRUB_PACKED;
>> +
>=20
> Ditto...
>=20
>> +typedef struct grub_esl grub_esl_t;
>> +
>> +/* The structure of a PKS signature data.*/
>=20
> Ha! sd =3D=3D signature data. So, if you really use sd abbreviation in =
the
> comments please define it here, e.g. Signature Data (SD), and use it
> consistently.
Sure will do it.
>=20
>> +struct grub_pks_sd
>> +{
>> +  grub_packed_guid_t guid; /* Signature type. */
>> +  grub_uint8_t *data;      /* Signature data. */
>> +  grub_size_t data_size;   /* Size of signature data. */
>> +} GRUB_PACKED;
>> +
>=20
> Redundant empty line...
>=20
>> +typedef struct grub_pks_sd grub_pks_sd_t;
>> +
>> +/* The structure of a PKS.*/
>> +struct grub_pks
>> +{
>> +  grub_pks_sd_t *db;        /* Signature database. */
>> +  grub_pks_sd_t *dbx;       /* Forbidden signature database. */
>> +  grub_size_t db_entries;   /* Size of signature database. */
>> +  grub_size_t dbx_entries;  /* Size of forbidden signature database. =
*/
>> +} GRUB_PACKED;
>> +
>=20
> Ditto...
>=20
>> +typedef struct grub_pks grub_pks_t;
>> +
>> +/* Initialization of the Platform Keystore. */
>> +extern grub_err_t
>> +grub_pks_keystore_init (void);
>> +
>> +/* Free allocated memory. */
>> +extern void
>> +EXPORT_FUNC (grub_pks_free_keystore) (void);
>> +
>> +extern grub_uint8_t EXPORT_VAR (grub_pks_use_keystore);
>> +extern grub_pks_t EXPORT_VAR (grub_pks_keystore);
>=20
> Really, do these stuff need to be exported?

These are used in following patches (appended signature module). So, I =
exported it.

Thanks,
Sudhakar
>=20
> Daniel


--Apple-Mail=_74EC7D9E-BC9D-4FAA-BA2D-0D7F8EA3FF73
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; =
charset=3Dutf-8"></head><body style=3D"overflow-wrap: break-word; =
-webkit-nbsp-mode: space; line-break: after-white-space;"><br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On 17 Jul 2025, at 7:25=E2=80=AFPM, Daniel Kiper =
&lt;dkiper@net-space.pl&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><meta charset=3D"UTF-8"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">On Mon, Jul 14, 2025 at =
11:05:07PM +0530, Sudhakar Kuppusamy wrote:</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">Enhancing the infrastructure to enable the =
Platform Keystore (PKS) feature,<br>which provides access to the SB =
VERSION, DB, and DBX secure boot variables<br>from PKS.<br><br>If secure =
boot is enabled with PKS, it will read secure boot variables<br>such as =
db and dbx from PKS and extract ESL's from it.<br>The ESL's would be =
saved in the platform keystore buffer, and<br>the appendedsig (module) =
would read it later to extract<br>the certificate's details from =
ESL.<br><br>In the following scenarios, static key mode will be =
activated:<br>1. When Secure Boot is enabled with static keys<br>2. When =
SB Version is unavailable but Secure Boot is enabled<br>3. When PKS =
support is unavailable but Secure Boot is =
enabled<br><br>Note:-<br><br>SB Version - Secure Boot mode<br>1 - =
PKS<br>0 - static key (embeded key)<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">I think "static key" =
mode should be explained in the commit message too.</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">Additionally, I think it =
is worth explaining key differences between two</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">modes. I do not mention =
these should be put into GRUB =
documentation=E2=80=A6</span></div></blockquote>Will do =
it.<br><blockquote type=3D"cite"><div><br style=3D"caret-color: rgb(0, =
0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">Signed-off-by: Sudhakar Kuppusamy =
&lt;sudhakar@linux.ibm.com&gt;<br>---<br>grub-core/Makefile.am =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| =
&nbsp;&nbsp;2 +<br>grub-core/Makefile.core.def =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;&nbsp;2 =
+<br>grub-core/kern/ieee1275/ieee1275.c =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| =
&nbsp;&nbsp;1 -<br>grub-core/kern/ieee1275/init.c =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;| &nbsp;18 =
+-<br>grub-core/kern/powerpc/ieee1275/ieee1275.c &nbsp;&nbsp;&nbsp;| 139 =
+++++++<br>.../kern/powerpc/ieee1275/platform_keystore.c | 343 =
++++++++++++++++++<br>include/grub/ieee1275/ieee1275.h =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;| &nbsp;&nbsp;3 +<br>include/grub/powerpc/ieee1275/ieee1275.h =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;21 =
++<br>.../grub/powerpc/ieee1275/platform_keystore.h | 126 +++++++<br>9 =
files changed, 651 insertions(+), 4 deletions(-)<br>create mode 100644 =
grub-core/kern/powerpc/ieee1275/ieee1275.c<br>create mode 100644 =
grub-core/kern/powerpc/ieee1275/platform_keystore.c<br>create mode =
100644 =
include/grub/powerpc/ieee1275/platform_keystore.h<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">[...]</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">diff --git =
a/grub-core/kern/powerpc/ieee1275/platform_keystore.c =
b/grub-core/kern/powerpc/ieee1275/platform_keystore.c<br>new file mode =
100644<br>index 000000000..3af1ea28a<br>--- /dev/null<br>+++ =
b/grub-core/kern/powerpc/ieee1275/platform_keystore.c<br>@@ -0,0 +1,343 =
@@<br>+/*<br>+ * &nbsp;GRUB &nbsp;-- &nbsp;GRand Unified Bootloader<br>+ =
* &nbsp;Copyright (C) 2024 &nbsp;Free Software Foundation, Inc.<br>+ * =
&nbsp;Copyright (C) 2022, 2023, 2024, 2025 IBM Corporation<br>+ *<br>+ * =
&nbsp;GRUB is free software: you can redistribute it and/or modify<br>+ =
* &nbsp;it under the terms of the GNU General Public License as =
published by<br>+ * &nbsp;the Free Software Foundation, either version 3 =
of the License, or<br>+ * &nbsp;(at your option) any later version.<br>+ =
*<br>+ * &nbsp;GRUB is distributed in the hope that it will be =
useful,<br>+ * &nbsp;but WITHOUT ANY WARRANTY; without even the implied =
warranty of<br>+ * &nbsp;MERCHANTABILITY or FITNESS FOR A PARTICULAR =
PURPOSE. &nbsp;See the<br>+ * &nbsp;GNU General Public License for more =
details.<br>+ *<br>+ * &nbsp;You should have received a copy of the GNU =
General Public License<br>+ * &nbsp;along with GRUB. &nbsp;If not, see =
&lt;<a =
href=3D"http://www.gnu.org/licenses/">http://www.gnu.org/licenses/</a>&gt;=
.<br>+ */<br>+<br>+#include &lt;grub/mm.h&gt;<br>+#include =
&lt;grub/types.h&gt;<br>+#include &lt;grub/misc.h&gt;<br>+#include =
&lt;grub/lockdown.h&gt;<br>+#include =
&lt;grub/ieee1275/ieee1275.h&gt;<br>+#include =
&lt;grub/powerpc/ieee1275/ieee1275.h&gt;<br>+#include =
&lt;grub/powerpc/ieee1275/platform_keystore.h&gt;<br>+<br>+/* PKS =
consumer type for firmware. */<br>+#define PKS_CONSUMER_FW =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;((grub_uint8_t) 1)<br>+<br>+/* PKS read =
object lable for secure boot version. */<br>+#define SB_VERSION_KEY_NAME =
&nbsp;((grub_uint8_t *) "SB_VERSION")<br>+#define SB_VERSION_KEY_LEN =
&nbsp;&nbsp;((grub_size_t) 10)<br>+<br>+/* PKS read secure boot variable =
request type for db and dbx. */<br>+#define DB =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;((grub_uint8_t) 1)<br>+#define DBX =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;((grub_uint8_t) 2)<br>+<br>+static =
grub_size_t pks_max_object_size;<br>+grub_uint8_t grub_pks_use_keystore =
=3D 0;<br>+<br>+/* Platform Keystore. */<br>+grub_pks_t =
grub_pks_keystore =3D { .db =3D NULL, .dbx =3D NULL, .db_entries =3D 0, =
.dbx_entries =3D 0 };<br>+<br>+/* Convert the esl data into the ESL. =
*/<br>+static grub_esl_t *<br>+convert_to_esl (const grub_uint8_t =
*esl_data, const grub_size_t esl_data_size)<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">This does not convert =
anything. Just validate sizes and change data</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">types. And this function =
is called once. So, please put its code where</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">it belongs....</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"></div></blockquote><div><br></div>Will do it.<br><blockquote =
type=3D"cite"><div><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+{<br>+ &nbsp;grub_esl_t *esl =3D =
NULL;<br>+<br>+ &nbsp;if (esl_data_size &lt; sizeof (grub_esl_t) || =
esl_data =3D=3D NULL)<br>+ &nbsp;&nbsp;&nbsp;return esl;<br>+<br>+ =
&nbsp;esl =3D (grub_esl_t *) esl_data;<br>+<br>+ &nbsp;return =
esl;<br>+}<br>+<br>+/*<br>+ * Import the GUID, esd, and its size into =
the pks sd buffer and<br>+ * pks sd entries from the EFI signature =
list.<br>+ */<br>+static grub_err_t<br>+esd_from_esl (const grub_uint8_t =
*esl_data, grub_size_t esl_size,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;const grub_size_t signature_size, const grub_packed_guid_t =
*guid,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;grub_pks_sd_t **pks_sd, grub_size_t *pks_sd_entries)<br>+{<br>+ =
&nbsp;grub_esd_t *esd;<br>+ &nbsp;grub_pks_sd_t *signature =3D =
*pks_sd;<br>+ &nbsp;grub_size_t entries =3D *pks_sd_entries;<br>+ =
&nbsp;grub_size_t data_size, offset =3D 0;<br>+<br>+ &nbsp;/* Reads the =
esd from esl. */<br>+ &nbsp;while (esl_size &gt; 0)<br>+ =
&nbsp;&nbsp;&nbsp;{<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;esd =3D =
(grub_esd_t *) (esl_data + offset);<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;data_size =3D signature_size - sizeof =
(grub_esd_t);<br>+<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;signature =3D =
grub_realloc (signature, (entries + 1) * sizeof (grub_pks_sd_t));<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if (signature =3D=3D NULL)<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return grub_error =
(GRUB_ERR_OUT_OF_MEMORY, "out of memory.");<br>+<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;signature[entries].data =3D grub_malloc =
(data_size * sizeof (grub_uint8_t));<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if (signature[entries].data =3D=3D =
NULL)<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;{<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/*<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;* Allocated =
memory will be freed by<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;* =
grub_free_platform_keystore.<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;*/<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;*pks_sd =3D =
signature;<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;*pks_sd_entries =3D =
entries + 1;<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return grub_error =
(GRUB_ERR_OUT_OF_MEMORY, "out of memory.");<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;}<br>+<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_memcpy (signature[entries].data, =
esd-&gt;signature_data, data_size);<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;signature[entries].data_size =3D =
data_size;<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;signature[entries].guid =3D =
*guid;<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;entries++;<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;esl_size -=3D signature_size;<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;offset +=3D signature_size;<br>+ =
&nbsp;&nbsp;&nbsp;}<br>+<br>+ &nbsp;*pks_sd =3D signature;<br>+ =
&nbsp;*pks_sd_entries =3D entries;<br>+<br>+ &nbsp;return =
GRUB_ERR_NONE;<br>+}<br>+<br>+/* Extract the esd after removing the esl =
header from esl. */<br>+static grub_err_t<br>+esl_to_esd (const =
grub_uint8_t *esl_data, grub_size_t *next_esl,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_pks=
_sd_t **pks_sd, grub_size_t *pks_sd_entries)<br>+{<br>+ =
&nbsp;grub_packed_guid_t guid;<br>+ &nbsp;grub_esl_t *esl;<br>+ =
&nbsp;grub_size_t offset, esl_size,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;signature_size, signature_header_size;<br>+<br>+ &nbsp;esl =3D =
convert_to_esl (esl_data, *next_esl);<br>+ &nbsp;if (esl =3D=3D =
NULL)<br>+ &nbsp;&nbsp;&nbsp;return grub_error (GRUB_ERR_BUG, "invalid =
ESL.");<br>+<br>+ &nbsp;esl_size =3D grub_le_to_cpu32 =
(esl-&gt;signature_list_size);<br>+ &nbsp;signature_header_size =3D =
grub_le_to_cpu32 (esl-&gt;signature_header_size);<br>+ =
&nbsp;signature_size =3D grub_le_to_cpu32 (esl-&gt;signature_size);<br>+ =
&nbsp;grub_memcpy (&amp;guid, &amp;esl-&gt;signature_type, sizeof =
(grub_packed_guid_t));<br>+<br>+ &nbsp;if (esl_size &lt; sizeof =
(grub_esl_t) || esl_size &gt; *next_esl)<br>+ &nbsp;&nbsp;&nbsp;return =
grub_error (GRUB_ERR_BUG, "invalid ESL size (%u)\n", =
esl_size);<br>+<br>+ &nbsp;*next_esl =3D esl_size;<br>+ &nbsp;offset =3D =
sizeof (grub_esl_t) + signature_header_size;<br>+ &nbsp;esl_size =3D =
esl_size - offset;<br>+<br>+ &nbsp;return esd_from_esl (esl_data + =
offset, esl_size, signature_size, &amp;guid,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;pks_sd, =
pks_sd_entries);<br>+}<br>+<br>+/*<br>+ * Import the EFI signature data =
and the number of esd from the esl<br>+ * into the pks sd buffer and pks =
sd entries.<br></blockquote><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline !important;">Could =
you be more consistent with using abbreviations, i.e. their =
case?</span><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">Most of them should be =
all upper case. And what are esd/ESD" and "sd"?</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"></div></blockquote><div><br></div>Will do =
it.&nbsp;</div><div><br></div><div>EFI signature data (ESD) and =
Signature Data (SD).<blockquote type=3D"cite"><div><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ */<br>+static grub_err_t<br>+pks_sd_from_esl =
(const grub_uint8_t *esl_data, grub_size_t esl_size,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;grub_pks_sd_t **pks_sd, grub_size_t =
*pks_sd_entries)<br>+{<br>+ &nbsp;grub_err_t rc;<br>+ &nbsp;grub_size_t =
next_esl =3D esl_size;<br>+<br>+ &nbsp;do<br>+ &nbsp;&nbsp;&nbsp;{<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;rc =3D esl_to_esd (esl_data, =
&amp;next_esl, pks_sd, pks_sd_entries);<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if (rc !=3D GRUB_ERR_NONE)<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;break;<br>+<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;esl_data +=3D next_esl;<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;esl_size -=3D next_esl;<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;next_esl =3D esl_size;<br>+ =
&nbsp;&nbsp;&nbsp;}<br>+ &nbsp;while (esl_size &gt; 0);<br>+<br>+ =
&nbsp;return rc;<br>+}<br>+<br>+/*<br>+ * Read the secure boot version =
from PKS as an object.<br>+ * caller must free result.<br>+ =
*/<br>+static grub_err_t<br>+read_sbversion_from_pks (grub_uint8_t =
**out, grub_size_t *outlen, grub_size_t *policy)<br>+{<br>+ &nbsp;int =
rc;<br>+<br>+ &nbsp;*out =3D grub_malloc (pks_max_object_size);<br>+ =
&nbsp;if (*out =3D=3D NULL)<br>+ &nbsp;&nbsp;&nbsp;return grub_error =
(GRUB_ERR_OUT_OF_MEMORY, "out of memory.");<br>+<br>+ &nbsp;rc =3D =
grub_ieee1275_pks_read_object (PKS_CONSUMER_FW, =
SB_VERSION_KEY_NAME,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
SB_VERSION_KEY_LEN, *out, pks_max_object_size,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
outlen, policy);<br>+ &nbsp;if (rc !=3D 0)<br>+ &nbsp;&nbsp;&nbsp;return =
grub_error (GRUB_ERR_READ_ERROR, "SB version read failed (%d)\n", =
rc);<br>+<br>+ &nbsp;return GRUB_ERR_NONE;<br>+}<br>+<br>+/*<br>+ * =
Reads the secure boot variable from PKS.<br>+ * caller must free =
result.<br></blockquote><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline =
!important;">s/caller/Caller/</span><br style=3D"caret-color: rgb(0, 0, =
0); font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"></div></blockquote>Will do it.<br><blockquote =
type=3D"cite"><div><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ */<br>+static =
grub_err_t<br>+read_sbvar_from_pks (const grub_uint8_t sbvarflags, const =
grub_uint8_t sbvartype,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_uint8_t **out, =
grub_size_t *outlen)<br>+{<br>+ &nbsp;int rc;<br>+<br>+ &nbsp;*out =3D =
grub_malloc (pks_max_object_size);<br>+ &nbsp;if (*out =3D=3D NULL)<br>+ =
&nbsp;&nbsp;&nbsp;return grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of =
memory.");<br>+<br>+ &nbsp;rc =3D grub_ieee1275_pks_read_sbvar =
(sbvarflags, sbvartype, *out, pks_max_object_size, outlen);<br>+ =
&nbsp;if (rc =3D=3D (int) IEEE1275_CELL_NOT_FOUND)<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">This cast suggests the =
rc should be defined as different type=E2=80=A6</span></div></blockquote>W=
ill do it.<br><blockquote type=3D"cite"><div><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ &nbsp;&nbsp;&nbsp;return grub_error =
(GRUB_ERR_UNKNOWN_COMMAND, "secure boot variable %s not found =
(%d)",<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(sbvartype =3D=3D=
 DB ? "db" : "dbx"), rc);<br>+ &nbsp;else if (rc !=3D =
0)<br></blockquote><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">If you look at the code =
of the grub_ieee1275_pks_read_sbvar() then you</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">will see you return "-1" =
in case of an error. So, I think you should do</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">"rc &lt; 0" check =
here=E2=80=A6</span></div></blockquote>Will do it.<br><blockquote =
type=3D"cite"><div><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ &nbsp;&nbsp;&nbsp;return grub_error =
(GRUB_ERR_READ_ERROR, "secure boot variable %s reading (%d)",<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(sbvartype =3D=3D=
 DB ? "db" : "dbx"), rc);<br>+<br>+ &nbsp;return =
GRUB_ERR_NONE;<br>+}<br>+<br>+/* Test the availability of PKS support. =
*/<br>+static grub_err_t<br>+is_support_pks (void)<br>+{<br>+ &nbsp;int =
rc;<br>+ &nbsp;grub_ieee1275_cell_t missing =3D 0;<br>+<br>+ &nbsp;rc =3D =
grub_ieee1275_test ("pks-max-object-size", &amp;missing);<br>+ &nbsp;if =
(rc !=3D 0 || missing =3D=3D IEEE1275_CELL_INVALID)<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">Ditto...</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ &nbsp;&nbsp;&nbsp;grub_error =
(GRUB_ERR_BAD_FIRMWARE, "firmware doesn't have PKS support.\n");<br>+ =
&nbsp;else<br>+ &nbsp;&nbsp;&nbsp;{<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;rc =3D grub_ieee1275_pks_max_object_size =
(&amp;pks_max_object_size);<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if (rc !=3D=
 0)<br></blockquote><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">Ditto... Please fix this =
problem everywhere=E2=80=A6</span></div></blockquote>Will do =
it.<br><blockquote type=3D"cite"><div><br style=3D"caret-color: rgb(0, =
0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_error =
(GRUB_ERR_BAD_NUMBER, "PKS support is there but it has zero =
objects.\n");<br>+ &nbsp;&nbsp;&nbsp;}<br>+<br>+ &nbsp;return =
GRUB_ERR_NONE;<br>+}<br>+<br>+/*<br>+ * Retrieve the secure boot =
variable from PKS, unpacks it, read the esd<br>+ * from ESL, and store =
the information in the pks sd buffer.<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">Please be consistent =
with case...</span><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ */<br>+static =
grub_err_t<br>+read_secure_boot_variables (const grub_uint8_t =
sbvarflags, const grub_uint8_t sbvartype,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;grub_pks_sd_t **pks_sd, grub_size_t =
*pks_sd_entries)<br>+{<br>+ &nbsp;grub_err_t rc;<br>+ &nbsp;grub_uint8_t =
*esl_data =3D NULL;<br>+ &nbsp;grub_size_t esl_data_size =3D =
0;<br>+<br>+ &nbsp;rc =3D read_sbvar_from_pks (sbvarflags, sbvartype, =
&amp;esl_data, &amp;esl_data_size);<br>+ &nbsp;if (rc =3D=3D =
GRUB_ERR_NONE &amp;&amp; esl_data_size !=3D 0)<br>+ &nbsp;&nbsp;&nbsp;rc =
=3D pks_sd_from_esl ((const grub_uint8_t *) esl_data, =
esl_data_size,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;pks_sd, pks_sd_entries);<br>+ &nbsp;grub_free (esl_data);<br>+<br>+ =
&nbsp;return rc;<br>+}<br>+<br>+/*<br>+ * Reads secure boot version =
(SB_VERSION) and it supports following.<br>+ * SB_VERSION<br>+ * 1 - =
PKS<br>+ * 0 - static key (embeded key)<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">Same comment as for =
commit message. We need more info here=E2=80=A6</span></div></blockquote>W=
ill do it<br><blockquote type=3D"cite"><div><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ */<br>+static =
grub_err_t<br>+get_secure_boot_version (void)<br>+{<br>+ =
&nbsp;grub_err_t rc;<br>+ &nbsp;grub_uint8_t *data =3D NULL;<br>+ =
&nbsp;grub_size_t len =3D 0, policy =3D 0;<br>+<br>+ &nbsp;rc =3D =
read_sbversion_from_pks (&amp;data, &amp;len, &amp;policy);<br>+ =
&nbsp;if (rc =3D=3D GRUB_ERR_NONE &amp;&amp; (len !=3D 1 || (*data &gt;=3D=
 2)))<br>+ &nbsp;&nbsp;&nbsp;rc =3D grub_error (GRUB_ERR_BAD_NUMBER, =
"found unexpected SB version (%d)\n", *data);<br>+<br>+ &nbsp;if (rc !=3D =
GRUB_ERR_NONE)<br>+ &nbsp;&nbsp;&nbsp;{<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_printf ("switch to static =
key.\n");<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if (grub_is_lockdown () =3D=3D=
 GRUB_LOCKDOWN_ENABLED)<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_fatal ("secure boot =
locked down.");<br></blockquote><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline =
!important;">s/secure boot locked down./Secure boot locked =
down/</span><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">However, first of all I =
think it should be explained here why the</span><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline =
!important;">lockdown cannot be enabled =
here=E2=80=A6</span></div></blockquote>Will do it.<br><blockquote =
type=3D"cite"><div><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ &nbsp;&nbsp;&nbsp;}<br>+ &nbsp;else<br>+ =
&nbsp;&nbsp;&nbsp;grub_pks_use_keystore =3D *data;<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">Why do you assign =
version number to grub_pks_use_keystore which looks</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">like a flag? Probably =
the name of variable is wrong or its type.</span><br style=3D"caret-color:=
 rgb(0, 0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"></div></blockquote>Will change to boolean =
type.<br><blockquote type=3D"cite"><div><br style=3D"caret-color: rgb(0, =
0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ &nbsp;grub_free (data);<br>+<br>+ &nbsp;return =
rc;<br>+}<br>+<br>+/* Free allocated memory. =
*/<br>+void<br>+grub_pks_free_keystore (void)<br>+{<br>+ =
&nbsp;grub_size_t i;<br>+<br>+ &nbsp;for (i =3D 0; i &lt; =
grub_pks_keystore.db_entries; i++)<br>+ &nbsp;&nbsp;&nbsp;grub_free =
(grub_pks_keystore.db[i].data);<br>+<br>+ &nbsp;for (i =3D 0; i &lt; =
grub_pks_keystore.dbx_entries; i++)<br>+ &nbsp;&nbsp;&nbsp;grub_free =
(grub_pks_keystore.dbx[i].data);<br>+<br>+ &nbsp;grub_free =
(grub_pks_keystore.db);<br>+ &nbsp;grub_free =
(grub_pks_keystore.dbx);<br>+ &nbsp;grub_memset (&amp;grub_pks_keystore, =
0, sizeof (grub_pks_t));<br>+}<br>+<br>+/* Initialization of the =
Platform Keystore. */<br>+grub_err_t<br>+grub_pks_keystore_init =
(void)<br>+{<br>+ &nbsp;grub_err_t rc;<br>+<br>+ &nbsp;grub_dprintf =
("ieee1275", "trying to load Platform Keystore.\n");<br>+<br>+ &nbsp;rc =
=3D is_support_pks ();<br>+ &nbsp;if (rc !=3D GRUB_ERR_NONE)<br>+ =
&nbsp;&nbsp;&nbsp;{<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_printf =
("switch to static key.\n");<br></blockquote><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline =
!important;">s/grub_printf/grub_dprintf/?</span><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"></div></blockquote>Will do it.<br><blockquote =
type=3D"cite"><div><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return rc;<br>+ =
&nbsp;&nbsp;&nbsp;}<br>+<br>+ &nbsp;/* Read SB_VERSION from PKS. */<br>+ =
&nbsp;rc =3D get_secure_boot_version ();<br>+ &nbsp;if (rc !=3D =
GRUB_ERR_NONE)<br>+ &nbsp;&nbsp;&nbsp;return rc;<br>+<br>+ &nbsp;if =
(grub_pks_use_keystore)<br></blockquote><br style=3D"caret-color: rgb(0, =
0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline !important;">This =
looks like a flag. Should not it be defined as bool?</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+ &nbsp;&nbsp;&nbsp;{<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_memset (&amp;grub_pks_keystore, 0, =
sizeof (grub_pks_t));<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/* Read DB from =
PKS. */<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;rc =3D =
read_secure_boot_variables (0, DB, &amp;grub_pks_keystore.db, =
&amp;grub_pks_keystore.db_entries);<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if (rc =3D=3D GRUB_ERR_NONE)<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;{<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/* Read DBX from =
PKS. */<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;rc =3D =
read_secure_boot_variables (0, DBX, &amp;grub_pks_keystore.dbx, =
&amp;grub_pks_keystore.dbx_entries);<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if (rc =3D=3D =
GRUB_ERR_UNKNOWN_COMMAND)<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;{<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;grub_dprintf ("ieee1275", "dbx is not found in PKS.\n");<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;rc =3D GRUB_ERR_NONE;<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;}<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;}<br>+<br>+ =
&nbsp;&nbsp;&nbsp;}<br>+<br>+ &nbsp;if (rc !=3D GRUB_ERR_NONE)<br>+ =
&nbsp;&nbsp;&nbsp;grub_pks_free_keystore ();<br>+<br>+ &nbsp;return =
rc;<br>+}<br>diff --git a/include/grub/ieee1275/ieee1275.h =
b/include/grub/ieee1275/ieee1275.h<br>index c445d0499..3965c5fc6 =
100644<br>--- a/include/grub/ieee1275/ieee1275.h<br>+++ =
b/include/grub/ieee1275/ieee1275.h<br>@@ -24,6 +24,9 @@<br>#include =
&lt;grub/types.h&gt;<br>#include =
&lt;grub/machine/ieee1275.h&gt;<br><br>+#define IEEE1275_CELL_INVALID =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;((grub_ieee1275_cell=
_t) -1)<br>+#define IEEE1275_CELL_NOT_FOUND =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;((grub_ieee1275_cell_t) =
-7)<br>+<br>#define GRUB_IEEE1275_CELL_FALSE =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;((grub_ieee1275_cell_t) =
0)<br>#define GRUB_IEEE1275_CELL_TRUE =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;((grub_ieee1275_cell_t) =
-1)<br><br>diff --git a/include/grub/powerpc/ieee1275/ieee1275.h =
b/include/grub/powerpc/ieee1275/ieee1275.h<br>index 4eb207018..1772d1f6d =
100644<br>--- a/include/grub/powerpc/ieee1275/ieee1275.h<br>+++ =
b/include/grub/powerpc/ieee1275/ieee1275.h<br>@@ -28,4 +28,25 @@ typedef =
grub_uint32_t grub_ieee1275_cell_t;<br>#define =
PRIxGRUB_IEEE1275_CELL_T<span class=3D"Apple-tab-span" =
style=3D"white-space: pre;">	</span>PRIxGRUB_UINT32_T<br>#define =
PRIuGRUB_IEEE1275_CELL_T<span class=3D"Apple-tab-span" =
style=3D"white-space: pre;">	</span>PRIuGRUB_UINT32_T<br><br>+#ifdef =
__powerpc__<br>+<br>+extern int<br>+EXPORT_FUNC (grub_ieee1275_test) =
(const char *name,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_ieee1275_cell_t =
*missing);<br>+<br>+extern int<br>+grub_ieee1275_pks_max_object_size =
(grub_size_t *result);<br>+<br>+extern =
int<br>+grub_ieee1275_pks_read_object (grub_uint8_t consumer, =
grub_uint8_t *label,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_size_t label_len, grub_uint8_t =
*buffer,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_size_t buffer_len, grub_size_t =
*data_len,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_uint32_t =
*policies);<br>+<br>+extern int<br>+grub_ieee1275_pks_read_sbvar =
(grub_uint8_t sbvarflags, grub_uint8_t sbvartype,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;grub_uint8_t *buffer, grub_size_t =
buffer_len,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;grub_size_t *data_len);<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">It seems to me at least =
some of these functions should not be exported.</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">If they are used in =
following patches then they should be exported when</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">a given patch adds calls =
to these functions.</span><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"></div></blockquote>Will do it.<br><blockquote =
type=3D"cite"><div><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+#endif<br>+<br>#endif /* ! =
GRUB_IEEE1275_MACHINE_HEADER */<br>diff --git =
a/include/grub/powerpc/ieee1275/platform_keystore.h =
b/include/grub/powerpc/ieee1275/platform_keystore.h<br>new file mode =
100644<br>index 000000000..d48c60200<br>--- /dev/null<br>+++ =
b/include/grub/powerpc/ieee1275/platform_keystore.h<br>@@ -0,0 +1,126 =
@@<br>+/*<br>+ * Copyright (c) 2006 - 2015, Intel Corporation. All =
rights reserved. This<br>+ * program and the accompanying materials are =
licensed and made available<br>+ * under the terms and conditions of the =
2-Clause BSD License which<br>+ * accompanies this distribution.<br>+ =
*<br>+ * Redistribution and use in source and binary forms, with or =
without<br>+ * modification, are permitted provided that the following =
conditions are met:<br>+ *<br>+ * 1. Redistributions of source code must =
retain the above copyright notice,<br>+ * this list of conditions and =
the following disclaimer.<br>+ *<br>+ * 2. Redistributions in binary =
form must reproduce the above copyright<br>+ * notice, this list of =
conditions and the following disclaimer in the<br>+ * documentation =
and/or other materials provided with the distribution.<br>+ *<br>+ * =
THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS =
IS"<br>+ * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT =
LIMITED TO, THE<br>+ * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS =
FOR A PARTICULAR PURPOSE<br>+ * ARE DISCLAIMED. IN NO EVENT SHALL THE =
COPYRIGHT HOLDER OR CONTRIBUTORS BE<br>+ * LIABLE FOR ANY DIRECT, =
INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR<br>+ * CONSEQUENTIAL =
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF<br>+ * SUBSTITUTE =
GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS<br>+ * =
INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER =
IN<br>+ * CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR =
OTHERWISE)<br>+ * ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, =
EVEN IF ADVISED OF THE<br>+ * POSSIBILITY OF SUCH DAMAGE.<br>+ *<br>+ =
*<span class=3D"Apple-converted-space">&nbsp;</span><a =
href=3D"https://github.com/tianocore/edk2-staging">https://github.com/tian=
ocore/edk2-staging</a><span =
class=3D"Apple-converted-space">&nbsp;</span>(edk2-staging repo of =
tianocore),<br>+ * the ImageAuthentication.h file under it, and here's =
the copyright and license.<br>+ *<br>+ * =
MdePkg/Include/Guid/ImageAuthentication.h<br>+ *<br>+ * Copyright 2022, =
2023, 2024, 2025 IBM Corp.<br>+ */<br>+<br>+#ifndef =
__PLATFORM_KEYSTORE_H__<br>+#define =
__PLATFORM_KEYSTORE_H__<br>+<br>+#include =
&lt;grub/symbol.h&gt;<br>+#include &lt;grub/mm.h&gt;<br>+#include =
&lt;grub/types.h&gt;<br>+<br>+#if __GNUC__ &gt;=3D 9<br>+#pragma GCC =
diagnostic ignored =
"-Waddress-of-packed-member"<br>+#endif<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">This probably should not =
be in the header file=E2=80=A6</span></div></blockquote>Will take =
care.<br><blockquote type=3D"cite"><div><br style=3D"caret-color: rgb(0, =
0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+#define GRUB_MAX_HASH_SIZE 64<br>+<br>+/* =
Secure Boot Mode. */<br>+#define SB_DISABLED =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;0<br>+#define SB_ENFORCED =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;2<br>+<br>+/*<br>+ * It is =
derived from EFI_SIGNATURE_DATA<br>+ *<span =
class=3D"Apple-converted-space">&nbsp;</span><a =
href=3D"https://github.com/tianocore/edk2-staging/blob/master/MdePkg/Inclu=
de/Guid/ImageAuthentication.h">https://github.com/tianocore/edk2-staging/b=
lob/master/MdePkg/Include/Guid/ImageAuthentication.h</a><br>+ *<br>+ * =
The structure of an EFI signature database (ESD).*/<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">Aha... Here it is... So, =
you should use correct ESD abbreviation</span><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline =
!important;">everywhere...</span><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline !important;">And =
missing space after "." here and below...</span><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"></div></blockquote><div><br></div>Will do =
it.<br><blockquote type=3D"cite"><div><br style=3D"caret-color: rgb(0, =
0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+struct grub_esd<br>+{<br>+ &nbsp;/*<br>+ =
&nbsp;&nbsp;* An identifier which identifies the agent which added<br>+ =
&nbsp;&nbsp;* the signature to the list.<br>+ &nbsp;&nbsp;*/<br>+ =
&nbsp;grub_packed_guid_t signature_owner;<br>+ &nbsp;/* The format of =
the signature is defined by the SignatureType.*/<br>+ &nbsp;grub_uint8_t =
signature_data[];<br>+} GRUB_PACKED;<br>+<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">Please drop this empty =
line...</span><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+typedef struct grub_esd =
grub_esd_t;<br>+<br>+/*<br>+ * It is derived from =
EFI_SIGNATURE_LIST<br>+ *<span =
class=3D"Apple-converted-space">&nbsp;</span><a =
href=3D"https://github.com/tianocore/edk2-staging/blob/master/MdePkg/Inclu=
de/Guid/ImageAuthentication.h">https://github.com/tianocore/edk2-staging/b=
lob/master/MdePkg/Include/Guid/ImageAuthentication.h</a><br>+ *<br>+ * =
The structure of an EFI signature list (ESL).*/<br>+struct =
grub_esl<br>+{<br>+ &nbsp;/* Type of the signature. GUID signature types =
are defined in below.*/<br>+ &nbsp;grub_packed_guid_t =
signature_type;<br>+ &nbsp;/* Total size of the signature list, =
including this header.*/<br>+ &nbsp;grub_uint32_t =
signature_list_size;<br>+ &nbsp;/*<br>+ &nbsp;&nbsp;* Size of the =
signature header which precedes<br>+ &nbsp;&nbsp;* the array of =
signatures.<br>+ &nbsp;&nbsp;*/<br>+ &nbsp;grub_uint32_t =
signature_header_size;<br>+ &nbsp;/* Size of each signature.*/<br>+ =
&nbsp;grub_uint32_t signature_size;<br>+} =
GRUB_PACKED;<br>+<br></blockquote><br style=3D"caret-color: rgb(0, 0, =
0); font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline =
!important;">Ditto...</span><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+typedef struct grub_esl grub_esl_t;<br>+<br>+/* =
The structure of a PKS signature data.*/<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">Ha! sd =3D=3D signature =
data. So, if you really use sd abbreviation in the</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">comments please define =
it here, e.g. Signature Data (SD), and use it</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">consistently.</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"></div></blockquote>Sure will do it.<br><blockquote =
type=3D"cite"><div><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+struct grub_pks_sd<br>+{<br>+ =
&nbsp;grub_packed_guid_t guid; /* Signature type. */<br>+ =
&nbsp;grub_uint8_t *data; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/* Signature =
data. */<br>+ &nbsp;grub_size_t data_size; &nbsp;&nbsp;/* Size of =
signature data. */<br>+} GRUB_PACKED;<br>+<br></blockquote><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline !important;">Redundant empty =
line...</span><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><blockquote type=3D"cite" style=3D"font-family: Menlo-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: 400; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+typedef struct grub_pks_sd =
grub_pks_sd_t;<br>+<br>+/* The structure of a PKS.*/<br>+struct =
grub_pks<br>+{<br>+ &nbsp;grub_pks_sd_t *db; =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/* Signature database. */<br>+ =
&nbsp;grub_pks_sd_t *dbx; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/* =
Forbidden signature database. */<br>+ &nbsp;grub_size_t db_entries; =
&nbsp;&nbsp;/* Size of signature database. */<br>+ &nbsp;grub_size_t =
dbx_entries; &nbsp;/* Size of forbidden signature database. */<br>+} =
GRUB_PACKED;<br>+<br></blockquote><br style=3D"caret-color: rgb(0, 0, =
0); font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline =
!important;">Ditto...</span><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><blockquote type=3D"cite" style=3D"font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; orphans: auto; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;">+typedef struct grub_pks grub_pks_t;<br>+<br>+/* =
Initialization of the Platform Keystore. */<br>+extern =
grub_err_t<br>+grub_pks_keystore_init (void);<br>+<br>+/* Free allocated =
memory. */<br>+extern void<br>+EXPORT_FUNC (grub_pks_free_keystore) =
(void);<br>+<br>+extern grub_uint8_t EXPORT_VAR =
(grub_pks_use_keystore);<br>+extern grub_pks_t EXPORT_VAR =
(grub_pks_keystore);<br></blockquote><br style=3D"caret-color: rgb(0, 0, =
0); font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"><span style=3D"caret-color: rgb(0, 0, 0); =
font-family: Menlo-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none; float: none; display: inline !important;">Really, =
do these stuff need to be exported?</span><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: Menlo-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; =
text-decoration: none;"></div></blockquote><div><br></div>These are used =
in following patches (appended signature module). So, I exported =
it.</div><div><br></div><div>Thanks,</div><div>Sudhakar<br><blockquote =
type=3D"cite"><div><br style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none;"><span style=3D"caret-color: rgb(0, 0, 0); font-family: =
Menlo-Regular; font-size: 13px; font-style: normal; font-variant-caps: =
normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: =
none; float: none; display: inline =
!important;">Daniel</span></div></blockquote></div><br></body></html>=

--Apple-Mail=_74EC7D9E-BC9D-4FAA-BA2D-0D7F8EA3FF73--



--===============4886586017637446554==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4886586017637446554==--


