Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D5A2FCAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 16:53:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4MWB-0005Cd-0U; Thu, 02 Oct 2025 12:50:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4MW3-000502-BQ
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:50:53 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4MVR-0004ym-1m
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:50:48 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 592B17nI003678;
 Thu, 2 Oct 2025 16:49:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=fJ8+2Op6F2i91wufb
 ZKC+MVqoLvprF+dCIVMNasxsxI=; b=nOsyYxuYik2mUy0upGh2t87+uT4cnJp6W
 wgGmBpVWn3SRdVFqilhUbv0THHuwnzjjscXZz98e5X+oNkpHgmK21z+rX6SXcPEH
 +Mh0SyUa8Tz6UygwsFPoDaR9+QIScMx1keQmtpyAzGqtniMJ4Vzr8JtQvL3ANwa3
 bs8us5jDHPeqxAVk3ZgQDYWePsZ7vvg23WTQQCkf1nbKjj6BEVIJt6DxyLvzj8Pe
 rMuOaHTdHDhcga2BgemMZckHhd0AlDH2FWdqE7FVoZrDwyJRbZcWAEqOOkcTviRz
 AcA8b9uI8ohf11jrrkAtETSXqr3Pse9LXwMs8k3ydBRScPgR+UHwg==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7n86mwu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 16:49:59 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 592EVnC4001543;
 Thu, 2 Oct 2025 16:49:58 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 49evfjemq5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 16:49:58 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592Gns0J31457714
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 16:49:54 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A54CD20043;
 Thu,  2 Oct 2025 16:49:54 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0E94F20040;
 Thu,  2 Oct 2025 16:49:52 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.211.77])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 16:49:51 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v15 14/20] appended signatures: Using db and dbx lists for
 signature verification
Date: Thu,  2 Oct 2025 22:15:27 +0530
Message-ID: <20251002164535.65728-15-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20251002164535.65728-1-sudhakar@linux.ibm.com>
References: <20251002164535.65728-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: vU7dqTo6ZMm8HtR6sB1pAwuM0p9vmWpV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyNSBTYWx0ZWRfX/P8uAoybsaqZ
 b9AQV/kQuxNoIW+tE6OYwVbqrFFK+t7Ihe3UqutKDsS5n5JHwE9saFc/TMuC7C0adQ6FF3H/SYs
 Bqo0GUXqkofdMmJyE7jXLwBJzb1U8cLB5w05b2wXsvpAZ/ljrS5hi6tbWYq6XNydUBbtzSHPklc
 kGMjTF9lkCrcWcazjEk9AH/9MnJC+AmGcX0CCxTti1IajYEL+2AVcD2bSFNIPsGft5UehrFgajR
 gMhKzBtjp0ukAABrAsW5v2cxQsiTnZUB75thzkH8ahFC3mhzUC7EnuSG+1Mes4BvhClVR5OriC7
 afb3Xb1wwTl558cgENmLBIqQuGL2E9xapUYH77my059p01VkyYpMLR/w2znOhJWpfSlm5hhiJRD
 2/JrLgpPtEzkRxRGQpIYgjv/PEA10A==
