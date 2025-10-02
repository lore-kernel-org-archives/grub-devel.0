Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50886CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 12:37:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4IVf-0003Zr-Ed; Thu, 02 Oct 2025 08:34:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4IV4-0003Br-C2
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:33:36 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4IUs-0007Ri-Al
 for grub-devel@gnu.org; Thu, 02 Oct 2025 08:33:30 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 592CVCfH024040;
 Thu, 2 Oct 2025 12:33:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=Bl9+e+3uXtCgiWub5
 BS31qUzhL1beL3bHiCzCB+Un+s=; b=PizlVzNilNmRtxRgsLRuVxEcR/B+/NTQC
 8VrYGHBd8v0hwFKireCk6bJbkyRNJhvpT8QbLsTGJomuiAVU/Z+1fYWZxDpR310L
 hpArjS00u9PfxQDDuZ9S/k3AVy27VG+yV71m8+JObPZ6+6QIujgO5uIXJhsZGGBM
 wk/JBbIyYvWFLw+Rqx44nNknI5zCob2BmNSO6PVRyqHBb5Vfzv/rVdrb7AUC2hNx
 lGKZuYxr+JAgo/n788g95XuvO0F8UUmMIPJa7K0x07F3S4uuJP5M4FWIErWmeeMs
 ZGgHmvpNrrjRdzQH/99Hehn+KbjhSbt5d3aP2rCYau7yVUvPoLhlA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7n85bks-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 12:33:14 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5928sUVw007328;
 Thu, 2 Oct 2025 12:33:13 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49eurk5unw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 12:33:13 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592CX9dv55837060
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 12:33:09 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3F52B20043;
 Thu,  2 Oct 2025 12:33:09 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6E0E020040;
 Thu,  2 Oct 2025 12:33:06 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.211.77])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 12:33:06 +0000 (GMT)
To: grub-devel@gnu.org
Subject: [PATCH v14 19/20] docs/grub: Document signing GRUB with an appended
 signature
Date: Thu,  2 Oct 2025 18:01:12 +0530
Message-ID: <20251002123118.29276-20-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20251002123118.29276-1-sudhakar@linux.ibm.com>
References: <20251002123118.29276-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 3shuaUn2bw1utAaDazrrXHqBd4yCt97Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyNSBTYWx0ZWRfX+npy2M/KIG22
 dPuMPFGPFe2PSsyyJFuUxoaHzGG7y0rGhkCAwXz0Ae4X+W3PZk9Ji+0p7LyyytjKG47hw2n7NjL
 jF6g95jjIbQdD3NOXaBJ/z5uTdGVeAPuoHdcf7bdjO/PXoz8qPCxJCmHsTUkYBZJmaqz0n29sBb
 3AWyG7IkH080/qq2dPmiuNTQ8RqRCaR4Ktkf0vnZHYMk5WK6Tt4JXOdr3XRAwVrIF/JE2SHLmv2
 gFa38H6fNFo6LtlRpwbSVimtGcuL15BQ/46alvceGP1uZ/dTMRHA2etmrtpNK1rJ4zpk7e+MkWV
 Q3d5fP+cTNED4uAwO162gs8/cnhe5jBDtywF8CT8EQlTzW/WdOmSna6tyihgT7gGyIZsqAToY1V
 93eTtYjfG7BXbqzi5IL39+tnspxurA==
