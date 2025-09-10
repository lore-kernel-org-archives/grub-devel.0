Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5A1DCA0FED
	for <grub-devel@archiver.kernel.org>; Wed, 10 Sep 2025 13:02:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uwKSH-0002QL-Fq; Wed, 10 Sep 2025 09:01:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1uwKSD-0002OS-V7
 for grub-devel@gnu.org; Wed, 10 Sep 2025 09:01:42 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1uwKRx-0001X1-Pu
 for grub-devel@gnu.org; Wed, 10 Sep 2025 09:01:34 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58A52al7012585;
 Wed, 10 Sep 2025 13:01:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=gWg89Jr0b5v4avZYwXKov/UEs9OZDywWkKxezvT7o
 74=; b=bokTyFBpM1TfSGh3ZJzfjJ9voY2FWfUsHdpLXyl0rUBQ+0tfGnUe624g9
 nd++89jprJFIeadG1VkNgo778M2SvG9TWGzzLqqR8CM7jV7Nh8dA0UdSYX5dF2t+
 U32+VcELrBxBoUj1+8mjT5R1L655aAnI/d/LLEcfR56BfztIpd+KR1O5BV2s451X
 LJgBcJIZiWXO93v6ub6zdwvhnA0sYoZKGZq+lGLbLMDLSrbLQ2BQLsll9DLXBxi4
 HsR9nxhceF4LOTxahUfI3gJb/l2Okrd2F4tTuVTo7GkQgthxXqtiOzMMygSovGrB
 FTrnFs0lDxjLXY4IdfDOchuSYWV3w==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490ukek7ra-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 10 Sep 2025 13:01:20 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58ACrYFM006511;
 Wed, 10 Sep 2025 13:01:19 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490ukek7r7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 10 Sep 2025 13:01:19 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58A9vdRA010671;
 Wed, 10 Sep 2025 13:01:19 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4910sn0g9y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 10 Sep 2025 13:01:19 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58AD1FsL55378222
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 10 Sep 2025 13:01:15 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3FCEA20040;
 Wed, 10 Sep 2025 13:01:15 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A8A3120049;
 Wed, 10 Sep 2025 13:01:12 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com.com (unknown
 [9.124.223.166])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 10 Sep 2025 13:01:12 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, sudhakar@linux.ibm.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: [PATCH] tests: Extend pbkdf2_test to cover HMAC-SHA{256, 512}
Date: Wed, 10 Sep 2025 18:31:11 +0530
Message-ID: <20250910130111.257118-1-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDE5NSBTYWx0ZWRfXxCqZr7UWQByi
 3WXkWTr9orV47TsadaC8GO9NiCKhPgqXdqf0iWP1qc9Nsau5GtgfZNsHBMSQgNcsgqT7eEIgAEL
 FiQL9eCJpWe0SameTVuP1ILi27rrra1gAv1u4puB5+iXHYKElVj2IPgraat2ScS5phz+LApY5mO
 UwPPhl3rHrAhCwQCP/g1pEhzTDMUBFgUJINDzRT652JJNTRitQ7FTzvbV7eLmRnOSqFa4x3j29M
 a5Pmvk+Fhe3Im2bCXs7MrIDc7ytX7EClrxhFhOqtiAxUbLRQNkyPn90Csphah3PdsOFJlKo3Wer
 HEZzTyDVwwMSuY7S/omjpHt0mikct0ev8NT3OXCbNJn44QuReCrku0URirt54t5WOuXrS32jCUo
 pjUEk7bR
