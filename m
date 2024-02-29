Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CD00C48BF6
	for <grub-devel@archiver.kernel.org>; Thu, 29 Feb 2024 22:14:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rfofA-0002At-Sd; Thu, 29 Feb 2024 17:14:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1rfof8-0002Aj-EU
 for grub-devel@gnu.org; Thu, 29 Feb 2024 17:13:58 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1rfof6-0004iy-BB
 for grub-devel@gnu.org; Thu, 29 Feb 2024 17:13:58 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 41TGEbF4016451
 for <grub-devel@gnu.org>; Thu, 29 Feb 2024 22:13:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : mime-version : content-transfer-encoding;
 s=corp-2023-11-20; bh=WY6WDQQP+PKUaH6gUfpIRqce4LeIEY5dM67oMH73dwY=;
 b=TIWgjgRyFB1hC7Ne0Tf6LCoLur858JGpwdd3HFP51wJ6UKl016+ym5GnP/19h0HGGiQK
 ueCwjN2f21GDirdzwxC4JECkMTLs3n+qsmCXUvUSWGHLn9hPrRBguXxTMohgyO5ni5Ff
 8TYt1N7O3pDbMnfB5mmLuu4cHtUoAjibSwhepNte0GuN5iekRsg6J420a+1F49m9WmS4
 rElp4VeVvC83Jnwo1d/sISkjTcNmxleZcIw3VR4r863YE461fOKtA7YnrdbMA56wZDce
 neNwfMfNn43CWjmfu6MtYXufzeeve/Rsgt6dmndNwgrts/uTBm3SnyHVwePHbq5DAcu8 sQ== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3wf722q0vw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 29 Feb 2024 22:13:51 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 41TKd5nL009772
 for <grub-devel@gnu.org>; Thu, 29 Feb 2024 22:13:51 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3wf6wb6f1t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 29 Feb 2024 22:13:51 +0000
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 41TMB3kk039195
 for <grub-devel@gnu.org>; Thu, 29 Feb 2024 22:13:50 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 3wf6wb6f1f-1; Thu, 29 Feb 2024 22:13:50 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: grub-devel@gnu.org, daniel.kiper@oracle.com
