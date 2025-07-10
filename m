Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2C10FC83F1B
	for <grub-devel@archiver.kernel.org>; Thu, 10 Jul 2025 14:32:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZsJa-0004an-Pe; Thu, 10 Jul 2025 10:31:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZsEa-0006qo-Rk
 for grub-devel@gnu.org; Thu, 10 Jul 2025 10:26:49 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZsEV-0001Jb-59
 for grub-devel@gnu.org; Thu, 10 Jul 2025 10:26:47 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56ACgXVl012906;
 Thu, 10 Jul 2025 14:26:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=sI6799IVF/tLae0oy4k4SUZVG70JPF
 JIfA2EwYnV3H8=; b=QPQEkYtoV27/bpgozepG8oGrWliBko3V1Gm4MwEYigGDzB
 MZCcprOlxcu55POxHlWwA0rZJLPvfoj0cgXaW6DUUUrLlBUBkLqOAVVHajU4rMQK
 4ohkPKbjKm8f2nT+I2Q3LbHuSnkrxYh8IDRCpNtgBq4epqcE1z9WXgFYVAamvYPr
 5vCpOnbFbU63Kmbkvtrgqa2iFl940o/h753xJAkWQIHyBeUYIJLDS7QL0RtAIBNv
 119Pdv/ourndUUR/5Pl/DzNIN0eOdjrasGvJ049WiRuw5qoaNLy03dUuPIRZE7Wf
 XY/BzZKrpNtq8Yl3ey4pblq6qbbpN/N0IVydsOuQ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47t3xdbg14-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Jul 2025 14:26:37 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56AB1VDR013602;
 Thu, 10 Jul 2025 14:26:36 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 47qgkm5uhk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Jul 2025 14:26:36 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56AEQYe237356010
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Jul 2025 14:26:35 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D379520040;
 Thu, 10 Jul 2025 14:26:34 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5CE2920043;
 Thu, 10 Jul 2025 14:26:34 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.215.126])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 10 Jul 2025 14:26:34 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Message-Id: <31199F7A-3D13-4EF3-8BE0-64FBDEEDFA7C@linux.ibm.com>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH] loader/efi/linux: Return correct size from LoadFile
Date: Thu, 10 Jul 2025 19:56:22 +0530
In-Reply-To: <20250710140106.67583-1-frediano.ziglio@cloud.com>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20250710140106.67583-1-frediano.ziglio@cloud.com>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: DyMjlf_kqjPDW-WWmYZ2u-Yj_s5xz3tD
X-Authority-Analysis: v=2.4 cv=MLRgmNZl c=1 sm=1 tr=0 ts=686fcd9d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=I779YDaTAAAA:8 a=VnNF1IyMAAAA:8
 a=Kk0zv67nDJl2_Gwl-4cA:9 a=QEXdDO2ut3YA:10
 a=GLLD4O1bK5FWCPC-SNIA:9 a=1Tsp28DeHJOZEKij:21 a=_W_S_7VecoQA:10
X-Proofpoint-GUID: DyMjlf_kqjPDW-WWmYZ2u-Yj_s5xz3tD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzEwMDEyMyBTYWx0ZWRfX3dld+K1likdF
 UCmG6nobswV3UmY8DvzSeRLEuCycTNMxIZ18urqkYMTFin/ZKXjH8ZlB3tRDb6nbCLpCQPspiEE
 nZLD+9D8c2tnAORkxbyplO9Jt6KJbepoPDDuIiG0U7At9c22hLijnns0GV5Oax77aYkiS75x3au
 Rgit5eLGFWRBbOSmC4ZCGMAbjI98Rxef/oz/6QZO2THoJdAy4ns7wDVdmgjFhwXds0SO9h48x+x
 AKVhyhHJZpr9X8dndadGsuQlcy4wwobGNRN3BfZeaCjFu0FWZFk6mtH808Ntq9OioeIrGLLVp6x
 olvNpiEQlv/2M00p8h8Y9/5HtN45nSeFGzkT7QxKc69qVq2jrGJGpo3Q4VlYPxK2TQ/f4+b4QQG
 9tKzp51MfkRpk6kndWkka34hLe6xnbzHl3djM2LbDpYk3naSqCqvD/obFsFCbCjeZy8F/Gtf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-10_03,2025-07-09_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0
 adultscore=0 priorityscore=1501 mlxscore=0 clxscore=1015 impostorscore=0
 malwarescore=0 mlxlogscore=999 lowpriorityscore=0 phishscore=0 spamscore=0
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507100123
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
Content-Type: multipart/mixed; boundary="===============0662077415992348125=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============0662077415992348125==
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_E2D80877-DB63-44B9-9435-68324F77966E"


