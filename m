Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C95A9CF9C6F
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 15:52:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sslMN-000853-Bh; Mon, 23 Sep 2024 11:52:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sslML-00084X-0V
 for grub-devel@gnu.org; Mon, 23 Sep 2024 11:52:21 -0400
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sslMI-0005mO-LK
 for grub-devel@gnu.org; Mon, 23 Sep 2024 11:52:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1727106725; x=1727711525; i=scdbackup@gmx.net;
 bh=QuXRLtyB+ocVtXsQLbxlzrErBi7/0OBg+VfTCHWo7HQ=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=OV0CGlyBmKLM7Dvlj7IsZQebW5A8yuB2IycVC+xeSeCTmhuV3h5Ud8H7UFZ7K2Wd
 +ufkQpWrKO00jC4V7kzzZSBRWgFQNhGDpxPxnrjqow9TCaQPq2WBN0mP8dDAjBEZE
 6+u/BJhTdcWQLKUxpOseErReQKNTobfCx/6RtS6vqSRCo9pG/SbecgXzTYeK7qrO0
 WX1vfLaY9Fmkhp3SJntmPwAp/h8f8nebiDvlMGDT+zlXn90wxV97GEyTDUk6Z7VW+
 nyKrWaofB3ZLy/gqnpOhjb5boloZRupXND9rRe1LH9J+v3C//CpyrK4EBE0u4Ln97
 p4E3xvHVXKmm7QiwHg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.171.193]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1Mqs0X-1s60Oq30uv-00gvat; Mon, 23 Sep 2024 17:52:05 +0200
Date: Mon, 23 Sep 2024 17:52:00 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Various test fixes proposed by Thomas Schmitt
References: <cover.1727070469.git.development@efficientek.com>
In-Reply-To: <cover.1727070469.git.development@efficientek.com>
Message-Id: <14434307537308637808@scdbackup.webframe.org>
X-Provags-ID: V03:K1:zpPiFuwMGOdI4BAUmk63QYMlvwuRgSsrq1CJwhoHpvDSWoGISim
 RqYUPYi7U3vM1ZOjU7ysRLNt8v5XObUoQ0zSYEn1OYAvDAwy+rzUxjeCpZTyiK0c7LEmjZv
 jA1YEcLqIpOu/QhcdtI9DOSyfPp/y848oCPhbHsDUDKVhI09xHzjJJeozJRTdKdukrkP/Of
 DPwfALUWZHAAoSrvWALZQ==
UI-OutboundReport: notjunk:1;M01:P0:2bGXCS8Qqjg=;BpBc41/E9EkKsS40ZAXegzKzy3Q
 w395aIqvb7QEEH2zpX85S8JNMAdmRw37TBNSZ6zQwj7puVrtsCkZV+Iw6GAvpKOx6/gOEuIVt
 9j/hge4kotsWfgOeS6Tyf3NkDQpS2AZUpqMZlvMq9C+OdUdHs08pGBGErGggn4poklsg7fDDy
 1okKPHztAMeUwjg/ANrm788WSgu73P7hW27SlyDUIi+vFxheX/IjnvxRkSxiN5uM3NxofDJX9
 0GOqmlhjTe7eajmzp/uqg/53PErXfM4nS0Ri0mrJo4ubUbd7VpNyrfrhURKtvw8axjYmOnGhM
 l54hsT5P9tXuJuxGsST197kUjcmste4mxVA25Ba77pkDeSsK6DZXABhfAN1H0K22CMf4eUmQT
 cxA+hC0RyPG65/s3/tuBZlCWqsBCjvAw8DqGIGK/N73nKQxDo/r9ZiQtn9KGe7eZqu51X2ZX1
 osM9f/plsrusmKyhPDhkTiOMCgrbRZBZC18ccVcaoJhpY49PZBP9jWuGys+1z4KbMObFUsLMt
 Wj5hSr7Ekm6YHTZHw6Xj/pmI0RDqfMSgw5PzxVFAByot/CmtofTAgope6V9M1OsXmiUdJx7KX
 RHNZM/zx3k0jaNgOxAiCCp4Wzm2GY+UoFFGua6jeNJFQZXHUfCVXiuQCWZiDeMpC17EuLrgvY
 zJLcqey3bt9qHNtnT4kgvtyhP7DAGhLT7onw5CkbMuaW23Oz9DEZbbHmura5mnluBH88GXbAc
 /wSn7iRIzCy3jarxUbjdWbXjIaUfZX76q1V+Os9+0YFrm0FK8SchBchMsYSC6OG+UfYXjMqhc
 CLdxvq3Q8vuwh4+xAgLiKEa3Eq2lnpSBaRFB6HCFKpMfxn7y7O4E4bIZbtRFCzDeqorAmU1dX
 kGEfR6PQJSZwFOQ==