Cc: lidong.chen@oracle.com
Subject: [PATCH] disk/mdraid1x_linux: Prevent infinite recursion
Date: Thu, 29 Feb 2024 22:13:50 +0000
Message-Id: <20240229221350.2769294-1-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-02-29_06,2024-02-29_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 bulkscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2402290174
X-Proofpoint-ORIG-GUID: iWjKJhuzttIvDyzYDTWngE3x_R1DW1i7
X-Proofpoint-GUID: iWjKJhuzttIvDyzYDTWngE3x_R1DW1i7
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhlIHRlc3QgY29ycHVzIGZvciB2ZXJzaW9uLTEgUkFJRCBnZW5lcmF0ZWQgYW4gaW5maW5pdGUg
cmVjdXJzaW9uCmluIGdydWJfcGFydGl0aW9uX2l0ZXJhdGUoKSB3aGlsZSBhdHRlbXB0aW5nIHRv
IHJlYWQgdGhlIHN1cGVyYmxvY2suClRoZSByZWFzb24gZm9yIHRoZSBpc3N1ZSB3YXMgdGhhdCB0
aGUgZGF0YSByZWdpb24gb3ZlcmxhcHBlZCB3aXRoCnRoZSBzdXBlcmJsb2NrLgoKVGhlIGluZmlu
aXRlIGNhbGwgbG9vcCBsb29rcyBsaWtlIHRoaXM6CmdydWJfcGFydGl0aW9uX2l0ZXJhdGUoKSAt
PiBwYXJ0bWFwLT5pdGVyYXRlKCkgLT4KICAtPiBncnViX2Rpc2tfcmVhZCgpIC0+IGdydWJfZGlz
a19yZWFkX3NtYWxsKCkgLT4KICAtPiBncnViX2Rpc2tfcmVhZF9zbWFsbF9yZWFsKCkgLT4gZ3J1
Yl9kaXNrZmlsdGVyX3JlYWQoKSAtPgogIC0+IHJlYWRfbHYoKSAtPiByZWFkX3NlZ21lbnQoKSAt
PiBncnViX2Rpc2tmaWx0ZXJfcmVhZF9ub2RlKCkgLT4KICAtPiBncnViX2Rpc2tfcmVhZCgpIC0+
IGdydWJfZGlza19yZWFkX3NtYWxsKCkgLT4uLi4KClRoZSBmaXggYWRkcyBjaGVja3MgZm9yIGJv
dGggdGhlIHN1cGVyYmxvY2sgcmVnaW9uIGFuZCB0aGUgZGF0YQpyZWdpb24gd2hlbiBwYXJzaW5n
IHRoZSBzdXBlcmJsb2NrIG1ldGFkYXRhIGluIGdydWJfbWRyYWlkX2RldGVjdCgpLgoKU2lnbmVk
LW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2Rpc2svbWRyYWlkMXhfbGludXguYyB8IDY2ICsrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDY2IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvZGlzay9tZHJhaWQxeF9saW51eC5jIGIvZ3J1Yi1jb3JlL2Rpc2svbWRyYWlkMXhf
bGludXguYwppbmRleCA3MmU1Y2I2ZjQuLmMwOWVmZDViOSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2Rpc2svbWRyYWlkMXhfbGludXguYworKysgYi9ncnViLWNvcmUvZGlzay9tZHJhaWQxeF9saW51
eC5jCkBAIC0xMDMsNiArMTAzLDkgQEAgc3RydWN0IGdydWJfcmFpZF9zdXBlcl8xeAogCiAjZGVm
aW5lIFdyaXRlTW9zdGx5MSAgICAxCS8qIE1hc2sgZm9yIHdyaXRlbW9zdGx5IGZsYWcgaW4gYWJv
dmUgZGV2ZmxhZ3MuICAqLwogCisjZGVmaW5lIEdSVUJfTURfU0VDVE9SX1NISUZUCTkJLyogRm9s
bG93IExpbnV4IGtlcm5lbCB2Ni44Ki8KKyNkZWZpbmUgR1JVQl9NRF9TRUNUT1JfU0laRQkoMSA8
PCBHUlVCX01EX1NFQ1RPUl9TSElGVCkKKwogc3RhdGljIHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJf
dmcgKgogZ3J1Yl9tZHJhaWRfZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCQkgICAgc3RydWN0
IGdydWJfZGlza2ZpbHRlcl9wdl9pZCAqaWQsCkBAIC0xMjksNiArMTMyLDcgQEAgZ3J1Yl9tZHJh
aWRfZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogICAgICAgZ3J1Yl91aW50MzJfdCBsZXZlbDsK
ICAgICAgIHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfdmcgKmFycmF5OwogICAgICAgY2hhciAqdXVp
ZDsKKyAgICAgIGdydWJfdWludDY0X3Qgc2Jfc3osIGRhdGFfZW5kLCBzYl9lbmQ7CiAKICAgICAg
IGlmIChzaXplID09IEdSVUJfRElTS19TSVpFX1VOS05PV04gJiYgbWlub3JfdmVyc2lvbiA9PSAw
KQogCWNvbnRpbnVlOwpAQCAtMTU0LDYgKzE1OCw2OCBAQCBncnViX21kcmFpZF9kZXRlY3QgKGdy
dWJfZGlza190IGRpc2ssCiAJICB8fCBncnViX2xlX3RvX2NwdTY0IChzYi5zdXBlcl9vZmZzZXQp
ICE9IHNlY3RvcikKIAljb250aW51ZTsKIAorICAgICAgLyogRm9sbG93cyB0aGUgTGludXgga2Vy
bmVsJ3MgZGF0YV9zaXplIHZhbGlkYXRpb24gZnJvbSB2Ni44LXJjNS4gKi8KKyAgICAgIGlmIChz
Yi5kYXRhX3NpemUgPCAxMCkKKwl7CisJICBncnViX2RwcmludGYgKCJtZHJhaWQxeCIsICJUaGUg
ZGF0YV9zaXplIGlzIHRvbyBzbWFsbFxuIik7CisJICByZXR1cm4gTlVMTDsKKwl9CisKKyAgICAg
IC8qCisgICAgICAgKiBUb3RhbCBzaXplIG9mIHN1cGVyYmxvY2s6IDI1NiBieXRlcyBwbHVzIDIg
Ynl0ZXMgcGVyIGRldmljZQorICAgICAgICogaW4gdGhlIGFycmF5LgorICAgICAgICovCisgICAg
ICBzYl9zeiA9IHNpemVvZiAoc3RydWN0IGdydWJfcmFpZF9zdXBlcl8xeCkgKworCSAgICAgIGdy
dWJfbGVfdG9fY3B1NjQgKHNiLnJhaWRfZGlza3MpICogMjsKKworICAgICAgc2JfZW5kID0gZ3J1
Yl9sZV90b19jcHU2NCAoc2Iuc3VwZXJfb2Zmc2V0KSArCisJICAgICAgIChBTElHTl9VUChzYl9z
eiwgR1JVQl9NRF9TRUNUT1JfU0laRSkgPj4gR1JVQl9NRF9TRUNUT1JfU0hJRlQpOworCisgICAg
ICBkYXRhX2VuZCA9IGdydWJfbGVfdG9fY3B1NjQgKHNiLmRhdGFfb2Zmc2V0KSArCisJCSBncnVi
X2xlX3RvX2NwdTY0IChzYi5kYXRhX3NpemUpOworCisgICAgICAvKiBJbiBtaW5vciB2ZXJzaW9u
cyAxIGFuZCAyLCBzdXBlcmJsb2NrIGlzIHBvc2l0aW9uZWQgYmVmb3JlIGRhdGEuICovCisgICAg
ICBpZiAobWlub3JfdmVyc2lvbikKKwl7CisJICBpZiAoZ3J1Yl9sZV90b19jcHU2NCAoc2IuZGF0
YV9vZmZzZXQpIDwgc2JfZW5kKQorCSAgICB7CisJICAgICAgZ3J1Yl9kcHJpbnRmICgibWRyYWlk
MXgiLAorCQkJICAgICJUaGUgc3VwZXJibG9jayBlaXRoZXIgb3ZlcmxhcHMgd2l0aCB0aGUgZGF0
YSAiCisJCQkgICAgIm9yIGlzIGJlaGluZCBpdC5cbiIpOworCSAgICAgIHJldHVybiBOVUxMOwor
CSAgICB9CisKKwkgIGlmIChkYXRhX2VuZCA+IHNpemUpCisJICAgIHsKKwkgICAgICBncnViX2Rw
cmludGYgKCJtZHJhaWQxeCIsCisJCQkgICAgIlRoZSBkYXRhIHJlZ2lvbiBlbmRzIGF0ICUiIFBS
SXVHUlVCX1VJTlQ2NF9UICIsICIKKwkJCSAgICAicGFzdCB0aGUgZW5kIG9mIHRoZSBkaXNrICgl
IiBQUkl1R1JVQl9VSU5UNjRfVCAiKVxuIiwKKwkJCSAgICBkYXRhX2VuZCwgc2l6ZSk7CisJICAg
ICAgcmV0dXJuIE5VTEw7CisJICAgIH0KKwl9CisgICAgICBlbHNlCisJeworCSAgLyogSW4gbWlu
b3IgdmVyc2lvbiAwLCBzdXBlcmJsb2NrIGlzIGF0IHRoZSBlbmQgb2YgdGhlIGRldmljZS4gKi8K
KwkgIGlmIChncnViX2xlX3RvX2NwdTY0IChzYi5zdXBlcl9vZmZzZXQpIDwgZGF0YV9lbmQpCisJ
ICAgIHsKKwkgICAgICBncnViX2RwcmludGYgKCJtZHJhaWQxeCIsCisJCQkgICAgIlRoZSBkYXRh
IGVpdGhlciBvdmVybGFwcyB3aXRoIHRoZSBzdXBlcmJsb2NrICIKKwkJCSAgICAib3IgaXMgYmVo
aW5kIGl0LlxuIik7CisJICAgICAgcmV0dXJuIE5VTEw7CisJICAgIH0KKworCSAgaWYgKHNiX2Vu
ZCA+IHNpemUpCisJICAgIHsKKwkgICAgICBncnViX2RwcmludGYgKCJtZHJhaWQxeCIsCisJCQkg
ICAgIlRoZSBzdXBlcmJsb2NrIHJlZ2lvbiBlbmRzIGF0ICIKKwkJCSAgICAiJSIgUFJJdUdSVUJf
VUlOVDY0X1QgIiwgcGFzdCB0aGUgZW5kIG9mICIKKwkJCSAgICAidGhlIGRpc2sgKCUiIFBSSXVH
UlVCX1VJTlQ2NF9UICIpXG4iLAorCQkJICAgIHNiX2VuZCwgc2l6ZSk7CisJICAgICAgcmV0dXJu
IE5VTEw7CisJICAgIH0KKwl9CisKICAgICAgIGlmIChzYi5tYWpvcl92ZXJzaW9uICE9IGdydWJf
Y3B1X3RvX2xlMzJfY29tcGlsZV90aW1lICgxKSkKIAkvKiBVbnN1cHBvcnRlZCB2ZXJzaW9uLiAg
Ki8KIAlyZXR1cm4gTlVMTDsKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
