Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A0041EFD23D
	for <grub-devel@archiver.kernel.org>; Wed, 25 Feb 2026 09:57:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvBdn-0000Dm-NN; Wed, 25 Feb 2026 04:57:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vvBdY-0000Cz-EG
 for grub-devel@gnu.org; Wed, 25 Feb 2026 04:56:56 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vvBdV-0000E3-12
 for grub-devel@gnu.org; Wed, 25 Feb 2026 04:56:56 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61OIARt62465972; Wed, 25 Feb 2026 09:56:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=Sn0lhLACQCVrRjC+ospYlOTSnWYd/d
 b5h/55GOGsy7k=; b=sbzu5kWmR9e6bzePBn4anvbiGt3w7Xzfy3Yhfre2yIYYYS
 9o+aXyJ7jZ2QP2/8jLcBSGBQ8xhHQqUFfEEwlqhCC8VxRxsiLRDaoj1XNDltAnft
 zkgKtlV4T7q7ckgZ2MF53NSFm3GV7F6CKJw/SEXmNUhZIci81WSxzB6bmY5IHuSg
 bjvuSe2sI9NYIijvbWGLMqUnFlt16JnqQL3J2CaPndlMHAQnMRoJro7Y8ADpAECn
 8FzOzheUzzDSAY8Q2PfydICPgFmCYYzgjCEHoXfaN8c5L+RIs0+orstdy0W6u60O
 yZCU/KMENc//ay7Kymrc9r4v5/ehrSerdGswQ8Mg==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4cf34c6xnk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 25 Feb 2026 09:56:48 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 61P9FCtt027887;
 Wed, 25 Feb 2026 09:56:47 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4cfsr1vh9t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 25 Feb 2026 09:56:47 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 61P9uhrH53018956
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 25 Feb 2026 09:56:43 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B281A2004B;
 Wed, 25 Feb 2026 09:56:43 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B03E720043;
 Wed, 25 Feb 2026 09:56:42 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.30.243])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 25 Feb 2026 09:56:42 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Message-Id: <F0B36613-0AA0-4AE5-951B-27D7BA5B5399@linux.ibm.com>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.400.21\))
Subject: Re: [PATCH v8 0/6] NVMeoFC support on Grub 
Date: Wed, 25 Feb 2026 15:26:30 +0530
In-Reply-To: <20260223134411.90884-1-avnish@linux.ibm.com>
Cc: brking@linux.ibm.com, mlewando@redhat.com,
 Avnish Chouhan <avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20260223134411.90884-1-avnish@linux.ibm.com>
X-Mailer: Apple Mail (2.3864.400.21)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjI1MDA5NCBTYWx0ZWRfX+YaZDmj1UnIp
 aESjZ63BfnYp0cQPlV0EfuI00JaQpLiyB21ZlCQUXn/D6/UnRcbSjAraTD0t4MXhlHp3MIF8VcA
 BKoKwoI5r1bo259yx7xVBceDe3GWdDwJ5qbRa5VQ8spDqxZFn+m5Tj/NzLpt+xjr6uJ3AGqYF/o
 pAqW3mmAMHbegsB5DRytm8N8iRDAgi1JyzMzVO+KHwXbP9GJ2Q3pI6JNAjmehdts8AUkI88uMfP
 VPBdm5Pkn02OSLYm+Squ9/D7HW4qI7DMQP95kx4rRz8tFXQjnZlcHDBFYogf3+E9OjTdYr+OBxb
 oIZPUD0Bp8KQCKdLPmLiGuQfWxhRQitqJy1Xk46B7PqoatDEAauRmEUC0LUWEqTeoxd5ZV2VBWR
 stATiI06hxLETXWSH6jKz/Ja58lyjDL1NRCneKVJLvSPUf8ytH3ZuTJP1b0vd7bIwJMGQ/e9gcI
 rkCUFaK+VaX/MbTtntQ==