X-Proofpoint-GUID: 3shuaUn2bw1utAaDazrrXHqBd4yCt97Z
X-Authority-Analysis: v=2.4 cv=T7qBjvKQ c=1 sm=1 tr=0 ts=68de710a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=x6icFKpwvdMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=gvWYe_wRZlCt6X57j9QA:9 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_04,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 clxscore=1015 suspectscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2509150000 definitions=main-2509270025
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
From: Sudhakar Kuppusamy via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmluZyBHUlVCIGZvciBmaXJtd2FyZSB0aGF0IHZlcmlmaWVzIGFuIGFwcGVuZGVkIHNpZ25h
dHVyZSBpcyBhCmJpdCBmaWRkbHkuIEkgZG9uJ3Qgd2FudCBwZW9wbGUgdG8gaGF2ZSB0byBmaWd1
cmUgaXQgb3V0IGZyb20gc2NyYXRjaApzbyBkb2N1bWVudCBpdCBoZXJlLgoKU2lnbmVkLW9mZi1i
eTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IFN1ZGhha2Fy
IEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBD
aG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCA5NCArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5n
ZWQsIDk0IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3Mv
Z3J1Yi50ZXhpCmluZGV4IDM1ODk3NWZjOC4uYjg3YTMyZWE5IDEwMDY0NAotLS0gYS9kb2NzL2dy
dWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtOTYxMSw2ICs5NjExLDEwMCBAQCBpbWFn
ZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290IGFuZCBjYW4gbWFpbnRhaW4gdGhlIHNlY3Vy
ZS1ib290IGNoYWluLiBJdAogd2lsbCBhbHNvIGJlIG5lY2Vzc2FyeSB0byBlbnJvbGwgdGhlIHB1
YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdhcmUKIGtleSBkYXRhYmFzZS4KIAor
QHNlY3Rpb24gU2lnbmluZyBHUlVCIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlCitUaGUgQGZp
bGV7Y29yZS5lbGZ9IGl0c2VsZiBjYW4gYmUgc2lnbmVkIHdpdGggYSBMaW51eCBrZXJuZWwgbW9k
dWxlLXN0eWxlCithcHBlbmRlZCBzaWduYXR1cmUgKEBweHJlZntVc2luZyBhcHBlbmRlZCBzaWdu
YXR1cmVzfSkuCitUbyBzdXBwb3J0IElFRUUxMjc1IHBsYXRmb3JtcyB3aGVyZSB0aGUgYm9vdCBp
bWFnZSBpcyBvZnRlbiBsb2FkZWQgZGlyZWN0bHkKK2Zyb20gYSBkaXNrIHBhcnRpdGlvbiByYXRo
ZXIgdGhhbiBmcm9tIGEgZmlsZSBzeXN0ZW0sIHRoZSBAZmlsZXtjb3JlLmVsZn0KK2NhbiBzcGVj
aWZ5IHRoZSBzaXplIGFuZCBsb2NhdGlvbiBvZiB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlIHdpdGgg
YW4gRUxGCitOb3RlIGFkZGVkIGJ5IEBjb21tYW5ke2dydWItaW5zdGFsbH0gb3IgQGNvbW1hbmR7
Z3J1Yi1ta2ltYWdlfS4KK0FuIGltYWdlIGNhbiBiZSBzaWduZWQgdGhpcyB3YXkgdXNpbmcgdGhl
IEBjb21tYW5ke3NpZ24tZmlsZX0gY29tbWFuZCBmcm9tCit0aGUgTGludXgga2VybmVsOgorCitA
aXRlbWl6ZQorQGl0ZW0gU2lnbmluZyBhIEdSVUIgaW1hZ2UgdXNpbmcgYSBzaW5nbGUgc2lnbmVy
IGtleS4gVGhlIGdydWIua2V5IGlzIHlvdXIKK3ByaXZhdGUga2V5IHVzZWQgZm9yIEdSVUIgc2ln
bmluZywgZ3J1Yi5kZXIgaXMgYSBjb3JyZXNwb25kaW5nIHB1YmxpYyBrZXkKKyhjZXJ0aWZpY2F0
ZSkgdXNlZCBmb3IgR1JVQiBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLCBhbmQgdGhlIGtlcm5lbC5k
ZXIgaXMKK3lvdXIgcHVibGljIGtleSAoY2VydGlmaWNhdGUpIHVzZWQgZm9yIGtlcm5lbCBzaWdu
YXR1cmUgdmVyaWZpY2F0aW9uLgorQGV4YW1wbGUKK0Bncm91cAorIyBEZXRlcm1pbmUgdGhlIHNp
emUgb2YgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZS4gSXQgZGVwZW5kcyBvbiB0aGUKKyMgc2lnbmlu
ZyBrZXkgYW5kIHRoZSBoYXNoIGFsZ29yaXRobS4KKyMKKyMgU2lnbmluZyB0aGUgL2Rldi9udWxs
IHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlLgorCitzaWduLWZpbGUgU0hBMjU2IGdydWIua2V5
IGdydWIuZGVyIC9kZXYvbnVsbCAuL2VtcHR5LnNpZworCisjIEJ1aWxkIGEgR1JVQiBpbWFnZSBm
b3IgdGhlIHNpZ25hdHVyZS4KKworZ3J1Yi1ta2ltYWdlIC1PIHBvd2VycGMtaWVlZTEyNzUgLW8g
Y29yZS5lbGYudW5zaWduZWQgLXgga2VybmVsLmRlciBcCisgIC1wIC9ncnViIC0tYXBwZW5kZWQt
c2lnbmF0dXJlLXNpemUgJChzdGF0IC1jICclcycgLi9lbXB0eS5zaWcpIFwKKyAgLS1tb2R1bGVz
PSJhcHBlbmRlZHNpZyAuLi4iIC4uLgorCisjIFJlbW92ZSB0aGUgZW1wdHkgZmlsZS4KKworcm0g
Li9lbXB0eS5zaWcKKworIyBTaWduaW5nIGEgR1JVQiBpbWFnZSB3aXRoIGFuIGFwcGVuZGVkIHNp
Z25hdHVyZS4KKworc2lnbi1maWxlIFNIQTI1NiBncnViLmtleSBncnViLmRlciBjb3JlLmVsZi51
bnNpZ25lZCBjb3JlLmVsZi5zaWduZWQKKworQGVuZCBncm91cAorQGVuZCBleGFtcGxlCitAaXRl
bSBTaWduaW5nIGEgR1JVQiBpbWFnZSB1c2luZyBtb3JlIHRoYW4gb25lIHNpZ25lciBrZXkuIFRo
ZSBncnViMS5rZXkgYW5kCitncnViMi5rZXkgYXJlIHByaXZhdGUga2V5cyB1c2VkIGZvciBHUlVC
IHNpZ25pbmcsIGdydWIxLmRlciBhbmQgZ3J1YjIuZGVyCithcmUgY29ycmVzcG9uZGluZyBwdWJs
aWMga2V5cyAoY2VydGlmaWNhdGVzKSB1c2VkIGZvciBHUlVCIHNpZ25hdHVyZSB2ZXJpZmljYXRp
b24uCitUaGUga2VybmVsMS5kZXIgYW5kIGtlcm5lbDIuZGVyIGFyZSB5b3VyIHB1YmxpYyBrZXlz
IChjZXJ0aWZpY2F0ZXMpIHVzZWQgZm9yCitrZXJuZWwgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbi4K
K0BleGFtcGxlCitAZ3JvdXAKKyMgR2VuZXJhdGUgYSByYXcgc2lnbmF0dXJlIGZvciAvZGV2L251
bGwgc2lnbmluZyB1c2luZyBPcGVuU1NMLgorCitvcGVuc3NsIGNtcyAtc2lnbiAtYmluYXJ5IC1u
b2NlcnRzIC1pbiAvZGV2L251bGwgLXNpZ25lciBcCisgIGdydWIxLmRlciAtaW5rZXkgZ3J1YjEu
a2V5IC1zaWduZXIgZ3J1YjIuZGVyIC1pbmtleSBncnViMi5rZXkgXAorICAtb3V0IC4vZW1wdHku
cDdzIC1vdXRmb3JtIERFUiAtbm9hdHRyIC1tZCBzaGEyNTYKKworIyBTaWduaW5nIHRoZSAvZGV2
L251bGwgd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUuCisKK3NpZ24tZmlsZSAtcyAuL2VtcHR5
LnA3cyBzaGEyNTYgL2Rldi9udWxsIC9kZXYvbnVsbCAuL2VtcHR5LnNpZworCisjIEJ1aWxkIGEg
R1JVQiBpbWFnZSBmb3IgdGhlIHNpZ25hdHVyZS4KKworZ3J1Yi1ta2ltYWdlIC1PIHBvd2VycGMt
aWVlZTEyNzUgLW8gY29yZS5lbGYudW5zaWduZWQgLXgga2VybmVsMS5kZXIgXAorICBrZXJuZWwy
LmRlciAtcCAvZ3J1YiAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplICQoc3RhdCAtYyAnJXMnIC4v
ZW1wdHkuc2lnKSBcCisgIC0tbW9kdWxlcz0iYXBwZW5kZWRzaWcgLi4uIiAuLi4KKworIyBSZW1v
dmUgdGhlIGVtcHR5IGZpbGVzLgorCitybSAuL2VtcHR5LnNpZyAuL2VtcHR5LnA3cworCisjIEdl
bmVyYXRlIGEgcmF3IHNpZ25hdHVyZSBmb3IgR1JVQiBpbWFnZSBzaWduaW5nIHVzaW5nIE9wZW5T
U0wuCisKK29wZW5zc2wgY21zIC1zaWduIC1iaW5hcnkgLW5vY2VydHMgLWluIGNvcmUuZWxmLnVu
c2lnbmVkIC1zaWduZXIgXAorICBncnViMS5kZXIgLWlua2V5IGdydWIxLmtleSAtc2lnbmVyIGdy
dWIyLmRlciAtaW5rZXkgZ3J1YjIua2V5IFwKKyAgLW91dCBjb3JlLnA3cyAtb3V0Zm9ybSBERVIg
LW5vYXR0ciAtbWQgc2hhMjU2CisKKyMgU2lnbmluZyBhIEdSVUIgaW1hZ2Ugd2l0aCBhbiBhcHBl
bmRlZCBzaWduYXR1cmUuCisKK3NpZ24tZmlsZSAtcyBjb3JlLnA3cyBzaGEyNTYgL2Rldi9udWxs
IGNvcmUuZWxmLnVuc2lnbmVkIGNvcmUuZWxmLnNpZ25lZAorCitAZW5kIGdyb3VwCitAZW5kIGV4
YW1wbGUKK0BpdGVtIERvbid0IGZvcmdldCB0byBpbnN0YWxsIHRoZSBzaWduZWQgaW1hZ2UgYXMg
cmVxdWlyZWQKKyhlLmcuIG9uIHBvd2VycGMtaWVlZTEyNzUsIHRvIHRoZSBQUmVQIHBhcnRpdGlv
bikuCitAZXhhbXBsZQorQGdyb3VwCisjIEluc3RhbGwgc2lnbmVkIEdSVUIgaW1hZ2UgdG8gdGhl
IFBSZVAgcGFydGl0aW9uIG9uIHBvd2VycGMtaWVlZTEyNzUKKworZGQgaWY9Y29yZS5lbGYuc2ln
bmVkIG9mPS9kZXYvc2RhMQorCitAZW5kIGdyb3VwCitAZW5kIGV4YW1wbGUKK0BlbmQgaXRlbWl6
ZQorCitBcyB3aXRoIFVFRkkgc2VjdXJlIGJvb3QsIGl0IGlzIG5lY2Vzc2FyeSB0byBidWlsZC1p
biB0aGUgcmVxdWlyZWQgbW9kdWxlcywKK29yIHNpZ24gdGhlbSBpZiB0aGV5IGFyZSBub3QgcGFy
dCBvZiB0aGUgR1JVQiBpbWFnZS4KKwogQG5vZGUgUGxhdGZvcm0gbGltaXRhdGlvbnMKIEBjaGFw
dGVyIFBsYXRmb3JtIGxpbWl0YXRpb25zCiAKLS0gCjIuNTAuMSAoQXBwbGUgR2l0LTE1NSkKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
