Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E780DC83F17
	for <grub-devel@archiver.kernel.org>; Thu, 10 Jul 2025 15:30:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZtDq-00085d-CM; Thu, 10 Jul 2025 11:30:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZtAO-0004tA-32
 for grub-devel@gnu.org; Thu, 10 Jul 2025 11:26:35 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZtAI-0002f6-Fc
 for grub-devel@gnu.org; Thu, 10 Jul 2025 11:26:30 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56ABbk4T030869;
 Thu, 10 Jul 2025 15:26:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=x6eLj17h5b5rhkG9BeKA2LB2guWplD
 Fe/zmCVFrMy6A=; b=a0M1gg0pSE38tIa3grAIMV8RD3GX6ZiqCTKykFpYUGTDjX
 VP0PTaeSmEjIdO+ERD01aaBD4wYTJxidu/WguhmWiJ2ne4dWHG1tb9jkBGlBzVRY
 15GWBxkgVXnamsajLMhnfjZNzA/bxUKfJo52vWtCf08V2bMhE2Aecg8EIF+HI06g
 FLIB/2aWP0k0aANEjJq91yWxrIgJmFzV4MlC699doYBq+DxPdcnaP1ZIYQ/dqcQy
 XA7ylR1S25PrMtKlbMZGpbIZsAd+tfnnwa8ERX3ChEQtOEJ1bF8Hf/LuwhyBbarr
 r8H6b0xhaGnbgttEzKtQQN+kp+0qSEpq3VM/hrtQ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47puk4dqrs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Jul 2025 15:26:24 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56ADwjqc025642;
 Thu, 10 Jul 2025 15:26:23 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47qfcpe9nm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Jul 2025 15:26:23 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56AFQLTw56557850
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Jul 2025 15:26:21 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 32D5D2004B;
 Thu, 10 Jul 2025 15:26:21 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0420E20040;
 Thu, 10 Jul 2025 15:26:20 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.215.126])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 10 Jul 2025 15:26:19 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Message-Id: <602586F7-B6A4-47DC-9219-38F7EEFF9A93@linux.ibm.com>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH 7/7] tests/tpm2_key_protector_test: Add a test for PCR
 Capping
Date: Thu, 10 Jul 2025 20:56:08 +0530
In-Reply-To: <20250708083135.14809-8-glin@suse.com>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20250708083135.14809-1-glin@suse.com>
 <20250708083135.14809-8-glin@suse.com>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzEwMDEzMSBTYWx0ZWRfX8YqRCkubH3lc
 SStiOYm+FbPqPD9NrS9RKCTHqn3cE+hfY+7CS855r26KaieAjgnFIAG2ltJ1nfwJckoz2MxmQeR
 OO3AfP7K03BRvCjkHnCDeyFVECpiKK8seDqwC+IG3vSnlThsIYSWONlnySJQxGCcgY7V7IyL2R3
 6oNg/g2q5mhR7SbN7W2R8a5/SyFGqX+HzrC4EaY1MDeP14LY6ZH2ACn9YPcfPL/rY2kEFcCPRbi
 qB1PszZhHbMWwvVivJrcEfDf7RTRC7rMP+fNtjHnT4YBZgWmEQuBJnmpJuqlIARP5UZESjMi2h+
 OEYZLrugbDq7kchwymZrCfvBb2L8EOf90AVhTWP2rKsTrsHrSt1G0eQ7CqCF/n1UezLkmEvJrWm
 PAXTcfWXXfZ3m3jP255d69O0f8DKi7hN1HiHl0Qakf/TuQJaVTscJGYDDC3/fiZTS5fg2TUW
X-Authority-Analysis: v=2.4 cv=XYeJzJ55 c=1 sm=1 tr=0 ts=686fdba0 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=kWHVasPvh8fpibyRLJwA:9 a=QEXdDO2ut3YA:10
 a=D-pBeh1SEGZFnAUKQjEA:9 a=3eXXSixjtGwKSNDY:21 a=_W_S_7VecoQA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: vu-V8WiaZDw6nmFgyhVeFNYbHtiFNrmt