--Apple-Mail=_E2D80877-DB63-44B9-9435-68324F77966E
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On 10 Jul 2025, at 7:31=E2=80=AFPM, Frediano Ziglio via Grub-devel =
<grub-devel@gnu.org> wrote:
>=20
> According to specifications, for BufferSize:
>=20
>    On output with a return code of EFI_SUCCESS, the amount of data
>    transferred to Buffer.
>=20
> so set *buffer_size correctly.
>=20
> Signed-off-by: Frediano Ziglio <frediano.ziglio@cloud.com>
> ---

Reviewed-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>


> grub-core/loader/efi/linux.c | 1 +
> 1 file changed, 1 insertion(+)
>=20
> diff --git a/grub-core/loader/efi/linux.c =
b/grub-core/loader/efi/linux.c
> index 36dea2931..caeebe1ec 100644
> --- a/grub-core/loader/efi/linux.c
> +++ b/grub-core/loader/efi/linux.c
> @@ -363,6 +363,7 @@ grub_efi_initrd_load_file2 (grub_efi_load_file2_t =
*this,
>=20
>   grub_dprintf ("linux", "Providing initrd via =
EFI_LOAD_FILE2_PROTOCOL\n");
>=20
> +  *buffer_size =3D initrd_size;
>   if (grub_initrd_load (&initrd_ctx, buffer))
>     status =3D GRUB_EFI_DEVICE_ERROR;
>=20
> --=20
> 2.43.0
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_E2D80877-DB63-44B9-9435-68324F77966E
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; =
charset=3Dutf-8"></head><body style=3D"overflow-wrap: break-word; =
-webkit-nbsp-mode: space; line-break: after-white-space;"><br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On 10 Jul 2025, at 7:31=E2=80=AFPM, Frediano Ziglio =
via Grub-devel &lt;grub-devel@gnu.org&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><div>According to =
specifications, for BufferSize:<br><br> &nbsp;&nbsp;&nbsp;On output with =
a return code of EFI_SUCCESS, the amount of data<br> =
&nbsp;&nbsp;&nbsp;transferred to Buffer.<br><br>so set *buffer_size =
correctly.<br><br>Signed-off-by: Frediano Ziglio =
&lt;frediano.ziglio@cloud.com&gt;<br>---<br></div></div></blockquote><div>=
<br></div><div><span style=3D"color: rgb(51, 51, 51); font-family: =
monospace; font-size: 13.3333px; font-variant-ligatures: normal; =
orphans: 2; widows: 2; white-space: pre; background-color: rgb(255, 255, =
255); text-decoration-thickness: initial; text-decoration-style: =
initial; text-decoration-color: initial;">Reviewed-by: Sudhakar =
Kuppusamy &lt;sudhakar@linux.ibm.com&gt;
</span><br class=3D"Apple-interchange-newline"></div><br><blockquote =
type=3D"cite"><div><div> grub-core/loader/efi/linux.c | 1 +<br> 1 file =
changed, 1 insertion(+)<br><br>diff --git a/grub-core/loader/efi/linux.c =
b/grub-core/loader/efi/linux.c<br>index 36dea2931..caeebe1ec =
100644<br>--- a/grub-core/loader/efi/linux.c<br>+++ =
b/grub-core/loader/efi/linux.c<br>@@ -363,6 +363,7 @@ =
grub_efi_initrd_load_file2 (grub_efi_load_file2_t *this,<br><br> =
&nbsp;&nbsp;grub_dprintf ("linux", "Providing initrd via =
EFI_LOAD_FILE2_PROTOCOL\n");<br><br>+ &nbsp;*buffer_size =3D =
initrd_size;<br> &nbsp;&nbsp;if (grub_initrd_load (&amp;initrd_ctx, =
buffer))<br> &nbsp;&nbsp;&nbsp;&nbsp;status =3D =
GRUB_EFI_DEVICE_ERROR;<br><br>-- =
<br>2.43.0<br><br><br>_______________________________________________<br>G=
rub-devel mailing =
list<br>Grub-devel@gnu.org<br>https://lists.gnu.org/mailman/listinfo/grub-=
devel<br></div></div></blockquote></div><br></body></html>=

--Apple-Mail=_E2D80877-DB63-44B9-9435-68324F77966E--



--===============0662077415992348125==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0662077415992348125==--


