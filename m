Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B4F5C8303D
	for <grub-devel@archiver.kernel.org>; Fri,  4 Jul 2025 15:31:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXiNm-000160-TL; Fri, 04 Jul 2025 11:31:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uXiNl-00015m-34
 for grub-devel@gnu.org; Fri, 04 Jul 2025 11:31:21 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uXiNj-0003kG-1H
 for grub-devel@gnu.org; Fri, 04 Jul 2025 11:31:20 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5646clmB021006;
 Fri, 4 Jul 2025 15:31:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=YomT2tKfLa8jOg/Cu9OvGAhaVLZ50g
 /GpsS+D4TDVk0=; b=X6CxHLJz8hAICyW08kDPlYuMpWtgqK+ygIN7T+cMh5whC2
 DKUpjBm3YoP1YiMouTSyPvB/F3aM4Dcl+sIdc+lniCcyuHMMzXJxSGTNwh5g+RTF
 70w1+1IQzrhUxNLKhAdUWjx7zPlwgCpANFL1aFBBciHqSJvF6NlZADW+pPzhml34
 10PWIlmOAi8F6cHXsgOD20kSlbhkblnkE+AUpvJCvPXG2S6HIPhr0mmTQifJB/PE
 /SuAxRfzqVmLdctX1WI02QXnU93rawQlZNBde5EvvpjWcvpfa8euxyTCMCDFGzsr
 KS+UcLYITTgVoH1WNarPTUeDOhKDjsdShQ+Zyt3g==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47j6u29w7c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 04 Jul 2025 15:31:16 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 564F01RI012043;
 Fri, 4 Jul 2025 15:31:16 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47jv7nad9r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 04 Jul 2025 15:31:16 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 564FVEZ029360426
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 4 Jul 2025 15:31:14 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 11DCB2004E;
 Fri,  4 Jul 2025 15:31:14 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 908852004B;
 Fri,  4 Jul 2025 15:31:13 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.214.106])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Fri,  4 Jul 2025 15:31:13 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Message-Id: <8FF34E9B-3452-40A7-9127-8DA78B4E17E6@linux.ibm.com>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH] arm64/xen: Delete correctly all modules loaded by
 xen_module
Date: Fri, 4 Jul 2025 21:01:01 +0530
In-Reply-To: <20250704083912.10665-1-frediano.ziglio@cloud.com>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20250704083912.10665-1-frediano.ziglio@cloud.com>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: EbZ8l50I53M8dmt0pSTvoztBKpnEgSf1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA0MDExNiBTYWx0ZWRfX0MPUzDdV/WrN
 ZSqFjzQ2FTjK9HGS+/zBqF/ly2y4nfeNkzX6A7wEUgtReg/Z3fw0H5z7aZ2DfiiAKpcnNhPDe02
 Exki2iEgQoU6B+QmOx3XN0ND3btPJoGA73EJ6vNaox0zuYV/YqHcrkk9fub/9PiUQ7+JjjZNYky
 f/3gO4a0aVfPeGiiEBUAb5q+BIW4YbwtkmkWro8IYwCPT+cv0S654U6CecRzvHzNGqVOr4ve4Ky
 pbaYKAYK9xU3Ixvy1SUb6bTT/936Arb+7zV6Tnyk+H0yVolooffiYNiridSywrC3u98va7liVLT
 cj3U2m/Gb+GPbr8QSFPqRmbR57gygNi1PqLrPDZPx3uGGB5CmXmtRi8TSbEyOedSXU5d4GJ4mSw
 L6G3v060sw8R9rj0eI/3Ny3sfyRtCoZFQINMCLC1j72UWtT5DtGGSqfl2yv6i2eoySi+K7WD
X-Proofpoint-GUID: EbZ8l50I53M8dmt0pSTvoztBKpnEgSf1
X-Authority-Analysis: v=2.4 cv=GrRC+l1C c=1 sm=1 tr=0 ts=6867f3c4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=I779YDaTAAAA:8 a=VnNF1IyMAAAA:8
 a=P6-87DX8U6EjlAXqJS0A:9 a=QEXdDO2ut3YA:10
 a=c8pfsBj3tjp151LKjYIA:9 a=EbPWAljMzYd4hdrj:21 a=_W_S_7VecoQA:10
 a=lqcHg5cX4UMA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-04_06,2025-07-04_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015
 priorityscore=1501 adultscore=0 mlxlogscore=999 mlxscore=0 impostorscore=0
 phishscore=0 spamscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507040116
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.218, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Content-Type: multipart/mixed; boundary="===============7592302066375147890=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============7592302066375147890==
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_956FF822-D173-4CCC-94AB-5B2A30F336E0"


