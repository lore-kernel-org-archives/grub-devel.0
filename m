Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B206C83F1B
	for <grub-devel@archiver.kernel.org>; Thu, 17 Jul 2025 06:56:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ucIX1-00070W-I3; Thu, 17 Jul 2025 02:55:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ucIWy-0006v1-0d
 for grub-devel@gnu.org; Thu, 17 Jul 2025 02:55:48 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ucIWw-0003hF-3h
 for grub-devel@gnu.org; Thu, 17 Jul 2025 02:55:47 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56GLNLME000721;
 Thu, 17 Jul 2025 06:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=mc2YWcG1Unn7Xcey1NV+Pb7grxuUEB
 rOjpjL7uK67Kc=; b=imzjsZ0+U1mIF4TOp3m72UhhorM82mPHoE3wWAlEHvR1h4
 cuQR1oH1cIg+J8ZlHW+Zub6IMmNVktewai/yJgp36cvBHEdiNiZdNFIUWPESkzKM
 C/ZUS8OzQk7vicDqflTLS8WZOG86DIg2u85gfFhHNXt3taO7886JjfE6lKbGfwTC
 /CyMSJ8wSmYsvbQw7VHH+8iEdldHkm1TRRihcYRW/KuLwxDNb0Bem/d9TdT9YKpO
 /vlog8iqkpyMYdPVjK+tyz1e6C6XLaYcAWUVS8jeKquVdUFNX7RXLO3SyLiCGINn
 p5vhaY9qKecwADc/u79Gu2xfHVYybZptDIxtRWWg==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47vamu4ncy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 17 Jul 2025 06:55:44 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56H3cWj3008193;
 Thu, 17 Jul 2025 06:55:44 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47v2e0u678-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 17 Jul 2025 06:55:44 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56H6tgML52691254
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 17 Jul 2025 06:55:42 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 371BF2004D;
 Thu, 17 Jul 2025 06:55:42 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F2F5E2004B;
 Thu, 17 Jul 2025 06:55:40 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.219.74])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 17 Jul 2025 06:55:40 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Message-Id: <816E4BA2-9B56-485F-BC4C-8430BAC0A23E@linux.ibm.com>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH v2 2/7] tss2: Introduce grub_tcg2_cap_pcr()
Date: Thu, 17 Jul 2025 12:25:30 +0530
In-Reply-To: <20250715053634.20799-3-glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
To: Gary Lin <glin@suse.com>
References: <20250715053634.20799-1-glin@suse.com>
 <20250715053634.20799-3-glin@suse.com>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: fLtpG6fSCE171oc_OpfgIFul3tNrucnl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzE3MDA1NyBTYWx0ZWRfX1rnjDtJTvZai
 u1bZLtkrv7Fb6OVcMV3bHYI86+NcCA6QR3w17sTe6rLIhblrlUkmmkI/MfLR50x/ujmE7+w0G+p
 Sgo+XT1LkTn2tBN9VQcBjr8PPwo5g18Kxf+Qbz0DDA/ROz9oDl+ZWoqxjgKitg+KHQKkPKxArIC
 S4zZJbrHG3bdieivM0wCKBWbX+wi7W4iKZAOpLtf1JGHS1Dv9DaXjGAEQeu6MIuNiie4OJjrLIA
 hm4AlqWzmPclEgdhvtYEyx+qBiqBqVrpcDv5Z9zQTuy52LJPLMpuzxk+wYoawNfs1OCad+cPMYG
 3K8JlLk5xrYuRdlU9+wjhL1Nby09upgANADJ/bBsUfR7uRTliZLMGR68AexQdFEOHreDJwxcawl
 vs9U2uJBmMkJWU1lxrNXpoqgxipkmmw/uhghtQ9a1JNgdoTcsKbtuZmDlA1APPvJfuuLQJiJ
X-Proofpoint-ORIG-GUID: fLtpG6fSCE171oc_OpfgIFul3tNrucnl
X-Authority-Analysis: v=2.4 cv=dNSmmPZb c=1 sm=1 tr=0 ts=68789e70 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=Wb1JkmetP80A:10 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8 a=fb3n6FQ1Mw-NsUMDxCIA:9
 a=QEXdDO2ut3YA:10 a=a8S-SQ4cNzCor7Div6MA:9
 a=Nwq_KancWMHR-NkZ:21 a=_W_S_7VecoQA:10 a=lqcHg5cX4UMA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-07-17_01,2025-07-16_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 mlxlogscore=999 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 clxscore=1015 phishscore=0 malwarescore=0 mlxscore=0 adultscore=0
 impostorscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507170057
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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
Content-Type: multipart/mixed; boundary="===============5863277828316792640=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============5863277828316792640==
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_605BEEAB-8A9A-4CED-994D-8C902DFF3A6C"