X-Proofpoint-GUID: vU7dqTo6ZMm8HtR6sB1pAwuM0p9vmWpV
X-Authority-Analysis: v=2.4 cv=T7qBjvKQ c=1 sm=1 tr=0 ts=68dead37 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=x6icFKpwvdMA:10 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=gvWYe_wRZlCt6X57j9QA:9
 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_06,2025-10-02_03,2025-03-28_01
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmF0dXJlIHZlcmlmaWNhdGlvbjogdmVyaWZ5IHRoZSBrZXJuZWwgYWdhaW5zdCBsaXN0cyBv
ZiBoYXNoZXMgdGhhdCBhcmUKZWl0aGVyIGluIGRieCBvciBkYiBsaXN0LiBJZiBpdCBpcyBub3Qg
aW4gdGhlIGRieCBsaXN0IHRoZW4gdGhlIHRydXN0ZWQga2V5cwpmcm9tIHRoZSBkYiBsaXN0IGFy
ZSB1c2VkIHRvIHZlcmlmeSB0aGUgc2lnbmF0dXJlLgoKU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogQXZuaXNoIENo
b3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRz
aWcvYXBwZW5kZWRzaWcuYyB8IDk0ICsrKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdl
ZCwgOTMgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKaW5kZXggYmZhNWYzMzJlLi5iNGI5ZTRjZDMgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCisr
KyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCkBAIC01MjEs
NiArNTIxLDgzIEBAIGV4dHJhY3RfYXBwZW5kZWRfc2lnbmF0dXJlIChjb25zdCBncnViX3VpbnQ4
X3QgKmJ1ZiwgZ3J1Yl9zaXplX3QgYnVmc2l6ZSwKICAgcmV0dXJuIGdydWJfcGtjczdfZGF0YV9w
YXJzZSAoc2lnbmVkX2RhdGEsIGFwcGVuZGVkc2lnX3BrY3M3X3NpemUsICZzaWctPnBrY3M3KTsK
IH0KIAorc3RhdGljIGdydWJfZXJyX3QKK2dldF9iaW5hcnlfaGFzaCAoY29uc3QgZ3J1Yl9zaXpl
X3QgYmluYXJ5X2hhc2hfc2l6ZSwgY29uc3QgZ3J1Yl91aW50OF90ICpkYXRhLAorICAgICAgICAg
ICAgICAgICBjb25zdCBncnViX3NpemVfdCBkYXRhX3NpemUsIGdydWJfdWludDhfdCAqaGFzaCwg
Z3J1Yl9zaXplX3QgKmhhc2hfc2l6ZSkKK3sKKyAgZ3J1Yl9wYWNrZWRfZ3VpZF90IGd1aWQgPSB7
IDAgfTsKKworICAvKiBzdXBwb3J0IFNIQTI1NiwgU0hBMzg0IGFuZCBTSEE1MTIgZm9yIGJpbmFy
eSBoYXNoICovCisgIGlmIChiaW5hcnlfaGFzaF9zaXplID09IFNIQTI1Nl9IQVNIX1NJWkUpCisg
ICAgZ3J1Yl9tZW1jcHkgKCZndWlkLCAmR1JVQl9QS1NfQ0VSVF9TSEEyNTZfR1VJRCwgR1JVQl9Q
QUNLRURfR1VJRF9TSVpFKTsKKyAgZWxzZSBpZiAoYmluYXJ5X2hhc2hfc2l6ZSA9PSBTSEEzODRf
SEFTSF9TSVpFKQorICAgIGdydWJfbWVtY3B5ICgmZ3VpZCwgJkdSVUJfUEtTX0NFUlRfU0hBMzg0
X0dVSUQsIEdSVUJfUEFDS0VEX0dVSURfU0laRSk7CisgIGVsc2UgaWYgKGJpbmFyeV9oYXNoX3Np
emUgPT0gU0hBNTEyX0hBU0hfU0laRSkKKyAgICBncnViX21lbWNweSAoJmd1aWQsICZHUlVCX1BL
U19DRVJUX1NIQTUxMl9HVUlELCBHUlVCX1BBQ0tFRF9HVUlEX1NJWkUpOworICBlbHNlCisgICAg
eworICAgICAgZ3J1Yl9kcHJpbnRmICgiYXBwZW5kZWRzaWciLCAidW5zdXBwb3J0ZWQgaGFzaCB0
eXBlICglIiBQUkl1R1JVQl9TSVpFICIpIGFuZCAiCisgICAgICAgICAgICAgICAgICAgICJza2lw
cGVkXG4iLCBiaW5hcnlfaGFzaF9zaXplKTsKKyAgICAgIHJldHVybiBHUlVCX0VSUl9VTktOT1dO
X0NPTU1BTkQ7CisgICAgfQorCisgIHJldHVybiBnZXRfaGFzaCAoJmd1aWQsIGRhdGEsIGRhdGFf
c2l6ZSwgaGFzaCwgaGFzaF9zaXplKTsKK30KKworLyoKKyAqIFZlcmlmeSBiaW5hcnkgaGFzaCBh
Z2FpbnN0IHRoZSBkYiBhbmQgZGJ4IGxpc3QuCisgKiBUaGUgZm9sbG93aW5nIGVycm9ycyBjYW4g
b2NjdXI6CisgKiAgLSBHUlVCX0VSUl9CQURfU0lHTkFUVVJFOiBpbmRpY2F0ZXMgdGhhdCB0aGUg
aGFzaCBpcyBpbiBkYnggbGlzdC4KKyAqICAtIEdSVUJfRVJSX0VPRjogdGhlIGhhc2ggY291bGQg
bm90IGJlIGZvdW5kIGluIHRoZSBkYiBhbmQgZGJ4IGxpc3QuCisgKiAgLSBHUlVCX0VSUl9OT05F
OiB0aGUgaGFzaCBpcyBmb3VuZCBpbiBkYiBsaXN0LgorICovCitzdGF0aWMgZ3J1Yl9lcnJfdAor
dmVyaWZ5X2JpbmFyeV9oYXNoIChjb25zdCBncnViX3VpbnQ4X3QgKmRhdGEsIGNvbnN0IGdydWJf
c2l6ZV90IGRhdGFfc2l6ZSkKK3sKKyAgZ3J1Yl9lcnJfdCByYyA9IEdSVUJfRVJSX05PTkU7Cisg
IGdydWJfdWludDMyX3QgaTsKKyAgZ3J1Yl9zaXplX3QgaGFzaF9zaXplID0gMDsKKyAgZ3J1Yl91
aW50OF90IGhhc2hbR1JVQl9NQVhfSEFTSF9MRU5dID0geyAwIH07CisKKyAgZm9yIChpID0gMDsg
aSA8IGRieC5oYXNoX2VudHJpZXM7IGkrKykKKyAgICB7CisgICAgICBpZiAoZGJ4Lmhhc2hlc1tp
XSA9PSBOVUxMKQorICAgICAgICBjb250aW51ZTsKKworICAgICAgcmMgPSBnZXRfYmluYXJ5X2hh
c2ggKGRieC5oYXNoX3NpemVzW2ldLCBkYXRhLCBkYXRhX3NpemUsIGhhc2gsICZoYXNoX3NpemUp
OworICAgICAgaWYgKHJjICE9IEdSVUJfRVJSX05PTkUpCisgICAgICAgIGNvbnRpbnVlOworCisg
ICAgICBpZiAoaGFzaF9zaXplID09IGRieC5oYXNoX3NpemVzW2ldICYmCisgICAgICAgICAgZ3J1
Yl9tZW1jbXAgKGRieC5oYXNoZXNbaV0sIGhhc2gsIGhhc2hfc2l6ZSkgPT0gMCkKKyAgICAgICAg
eworICAgICAgICAgIGdydWJfZHByaW50ZiAoImFwcGVuZGVkc2lnIiwgInRoZSBoYXNoICglMDJ4
JTAyeCUwMnglMDJ4KSBpcyBwcmVzZW50IGluIHRoZSBkYnggbGlzdFxuIiwKKyAgICAgICAgICAg
ICAgICAgICAgICAgIGhhc2hbMF0sIGhhc2hbMV0sIGhhc2hbMl0sIGhhc2hbM10pOworICAgICAg
ICAgIHJldHVybiBHUlVCX0VSUl9CQURfU0lHTkFUVVJFOworICAgICAgICB9CisgICAgfQorCisg
IGZvciAoaSA9IDA7IGkgPCBkYi5oYXNoX2VudHJpZXM7IGkrKykKKyAgICB7CisgICAgICBpZiAo
ZGIuaGFzaGVzW2ldID09IE5VTEwpCisgICAgICAgIGNvbnRpbnVlOworCisgICAgICByYyA9IGdl
dF9iaW5hcnlfaGFzaCAoZGIuaGFzaF9zaXplc1tpXSwgZGF0YSwgZGF0YV9zaXplLCBoYXNoLCAm
aGFzaF9zaXplKTsKKyAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQorICAgICAgICBjb250
aW51ZTsKKworICAgICAgaWYgKGhhc2hfc2l6ZSA9PSBkYi5oYXNoX3NpemVzW2ldICYmCisgICAg
ICAgICAgZ3J1Yl9tZW1jbXAgKGRiLmhhc2hlc1tpXSwgaGFzaCwgaGFzaF9zaXplKSA9PSAwKQor
ICAgICAgICB7CisgICAgICAgICAgZ3J1Yl9kcHJpbnRmICgiYXBwZW5kZWRzaWciLCAidmVyaWZp
ZWQgd2l0aCBhIHRydXN0ZWQgaGFzaCAoJTAyeCUwMnglMDJ4JTAyeClcbiIsCisgICAgICAgICAg
ICAgICAgICAgICAgICBoYXNoWzBdLCBoYXNoWzFdLCBoYXNoWzJdLCBoYXNoWzNdKTsKKyAgICAg
ICAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKKyAgICAgICAgfQorICAgIH0KKworICByZXR1cm4g
R1JVQl9FUlJfRU9GOworfQorCiAvKgogICogR2l2ZW4gYSBoYXNoIHZhbHVlICdodmFsJywgb2Yg
aGFzaCBzcGVjaWZpY2F0aW9uICdoYXNoJywgcHJlcGFyZSB0aGUKICAqIFMtZXhwcmVzc2lvbnMg
KHNleHApIGFuZCBwZXJmb3JtIHRoZSBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLgpAQCAtNTY1LDcg
KzY0Miw3IEBAIGdydWJfdmVyaWZ5X2FwcGVuZGVkX3NpZ25hdHVyZSAoY29uc3QgZ3J1Yl91aW50
OF90ICpidWYsIGdydWJfc2l6ZV90IGJ1ZnNpemUpCiAgIGdydWJfcGtjczdfc2lnbmVyX3QgKnNp
OwogICBncnViX2ludDMyX3QgaTsKIAotICBpZiAoIWRiLmNlcnRfZW50cmllcykKKyAgaWYgKCFk
Yi5jZXJ0X2VudHJpZXMgJiYgIWRiLmhhc2hfZW50cmllcykKICAgICByZXR1cm4gZ3J1Yl9lcnJv
ciAoR1JVQl9FUlJfQkFEX1NJR05BVFVSRSwgIm5vIHRydXN0ZWQga2V5cyB0byB2ZXJpZnkgYWdh
aW5zdCIpOwogCiAgIGVyciA9IGV4dHJhY3RfYXBwZW5kZWRfc2lnbmF0dXJlIChidWYsIGJ1ZnNp
emUsICZzaWcpOwpAQCAtNTc0LDYgKzY1MSwyMSBAQCBncnViX3ZlcmlmeV9hcHBlbmRlZF9zaWdu
YXR1cmUgKGNvbnN0IGdydWJfdWludDhfdCAqYnVmLCBncnViX3NpemVfdCBidWZzaXplKQogCiAg
IGRhdGFzaXplID0gYnVmc2l6ZSAtIHNpZy5zaWduYXR1cmVfbGVuOwogCisgIC8qCisgICAqIElm
IHNpZ25hdHVyZSB2ZXJpZmljYXRpb24gaXMgZW5hYmxlZCB3aXRoIGR5bmFtaWMga2V5IG1hbmFn
ZW1lbnQgbW9kZSwKKyAgICogVmVyaWZ5IGJpbmFyeSBoYXNoIGFnYWluc3QgdGhlIGRiIGFuZCBk
YnggbGlzdC4KKyAgICovCisgIGlmIChhcHBlbmRfa2V5X21nbXQgPT0gdHJ1ZSkKKyAgICB7Cisg
ICAgICBlcnIgPSB2ZXJpZnlfYmluYXJ5X2hhc2ggKGJ1ZiwgZGF0YXNpemUpOworICAgICAgaWYg
KGVyciA9PSBHUlVCX0VSUl9CQURfU0lHTkFUVVJFKQorICAgICAgICB7CisgICAgICAgICAgZ3J1
Yl9wa2NzN19kYXRhX3JlbGVhc2UgKCZzaWcucGtjczcpOworICAgICAgICAgIHJldHVybiBncnVi
X2Vycm9yIChlcnIsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICJmYWlsZWQgdG8gdmVy
aWZ5IHRoZSBiaW5hcnkgaGFzaCBhZ2FpbnN0IGEgdHJ1c3RlZCBiaW5hcnkgaGFzaCIpOworICAg
ICAgICB9CisgICAgfQorCiAgIC8qIFZlcmlmeSBzaWduYXR1cmUgdXNpbmcgdHJ1c3RlZCBrZXlz
IGZyb20gZGIgbGlzdC4gKi8KICAgZm9yIChpID0gMDsgaSA8IHNpZy5wa2NzNy5zaWduZXJfY291
bnQ7IGkrKykKICAgICB7Ci0tIAoyLjUwLjEgKEFwcGxlIEdpdC0xNTUpCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