--Apple-Mail=_956FF822-D173-4CCC-94AB-5B2A30F336E0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On 4 Jul 2025, at 2:09=E2=80=AFPM, Frediano Ziglio via Grub-devel =
<grub-devel@gnu.org> wrote:
>=20
> We need to use FOR_LIST_ELEMENTS_SAFE instead of FOR_LIST_ELEMENTS
> as single_binary_unload, called during the loop, is changing
> the list using grub_list_remove.
> Given the environment probably the old code simply deleted only the
> first module on the list not freeing all the others.
>=20
> Signed-off-by: Frediano Ziglio <frediano.ziglio@cloud.com>
> ---

Reviewed-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com =
<mailto:sudhakar@linux.ibm.com>>

> grub-core/loader/arm64/xen_boot.c | 4 ++--
> 1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/grub-core/loader/arm64/xen_boot.c =
b/grub-core/loader/arm64/xen_boot.c
> index 26e1472c9..731f1913a 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -290,9 +290,9 @@ single_binary_unload (struct xen_boot_binary =
*binary)
> static void
> all_binaries_unload (void)
> {
> -  struct xen_boot_binary *binary;
> +  struct xen_boot_binary *binary, *next_binary;
>=20
> -  FOR_LIST_ELEMENTS (binary, module_head)
> +  FOR_LIST_ELEMENTS_SAFE (binary, next_binary, module_head)
>   {
>     single_binary_unload (binary);
>   }
> --=20
> 2.43.0
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_956FF822-D173-4CCC-94AB-5B2A30F336E0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; =
charset=3Dutf-8"></head><body style=3D"overflow-wrap: break-word; =
-webkit-nbsp-mode: space; line-break: after-white-space;"><br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On 4 Jul 2025, at 2:09=E2=80=AFPM, Frediano Ziglio =
via Grub-devel &lt;grub-devel@gnu.org&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><div>We need to use =
FOR_LIST_ELEMENTS_SAFE instead of FOR_LIST_ELEMENTS<br>as =
single_binary_unload, called during the loop, is changing<br>the list =
using grub_list_remove.<br>Given the environment probably the old code =
simply deleted only the<br>first module on the list not freeing all the =
others.<br><br>Signed-off-by: Frediano Ziglio =
&lt;frediano.ziglio@cloud.com&gt;<br>---<br></div></div></blockquote><div>=
<br></div><div><span style=3D"font-family: Menlo-Regular; font-size: =
12px;">Reviewed-by: Sudhakar Kuppusamy &lt;</span><a =
href=3D"mailto:sudhakar@linux.ibm.com" style=3D"font-family: =
Menlo-Regular; font-size: 12px;">sudhakar@linux.ibm.com</a><span =
style=3D"font-family: Menlo-Regular; font-size: =
12px;">&gt;</span></div><br><blockquote type=3D"cite"><div><div> =
grub-core/loader/arm64/xen_boot.c | 4 ++--<br> 1 file changed, 2 =
insertions(+), 2 deletions(-)<br><br>diff --git =
a/grub-core/loader/arm64/xen_boot.c =
b/grub-core/loader/arm64/xen_boot.c<br>index 26e1472c9..731f1913a =
100644<br>--- a/grub-core/loader/arm64/xen_boot.c<br>+++ =
b/grub-core/loader/arm64/xen_boot.c<br>@@ -290,9 +290,9 @@ =
single_binary_unload (struct xen_boot_binary *binary)<br> static =
void<br> all_binaries_unload (void)<br> {<br>- &nbsp;struct =
xen_boot_binary *binary;<br>+ &nbsp;struct xen_boot_binary *binary, =
*next_binary;<br><br>- &nbsp;FOR_LIST_ELEMENTS (binary, =
module_head)<br>+ &nbsp;FOR_LIST_ELEMENTS_SAFE (binary, next_binary, =
module_head)<br> &nbsp;&nbsp;{<br> =
&nbsp;&nbsp;&nbsp;&nbsp;single_binary_unload (binary);<br> =
&nbsp;&nbsp;}<br>-- =
<br>2.43.0<br><br><br>_______________________________________________<br>G=
rub-devel mailing =
list<br>Grub-devel@gnu.org<br>https://lists.gnu.org/mailman/listinfo/grub-=
devel<br></div></div></blockquote></div><br></body></html>=

--Apple-Mail=_956FF822-D173-4CCC-94AB-5B2A30F336E0--



--===============7592302066375147890==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7592302066375147890==--