--Apple-Mail=_605BEEAB-8A9A-4CED-994D-8C902DFF3A6C
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On 15 Jul 2025, at 11:06=E2=80=AFAM, Gary Lin <glin@suse.com> wrote:
>=20
> This commit introduces the definition of grub_tcg2_cap_pcr(), a new
> function designed to enhance the security of sealed keys. Its primary
> purpose is to "cap" a specific PCR by extending it with an =
EV_SEPARATOR
> event. This action cryptographically alters the PCR value, making it
> impossible to unseal any key that was previously sealed to the =
original
> PCR state. Consequently, the sealed key remains protected against
> unauthorized unsealing attempts until the associated PCRs are reset to
> their initial configuration, typically occurring during a subsequent
> system boot.
>=20
> Signed-off-by: Gary Lin <glin@suse.com>
> Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>

Reviewed-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com =
<mailto:sudhakar@linux.ibm.com>>

Thanks,
Sudhakar
> ---
> grub-core/lib/tss2/tcg2.h | 5 +++++
> 1 file changed, 5 insertions(+)
>=20
> diff --git a/grub-core/lib/tss2/tcg2.h b/grub-core/lib/tss2/tcg2.h
> index 3d26373dd..c7e80d355 100644
> --- a/grub-core/lib/tss2/tcg2.h
> +++ b/grub-core/lib/tss2/tcg2.h
> @@ -23,6 +23,8 @@
> #include <grub/err.h>
> #include <grub/types.h>
>=20
> +#define EV_SEPARATOR 0x04
> +
> extern grub_err_t
> grub_tcg2_get_max_output_size (grub_size_t *size);
>=20
> @@ -32,4 +34,7 @@ grub_tcg2_submit_command (grub_size_t input_size,
> 			  grub_size_t output_size,
> 			  grub_uint8_t *output);
>=20
> +extern grub_err_t
> +grub_tcg2_cap_pcr (grub_uint8_t pcr);
> +
> #endif /* ! GRUB_TPM2_TCG2_HEADER */
> --=20
> 2.43.0
>=20


--Apple-Mail=_605BEEAB-8A9A-4CED-994D-8C902DFF3A6C
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; =
charset=3Dutf-8"></head><body style=3D"overflow-wrap: break-word; =
-webkit-nbsp-mode: space; line-break: after-white-space;"><br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On 15 Jul 2025, at 11:06=E2=80=AFAM, Gary Lin =
&lt;glin@suse.com&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><div>This commit introduces the =
definition of grub_tcg2_cap_pcr(), a new<br>function designed to enhance =
the security of sealed keys. Its primary<br>purpose is to "cap" a =
specific PCR by extending it with an EV_SEPARATOR<br>event. This action =
cryptographically alters the PCR value, making it<br>impossible to =
unseal any key that was previously sealed to the original<br>PCR state. =
Consequently, the sealed key remains protected against<br>unauthorized =
unsealing attempts until the associated PCRs are reset to<br>their =
initial configuration, typically occurring during a subsequent<br>system =
boot.<br><br>Signed-off-by: Gary Lin =
&lt;glin@suse.com&gt;<br>Reviewed-by: Stefan Berger =
&lt;stefanb@linux.ibm.com&gt;<br></div></div></blockquote><div><br></div><=
span style=3D"font-family: Menlo-Regular;">Reviewed-by: Sudhakar =
Kuppusamy &lt;</span><a href=3D"mailto:sudhakar@linux.ibm.com" =
style=3D"font-family: Menlo-Regular;">sudhakar@linux.ibm.com</a><span =
style=3D"font-family: Menlo-Regular;">&gt;</span></div><div><font =
face=3D"Menlo-Regular"><br></font></div><div><font =
face=3D"Menlo-Regular">Thanks,</font></div><div><font =
face=3D"Menlo-Regular">Sudhakar<br></font><blockquote =
type=3D"cite"><div><div>---<br> grub-core/lib/tss2/tcg2.h | 5 +++++<br> =
1 file changed, 5 insertions(+)<br><br>diff --git =
a/grub-core/lib/tss2/tcg2.h b/grub-core/lib/tss2/tcg2.h<br>index =
3d26373dd..c7e80d355 100644<br>--- a/grub-core/lib/tss2/tcg2.h<br>+++ =
b/grub-core/lib/tss2/tcg2.h<br>@@ -23,6 +23,8 @@<br> #include =
&lt;grub/err.h&gt;<br> #include &lt;grub/types.h&gt;<br><br>+#define =
EV_SEPARATOR 0x04<br>+<br> extern grub_err_t<br> =
grub_tcg2_get_max_output_size (grub_size_t *size);<br><br>@@ -32,4 +34,7 =
@@ grub_tcg2_submit_command (grub_size_t input_size,<br> <span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;grub_size_t output_size,<br> <span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span> &nbsp;grub_uint8_t =
*output);<br><br>+extern grub_err_t<br>+grub_tcg2_cap_pcr (grub_uint8_t =
pcr);<br>+<br> #endif /* ! GRUB_TPM2_TCG2_HEADER */<br>-- =
<br>2.43.0<br><br></div></div></blockquote></div><br></body></html>=

--Apple-Mail=_605BEEAB-8A9A-4CED-994D-8C902DFF3A6C--



--===============5863277828316792640==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5863277828316792640==--


