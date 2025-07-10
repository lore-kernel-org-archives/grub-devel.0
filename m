Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CE996C83F17
	for <grub-devel@archiver.kernel.org>; Thu, 10 Jul 2025 15:25:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZt8b-0003Ny-91; Thu, 10 Jul 2025 11:24:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZt8Y-0003MG-D7
 for grub-devel@gnu.org; Thu, 10 Jul 2025 11:24:38 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZt8T-0002HW-5H
 for grub-devel@gnu.org; Thu, 10 Jul 2025 11:24:37 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56ACuGdC013022;
 Thu, 10 Jul 2025 15:24:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=pI5O3gGDsBBFnPnThe2aHpYhBF2V60
 Oanf1uPtZ4SeM=; b=W7vlGQe0c0pvbDdcNB6SKDj6Pec6MCQyk2nKAAiYvb12Bw
 uoeW24mxkPW/SU+qhca26/CXnYvu4hOPLOzStmpNc/eF3ePcM/4aT5qiWL9EQ1hK
 8V8h1vw6A0d4IHRuir5TY5vXQ+U44d8MRQhlSec8dYpYS58xR7UFceDrazcsu7ZW
 5BoalsXGeCIUYRv+0XKUH/qFyjVdOKf6eeFqJxc+b0n0tWymAsjcUEBTYc+nUpo4
 1+so850gHSreQgPuxjeFtu3vAfoQ8yKPDnhy1mNvhGni1J98JToH6e2x6Rm6J3nL
 nkb68c3Kdxysxpbod8T5entNWPtRdswxqa71OQQA==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47t3xdbreu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Jul 2025 15:24:30 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56ADfhOs010826;
 Thu, 10 Jul 2025 15:24:29 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47qes0eea1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Jul 2025 15:24:28 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56AFORQW21889292
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Jul 2025 15:24:27 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E14482004D;
 Thu, 10 Jul 2025 15:24:26 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 923762004B;
 Thu, 10 Jul 2025 15:24:25 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.215.126])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 10 Jul 2025 15:24:25 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Message-Id: <B429D2F2-0335-4D97-9010-B73A65A76E8D@linux.ibm.com>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH 6/7] tpm2_key_protector: Support PCR capping
Date: Thu, 10 Jul 2025 20:54:13 +0530
In-Reply-To: <20250708083135.14809-7-glin@suse.com>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20250708083135.14809-1-glin@suse.com>
 <20250708083135.14809-7-glin@suse.com>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: mINoLU9liVpGbB1ebapgXkyPzVpm9SdS
X-Authority-Analysis: v=2.4 cv=MLRgmNZl c=1 sm=1 tr=0 ts=686fdb2e cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=6dJpLgmAwq6PjXl0djoA:9 a=QEXdDO2ut3YA:10
 a=Z72dqOBEunHrgv4xWqcA:9 a=UmEaq0j0cAs5SbM5:21 a=_W_S_7VecoQA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: mINoLU9liVpGbB1ebapgXkyPzVpm9SdS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzEwMDEzMSBTYWx0ZWRfX4ChO0mzi1s0u
 iCwX6pioQZmc77KfHWivd/wZWnQUDkzvg6PEQfElfDeXCz96GJmOJK28Yl5UY4QWGY/kkiYrwsC
 LB03tagSmWsaXlvbctdA90+qPdyeyWA7zWqGrPcrB3y3olVuSBj4tycez+hYQDJVLO0QullO4Xs
 Xc088p7v5lCYOM5+uNU0kXK6ZSVlElGv7bXzdKcIuunu1OQs/IXZr1vX3Q+WO66Rpu+AP/7bDNF
 kiZeWdvSVGzCyJ4G5BANJ9d/XkOedqoLtO2IK8tmcFTTfHucMbDO38BuyazG6e/vbJwuJjFUahF
 MuCVIMMF0E0T1P6L4c9dEMpIMEKM1P6JMlQibBZMvPjOy7XZKKG6V4P195B6CkSLkyBpVkIULt8
 VbNIxgKSj04SF3X9eMhwMjYNOTCPD66KubuP7pRuVteETB1ZxZ/90OZzqDWQWiXG/6SzxFM9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-10_03,2025-07-09_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0
 adultscore=0 priorityscore=1501 mlxscore=0 clxscore=1015 impostorscore=0
 malwarescore=0 mlxlogscore=999 lowpriorityscore=0 phishscore=0 spamscore=0
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507100131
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
Content-Type: multipart/mixed; boundary="===============5597553724673865033=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============5597553724673865033==
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_EC211829-B660-4CD1-BDE3-C4A8BB8F4C9C"