X-Proofpoint-ORIG-GUID: vRGTORS20PSITIqc_0_ALWZewG9mxzex
X-Authority-Analysis: v=2.4 cv=F9lat6hN c=1 sm=1 tr=0 ts=699ec760 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=HzLeVaNsDn8A:10 a=VkNPw1HP01LnGYTKEx00:22 a=Mpw57Om8IfrbqaoTuvik:22
 a=GgsMoib0sEa3-_RKJdDe:22 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8
 a=9U3DQWDlU42_1T2GWD4A:9 a=QEXdDO2ut3YA:10 a=BuZUL1Widyris_sGUeYA:9
 a=OLwzDVKO57zjeLJd:21 a=_W_S_7VecoQA:10
X-Proofpoint-GUID: vRGTORS20PSITIqc_0_ALWZewG9mxzex
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-24_03,2026-02-23_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 bulkscore=0 adultscore=0 spamscore=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2601150000
 definitions=main-2602250094
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.358, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.659,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============4633011138221640269=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============4633011138221640269==
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_B18F682E-6A0A-4F27-B944-DF048925090C"


--Apple-Mail=_B18F682E-6A0A-4F27-B944-DF048925090C
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

Testing: NVMe install+boot OK on powerpc-ieee1275

Tested-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>

Thanks,
Sudhakar

> On 23 Feb 2026, at 7:14=E2=80=AFPM, Avnish Chouhan =
<avnish@linux.ibm.com> wrote:
>=20
> This patch series adds support of NVMeoFC and NVMe Multipath splitter =
on grub. It consists of six
> patches.
>=20
> Patch 1/6 =
(0001-ieee1275-powerpc-implements-fibre-channel-discovery-.patch):
> grub-ofpathname doesn't work with fibre channel because there is no
> function currently implemented for it.
> This patch enables it by prividing a function that looks for the port
> name, building the entire path for OF devices.
>=20
> Patch =
2/6(0002-ieee1275-implement-FCP-methods-for-WWPN-and-LUNs.patch):
> This patch enables the fcp-targets and fcp-luns methods which are
> responsible to get WWPNs and LUNs for fibre channel devices.
> Those methods are specially necessary if the boot directory and grub
> installation are in different FCP disks, allowing the dev_iterate()
> to find the WWPNs and LUNs when called by searchfs.uuid tool.
>=20
> Patch 3/6(0003-change-partition-parser.patch):
> Usually grub will parse the PFW arguments by searching for the first =
occurence of the character ':'.
> However, we can have this char more than once on NQN.
> This patch changes the logic to find the last occurence of this char =
so we can get the proper values
> for NVMeoFC
>=20
> Patch 4/6(0004-ieee1275-add-support-for-NVMeoFC.patch):
> This patch implements the functions to scan and discovery of NVMeoFC.
>=20
> Patch =
5/6(0005-ieee1275-ofpath-enable-NVMeoF-logical-device-transla.patch):
> This patch add code to enable the translation of logical devices to =
the of NVMeoFC paths.
>=20
> Patch =
6/6(0006-ieee1275-support-added-for-multiple-nvme-bootpaths.patch)
> This patch sets mupltiple NVMe boot-devices for more robust boot.
> Scenario where NVMe multipaths are available, all the available =
bootpaths (Max 5)
> will be added as the boot-device.
>=20
> Avnish Chouhan (5):
>  ieee1275: implement FCP methods for WWPN and LUNs
>  ieee1275: change the logic of ieee1275_get_devargs()
>  ieee1275: add support for NVMeoFC
>  ieee1275: ofpath enable NVMeoF logical device translate
>  ieee1275: support added for multiple nvme bootpaths
>=20
> Diego Domingos (1):
>  ieee1275/powerpc: implements fibre channel discovery for ofpathname
>=20
> grub-core/disk/ieee1275/ofdisk.c=20
> grub-core/kern/ieee1275/openfw.c=20
> grub-core/osdep/linux/ofpath.c
> grub-core/osdep/unix/platform.c  =20
> include/grub/util/ofpath.h
> include/grub/util/install.h      =20
> 6 files changed
>=20
> --=20
> 2.50.1 (Apple Git-155)
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_B18F682E-6A0A-4F27-B944-DF048925090C
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html aria-label=3D"message body"><head><meta http-equiv=3D"content-type" =
content=3D"text/html; charset=3Dutf-8"></head><body =
style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; =
line-break: after-white-space;"><span style=3D"font-family: =
Menlo-Regular, monospace;">Testing: NVMe install+boot OK on =
powerpc-ieee1275</span><br style=3D"font-family: Menlo-Regular, =
monospace;"><br style=3D"font-family: Menlo-Regular, monospace;"><span =
style=3D"font-family: Menlo-Regular, monospace;">Tested-by: Sudhakar =
Kuppusamy &lt;sudhakar@linux.ibm.com&gt;</span><br style=3D"font-family: =
Menlo-Regular, monospace;"><br style=3D"font-family: Menlo-Regular, =
monospace;"><span style=3D"font-family: Menlo-Regular, =
monospace;">Thanks,</span><br style=3D"font-family: Menlo-Regular, =
monospace;"><span style=3D"font-family: Menlo-Regular, =
monospace;">Sudhakar</span><br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On 23 Feb 2026, at 7:14=E2=80=AFPM, Avnish Chouhan =
&lt;avnish@linux.ibm.com&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><div>This patch series adds =
support of NVMeoFC and NVMe Multipath splitter on grub. It consists of =
six<br>patches.<br><br>Patch 1/6 =
(0001-ieee1275-powerpc-implements-fibre-channel-discovery-.patch):<br>grub=
-ofpathname doesn't work with fibre channel because there is =
no<br>function currently implemented for it.<br>This patch enables it by =
prividing a function that looks for the port<br>name, building the =
entire path for OF devices.<br><br>Patch =
2/6(0002-ieee1275-implement-FCP-methods-for-WWPN-and-LUNs.patch):<br>This =
patch enables the fcp-targets and fcp-luns methods which =
are<br>responsible to get WWPNs and LUNs for fibre channel =
devices.<br>Those methods are specially necessary if the boot directory =
and grub<br>installation are in different FCP disks, allowing the =
dev_iterate()<br>to find the WWPNs and LUNs when called by searchfs.uuid =
tool.<br><br>Patch 3/6(0003-change-partition-parser.patch):<br>Usually =
grub will parse the PFW arguments by searching for the first occurence =
of the character ':'.<br>However, we can have this char more than once =
on NQN.<br>This patch changes the logic to find the last occurence of =
this char so we can get the proper values<br>for NVMeoFC<br><br>Patch =
4/6(0004-ieee1275-add-support-for-NVMeoFC.patch):<br>This patch =
implements the functions to scan and discovery of NVMeoFC.<br><br>Patch =
5/6(0005-ieee1275-ofpath-enable-NVMeoF-logical-device-transla.patch):<br>T=
his patch add code to enable the translation of logical devices to the =
of NVMeoFC paths.<br><br>Patch =
6/6(0006-ieee1275-support-added-for-multiple-nvme-bootpaths.patch)<br>This=
 patch sets mupltiple NVMe boot-devices for more robust =