Received-SPF: pass client-ip=212.227.17.22; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.928,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>, development@efficientek.com,
 daniel.kiper@oracle.com
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpUaGUgcGF0Y2hlcyBhcHBseSB3aXRob3V0IGNvbXBsYWludHMgYnkgImdpdCBhbSIuCgpC
dXQgd2hlbiBpIHJ1biAoYWdhaW4gYXMgc3VwZXJ1c2VyLCBzaHVkZGVyKToKCiAgbWFrZSBjaGVj
ayBURVNUUz1ncnViX2NtZF9jcnlwdG9tb3VudAoKaSBzdGlsbCBnZXQgaW4gL3RtcCB0aGUgZW1w
dHkgZGlyZWNvcmllcyAvdG1wLzE3Ki5MVUtTMl8qLgoKCk1pbm9yIG5pdHBpY2s6Cj4gW1BBVENI
IDIvNF0gdGVzdHM6IENsZWF1cCB0aGUgY3J5cHRzZXR1cCBzY3JpcHQgaW4gZ3J1Yl9jbWRfY3J5
cHRvbW91bnQgdW5sZXNzIGRlYnVnIGlzIGVuYWJsZWQKClR5cG8gaW4gc3ViamVjdDogIkNsZWF1
cCIuCgoKSSB0aGluayB0aGUgcmVhc29uIGZvciB0aGUgcmVtYWluaW5nIGVtcHR5IGRpcmVjdG9y
aWVzIGlzIHRoYXQgaSBkbyBub3QKZmluZCBpbiB0aGUgcGF0Y2hlcyBhbnkgZXF1aXZhbGVudCBv
ZiB0aGlzIHByb3Bvc2FsIG9mIG1pbmU6CgotLS0gYS90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3Vu
dC5pbgorKysgYi90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbgpAQCAtNDYsMTAgKzQ4LDIy
IEBAIF90ZXN0Y2FzZSgpIHsKLi4uCj4gICAgIG1rZGlyIC1wICIkVE1QRElSIgo+Cj4gICAgIG91
dHB1dD1gIiRAIiAyPiYxYCB8fCByZXM9JD8KPiArCj4gKyAgICBpZiBbIC16ICIkZGVidWciIF07
IHRoZW4KPiArICAgICAgICBpZiAhIHJtZGlyICIkVE1QRElSIiA+L2Rldi9udWxsIDI+JjE7IHRo
ZW4KPiArICAgICAgICAgICAgZWNobwo+ICsgICAgICAgICAgICBlY2hvICJOb3RlOiBUZW1wb3Jh
cnkgZGlyZWN0b3J5IGNhbm5vdCBiZSByZW1vdmVkOiIKPiArICAgICAgICAgICAgZWNobyAiICAg
ICAgICAkVE1QRElSIgo+ICsgICAgICAgICAgICBlY2hvICIgICAgICBQbGVhc2UgaW5zcGVjdCBh
bmQgcmVtb3ZlIG1hbnVhbGx5LiIKPiArICAgICAgICAgICAgZWNobwo+ICsgICAgICAgIGZpCj4g
KyAgICBmaQo+ICsgICAgdW5zZXQgVE1QRElSCj4gICAgICBUTVBESVI9JF9UTVBESVIKPgo+ICAg
ICBpZiBbICIkcmVzIiAtZXEgIiRFWFBFQ1RFRFJFUyIgXTsgdGhlbgoKRXNzZW50aWFsIHdvdWxk
IGJlIHNvbWUgIHJtZGlyICB0byByZW1vdmUgdGhlIGRpcmVjdG9yeSBjcmVhdGVkIGJ5CiAgICBt
a2RpciAtcCAiJFRNUERJUiIKCgpJZiBpIGFkZCBhYm92ZSBwcm9wb3NlZCBjb2RlIHRvIHRlc3Rz
L2dydWJfY21kX2NyeXB0b21vdW50LmluIHRoZW4gbm8KZW1wdHkgZGlyZWN0b3JpZXMgb2YgZm9y
bSAvdG1wLzE3Ki5MVUtTMl8qIHJlbWFpbi4KU2VlIGJlbG93IGZvciBub24tZW1wdHkgL3RtcC8x
NzI3MTA1OTQwLkxVS1MyX3Rlc3Rfd2l0aF9hcmdvbjJfcGJrZGYgLgoKSSBtZWFud2hpbGUgZm9y
Z290IHdoeSBpIHByb3Bvc2VkCj4gKyAgICB1bnNldCBUTVBESVIKYnV0IHRoZXJlIHdhcyBzb21l
IHRoZW9yZXRpY2FsIHJlYXNvbiBmb3IgdGhpcyAuLi4KCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KUG9zc2libHkg
YW5vdGhlciBwcm9ibGVtIHRvIHRhY2tsZToKCk9uZSBvZiB0aGUgZGVicmlzIGRpcmVjdG9yaWVz
IGlzIG5vdCBlbXB0eSBhbmQgdGh1cyB3b3VsZCB0cmlnZ2VyIHRoZQoiY2Fubm90IGJlIHJlbW92
ZWQiIHdhcm5pbmc6CiAgL3RtcC8xNzI3MTA0MjA3LkxVS1MyX3Rlc3Rfd2l0aF9hcmdvbjJfcGJr
ZGYKY29udGFpbnMKICBncnViLXNoZWxsLWx1a3MtdGVzdGVyLlBiNnlxaGdaU3IKClRoZSBvZmZl
bmRlciBpcyBpdHNlbGYgYSBkaXJlY3Rvcnkgd2l0aCB0aGlzIGNvbnRlbnQ6CgogIC1ydy1yLS1y
LS0gMSByb290IHJvb3QgMjA5NzE1MjAgU2VwIDIzIDE3OjEwIGx1a3MuZGlzawogIC1ydy1yLS1y
LS0gMSByb290IHJvb3QgICAgICAgIDggU2VwIDIzIDE3OjEwIGx1a3Mua2V5CiAgZHJ3eHIteHIt
eCAyIHJvb3Qgcm9vdCAgICAgNDA5NiBTZXAgMjMgMTc6MTAgbW50CiAgLXJ3LXItLXItLSAxIHJv
b3Qgcm9vdCAgICAgMTIwMyBTZXAgMjMgMTc6MTAgdGVzdGNhc2UuY2ZnCiAgLXJ3LXItLXItLSAx
IHJvb3Qgcm9vdCAgICAgICAyMyBTZXAgMjMgMTc6MTAgdGVzdG91dHB1dAogIC1ydy1yLS1yLS0g
MSByb290IHJvb3QgICAgICAyNDMgU2VwIDIzIDE3OjEwIHRlc3R2YXJzCgpTdWJkaXJlY3Rvcnkg
Li9tbnQgaXMgZW1wdHkuCgpGaWxlCiAgZ3J1Yl9jbWRfY3J5cHRvbW91bnQubG9nCmNvbnRhaW5z
IGFtb25nIG1hbnkgIlBBU1MiIGxpbmVzOgoKICBMVUtTMiB0ZXN0IHdpdGggYXJnb24yIHBia2Rm
OiBYRkFJTAoKYnV0IG5vdGhpbmcgbW9yZSBlbmxpZ2h0ZW5pbmcuClRoZSBsYXN0IGxpbmUgc2F5
cwogIFBBU1MgZ3J1Yl9jbWRfY3J5cHRvbW91bnQgKGV4aXQgc3RhdHVzOiAwKQoKLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0KCgpIYXZlIGEgbmljZSBkYXkgOikKClRob21hcwoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
