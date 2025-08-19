Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 18E8CCA0EEB
	for <grub-devel@archiver.kernel.org>; Tue, 19 Aug 2025 13:17:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uoMBN-0007QO-6F; Tue, 19 Aug 2025 09:15:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uoMBF-0007Bv-T2
 for grub-devel@gnu.org; Tue, 19 Aug 2025 09:15:14 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uoMBD-0007xx-7k
 for grub-devel@gnu.org; Tue, 19 Aug 2025 09:15:13 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57J99F14002390;
 Tue, 19 Aug 2025 13:15:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=dozE6icR/LWgjyyLU
 vjFovj9LclufCN2yiJgseXy3FM=; b=Ka5yRGej/b4Q2HEPAlbjmaRsHrhVtEYgB
 mQvavNv1asB+2ppT40xEVTedvkOzAHt5Kg1o6Nd+tObg/Ba3kfXVSDD+mw9wflTh
 WLptHNlsKGArs9Qll3+/UigX/bd4cizBR/otgUeaw/bPgv9xCd4o5FYYKDd/Dkx0
 bLvz+EQ5wRwpu5IjWBJkqzLL4miusZOHkDKKf5fXegiB7drJ2RFBqFc0BOpbn9GV
 r3oB8BL3G9BbpVOQHWhUI7yAI+1EyD6Cj4eo58MVPNlbHf0m+p02Jfgd10r51hIW
 oWZ+x95cjwubwKBf41GQshmJgZ/gOSZnJHaeTlm9lqo+4I6BwA0dg==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48jhny70w1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 19 Aug 2025 13:15:06 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57JAqCoS002762;
 Tue, 19 Aug 2025 13:15:06 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 48k6hma5n3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 19 Aug 2025 13:15:05 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57JDF2C862718262
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 19 Aug 2025 13:15:02 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4217A20040;
 Tue, 19 Aug 2025 13:15:02 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E271F2004D;
 Tue, 19 Aug 2025 13:14:59 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.211.37])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 19 Aug 2025 13:14:59 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com
Subject: [PATCH v7 15/20] appended signatures: Read default db keys from the
 ELF Note
Date: Tue, 19 Aug 2025 18:43:18 +0530
Message-Id: <20250819131323.57631-16-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250819131323.57631-1-sudhakar@linux.ibm.com>
References: <20250819131323.57631-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=XbqJzJ55 c=1 sm=1 tr=0 ts=68a478db cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=2OwXVqhp2XgA:10 a=VnNF1IyMAAAA:8 a=t5tbDH0VU5JtEAHMTcMA:9
X-Proofpoint-ORIG-GUID: dgT-8hVSIkT6So_7AR6TnnLBXK7w7A1E
X-Proofpoint-GUID: dgT-8hVSIkT6So_7AR6TnnLBXK7w7A1E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODE2MDAyNyBTYWx0ZWRfX5YzMstv7MLG2
 x/l68JliWLXS9QOA0YmeFgvJKm0lNJJGett+D6nrfmtbVd+lJ3WA8JvrAwLwv62qwSR49LNHkZl
 u8+4gnAft+g7J6XpbN8Qsy9Q869RVqUYWGB5W0Ru90ZRgEa2YHq9C+WmXZdlY2gh/dG4C1rnc2o
 oogBpLf76NOwK0GyzaVJ8zuB/IVsyqDuMkA08Ttnm9RHHUEJO5601ujUBCbjUuxItyhe1lAWV7Q
 lLXU1i0isYqsl6F3wCvLYrXdfyMiyiDBxthZKTkFYEzbogxyi0xCnvk6kX8wAeyrNl4iKZl64C4
 FaYeJl1ytCcsb8wrRweH/aJWGEhIhavLkC6MmHAtNt4nONEVNBe/26pGJPsXGkAc1BJyKpeRwNG
 L/nyGS1V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-19_02,2025-08-14_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 clxscore=1015 malwarescore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2508160027
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