X-Proofpoint-ORIG-GUID: 0LVWBLzcB14Z_9eNvnB3MSI5hiKTrlst
X-Proofpoint-GUID: -wa6tkIVFtRcmKQ0oSessrSyHYr54MOI
X-Authority-Analysis: v=2.4 cv=StCQ6OO0 c=1 sm=1 tr=0 ts=68c176a0 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=AAzvdZdrdTAFcsdzwCAA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-10_01,2025-09-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060195
Received-SPF: pass client-ip=148.163.158.5; envelope-from=ssrish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SE1BQy1TSEExIGlzIHRoZSBvbmx5IEhNQUMgdmFyaWFudCB0ZXN0ZWQgaW4gdGhlIGV4aXN0aW5n
IHZlY3RvcnMuCkFkZCB2ZWN0b3JzIHRvIHRlc3QgSE1BQy1TSEF7MjU2LCA1MTJ9IGFzIHdlbGwu
CgpTaWduZWQtb2ZmLWJ5OiBTcmlzaCBTcmluaXZhc2FuIDxzc3Jpc2hAbGludXguaWJtLmNvbT4K
LS0tCiBncnViLWNvcmUvdGVzdHMvcGJrZGYyX3Rlc3QuYyB8IDg5ICsrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgODggaW5zZXJ0aW9ucygrKSwgMSBk
ZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXN0cy9wYmtkZjJfdGVzdC5jIGIv
Z3J1Yi1jb3JlL3Rlc3RzL3Bia2RmMl90ZXN0LmMKaW5kZXggNGVlYjhiODlmLi5iYTczNWQ0ZWMg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS90ZXN0cy9wYmtkZjJfdGVzdC5jCisrKyBiL2dydWItY29y
ZS90ZXN0cy9wYmtkZjJfdGVzdC5jCkBAIC0zMSw2ICszMSw3IEBAIHN0YXRpYyBzdHJ1Y3QKICAg
Z3J1Yl9zaXplX3QgU2xlbjsKICAgdW5zaWduZWQgaW50IGM7CiAgIGdydWJfc2l6ZV90IGRrTGVu
OworICBjb25zdCBnY3J5X21kX3NwZWNfdCAqSE1BQ192YXJpYW50OwogICBjb25zdCBjaGFyICpE
SzsKIH0gdmVjdG9yc1tdID0gewogICAvKiBSRkM2MDcwLiAqLwpAQCAtMzgsNiArMzksNyBAQCBz
dGF0aWMgc3RydWN0CiAgICAgInBhc3N3b3JkIiwgOCwKICAgICAic2FsdCIsIDQsCiAgICAgMSwg
MjAsCisgICAgR1JVQl9NRF9TSEExLAogICAgICJceDBjXHg2MFx4YzhceDBmXHg5Nlx4MWZceDBl
XHg3MVx4ZjNceGE5XHhiNVx4MjRceGFmXHg2MFx4MTIiCiAgICAgIlx4MDZceDJmXHhlMFx4Mzdc
eGE2IgogICB9LApAQCAtNDUsNiArNDcsNyBAQCBzdGF0aWMgc3RydWN0CiAgICAgInBhc3N3b3Jk
IiwgOCwKICAgICAic2FsdCIsIDQsCiAgICAgMiwgMjAsCisgICAgR1JVQl9NRF9TSEExLAogICAg
ICJceGVhXHg2Y1x4MDFceDRkXHhjN1x4MmRceDZmXHg4YyIKICAgICAiXHhjZFx4MWVceGQ5XHgy
YVx4Y2VceDFkXHg0MVx4ZjAiCiAgICAgIlx4ZDhceGRlXHg4OVx4NTciCkBAIC01Myw2ICs1Niw3
IEBAIHN0YXRpYyBzdHJ1Y3QKICAgICAicGFzc3dvcmQiLCA4LAogICAgICJzYWx0IiwgNCwKICAg
ICA0MDk2LCAyMCwKKyAgICBHUlVCX01EX1NIQTEsCiAgICAgIlx4NGJceDAwXHg3OVx4MDFceGI3
XHg2NVx4NDhceDlhXHhiZVx4YWRceDQ5XHhkOVx4MjZceGY3IgogICAgICJceDIxXHhkMFx4NjVc
eGE0XHgyOVx4YzEiCiAgIH0sCkBAIC02MCw2ICs2NCw3IEBAIHN0YXRpYyBzdHJ1Y3QKICAgICAi
cGFzc3dvcmRQQVNTV09SRHBhc3N3b3JkIiwgMjQsCiAgICAgInNhbHRTQUxUc2FsdFNBTFRzYWx0
U0FMVHNhbHRTQUxUc2FsdCIsIDM2LAogICAgIDQwOTYsIDI1LAorICAgIEdSVUJfTURfU0hBMSwK
ICAgICAiXHgzZFx4MmVceGVjXHg0Zlx4ZTRceDFjXHg4NFx4OWJceDgwXHhjOFx4ZDhceDM2XHg2
Mlx4YzAiCiAgICAgIlx4ZTRceDRhXHg4Ylx4MjlceDFhXHg5Nlx4NGNceGYyXHhmMFx4NzBceDM4
IgogICB9LApAQCAtNjcsNyArNzIsODkgQEAgc3RhdGljIHN0cnVjdAogICAgICJwYXNzXDB3b3Jk
IiwgOSwKICAgICAic2FcMGx0IiwgNSwKICAgICA0MDk2LCAxNiwKKyAgICBHUlVCX01EX1NIQTEs
CiAgICAgIlx4NTZceGZhXHg2YVx4YTdceDU1XHg0OFx4MDlceDlkXHhjY1x4MzdceGQ3XHhmMFx4
MzRceDI1XHhlMFx4YzMiCisgIH0sCisgIC8qIFJlLXVzaW5nIHRoZSBhYm92ZSB2ZWN0b3JzIGZv
ciBITUFDLVNIQXsyNTYsNTEyfSAqLworICB7CisgICAgInBhc3N3b3JkIiwgOCwKKyAgICAic2Fs
dCIsIDQsCisgICAgMSwgMjAsCisgICAgR1JVQl9NRF9TSEEyNTYsCisgICAgIlx4MTJceDBmXHhi
Nlx4Y2ZceGZjXHhmOFx4YjNceDJjXHg0M1x4ZTdceDIyXHg1Mlx4NTZceGM0XHhmOCIKKyAgICAi
XHgzN1x4YThceDY1XHg0OFx4YzkiCisgIH0sCisgIHsKKyAgICAicGFzc3dvcmQiLCA4LAorICAg
ICJzYWx0IiwgNCwKKyAgICAyLCAyMCwKKyAgICBHUlVCX01EX1NIQTI1NiwKKyAgICAiXHhhZVx4
NGRceDBjXHg5NVx4YWZceDZiXHg0Nlx4ZDMiCisgICAgIlx4MmRceDBhXHhkZlx4ZjlceDI4XHhm
MFx4NmRceGQwIgorICAgICJceDJhXHgzMFx4M2ZceDhlIgorICB9LAorICB7CisgICAgInBhc3N3
b3JkIiwgOCwKKyAgICAic2FsdCIsIDQsCisgICAgNDA5NiwgMjAsCisgICAgR1JVQl9NRF9TSEEy
NTYsCisgICAgIlx4YzVceGU0XHg3OFx4ZDVceDkyXHg4OFx4YzhceDQxXHhhYVx4NTNceDBkXHhi
Nlx4ODRceDVjIgorICAgICJceDRjXHg4ZFx4OTZceDI4XHg5M1x4YTAiCisgIH0sCisgIHsKKyAg
ICAicGFzc3dvcmRQQVNTV09SRHBhc3N3b3JkIiwgMjQsCisgICAgInNhbHRTQUxUc2FsdFNBTFRz
YWx0U0FMVHNhbHRTQUxUc2FsdCIsIDM2LAorICAgIDQwOTYsIDI1LAorICAgIEdSVUJfTURfU0hB
MjU2LAorICAgICJceDM0XHg4Y1x4ODlceGRiXHhjYlx4ZDNceDJiXHgyZlx4MzJceGQ4XHgxNFx4
YjhceDExXHg2ZSIKKyAgICAiXHg4NFx4Y2ZceDJiXHgxN1x4MzRceDdlXHhiY1x4MThceDAwXHgx
OFx4MWMiCisgIH0sCisgIHsKKyAgICAicGFzc1wwd29yZCIsIDksCisgICAgInNhXDBsdCIsIDUs
CisgICAgNDA5NiwgMTYsCisgICAgR1JVQl9NRF9TSEEyNTYsCisgICAgIlx4ODlceGI2XHg5ZFx4
MDVceDE2XHhmOFx4MjlceDg5XHgzY1x4NjlceDYyXHgyNlx4NjVceDBhXHg4Nlx4ODciCisgIH0s
CisgIHsKKyAgICAicGFzc3dvcmQiLCA4LAorICAgICJzYWx0IiwgNCwKKyAgICAxLCAyMCwKKyAg
ICBHUlVCX01EX1NIQTUxMiwKKyAgICAiXHg4Nlx4N2ZceDcwXHhjZlx4MWFceGRlXHgwMlx4Y2Zc
eGYzXHg3NVx4MjVceDk5XHhhM1x4YTVceDNkIgorICAgICJceGM0XHhhZlx4MzRceGM3XHhhNiIK
KyAgfSwKKyAgeworICAgICJwYXNzd29yZCIsIDgsCisgICAgInNhbHQiLCA0LAorICAgIDIsIDIw
LAorICAgIEdSVUJfTURfU0hBNTEyLAorICAgICJceGUxXHhkOVx4YzFceDZhXHhhNlx4ODFceDcw
XHg4YSIKKyAgICAiXHg0NVx4ZjVceGM3XHhjNFx4ZTJceDE1XHhjZVx4YjYiCisgICAgIlx4NmVc
eDAxXHgxYVx4MmUiCisgIH0sCisgIHsKKyAgICAicGFzc3dvcmQiLCA4LAorICAgICJzYWx0Iiwg
NCwKKyAgICA0MDk2LCAyMCwKKyAgICBHUlVCX01EX1NIQTUxMiwKKyAgICAiXHhkMVx4OTdceGIx
XHhiM1x4M2RceGIwXHgxNFx4M2VceDAxXHg4Ylx4MTJceGYzXHhkMVx4ZDEiCisgICAgIlx4NDdc
eDllXHg2Y1x4ZGVceGJkXHhjYyIKKyAgfSwKKyAgeworICAgICJwYXNzd29yZFBBU1NXT1JEcGFz
c3dvcmQiLCAyNCwKKyAgICAic2FsdFNBTFRzYWx0U0FMVHNhbHRTQUxUc2FsdFNBTFRzYWx0Iiwg
MzYsCisgICAgNDA5NiwgMjUsCisgICAgR1JVQl9NRF9TSEE1MTIsCisgICAgIlx4OGNceDA1XHgx
MVx4ZjRceGM2XHhlNVx4OTdceGM2XHhhY1x4NjNceDE1XHhkOFx4ZjBceDM2IgorICAgICJceDJl
XHgyMlx4NWZceDNjXHg1MFx4MTRceDk1XHhiYVx4MjNceGI4XHg2OCIKKyAgfSwKKyAgeworICAg
ICJwYXNzXDB3b3JkIiwgOSwKKyAgICAic2FcMGx0IiwgNSwKKyAgICA0MDk2LCAxNiwKKyAgICBH
UlVCX01EX1NIQTUxMiwKKyAgICAiXHg5ZFx4OWVceDljXHg0Y1x4ZDJceDFmXHhlNFx4YmVceDI0
XHhkNVx4YjhceDI0XHg0Y1x4NzVceDk2XHg2NSIKICAgfQogfTsKIApAQCAtODAsNyArMTY3LDcg
QEAgcGJrZGYyX3Rlc3QgKHZvaWQpCiAgICAgewogICAgICAgZ2NyeV9lcnJfY29kZV90IGVycjsK
ICAgICAgIGdydWJfdWludDhfdCBES1szMl07Ci0gICAgICBlcnIgPSBncnViX2NyeXB0b19wYmtk
ZjIgKEdSVUJfTURfU0hBMSwKKyAgICAgIGVyciA9IGdydWJfY3J5cHRvX3Bia2RmMiAodmVjdG9y
c1tpXS5ITUFDX3ZhcmlhbnQsCiAJCQkJKGNvbnN0IGdydWJfdWludDhfdCAqKSB2ZWN0b3JzW2ld
LlAsCiAJCQkJdmVjdG9yc1tpXS5QbGVuLAogCQkJCShjb25zdCBncnViX3VpbnQ4X3QgKikgdmVj
dG9yc1tpXS5TLAotLSAKMi40OC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
