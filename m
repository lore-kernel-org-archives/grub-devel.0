Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTF0V-0006Kn-Eq
	for mharc-grub-devel@gnu.org; Tue, 21 Jul 2009 09:03:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTF0T-0006K4-DD
	for grub-devel@gnu.org; Tue, 21 Jul 2009 09:03:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTF0O-0006HO-LL
	for grub-devel@gnu.org; Tue, 21 Jul 2009 09:03:44 -0400
Received: from [199.232.76.173] (port=45645 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTF0O-0006HL-8h
	for grub-devel@gnu.org; Tue, 21 Jul 2009 09:03:40 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:57332)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTF0N-0006Wl-Jc
	for grub-devel@gnu.org; Tue, 21 Jul 2009 09:03:39 -0400
Received: by bwz19 with SMTP id 19so3213038bwz.42
	for <grub-devel@gnu.org>; Tue, 21 Jul 2009 06:03:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=ebHDC3XfKwNepncueFpZrxj6lfwSdl8F3MP/Ty6b1Po=;
	b=AWPghLeKP/qy3jOhSPUUM8bUreTOQIlpNPUr+U9VJaymHwe4hMfRG0dWbnX1FUAgrQ
	QFyW1svsHNNk+TJpmHM0vLFglWmATKoFqTA1QNHhZzDdbR/0z9zIgmWjvsD8YKExw5E5
	LUjdTo0Y9U8/7TorVHiJPDKuLxe82d/yXGZXo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=GNaNIeFwQ12nRwzPs7d56+0xvC5kcZXRI7t9+9jYhDXU4rTV+/4hazg14PLyFkfak7
	SdPoqdvDcXgKHP0Ha9JdbqObkyg4q5hD09BCXUEyWOKuQdLvoazCPypwv6LS8Zvuxnxw
	vzY6T/YEXjwoBk6eA4nMKafAL5O/kOIcWQW7o=
MIME-Version: 1.0
Received: by 10.204.51.210 with SMTP id e18mr5525427bkg.69.1248181415026; Tue, 
	21 Jul 2009 06:03:35 -0700 (PDT)
Date: Tue, 21 Jul 2009 15:03:34 +0200
Message-ID: <d7ead6de0907210603k86cf85er4daefb95915e9f22@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5a69cdbd9ac046f36e1e4
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] UUID support for UFS
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 21 Jul 2009 13:03:45 -0000

