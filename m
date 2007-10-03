Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IdDrl-0001fX-M0
	for mharc-grub-devel@gnu.org; Wed, 03 Oct 2007 19:42:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IdDri-0001eq-FH
	for grub-devel@gnu.org; Wed, 03 Oct 2007 19:42:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IdDrg-0001eT-VQ
	for grub-devel@gnu.org; Wed, 03 Oct 2007 19:42:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IdDrg-0001eP-SU
	for grub-devel@gnu.org; Wed, 03 Oct 2007 19:42:52 -0400
Received: from wa-out-1112.google.com ([209.85.146.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1IdDrg-0002Ee-C7
	for grub-devel@gnu.org; Wed, 03 Oct 2007 19:42:52 -0400
Received: by wa-out-1112.google.com with SMTP id k34so5755606wah
	for <grub-devel@gnu.org>; Wed, 03 Oct 2007 16:42:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=pyM8r9PAr8GLBGvC9K8B3dDKUNO9+/0fIr5UAtPKpVg=;
	b=MHXeKPL0qNYULd6wzOduFDUKP/YVpwmKoJVQ3QduOiw8BDv0kloU0UD47NHSmhUUpAxSwvcUHF5dEbbQs1AgOGSST+089NCfLG+gkVN6ttKJH+55Uj+kGrhUd3QYXPcCiWQHHZr8WyjtYxo1onxLOCbMZCx9THIZBzZi5l96EyQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=nqllY6k/VkYcSqceCy1wnAucCzxksh4PRcz7CdlJVfaN63JyIvfb+Gz+qChstWGyjyy3R+oiToAMAYVwShSsLuT83wLGZzCbHyehffYqmnAyGCHvJLv6G7D2B8T6e2yGiZg2Me4ZI/RVzsrXbMiweDLd/KVr1pJLehgNjR72jT0=
Received: by 10.115.93.16 with SMTP id v16mr8594226wal.1191454970872;
	Wed, 03 Oct 2007 16:42:50 -0700 (PDT)
Received: by 10.114.103.6 with HTTP; Wed, 3 Oct 2007 16:42:45 -0700 (PDT)
Message-ID: <8a2a06bb0710031642r145037bapc5ccd98b454a0a35@mail.gmail.com>
Date: Thu, 4 Oct 2007 01:42:45 +0200
From: "Marcin Kurek" <morgoth6@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_22113_14205510.1191454965838"
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: [PATCH] Misc affs fixe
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
X-List-Received-Date: Wed, 03 Oct 2007 23:42:55 -0000

------=_Part_22113_14205510.1191454965838
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hell[o]

The affs suppors is broken ATM for ieee1275 as it uses total_sectors
from grub_disk_t and this field is not valid on OF. There is still
some problems for partitions with block size != 512, but at last it
makes possible to use it in most cases.

-- 
--- Marcin 'Morgoth' Kurek ---

------=_Part_22113_14205510.1191454965838
Content-Type: text/x-patch; name="grub2-affs.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="grub2-affs.patch"
X-Attachment-Id: f_f7chim5d

ZGlmZiAtdXJOIGdydWIyLm9yZy9mcy9hZmZzLmMgZ3J1YjIvZnMvYWZmcy5jCi0tLSBncnViMi5v
cmcvZnMvYWZmcy5jCTIwMDctMDgtMDIgMjA6NDA6MzYuMDAwMDAwMDAwICswMjAwCisrKyBncnVi
Mi9mcy9hZmZzLmMJMjAwNy0wOS0xNSAxMDoyMzozNS41NTAxMzMxMTEgKzAyMDAKQEAgLTI1LDYg
KzI1LDcgQEAKICNpbmNsdWRlIDxncnViL2RsLmg+CiAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgog
I2luY2x1ZGUgPGdydWIvZnNoZWxwLmg+CisjaW5jbHVkZSA8Z3J1Yi9wYXJ0aXRpb24uaD4KIAog
LyogVGhlIGFmZnMgYm9vdGJsb2NrLiAgKi8KIHN0cnVjdCBncnViX2FmZnNfYmJsb2NrCkBAIC05
Nyw2ICs5OCw5IEBACiAgIHN0cnVjdCBncnViX2ZzaGVscF9ub2RlIGRpcm9wZW47CiAgIGdydWJf
ZGlza190IGRpc2s7CiAKKyAgLyogU2l6ZSBpbiBzZWN0b3JzICovCisgIGdydWJfdWludDY0X3Qg
bGVuOworCiAgIC8qIEJsb2Nrc2l6ZSBpbiBzZWN0b3JzLiAgKi8KICAgaW50IGJsb2Nrc2l6ZTsK
IApAQCAtMTcwLDEwICsxNzQsMTcgQEAKICAgaW50IGNoZWNrc3VtciA9IDA7CiAgIGludCBibG9j
a3NpemUgPSAwOwogCisKICAgZGF0YSA9IGdydWJfbWFsbG9jIChzaXplb2YgKHN0cnVjdCBncnVi
X2FmZnNfZGF0YSkpOwogICBpZiAoIWRhdGEpCiAgICAgcmV0dXJuIDA7CiAKKyAgLyogdG90YWxf
c2VjdG9ycyBhcmUgbm90IHZhbGlkIG9uIGllZWUxMjc1ICovCisgIGlmKGRpc2stPnBhcnRpdGlv
bikKKyAgICBkYXRhLT5sZW4gPSBncnViX3BhcnRpdGlvbl9nZXRfbGVuIChkaXNrLT5wYXJ0aXRp
b24pOworICBlbHNlCisgICAgZGF0YS0+bGVuID0gZGlzay0+dG90YWxfc2VjdG9yczsKKwogICAv
KiBSZWFkIHRoZSBib290YmxvY2suICAqLwogICBncnViX2Rpc2tfcmVhZCAoZGlzaywgMCwgMCwg
c2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9hZmZzX2JibG9jayksCiAJCSAgKGNoYXIgKikgJmRhdGEtPmJi
bG9jayk7CkBAIC0xOTQsMTIgKzIwNSw2IEBACiAgICAgICBnb3RvIGZhaWw7CiAgICAgfQogCi0g
IC8qIFJlYWQgdGhlIGJvb3RibG9jay4gICovCi0gIGdydWJfZGlza19yZWFkIChkaXNrLCAwLCAw
LCBzaXplb2YgKHN0cnVjdCBncnViX2FmZnNfYmJsb2NrKSwKLQkJICAoY2hhciAqKSAmZGF0YS0+
YmJsb2NrKTsKLSAgaWYgKGdydWJfZXJybm8pCi0gICAgZ290byBmYWlsOwotCiAgIC8qIE5vIHNh
bmUgcGVyc29uIHVzZXMgbW9yZSB0aGFuIDhLQiBmb3IgYSBibG9jay4gIEF0IGxlYXN0IEkgaG9w
ZQogICAgICBmb3IgdGhhdCBwZXJzb24gYmVjYXVzZSBpbiB0aGF0IGNhc2UgdGhpcyB3b24ndCB3
b3JrLiAgKi8KICAgcm9vdGJsb2NrID0gZ3J1Yl9tYWxsb2MgKEdSVUJfRElTS19TRUNUT1JfU0la
RSAqIDE2KTsKQEAgLTIwOSw3ICsyMTQsNyBAQAogICByYmxvY2sgPSAoc3RydWN0IGdydWJfYWZm
c19yYmxvY2sgKikgcm9vdGJsb2NrOwogCiAgIC8qIFJlYWQgdGhlIHJvb3RibG9jay4gICovCi0g
IGdydWJfZGlza19yZWFkIChkaXNrLCAoZGlzay0+dG90YWxfc2VjdG9ycyA+PiAxKSArIGJsb2Nr
c2l6ZSwgMCwKKyAgZ3J1Yl9kaXNrX3JlYWQgKGRpc2ssIChkYXRhLT5sZW4gPj4gMSkgKyBibG9j
a3NpemUsIDAsCiAJCSAgR1JVQl9ESVNLX1NFQ1RPUl9TSVpFICogMTYsIChjaGFyICopIHJvb3Ri
bG9jayk7CiAgIGlmIChncnViX2Vycm5vKQogICAgIGdvdG8gZmFpbDsKQEAgLTI0MSw3ICsyNDYs
NyBAQAogICBkYXRhLT5kaXNrID0gZGlzazsKICAgZGF0YS0+aHRzaXplID0gZ3J1Yl9iZV90b19j
cHUzMiAocmJsb2NrLT5odHNpemUpOwogICBkYXRhLT5kaXJvcGVuLmRhdGEgPSBkYXRhOwotICBk
YXRhLT5kaXJvcGVuLmJsb2NrID0gKGRpc2stPnRvdGFsX3NlY3RvcnMgPj4gMSk7CisgIGRhdGEt
PmRpcm9wZW4uYmxvY2sgPSAoZGF0YS0+bGVuID4+IDEpOwogCiAgIGdydWJfZnJlZSAocm9vdGJs
b2NrKTsKIApAQCAtNTIyLDcgKzUyNyw3IEBACiAgICAgewogICAgICAgLyogVGhlIHJvb3RibG9j
ayBtYXBzIHF1aXRlIHdlbGwgb24gYSBmaWxlIGhlYWRlciBibG9jaywgaXQncwogCSBzb21ldGhp
bmcgd2UgY2FuIHVzZSBoZXJlLiAgKi8KLSAgICAgIGdydWJfZGlza19yZWFkIChkYXRhLT5kaXNr
LCBkaXNrLT50b3RhbF9zZWN0b3JzID4+IDEsCisgICAgICBncnViX2Rpc2tfcmVhZCAoZGF0YS0+
ZGlzaywgZGF0YS0+bGVuID4+IDEsCiAJCSAgICAgIGRhdGEtPmJsb2Nrc2l6ZSAqIChHUlVCX0RJ
U0tfU0VDVE9SX1NJWkUKIAkJCQkJIC0gR1JVQl9BRkZTX0ZJTEVfTE9DQVRJT04pLAogCQkgICAg
ICBzaXplb2YgKGZpbGUpLCAoY2hhciAqKSAmZmlsZSk7Cg==
------=_Part_22113_14205510.1191454965838--


