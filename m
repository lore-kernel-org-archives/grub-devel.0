Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiTes-0003D2-WF
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 09:44:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiTer-0003CY-0G
	for grub-devel@gnu.org; Tue, 01 Sep 2009 09:44:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiTem-0003B9-83
	for grub-devel@gnu.org; Tue, 01 Sep 2009 09:44:24 -0400
Received: from [199.232.76.173] (port=41154 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiTem-0003B6-30
	for grub-devel@gnu.org; Tue, 01 Sep 2009 09:44:20 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:40173)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MiTel-0005xK-Lw
	for grub-devel@gnu.org; Tue, 01 Sep 2009 09:44:19 -0400
Received: by fxm26 with SMTP id 26so6794fxm.42
	for <grub-devel@gnu.org>; Tue, 01 Sep 2009 06:44:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=yRCpbzGbUjgfV1ORdEJMW7jmiWvuoFsfUVoT9cWXsT8=;
	b=wjt1wh8Bomt0ERDPQPjDoS272YYvQOE7lEhMVJ8KZox8r6kcCYOFqJwpLWcoCQCTap
	ILnNhIvkvolv3kYRmyoFroyEs4ICz4re/DV0fxd0g25VBulAauooMP+CCgFCw0L4nJ4I
	l9ATDQMycZlrK6LHRb6S7gvNtqB87r7YuiGJs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=Zd9paIfonQXLY7xa72ipg+UUoASJKNosWdzctLMON4tCWYQ/wWlKZyDnVXjO4fCnzI
	52FI8kDux85eNx0OUSoVFeNrL1P6zEyr3z4REGmTiGzWNySFb/vqCd6JfJEM/lhI72rT
	UTwiZdXMU3yB8XOqyjJIEMdJEPxVGgeeW/q8g=
MIME-Version: 1.0
Received: by 10.204.36.204 with SMTP id u12mr5600541bkd.71.1251812658552; Tue, 
	01 Sep 2009 06:44:18 -0700 (PDT)
Date: Tue, 1 Sep 2009 15:44:18 +0200
Message-ID: <d7ead6de0909010644v72251ee3j4d015dfad253d1bd@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000325554a66d6a1b004728458a7
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Require at least gcc 4.2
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
X-List-Received-Date: Tue, 01 Sep 2009 13:44:25 -0000

--000325554a66d6a1b004728458a7
Content-Type: text/plain; charset=ISO-8859-1

It looks like grub2's codebase triggers bugs in old compiler. I don't
feel like we should support these compilers at all. Hence this patch.
If someone wants to use older compiler he's free to patch this check
out but this way he's aware that we don't support gcc prior to 4.2

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--000325554a66d6a1b004728458a7
Content-Type: text/plain; charset=US-ASCII; name="gcc42.diff"
Content-Disposition: attachment; filename="gcc42.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fz2ovaf30

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA4NGRkNmU0Li45MTZmNTgx
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsOSBAQAor
MjAwOS0wOS0wMSAgVmxhZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCisJ
UmVtb3ZlIGdjYyA8IDQuMiBzdXBwb3J0LgorCisJKiBjb25maWd1cmUuYWMgKGdydWJfY3ZfY2Nf
cmVjZW50KTogTmV3IGNoZWNrLgorCiAyMDA5LTA4LTMwICBWbGFkaW1pciBTZXJiaW5lbmtvICA8
cGhjb2RlckBnbWFpbC5jb20+CiAKIAkqIGtlcm4vZmlsZS5jIChncnViX2ZpbGVfcmVhZCk6IFNw
ZWxsaW5nIGZpeApkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4
IGNkZGQ5ZmUuLmNiMzg5YTUgMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25maWd1
cmUuYWMKQEAgLTIxMyw2ICsyMTMsMTUgQEAgQ1BQRkxBR1M9IiRUQVJHRVRfQ1BQRkxBR1MiCiBM
REZMQUdTPSIkVEFSR0VUX0xERkxBR1MiCiBMSUJTPSIiCiAKK0FDX0NBQ0hFX0NIRUNLKFt3aGV0
aGVyIGdjYyBpcyByZWNlbnQgZW5vdWdoXSwgZ3J1Yl9jdl9jY19yZWNlbnQsIFsKKyAgQ0ZMQUdT
PQorICBBQ19DT01QSUxFX0lGRUxTRShbQUNfTEFOR19QUk9HUkFNKFtbCisjaWYgZGVmaW5lZCAo
X19HTlVDX18pICYmIChfX0dOVUNfXyA8IDQgfHwgX19HTlVDX01JTk9SX18gPCAyKQorI2Vycm9y
IFVzZSBhdCBsZWFzdCBHQ0MgNC4yCisjZW5kaWYKK11dLCBbW11dKV0sW2dydWJfY3ZfY2NfcmVj
ZW50PXllc10sW2dydWJfY3ZfY2NfcmVjZW50PW5vXSkgXSkKK3Rlc3QgIngkZ3J1Yl9jdl9jY19y
ZWNlbnQiID0geHllcyB8fCBBQ19NU0dfRVJST1IoW0dDQyA+PSA0LjIgaXMgcmVxdWlyZWRdKQor
CiBpZiB0ZXN0ICJ4JFRBUkdFVF9DRkxBR1MiID0geDsgdGhlbgogICAjIGRlYnVnIGZsYWdzLgog
ICBUQVJHRVRfQ0ZMQUdTPSItV2FsbCAtVyAtV3NoYWRvdyAtV3BvaW50ZXItYXJpdGggLVdtaXNz
aW5nLXByb3RvdHlwZXMgXAo=
--000325554a66d6a1b004728458a7--


