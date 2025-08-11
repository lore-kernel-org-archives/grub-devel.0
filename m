Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A67FCA0ED1
	for <grub-devel@archiver.kernel.org>; Mon, 11 Aug 2025 19:46:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulYTB-0004OQ-Gb; Mon, 11 Aug 2025 15:46:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tsoome@me.com>) id 1ulY2n-0002Mv-T6
 for grub-devel@gnu.org; Mon, 11 Aug 2025 15:18:53 -0400
Received: from p-east1-cluster3-host4-snip4-10.eps.apple.com ([57.103.91.171]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tsoome@me.com>) id 1ulY2k-0000Xw-T4
 for grub-devel@gnu.org; Mon, 11 Aug 2025 15:18:53 -0400
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPS id
 48A561800249
 for <grub-devel@gnu.org>; Mon, 11 Aug 2025 19:18:38 +0000 (UTC)
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=1a1hai;
 bh=ISGEaUzKb3AmM28NlWMVmBsSdWu6TRfDr+Fdk6T8bMc=;
 h=From:Content-Type:Mime-Version:Subject:Date:To:Message-Id:x-icloud-hme;
 b=uRLWIDlMF6pUGr4bx/zBKl7n3ZFXZvT5xdDsf209C/bOXeKzGssb4N0RrM7Y+m0mL3wJJ2xB+bOW1lG6hfS4pCYNM/MjkSy2bQ3pQBjsGmgO1yod5G+r2uHyTM9ZsVj/nDv/OdeKg+WI2Q16F4U4qIWPYv7sFBoOnAqyPmB9EXZlTaGrqU741W3xvg3hcTQNRVwkXwQS0DnNRd6MeZ/vvUKIbGkgaxQ2s4aGoYXLMMxoNKSD+inaTNveAUR+Aahbr+6sBk8Z/t8hg1h5vG5FoosoqFxgV89UCYeGZL+JRk3OznpFRi4CpdB5cn5ALXIrZDYnEQ0Ztm5rVu7vF8Nasw==
Received: from smtpclient.apple (ci-asmtp-me-k8s.p00.prod.me.com
 [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPSA id
 4111D1800215
 for <grub-devel@gnu.org>; Mon, 11 Aug 2025 19:18:37 +0000 (UTC)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH 0/2] zfs: Support datto encryption and fix endianness
 handling
Date: Mon, 11 Aug 2025 22:18:25 +0300
References: <20250801143052.251913-1-phcoder@gmail.com>
 <CAEg-Je9ib8LQi7F5xeB5jF3499Gg8xZd5VpWB3nALn0H6EZhfw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAEg-Je9ib8LQi7F5xeB5jF3499Gg8xZd5VpWB3nALn0H6EZhfw@mail.gmail.com>
Message-Id: <2BEC0BAC-5F6C-4353-A142-7E61044D0043@me.com>
X-Mailer: Apple Mail (2.3826.700.81)
X-Proofpoint-ORIG-GUID: POU2Ez1Ko7MVbCtImX1Qxt90XFcb2A0d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODExMDEyOCBTYWx0ZWRfX6h3O0pIw/e0J
 ecigrQRnyZsqWTNiPxEQPH6suSMyc/4WKvwUvkznmzDNDWnzB0LXeZ15bjO/+yeGC8YWsyxKEvQ
 GJUkulam7HXXxawsqwLuI7EFDcV0SL7XpEu0iNVVv4e8mrJOxLd3EI1k1Nwg9vehg+enuULYtYr
 UoBD0hLdp9vBxCG1Gw8z2zn1krfDnkHyus7lkY9TsrRqUfp/pd2bS6wAwxjz9Yl8R+Ivf1O/kUM
 d16h5XOTc62G/cVuagKuR10UfR31jwPTlwR/7H5R4SxDoptufWRZMUY5U0S6sj+BBpFnifu+A=
X-Proofpoint-GUID: POU2Ez1Ko7MVbCtImX1Qxt90XFcb2A0d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-11_03,2025-08-11_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 bulkscore=0 spamscore=0 phishscore=0 clxscore=1015
 malwarescore=0 mlxlogscore=999 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2506270000 definitions=main-2508110128
Received-SPF: pass client-ip=57.103.91.171; envelope-from=tsoome@me.com;
 helo=outbound.ci.icloud.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 11 Aug 2025 15:46:02 -0400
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
From: Toomas Soome via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Toomas Soome <tsoome@me.com>
Content-Type: multipart/mixed; boundary="===============8204827847347726707=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============8204827847347726707==
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_D31E0508-85DD-47E4-849C-E26D654E11DA"


--Apple-Mail=_D31E0508-85DD-47E4-849C-E26D654E11DA
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On 11. Aug 2025, at 16:23, Neal Gompa <ngompa13@gmail.com> wrote:
>=20
> On Fri, Aug 1, 2025 at 7:37=E2=80=AFAM Vladimir Serbinenko =
<phcoder@gmail.com> wrote:
>>=20
>> With these patches I'm able to read my ZFS partition with encrypted =
datasets
>> and a big-endian volume even with mixed endianness contents
>>=20
>=20
> Well, I certainly didn't expect to see this crop up all these years =
later. :)
>=20
> (I used to work at Datto.)
>=20

The feature is marked as "com.datto:encryption=E2=80=9D, so in that =
sense its quite correct to use that name. Although technically it is =
OpenZFS versus Oracle ZFS (if anyone wants to make a distinction).

my 2 cents.

rgds,
toomas=

--Apple-Mail=_D31E0508-85DD-47E4-849C-E26D654E11DA
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; =
charset=3Dutf-8"></head><body style=3D"overflow-wrap: break-word; =
-webkit-nbsp-mode: space; line-break: after-white-space;"><br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On 11. Aug 2025, at 16:23, Neal Gompa =
&lt;ngompa13@gmail.com&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><div>On Fri, Aug 1, 2025 at =
7:37=E2=80=AFAM Vladimir Serbinenko &lt;phcoder@gmail.com&gt; =
wrote:<br><blockquote type=3D"cite"><br>With these patches I'm able to =
read my ZFS partition with encrypted datasets<br>and a big-endian volume =
even with mixed endianness contents<br><br></blockquote><br>Well, I =
certainly didn't expect to see this crop up all these years later. =
:)<br><br>(I used to work at =
Datto.)<br><br></div></div></blockquote></div><br><div>The feature is =
marked as&nbsp;<span style=3D"background-color: rgb(255, 255, =
255);"><font face=3D"Hack">"com.datto:encryption=E2=80=9D, so in that =
sense its quite correct to use that name. Although technically it is =
OpenZFS versus Oracle ZFS (if anyone wants to make a =
distinction).</font></span></div><div><span style=3D"background-color: =
rgb(255, 255, 255);"><font =
face=3D"Hack"><br></font></span></div><div><span =
style=3D"background-color: rgb(255, 255, 255);"><font face=3D"Hack">my 2 =
cents.</font></span></div><div><span style=3D"background-color: rgb(255, =
255, 255);"><font face=3D"Hack"><br></font></span></div><div><font =
face=3D"Hack"><span style=3D"background-color: rgb(255, 255, =
255);">rgds,</span></font></div><div><font face=3D"Hack"><span =
style=3D"background-color: rgb(255, 255, =
255);">toomas</span></font></div></body></html>=

--Apple-Mail=_D31E0508-85DD-47E4-849C-E26D654E11DA--


--===============8204827847347726707==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8204827847347726707==--