SWYgU2VjdXJlIEJvb3QgaXMgZW5hYmxlZCB3aXRoIGR5bmFtaWMga2V5IG1hbmFnZW1lbnQgbW9k
ZSBhbmQgdGhlCnVzZV9zdGF0aWNfa2V5cyBmbGFnIGlzIHNldCwgdGhlbiByZWFkIHRoZSBzdGF0
aWMga2V5cyBhcyBhIGRiIGRlZmF1bHQKa2V5cyBmcm9tIHRoZSBFTEYgTm90ZSBhbmQgYWRkIHRo
ZW0gaW50byB0aGUgZGIuCgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhh
a2FyQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxp
bnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4Lmli
bS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMg
fCA0MyArKysrKysrKysrKysrLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDI4IGluc2VydGlvbnMo
KyksIDE1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9hcHBl
bmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2Fw
cGVuZGVkc2lnLmMKaW5kZXggODdjMDZiMjMwLi4wY2I2MTYzZjMgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCisrKyBiL2dydWItY29yZS9j
b21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCkBAIC0xMTc5LDcgKzExNzksOCBAQCBi
dWlsZF9zdGF0aWNfZGJfbGlzdCAodm9pZCkKICAgZ3J1Yl9lcnJfdCBlcnI7CiAgIHN0cnVjdCBn
cnViX21vZHVsZV9oZWFkZXIgKmhlYWRlcjsKICAgc3RydWN0IGdydWJfZmlsZSBwc2V1ZG9fZmls
ZTsKLSAgc3RydWN0IHg1MDlfY2VydGlmaWNhdGUgKmNlcnQ7CisgIGdydWJfdWludDhfdCAqY2Vy
dF9kYXRhID0gTlVMTDsKKyAgZ3J1Yl9zaXplX3QgY2VydF9kYXRhX3NpemUgPSAwOwogCiAgIEZP
Ul9NT0RVTEVTIChoZWFkZXIpCiAgICAgewpAQCAtMTE5NSwyMiArMTE5NiwyNSBAQCBidWlsZF9z
dGF0aWNfZGJfbGlzdCAodm9pZCkKICAgICAgIGdydWJfZHByaW50ZiAoImFwcGVuZGVkc2lnIiwg
ImZvdW5kIGFuIFguNTA5IGNlcnRpZmljYXRlLCBzaXplPSUiIFBSSXVHUlVCX1VJTlQ2NF9UICJc
biIsCiAgICAgICAgICAgICAgICAgICAgIHBzZXVkb19maWxlLnNpemUpOwogCi0gICAgICBlcnIg
PSByZWFkX2NlcnRfZnJvbV9maWxlICgmcHNldWRvX2ZpbGUsICZjZXJ0KTsKKyAgICAgIGVyciA9
IGZpbGVfcmVhZF93aG9sZSAoJnBzZXVkb19maWxlLCAmY2VydF9kYXRhLCAmY2VydF9kYXRhX3Np
emUpOwogICAgICAgaWYgKGVyciA9PSBHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZKQogICAgICAgICBy
ZXR1cm47Ci0gICAgICBlbHNlIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICAgIGlmIChl
cnIgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICAgICAgY29udGludWU7CisKKyAgICAgIGlmIChncnVi
X3Brc19rZXlzdG9yZS51c2Vfc3RhdGljX2tleXMgPT0gdHJ1ZSkKICAgICAgICAgewotICAgICAg
ICAgIGdydWJfZHByaW50ZiAoImFwcGVuZGVkc2lnIiwKLSAgICAgICAgICAgICAgICAgICAgICAg
ICJ3YXJuaW5nOiBjYW5ub3QgYWRkIGEgY2VydGlmaWNhdGUgJXUgdG8gdGhlIGRiIGxpc3RcbiIs
Ci0gICAgICAgICAgICAgICAgICAgICAgICBkYi5jZXJ0X2VudHJpZXMgKyAxKTsKLSAgICAgICAg
ICBjb250aW51ZTsKKyAgICAgICAgICBpZiAoaXNfZGJ4X2NlcnRfaGFzaCAoY2VydF9kYXRhLCBj
ZXJ0X2RhdGFfc2l6ZSkgPT0gdHJ1ZSkKKyAgICAgICAgICAgIHsKKyAgICAgICAgICAgICAgZ3J1
Yl9mcmVlIChjZXJ0X2RhdGEpOworICAgICAgICAgICAgICBjb250aW51ZTsKKyAgICAgICAgICAg
IH0KICAgICAgICAgfQogCi0gICAgICBncnViX2RwcmludGYgKCJhcHBlbmRlZHNpZyIsICJhZGQg
YSBjZXJ0aWZpY2F0ZSBDTj0nJXMnIHRvIGRiXG4iLCBjZXJ0LT5zdWJqZWN0KTsKLQotICAgICAg
Y2VydC0+bmV4dCA9IGRiLmNlcnRzOwotICAgICAgZGIuY2VydHMgPSBjZXJ0OwotICAgICAgZGIu
Y2VydF9lbnRyaWVzKys7CisgICAgICBlcnIgPSBhZGRfY2VydGlmaWNhdGUgKGNlcnRfZGF0YSwg
Y2VydF9kYXRhX3NpemUsICZkYiwgdHJ1ZSk7CisgICAgICBncnViX2ZyZWUgKGNlcnRfZGF0YSk7
CisgICAgICBpZiAoZXJyID09IEdSVUJfRVJSX09VVF9PRl9NRU1PUlkpCisgICAgICAgIHJldHVy
bjsKICAgICB9CiB9CiAKQEAgLTEyNzcsOSArMTI4MSwxOCBAQCBHUlVCX01PRF9JTklUIChhcHBl
bmRlZHNpZykKICAgICovCiAgIGVsc2UgaWYgKGdydWJfcGtzX3VzZV9rZXlzdG9yZSA9PSB0cnVl
ICYmIGNoZWNrX3NpZ3MgPT0gdHJ1ZSkKICAgICB7Ci0gICAgICBlcnIgPSBjcmVhdGVfZGJfbGlz
dCAoKTsKLSAgICAgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKLSAgICAgICAgZ3J1Yl9kcHJp
bnRmICgiYXBwZW5kZWRzaWciLCAid2FybmluZzogZGIgbGlzdCBtaWdodCBub3QgYmUgZnVsbHkg
cG9wdWxhdGVkXG4iKTsKKyAgICAgIGlmIChncnViX3Brc19rZXlzdG9yZS51c2Vfc3RhdGljX2tl
eXMgPT0gdHJ1ZSkKKyAgICAgICAgeworICAgICAgICAgIGdydWJfZHByaW50ZiAoImFwcGVuZGVk
c2lnIiwgImRiIHZhcmlhYmxlIGlzIG5vdCBhdmFpbGFibGUgYXQgUEtTIGFuZCAiCisgICAgICAg
ICAgICAgICAgICAgICAgICAidXNpbmcgYSBzdGF0aWMga2V5cyBhcyBhIGRlZmF1bHQga2V5IGlu
IGRiIGxpc3RcbiIpOworICAgICAgICAgIGJ1aWxkX3N0YXRpY19kYl9saXN0ICgpOworICAgICAg
ICB9CisgICAgICBlbHNlCisgICAgICAgIHsKKyAgICAgICAgICBlcnIgPSBjcmVhdGVfZGJfbGlz
dCAoKTsKKyAgICAgICAgICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCisgICAgICAgICAgICBn
cnViX2RwcmludGYgKCJhcHBlbmRlZHNpZyIsICJ3YXJuaW5nOiBkYiBsaXN0IG1pZ2h0IG5vdCBi
ZSBmdWxseSBwb3B1bGF0ZWRcbiIpOworICAgICAgICB9CiAKICAgICAgIGVyciA9IGNyZWF0ZV9k
YnhfbGlzdCAoKTsKICAgICAgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKLS0gCjIuMzkuNSAo
QXBwbGUgR2l0LTE1NCkKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