--001636c5a69cdbd9ac046f36e1e4
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5a69cdbd9ac046f36e1e4
Content-Type: text/plain; charset=US-ASCII; name="ufs.diff"
Content-Disposition: attachment; filename="ufs.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxemyxjz0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCAwMmQ1YWYxLi5mNzI3NWJk
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTMgQEAK
IDIwMDktMDctMjEgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CVVVSUQgc3VwcG9ydCBmb3IgVUZTCisJCisJKiBmcy91ZnMuYyAoZ3J1Yl91ZnNfc2Jsb2NrKTog
QWRkIHV1aWRoaSBhbmQgdXVpZGxvdy4KKwkoZ3J1Yl91ZnNfdXVpZCk6IE5ldyBmdW5jdGlvbi4K
KwkoZ3J1Yl91ZnNfZnMpOiBhZGQgLnV1aWQKKworMjAwOS0wNy0yMSAgVmxhZGltaXIgU2VyYmlu
ZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCiAJKiBmcy91ZnMuYyAoZ3J1Yl91ZnNfc2Jsb2Nr
KTogRml4IG9mZnNldCBvZiBtdGltZTIgd2hpY2ggd2FzIG9mZiBieQogCTEyOCBieXRlcwogCmRp
ZmYgLS1naXQgYS9mcy91ZnMuYyBiL2ZzL3Vmcy5jCmluZGV4IGM5NTMxYjUuLmE0MTE0NWUgMTAw
NjQ0Ci0tLSBhL2ZzL3Vmcy5jCisrKyBiL2ZzL3Vmcy5jCkBAIC04Nyw3ICs4NywxMCBAQCBzdHJ1
Y3QgZ3J1Yl91ZnNfc2Jsb2NrCiAKICAgLyogVGhlIHNpemUgb2YgZmlsZXN5c3RlbSBibG9ja3Mg
dG8gZGlzayBibG9ja3MuICAqLwogICBncnViX3VpbnQzMl90IGxvZzJfYmxrc3o7Ci0gIGdydWJf
dWludDhfdCB1bnVzZWQ2WzgwXTsKKyAgZ3J1Yl91aW50OF90IHVudXNlZDZbNDBdOworICBncnVi
X3VpbnQzMl90IHV1aWRoaTsKKyAgZ3J1Yl91aW50MzJfdCB1dWlkbG93OworICBncnViX3VpbnQ4
X3QgdW51c2VkN1szMl07CiAKICAgLyogSW5vZGVzIHN0b3JlZCBwZXIgY3lsaW5kZXIgZ3JvdXAu
ICAqLwogICBncnViX3VpbnQzMl90IGlub19wZXJfZ3JvdXA7CkBAIC05NSwxNCArOTgsMTQgQEAg
c3RydWN0IGdydWJfdWZzX3NibG9jawogICAvKiBUaGUgZnJhZ3MgcGVyIGN5bGluZGVyIGdyb3Vw
LiAgKi8KICAgZ3J1Yl91aW50MzJfdCBmcmFnc19wZXJfZ3JvdXA7CiAKLSAgZ3J1Yl91aW50OF90
IHVudXNlZDdbNDg4XTsKKyAgZ3J1Yl91aW50OF90IHVudXNlZDhbNDg4XTsKIAogICAvKiBWb2x1
bWUgbmFtZSBmb3IgVUZTMi4gICovCiAgIGdydWJfdWludDhfdCB2b2x1bWVfbmFtZVtHUlVCX1VG
U19WT0xOQU1FX0xFTl07Ci0gIGdydWJfdWludDhfdCB1bnVzZWQ4WzM2MF07CisgIGdydWJfdWlu
dDhfdCB1bnVzZWQ5WzM2MF07CiAKICAgZ3J1Yl91aW50NjRfdCBtdGltZTI7Ci0gIGdydWJfdWlu
dDhfdCB1bnVzZWQ5WzI5Ml07CisgIGdydWJfdWludDhfdCB1bnVzZWQxMFsyOTJdOwogCiAgIC8q
IE1hZ2ljIHZhbHVlIHRvIGNoZWNrIGlmIHRoaXMgaXMgcmVhbGx5IGEgVUZTIGZpbGVzeXN0ZW0u
ICAqLwogICBncnViX3VpbnQzMl90IG1hZ2ljOwpAQCAtNzM2LDYgKzczOSwzMyBAQCBncnViX3Vm
c19sYWJlbCAoZ3J1Yl9kZXZpY2VfdCBkZXZpY2UsIGNoYXIgKipsYWJlbCkKICAgcmV0dXJuIGdy
dWJfZXJybm87CiB9CiAKK3N0YXRpYyBncnViX2Vycl90CitncnViX3Vmc191dWlkIChncnViX2Rl
dmljZV90IGRldmljZSwgY2hhciAqKnV1aWQpCit7CisgIHN0cnVjdCBncnViX3Vmc19kYXRhICpk
YXRhOworICBncnViX2Rpc2tfdCBkaXNrID0gZGV2aWNlLT5kaXNrOworCisgIGdydWJfZGxfcmVm
IChteV9tb2QpOworCisgIGRhdGEgPSBncnViX3Vmc19tb3VudCAoZGlzayk7CisgIGlmIChkYXRh
KQorICAgIHsKKyAgICAgICp1dWlkID0gZ3J1Yl9tYWxsb2MgKDE2ICsgc2l6ZW9mICgnXDAnKSk7
CisgICAgICBncnViX3NwcmludGYgKCp1dWlkLCAiJTA4bHglMDhseCIsCisJCSAgICAodW5zaWdu
ZWQgbG9uZykgZ3J1Yl9sZV90b19jcHUzMiAoZGF0YS0+c2Jsb2NrLnV1aWRoaSksCisJCSAgICAo
dW5zaWduZWQgbG9uZykgZ3J1Yl9sZV90b19jcHUzMiAoZGF0YS0+c2Jsb2NrLnV1aWRsb3cpKTsK
KyAgICB9CisgIGVsc2UKKyAgICAqdXVpZCA9IE5VTEw7CisKKyAgZ3J1Yl9kbF91bnJlZiAobXlf
bW9kKTsKKworICBncnViX2ZyZWUgKGRhdGEpOworCisgIHJldHVybiBncnViX2Vycm5vOworfQor
CisKIC8qIEdldCBtdGltZS4gICovCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl91ZnNfbXRpbWUg
KGdydWJfZGV2aWNlX3QgZGV2aWNlLCBncnViX2ludDMyX3QgKnRtKQpAQCAtNzY5LDYgKzc5OSw3
IEBAIHN0YXRpYyBzdHJ1Y3QgZ3J1Yl9mcyBncnViX3Vmc19mcyA9CiAgICAgLnJlYWQgPSBncnVi
X3Vmc19yZWFkLAogICAgIC5jbG9zZSA9IGdydWJfdWZzX2Nsb3NlLAogICAgIC5sYWJlbCA9IGdy
dWJfdWZzX2xhYmVsLAorICAgIC51dWlkID0gZ3J1Yl91ZnNfdXVpZCwKICAgICAubXRpbWUgPSBn
cnViX3Vmc19tdGltZSwKICAgICAubmV4dCA9IDAKICAgfTsK
--001636c5a69cdbd9ac046f36e1e4--