--Apple-Mail=_EC211829-B660-4CD1-BDE3-C4A8BB8F4C9C
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On 8 Jul 2025, at 2:01=E2=80=AFPM, Gary Lin via Grub-devel =
<grub-devel@gnu.org> wrote:
>=20
> To prevent a sealed key from being unsealed again, a common and
> straightforward method is to "cap" the key by extending the associated
> PCRs. When the PCRs associated with the sealed key are extended, TPM =
will
> be unable to unseal the key, as the PCR values required for unsealing =
no
> longer match, effectively rendering the key unusable until the next
> system boot or a state where the PCRs are reset to their expected =
values.
>=20
> To cap a specific set of PCRs, simply append the argument '-c =
pcr_list'
> to the tpm2_key_protector command. Upon successfully unsealing the =
key,
> the TPM2 key protector will then invoke tpm2_protector_cap_pcrs(). =
This
> function extends the selected PCRs with a SEPARATOR event, effectively
> "capping" them. Consequently, the associated key cannot be unsealed in
> any subsequent attempts until these PCRs are reset to their original,
> pre-capped state, typically occurring upon the next system boot.
>=20
> Signed-off-by: Gary Lin <glin@suse.com>
> ---

Reviewed-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>


> docs/grub.texi                                | 20 ++++++-
> .../commands/tpm2_key_protector/module.c      | 56 ++++++++++++++++++-
> grub-core/normal/main.c                       |  2 +-
> 3 files changed, 73 insertions(+), 5 deletions(-)
>=20
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 34b3484dc..bd35e9d46 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -8084,7 +8084,7 @@ either @var{expression1} or @var{expression2} is =
true
> @node tpm2_key_protector_init
> @subsection tpm2_key_protector_init
>=20
> -@deffn Command tpm2_key_protector_init [@option{--mode} | @option{-m} =
mode] | [@option{--pcrs} | @option{-p} pcrlist] | [@option{--bank} | =
@option{-b} pcrbank] | [ [@option{--tpm2key} | @option{-T} tpm2key_file] =
| [@option{--keyfile} | @option{-k} keyfile] ] | [@option{--srk} | =
@option{-s} handle] | [@option{--asymmetric} | @option{-a} srk_type] | =
[@option{--nvindex} | @option{-n} nv_index]
> +@deffn Command tpm2_key_protector_init [@option{--mode} | @option{-m} =
mode] | [@option{--pcrs} | @option{-p} pcrlist] | [@option{--bank} | =
@option{-b} pcrbank] | [@option{--cap-pcrs} | @option{-c} pcrlist] | [ =
[@option{--tpm2key} | @option{-T} tpm2key_file] | [@option{--keyfile} | =
@option{-k} keyfile] ] | [@option{--srk} | @option{-s} handle] | =
[@option{--asymmetric} | @option{-a} srk_type] | [@option{--nvindex} | =
@option{-n} nv_index]
> Initialize the TPM2 key protector to unseal the key for the =
@command{cryptomount}
> (@pxref{cryptomount}) command. There are two supported modes,
> SRK(@kbd{srk}) and NV index(@kbd{nv}), to be specified by the option
> @@ -8099,6 +8099,24 @@ bank that the key is sealed with. The PCR list =
is a comma-separated list, e.g.,
> bank is chosen by selecting a hash algorithm. The current supported =
PCR banks
> are SHA1, SHA256, SHA384, and SHA512, and the default is SHA256.
>=20
> +The @option{-c} option is introduced to enable the "capping" of a =
specified list of
> +PCRs. This feature addresses scenarios where a user wants to ensure a =
sealed key
> +cannot be unsealed again after its initial use. When the @option{-c} =
option is
> +employed, and the key is successfully unsealed, the TPM2 key =
protector automatically
> +extends the selected PCRs with a SEPARATOR event. This action =
cryptographically
> +alters the PCR values, thereby preventing the associated key from =
being unsealed in
> +any subsequent attempts until those specific PCRs are reset to their =
original state,
> +which typically occurs during a system reboot. In general, it is =
sufficient to
> +extend one associated PCR to cap the key.
> +
> +It's noteworthy that a key sealed against PCR 8 naturally =
incorporates a "capping"
> +behavior, even without explicitly using a @option{-c} option. This is =
because GRUB
> +measures all commands into PCR 8, including those from configuration =
files. As a
> +result, the value of PCR 8 changes with virtually every command =
execution during
> +the boot process. Consequently, a key sealed against PCR 8 can only =
be unsealed
> +once in a given boot session, as any subsequent GRUB command will =
alter PCR 8,
> +invalidating the unsealing policy and effectively "capping" the key.
> +
> Some options are only available for the specific mode. The =
SRK-specific
> options are @option{-T}, @option{-k}, @option{-a}, and @option{-s}. On =
the
> other hand, the NV index-specific option is @option{-n}.
> diff --git a/grub-core/commands/tpm2_key_protector/module.c =
b/grub-core/commands/tpm2_key_protector/module.c
> index b84c2234f..1226b65e0 100644
> --- a/grub-core/commands/tpm2_key_protector/module.c
> +++ b/grub-core/commands/tpm2_key_protector/module.c
> @@ -28,6 +28,7 @@
> #include <tss2_buffer.h>
> #include <tss2_types.h>
> #include <tss2_mu.h>
> +#include <tcg2.h>
>=20
> #include "tpm2_args.h"
> #include "tpm2.h"
> @@ -47,6 +48,7 @@ typedef enum tpm2_protector_options
>   OPTION_MODE,
>   OPTION_PCRS,
>   OPTION_BANK,
> +  OPTION_CAPPCRS,
>   OPTION_TPM2KEY,
>   OPTION_KEYFILE,
>   OPTION_SRK,
> @@ -61,6 +63,8 @@ typedef struct tpm2_protector_context
>   grub_uint8_t pcr_count;
>   grub_srk_type_t srk_type;
>   TPM_ALG_ID_t bank;
> +  grub_uint8_t cap_pcrs[TPM_MAX_PCRS];
> +  grub_uint8_t cap_pcr_count;
>   const char *tpm2key;
>   const char *keyfile;
>   TPM_HANDLE_t srk;
> @@ -100,6 +104,16 @@ static const struct grub_arg_option =
tpm2_protector_init_cmd_options[] =3D
> 	N_("Bank of PCRs used to authorize key release: "
> 	   "SHA1, SHA256, SHA384 or SHA512. (default: SHA256)"),
>     },
> +    {
> +      .longarg  =3D "cap-pcrs",
> +      .shortarg =3D 'c',
> +      .flags    =3D 0,
> +      .arg      =3D NULL,
> +      .type     =3D ARG_TYPE_STRING,
> +      .doc      =3D
> +	N_("Comma-separated list of PCRs to be capped after key release =
"
> +	   "e.g., '7,11'."),
> +    },
>     /* SRK-mode options */
>     {
>       .longarg  =3D "tpm2key",
> @@ -1212,19 +1226,45 @@ tpm2_protector_nv_recover (const =
tpm2_protector_context_t *ctx,
>   return err;
> }
>=20
> +static grub_err_t
> +tpm2_protector_cap_pcrs (const tpm2_protector_context_t *ctx)
> +{
> +  grub_uint8_t i;
> +  grub_err_t err;
> +
> +  for (i =3D 0; i < ctx->cap_pcr_count; i++)
> +    {
> +	err =3D grub_tcg2_cap_pcr (ctx->cap_pcrs[i]);
> +	if (err !=3D GRUB_ERR_NONE)
> +	  return err;
> +    }
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> static grub_err_t
> tpm2_protector_recover (const tpm2_protector_context_t *ctx,
> 			grub_uint8_t **key, grub_size_t *key_size)
> {
> +  grub_err_t err;
> +
>   switch (ctx->mode)
>     {
>     case TPM2_PROTECTOR_MODE_SRK:
> -      return tpm2_protector_srk_recover (ctx, key, key_size);
> +      err =3D tpm2_protector_srk_recover (ctx, key, key_size);
> +      break;
>     case TPM2_PROTECTOR_MODE_NV:
> -      return tpm2_protector_nv_recover (ctx, key, key_size);
> +      err =3D tpm2_protector_nv_recover (ctx, key, key_size);
> +      break;
>     default:
> -      return GRUB_ERR_BAD_ARGUMENT;
> +      err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Unknown Mode"));
>     }
> +
> +  /* Cap the selected PCRs when the key is unsealed successfully */
> +  if (ctx->cap_pcr_count > 0 && err =3D=3D GRUB_ERR_NONE)
> +    err =3D tpm2_protector_cap_pcrs (ctx);
> +
> +  return err;
> }
>=20
> static grub_err_t
> @@ -1364,6 +1404,15 @@ tpm2_protector_init_cmd_handler =
(grub_extcmd_context_t ctxt, int argc,
> 	return err;
>     }
>=20
> +  if (state[OPTION_CAPPCRS].set)  /* cap-pcrs */
> +    {
> +      err =3D grub_tpm2_protector_parse_pcrs =
(state[OPTION_CAPPCRS].arg,
> +					    tpm2_protector_ctx.cap_pcrs,
> +					    =
&tpm2_protector_ctx.cap_pcr_count);
> +      if (err !=3D GRUB_ERR_NONE)
> +	return err;
> +    }
> +
>   if (state[OPTION_TPM2KEY].set)  /* tpm2key */
>     {
>       err =3D tpm2_protector_parse_file (state[OPTION_TPM2KEY].arg,
> @@ -1465,6 +1514,7 @@ GRUB_MOD_INIT (tpm2_key_protector)
> 			  N_("[-m mode] "
> 			     "[-p pcr_list] "
> 			     "[-b pcr_bank] "
> +			     "[-c pcr_list] "
> 			     "[-T tpm2_key_file_path] "
> 			     "[-k sealed_key_file_path] "
> 			     "[-s srk_handle] "
> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> index 96abfda2f..f823851c4 100644
> --- a/grub-core/normal/main.c
> +++ b/grub-core/normal/main.c
> @@ -512,7 +512,7 @@ static const char *features[] =3D {
>   "feature_default_font_path", "feature_all_video_module",
>   "feature_menuentry_id", "feature_menuentry_options", =
"feature_200_final",
>   "feature_nativedisk_cmd", "feature_timeout_style",
> -  "feature_search_cryptodisk_only"
> +  "feature_search_cryptodisk_only", "feature_tpm2_cap_pcrs"
> };
>=20
> GRUB_MOD_INIT(normal)
> --=20
> 2.43.0
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_EC211829-B660-4CD1-BDE3-C4A8BB8F4C9C
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; =
charset=3Dutf-8"></head><body style=3D"overflow-wrap: break-word; =
-webkit-nbsp-mode: space; line-break: after-white-space;"><br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On 8 Jul 2025, at 2:01=E2=80=AFPM, Gary Lin via =
Grub-devel &lt;grub-devel@gnu.org&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><div>To prevent a sealed key =
from being unsealed again, a common and<br>straightforward method is to =
"cap" the key by extending the associated<br>PCRs. When the PCRs =
associated with the sealed key are extended, TPM will<br>be unable to =
unseal the key, as the PCR values required for unsealing no<br>longer =
match, effectively rendering the key unusable until the next<br>system =
boot or a state where the PCRs are reset to their expected =
values.<br><br>To cap a specific set of PCRs, simply append the argument =
'-c pcr_list'<br>to the tpm2_key_protector command. Upon successfully =
unsealing the key,<br>the TPM2 key protector will then invoke =
tpm2_protector_cap_pcrs(). This<br>function extends the selected PCRs =
with a SEPARATOR event, effectively<br>"capping" them. Consequently, the =
associated key cannot be unsealed in<br>any subsequent attempts until =
these PCRs are reset to their original,<br>pre-capped state, typically =
occurring upon the next system boot.<br><br>Signed-off-by: Gary Lin =
&lt;glin@suse.com&gt;<br>---<br></div></div></blockquote><div><br></div><d=
iv><span style=3D"color: rgb(51, 51, 51); font-family: monospace; =
font-size: 13.3333px; font-variant-ligatures: normal; orphans: 2; =
widows: 2; white-space: pre; background-color: rgb(255, 255, 255); =
text-decoration-thickness: initial; text-decoration-style: initial; =
text-decoration-color: initial;">Reviewed-by: Sudhakar Kuppusamy =
&lt;sudhakar@linux.ibm.com&gt;
</span><br class=3D"Apple-interchange-newline"></div><br><blockquote =
type=3D"cite"><div><div> docs/grub.texi =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| 20 ++++++-<br> =
.../commands/tpm2_key_protector/module.c &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| =
56 ++++++++++++++++++-<br> grub-core/normal/main.c =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;2 =
+-<br> 3 files changed, 73 insertions(+), 5 deletions(-)<br><br>diff =
--git a/docs/grub.texi b/docs/grub.texi<br>index 34b3484dc..bd35e9d46 =
100644<br>--- a/docs/grub.texi<br>+++ b/docs/grub.texi<br>@@ -8084,7 =
+8084,7 @@ either @var{expression1} or @var{expression2} is true<br> =
@node tpm2_key_protector_init<br> @subsection =
tpm2_key_protector_init<br><br>-@deffn Command tpm2_key_protector_init =
[@option{--mode} | @option{-m} mode] | [@option{--pcrs} | @option{-p} =
pcrlist] | [@option{--bank} | @option{-b} pcrbank] | [ =
[@option{--tpm2key} | @option{-T} tpm2key_file] | [@option{--keyfile} | =
@option{-k} keyfile] ] | [@option{--srk} | @option{-s} handle] | =
[@option{--asymmetric} | @option{-a} srk_type] | [@option{--nvindex} | =
@option{-n} nv_index]<br>+@deffn Command tpm2_key_protector_init =
[@option{--mode} | @option{-m} mode] | [@option{--pcrs} | @option{-p} =
pcrlist] | [@option{--bank} | @option{-b} pcrbank] | =
[@option{--cap-pcrs} | @option{-c} pcrlist] | [ [@option{--tpm2key} | =
@option{-T} tpm2key_file] | [@option{--keyfile} | @option{-k} keyfile] ] =
| [@option{--srk} | @option{-s} handle] | [@option{--asymmetric} | =
@option{-a} srk_type] | [@option{--nvindex} | @option{-n} nv_index]<br> =
Initialize the TPM2 key protector to unseal the key for the =
@command{cryptomount}<br> (@pxref{cryptomount}) command. There are two =
supported modes,<br> SRK(@kbd{srk}) and NV index(@kbd{nv}), to be =
specified by the option<br>@@ -8099,6 +8099,24 @@ bank that the key is =
sealed with. The PCR list is a comma-separated list, e.g.,<br> bank is =
chosen by selecting a hash algorithm. The current supported PCR =
banks<br> are SHA1, SHA256, SHA384, and SHA512, and the default is =
SHA256.<br><br>+The @option{-c} option is introduced to enable the =
"capping" of a specified list of<br>+PCRs. This feature addresses =
scenarios where a user wants to ensure a sealed key<br>+cannot be =
unsealed again after its initial use. When the @option{-c} option =
is<br>+employed, and the key is successfully unsealed, the TPM2 key =
protector automatically<br>+extends the selected PCRs with a SEPARATOR =
event. This action cryptographically<br>+alters the PCR values, thereby =
preventing the associated key from being unsealed in<br>+any subsequent =
attempts until those specific PCRs are reset to their original =
state,<br>+which typically occurs during a system reboot. In general, it =
is sufficient to<br>+extend one associated PCR to cap the =
key.<br>+<br>+It's noteworthy that a key sealed against PCR 8 naturally =
incorporates a "capping"<br>+behavior, even without explicitly using a =
@option{-c} option. This is because GRUB<br>+measures all commands into =
PCR 8, including those from configuration files. As a<br>+result, the =
value of PCR 8 changes with virtually every command execution =
during<br>+the boot process. Consequently, a key sealed against PCR 8 =
can only be unsealed<br>+once in a given boot session, as any subsequent =
GRUB command will alter PCR 8,<br>+invalidating the unsealing policy and =
effectively "capping" the key.<br>+<br> Some options are only available =
for the specific mode. The SRK-specific<br> options are @option{-T}, =
@option{-k}, @option{-a}, and @option{-s}. On the<br> other hand, the NV =
index-specific option is @option{-n}.<br>diff --git =
a/grub-core/commands/tpm2_key_protector/module.c =
b/grub-core/commands/tpm2_key_protector/module.c<br>index =
b84c2234f..1226b65e0 100644<br>--- =
a/grub-core/commands/tpm2_key_protector/module.c<br>+++ =
b/grub-core/commands/tpm2_key_protector/module.c<br>@@ -28,6 +28,7 =
@@<br> #include &lt;tss2_buffer.h&gt;<br> #include =
&lt;tss2_types.h&gt;<br> #include &lt;tss2_mu.h&gt;<br>+#include =
&lt;tcg2.h&gt;<br><br> #include "tpm2_args.h"<br> #include =
"tpm2.h"<br>@@ -47,6 +48,7 @@ typedef enum tpm2_protector_options<br> =
&nbsp;&nbsp;OPTION_MODE,<br> &nbsp;&nbsp;OPTION_PCRS,<br> =
&nbsp;&nbsp;OPTION_BANK,<br>+ &nbsp;OPTION_CAPPCRS,<br> =
&nbsp;&nbsp;OPTION_TPM2KEY,<br> &nbsp;&nbsp;OPTION_KEYFILE,<br> =
&nbsp;&nbsp;OPTION_SRK,<br>@@ -61,6 +63,8 @@ typedef struct =
tpm2_protector_context<br> &nbsp;&nbsp;grub_uint8_t pcr_count;<br> =
&nbsp;&nbsp;grub_srk_type_t srk_type;<br> &nbsp;&nbsp;TPM_ALG_ID_t =
bank;<br>+ &nbsp;grub_uint8_t cap_pcrs[TPM_MAX_PCRS];<br>+ =
&nbsp;grub_uint8_t cap_pcr_count;<br> &nbsp;&nbsp;const char =
*tpm2key;<br> &nbsp;&nbsp;const char *keyfile;<br> =
&nbsp;&nbsp;TPM_HANDLE_t srk;<br>@@ -100,6 +104,16 @@ static const =
struct grub_arg_option tpm2_protector_init_cmd_options[] =3D<br> <span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>N_("Bank =
of PCRs used to authorize key release: "<br> <span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;"SHA1, SHA256, SHA384 or SHA512. (default: SHA256)"),<br> =
&nbsp;&nbsp;&nbsp;&nbsp;},<br>+ &nbsp;&nbsp;&nbsp;{<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.longarg &nbsp;=3D "cap-pcrs",<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.shortarg =3D 'c',<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.flags &nbsp;&nbsp;&nbsp;=3D 0,<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.arg &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=3D =
NULL,<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.type &nbsp;&nbsp;&nbsp;&nbsp;=3D=
 ARG_TYPE_STRING,<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.doc =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=3D<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>N_("Comma-separated list of PCRs =
to be capped after key release "<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span> &nbsp;&nbsp;"e.g., =
'7,11'."),<br>+ &nbsp;&nbsp;&nbsp;},<br> &nbsp;&nbsp;&nbsp;&nbsp;/* =
SRK-mode options */<br> &nbsp;&nbsp;&nbsp;&nbsp;{<br> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.longarg &nbsp;=3D "tpm2key",<br>@@ =
-1212,19 +1226,45 @@ tpm2_protector_nv_recover (const =
tpm2_protector_context_t *ctx,<br> &nbsp;&nbsp;return err;<br> =
}<br><br>+static grub_err_t<br>+tpm2_protector_cap_pcrs (const =
tpm2_protector_context_t *ctx)<br>+{<br>+ &nbsp;grub_uint8_t i;<br>+ =
&nbsp;grub_err_t err;<br>+<br>+ &nbsp;for (i =3D 0; i &lt; =
ctx-&gt;cap_pcr_count; i++)<br>+ &nbsp;&nbsp;&nbsp;{<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>err =3D =
grub_tcg2_cap_pcr (ctx-&gt;cap_pcrs[i]);<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>if (err =
!=3D GRUB_ERR_NONE)<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span> &nbsp;return err;<br>+ =
&nbsp;&nbsp;&nbsp;}<br>+<br>+ &nbsp;return GRUB_ERR_NONE;<br>+}<br>+<br> =
static grub_err_t<br> tpm2_protector_recover (const =
tpm2_protector_context_t *ctx,<br> <span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>grub_uint8_t **key, grub_size_t =
*key_size)<br> {<br>+ &nbsp;grub_err_t err;<br>+<br> &nbsp;&nbsp;switch =
(ctx-&gt;mode)<br> &nbsp;&nbsp;&nbsp;&nbsp;{<br> =
&nbsp;&nbsp;&nbsp;&nbsp;case TPM2_PROTECTOR_MODE_SRK:<br>- =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return tpm2_protector_srk_recover (ctx, =
key, key_size);<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;err =3D =
tpm2_protector_srk_recover (ctx, key, key_size);<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;break;<br> &nbsp;&nbsp;&nbsp;&nbsp;case =
TPM2_PROTECTOR_MODE_NV:<br>- &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return =
tpm2_protector_nv_recover (ctx, key, key_size);<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;err =3D tpm2_protector_nv_recover (ctx, =
key, key_size);<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;break;<br> =
&nbsp;&nbsp;&nbsp;&nbsp;default:<br>- =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return GRUB_ERR_BAD_ARGUMENT;<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, =
N_("Unknown Mode"));<br> &nbsp;&nbsp;&nbsp;&nbsp;}<br>+<br>+ &nbsp;/* =
Cap the selected PCRs when the key is unsealed successfully */<br>+ =
&nbsp;if (ctx-&gt;cap_pcr_count &gt; 0 &amp;&amp; err =3D=3D =
GRUB_ERR_NONE)<br>+ &nbsp;&nbsp;&nbsp;err =3D tpm2_protector_cap_pcrs =
(ctx);<br>+<br>+ &nbsp;return err;<br> }<br><br> static grub_err_t<br>@@ =
-1364,6 +1404,15 @@ tpm2_protector_init_cmd_handler =
(grub_extcmd_context_t ctxt, int argc,<br> <span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>return err;<br> =
&nbsp;&nbsp;&nbsp;&nbsp;}<br><br>+ &nbsp;if (state[OPTION_CAPPCRS].set) =
&nbsp;/* cap-pcrs */<br>+ &nbsp;&nbsp;&nbsp;{<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;err =3D grub_tpm2_protector_parse_pcrs =
(state[OPTION_CAPPCRS].arg,<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;tpm2_protector_ctx.cap_pcrs,<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;&amp;tpm2_protector_ctx.cap_pcr_count);<br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if (err !=3D GRUB_ERR_NONE)<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>return =
err;<br>+ &nbsp;&nbsp;&nbsp;}<br>+<br> &nbsp;&nbsp;if =
(state[OPTION_TPM2KEY].set) &nbsp;/* tpm2key */<br> =
&nbsp;&nbsp;&nbsp;&nbsp;{<br> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;err =3D =
tpm2_protector_parse_file (state[OPTION_TPM2KEY].arg,<br>@@ -1465,6 =
+1514,7 @@ GRUB_MOD_INIT (tpm2_key_protector)<br> <span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;N_("[-m mode] "<br> <span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span> &nbsp;&nbsp;&nbsp;&nbsp;"[-p =
pcr_list] "<br> <span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span> &nbsp;&nbsp;&nbsp;&nbsp;"[-b pcr_bank] "<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;&nbsp;"[-c pcr_list] "<br> <span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;&nbsp;"[-T tpm2_key_file_path] "<br> <span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;&nbsp;"[-k sealed_key_file_path] "<br> <span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;&nbsp;"[-s srk_handle] "<br>diff --git =
a/grub-core/normal/main.c b/grub-core/normal/main.c<br>index =
96abfda2f..f823851c4 100644<br>--- a/grub-core/normal/main.c<br>+++ =
b/grub-core/normal/main.c<br>@@ -512,7 +512,7 @@ static const char =
*features[] =3D {<br> &nbsp;&nbsp;"feature_default_font_path", =
"feature_all_video_module",<br> &nbsp;&nbsp;"feature_menuentry_id", =
"feature_menuentry_options", "feature_200_final",<br> =
&nbsp;&nbsp;"feature_nativedisk_cmd", "feature_timeout_style",<br>- =
&nbsp;"feature_search_cryptodisk_only"<br>+ =
&nbsp;"feature_search_cryptodisk_only", "feature_tpm2_cap_pcrs"<br> =
};<br><br> GRUB_MOD_INIT(normal)<br>-- =
<br>2.43.0<br><br><br>_______________________________________________<br>G=
rub-devel mailing =
list<br>Grub-devel@gnu.org<br>https://lists.gnu.org/mailman/listinfo/grub-=
devel<br></div></div></blockquote></div><br></body></html>=

--Apple-Mail=_EC211829-B660-4CD1-BDE3-C4A8BB8F4C9C--



--===============5597553724673865033==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5597553724673865033==--