boot.<br>Scenario where NVMe multipaths are available, all the available =
bootpaths (Max 5)<br>will be added as the boot-device.<br><br>Avnish =
Chouhan (5):<br> &nbsp;ieee1275: implement FCP methods for WWPN and =
LUNs<br> &nbsp;ieee1275: change the logic of ieee1275_get_devargs()<br> =
&nbsp;ieee1275: add support for NVMeoFC<br> &nbsp;ieee1275: ofpath =
enable NVMeoF logical device translate<br> &nbsp;ieee1275: support added =
for multiple nvme bootpaths<br><br>Diego Domingos (1):<br> =
&nbsp;ieee1275/powerpc: implements fibre channel discovery for =
ofpathname<br><br> grub-core/disk/ieee1275/ofdisk.c <br> =
grub-core/kern/ieee1275/openfw.c <br> grub-core/osdep/linux/ofpath.c<br> =
grub-core/osdep/unix/platform.c &nbsp;&nbsp;<br> =
include/grub/util/ofpath.h<br> include/grub/util/install.h =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<br> 6 files changed<br><br>-- =
<br>2.50.1 (Apple =
Git-155)<br><br><br>_______________________________________________<br>Gru=
b-devel mailing =
list<br>Grub-devel@gnu.org<br>https://lists.gnu.org/mailman/listinfo/grub-=
devel<br></div></div></blockquote></div><br></body></html>=

--Apple-Mail=_B18F682E-6A0A-4F27-B944-DF048925090C--



--===============4633011138221640269==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4633011138221640269==--