X-Proofpoint-GUID: vu-V8WiaZDw6nmFgyhVeFNYbHtiFNrmt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-10_03,2025-07-09_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 mlxscore=0 impostorscore=0 phishscore=0 bulkscore=0 clxscore=1015
 spamscore=0 mlxlogscore=999 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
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
Content-Type: multipart/mixed; boundary="===============3326642874856133454=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============3326642874856133454==
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_41962A46-63D7-48D4-A435-B55B689C3F3D"


--Apple-Mail=_41962A46-63D7-48D4-A435-B55B689C3F3D
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On 8 Jul 2025, at 2:01=E2=80=AFPM, Gary Lin via Grub-devel =
<grub-devel@gnu.org> wrote:
>=20
> A test is introduced to cap PCR 1 and track the PCR 1 value before and
> after key unsealing.
>=20
> Signed-off-by: Gary Lin <glin@suse.com>
> ---

Reviewed-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>


> tests/tpm2_key_protector_test.in | 65 ++++++++++++++++++++++++++++++++
> 1 file changed, 65 insertions(+)
>=20
> diff --git a/tests/tpm2_key_protector_test.in =
b/tests/tpm2_key_protector_test.in
> index 1d80d5d26..5dd86d6ee 100644
> --- a/tests/tpm2_key_protector_test.in
> +++ b/tests/tpm2_key_protector_test.in
> @@ -304,6 +304,58 @@ EOF
>     fi
> }
>=20
> +tpm2_seal_unseal_cap() {
> +    pcr_bank=3D"sha256"
> +
> +    original_pcr1=3D"$(tpm2_pcrread ${pcr_bank}:1) | tail -1 | cut =
-d' ' -f7"
> +
> +    grub_cfg=3D${tpm2testdir}/testcase.cfg
> +
> +    # Seal the password with grub-protect
> +    grub-protect \
> +	--tpm2-device=3D"${tpm2dev}" \
> +	--action=3Dadd \
> +	--protector=3Dtpm2 \
> +	--tpm2key \
> +	--tpm2-bank=3D"${pcr_bank}" \
> +	--tpm2-pcrs=3D0,1 \
> +	--tpm2-keyfile=3D"${lukskeyfile}" \
> +	--tpm2-outfile=3D"${sealedkey}" || ret=3D$?
> +    if [ "${ret}" -ne 0 ]; then
> +	echo "Failed to seal the secret key: ${ret}" >&2
> +	return 99
> +    fi
> +
> +    # Write the TPM unsealing script and cap PCR 1
> +    cat > "${grub_cfg}" <<EOF
> +loopback luks (host)${luksfile}
> +tpm2_key_protector_init -T (host)${sealedkey} -c 1
> +if cryptomount -a --protector tpm2; then
> +    cat (crypto0)+1
> +fi
> +EOF
> +
> +    # Test TPM unsealing with the same PCR
> +    ${grubshell} --timeout=3D${timeout} --emu-opts=3D"-t ${tpm2dev}" =
< "${grub_cfg}" > "${testoutput}" || ret=3D$?
> +
> +    if [ "${ret}" -eq 0 ]; then
> +	if ! grep -q "^${vtext}$" "${testoutput}"; then
> +	    echo "error: test not verified [`cat ${testoutput}`]" >&2
> +	    return 1
> +	fi
> +    else
> +	echo "grub-emu exited with error: ${ret}" >&2
> +	return 99
> +    fi
> +
> +    capped_pcr1=3D"$(tpm2_pcrread ${pcr_bank}:1) | tail -1 | cut -d' =
' -f7"
> +
> +    if [ "${original_pcr1}" =3D "${capped_pcr1}" ]; then
> +	echo "error: PCR 1 not capped" >&2
> +	return 1
> +    fi
> +}
> +
> # Testcases for SRK mode
> declare -a srktests=3D()
> srktests+=3D("default transient no_fallback_srk sha256")
> @@ -357,4 +409,17 @@ for i in "${!nvtests[@]}"; do
>     fi
> done
>=20
> +# Testcase for PCR Capping
> +tpm2_seal_unseal_cap || ret=3D$?
> +if [ "${ret}" -eq 0 ]; then
> +    echo "TPM2 [PCR Capping]: PASS"
> +elif [ "${ret}" -eq 1 ]; then
> +    echo "TPM2 [PCR Capping]: FAIL"
> +    ret=3D0
> +    exit_status=3D1
> +else
> +    echo "Unexpected failure [PCR Capping]" >&2
> +    exit ${ret}
> +fi
> +
> exit ${exit_status}
> --=20
> 2.43.0
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_41962A46-63D7-48D4-A435-B55B689C3F3D
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; =
charset=3Dutf-8"></head><body style=3D"overflow-wrap: break-word; =
-webkit-nbsp-mode: space; line-break: after-white-space;"><br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On 8 Jul 2025, at 2:01=E2=80=AFPM, Gary Lin via =
Grub-devel &lt;grub-devel@gnu.org&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><div>A test is introduced to =
cap PCR 1 and track the PCR 1 value before and<br>after key =
unsealing.<br><br>Signed-off-by: Gary Lin =
&lt;glin@suse.com&gt;<br>---<br></div></div></blockquote><div><br></div><d=
iv><span style=3D"color: rgb(51, 51, 51); font-family: monospace; =
font-size: 13.3333px; font-variant-ligatures: normal; orphans: 2; =
widows: 2; white-space: pre; background-color: rgb(255, 255, 255); =
text-decoration-thickness: initial; text-decoration-style: initial; =
text-decoration-color: initial;">Reviewed-by: Sudhakar Kuppusamy =
&lt;sudhakar@linux.ibm.com&gt;
</span><br class=3D"Apple-interchange-newline"></div><br><blockquote =
type=3D"cite"><div><div> tests/tpm2_key_protector_test.in | 65 =
++++++++++++++++++++++++++++++++<br> 1 file changed, 65 =
insertions(+)<br><br>diff --git a/tests/tpm2_key_protector_test.in =
b/tests/tpm2_key_protector_test.in<br>index 1d80d5d26..5dd86d6ee =
100644<br>--- a/tests/tpm2_key_protector_test.in<br>+++ =
b/tests/tpm2_key_protector_test.in<br>@@ -304,6 +304,58 @@ EOF<br> =
&nbsp;&nbsp;&nbsp;&nbsp;fi<br> }<br><br>+tpm2_seal_unseal_cap() {<br>+ =
&nbsp;&nbsp;&nbsp;pcr_bank=3D"sha256"<br>+<br>+ =
&nbsp;&nbsp;&nbsp;original_pcr1=3D"$(tpm2_pcrread ${pcr_bank}:1) | tail =
-1 | cut -d' ' -f7"<br>+<br>+ =
&nbsp;&nbsp;&nbsp;grub_cfg=3D${tpm2testdir}/testcase.cfg<br>+<br>+ =
&nbsp;&nbsp;&nbsp;# Seal the password with grub-protect<br>+ =
&nbsp;&nbsp;&nbsp;grub-protect \<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>--tpm2-device=3D"${tpm2dev}" =
\<br>+<span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span>--action=3Dadd \<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>--protector=3Dtpm2 \<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>--tpm2key =
\<br>+<span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span>--tpm2-bank=3D"${pcr_bank}" \<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>--tpm2-pcrs=3D0,1 \<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span>--tpm2-keyfile=3D"${lukskeyfile}" \<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span>--tpm2-outfile=3D"${sealedkey}" || ret=3D$?<br>+ =
&nbsp;&nbsp;&nbsp;if [ "${ret}" -ne 0 ]; then<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>echo =
"Failed to seal the secret key: ${ret}" &gt;&amp;2<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>return =
99<br>+ &nbsp;&nbsp;&nbsp;fi<br>+<br>+ &nbsp;&nbsp;&nbsp;# Write the TPM =
unsealing script and cap PCR 1<br>+ &nbsp;&nbsp;&nbsp;cat &gt; =
"${grub_cfg}" &lt;&lt;EOF<br>+loopback luks =
(host)${luksfile}<br>+tpm2_key_protector_init -T (host)${sealedkey} -c =
1<br>+if cryptomount -a --protector tpm2; then<br>+ =
&nbsp;&nbsp;&nbsp;cat (crypto0)+1<br>+fi<br>+EOF<br>+<br>+ =
&nbsp;&nbsp;&nbsp;# Test TPM unsealing with the same PCR<br>+ =
&nbsp;&nbsp;&nbsp;${grubshell} --timeout=3D${timeout} --emu-opts=3D"-t =
${tpm2dev}" &lt; "${grub_cfg}" &gt; "${testoutput}" || ret=3D$?<br>+<br>+ =
&nbsp;&nbsp;&nbsp;if [ "${ret}" -eq 0 ]; then<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>if ! grep =
-q "^${vtext}$" "${testoutput}"; then<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span> &nbsp;&nbsp;&nbsp;echo "error: =
test not verified [`cat ${testoutput}`]" &gt;&amp;2<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;return 1<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>fi<br>+ =
&nbsp;&nbsp;&nbsp;else<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>echo "grub-emu exited with error: =
${ret}" &gt;&amp;2<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>return 99<br>+ =
&nbsp;&nbsp;&nbsp;fi<br>+<br>+ =
&nbsp;&nbsp;&nbsp;capped_pcr1=3D"$(tpm2_pcrread ${pcr_bank}:1) | tail -1 =
| cut -d' ' -f7"<br>+<br>+ &nbsp;&nbsp;&nbsp;if [ "${original_pcr1}" =3D =
"${capped_pcr1}" ]; then<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>echo "error: PCR 1 not capped" =
&gt;&amp;2<br>+<span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span>return 1<br>+ &nbsp;&nbsp;&nbsp;fi<br>+}<br>+<br> # Testcases for =
SRK mode<br> declare -a srktests=3D()<br> srktests+=3D("default =
transient no_fallback_srk sha256")<br>@@ -357,4 +409,17 @@ for i in =
"${!nvtests[@]}"; do<br> &nbsp;&nbsp;&nbsp;&nbsp;fi<br> done<br><br>+# =
Testcase for PCR Capping<br>+tpm2_seal_unseal_cap || ret=3D$?<br>+if [ =
"${ret}" -eq 0 ]; then<br>+ &nbsp;&nbsp;&nbsp;echo "TPM2 [PCR Capping]: =
PASS"<br>+elif [ "${ret}" -eq 1 ]; then<br>+ &nbsp;&nbsp;&nbsp;echo =
"TPM2 [PCR Capping]: FAIL"<br>+ &nbsp;&nbsp;&nbsp;ret=3D0<br>+ =
&nbsp;&nbsp;&nbsp;exit_status=3D1<br>+else<br>+ &nbsp;&nbsp;&nbsp;echo =
"Unexpected failure [PCR Capping]" &gt;&amp;2<br>+ =
&nbsp;&nbsp;&nbsp;exit ${ret}<br>+fi<br>+<br> exit ${exit_status}<br>-- =
<br>2.43.0<br><br><br>_______________________________________________<br>G=
rub-devel mailing =
list<br>Grub-devel@gnu.org<br>https://lists.gnu.org/mailman/listinfo/grub-=
devel<br></div></div></blockquote></div><br></body></html>=

--Apple-Mail=_41962A46-63D7-48D4-A435-B55B689C3F3D--



--===============3326642874856133454==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3326642874856133454==--


