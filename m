Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3CA1-000809-K0
	for mharc-grub-devel@gnu.org; Mon, 02 Jun 2008 11:41:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3CA0-0007xo-6V
	for grub-devel@gnu.org; Mon, 02 Jun 2008 11:41:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3C9z-0007wE-B0
	for grub-devel@gnu.org; Mon, 02 Jun 2008 11:41:23 -0400
Received: from [199.232.76.173] (port=46989 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3C9z-0007w1-6R
	for grub-devel@gnu.org; Mon, 02 Jun 2008 11:41:23 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:7615)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K3C9y-00013Z-ST
	for grub-devel@gnu.org; Mon, 02 Jun 2008 11:41:23 -0400
Received: by ti-out-0910.google.com with SMTP id u5so374389tia.10
	for <grub-devel@gnu.org>; Mon, 02 Jun 2008 08:41:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=BG72bTW4lWpjRvkQNPNYN3P7h9LDj/nrwuBXmHk7ruE=;
	b=qO68q4y9GIusjIqBZMydxd94QpwMn3vrK5RNqAh44jGYaBAMm95UYCuN77MpxqjUfNqPBFZ3ZH46XkKzCkIiOyTjXaDc0vkSUb911oezFd9HdfAxeRgnsdJkvQmBTTkWGgfsPhuD0/C/Z+96vPjqMSjhfmnbOl8h4GAqSnqbq1Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=V/3yS1zyMNq+vI1rXlb41+/JqxpgfHgwzNPHjbpkNTldhZ8BcYPVGqc39u/4sVDWXfMysjg9VpU8ISIxD+Q5Kpl44E8na7rowzp7Tj90OAaYsKLwjlziPKHKU/xr/MuDSaRPTK6dVSpsbeSAXXzGUtk6ACrPjvg8Vjup/KAVZRY=
Received: by 10.110.43.18 with SMTP id q18mr1419357tiq.57.1212421280590;
	Mon, 02 Jun 2008 08:41:20 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 2 Jun 2008 08:41:20 -0700 (PDT)
Message-ID: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
Date: Mon, 2 Jun 2008 23:41:20 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_17040_1015279.1212421280573"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] Move ELF program header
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
X-List-Received-Date: Mon, 02 Jun 2008 15:41:24 -0000

------=_Part_17040_1015279.1212421280573
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

This patch move the elf program header to the beginning, it should
solve the problem with coreboot.

-- 
Bean

------=_Part_17040_1015279.1212421280573
Content-Type: text/x-diff; name=elfhdr.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fgz84t8l1
Content-Disposition: attachment; filename=elfhdr.diff

ZGlmZiAtLWdpdCBhL3V0aWwvZWxmL2dydWItbWtpbWFnZS5jIGIvdXRpbC9lbGYvZ3J1Yi1ta2lt
YWdlLmMKaW5kZXggY2ExMzhkZC4uNTFjNGU1NCAxMDA2NDQKLS0tIGEvdXRpbC9lbGYvZ3J1Yi1t
a2ltYWdlLmMKKysrIGIvdXRpbC9lbGYvZ3J1Yi1ta2ltYWdlLmMKQEAgLTE2Niw4ICsxNjYsOCBA
QCBhZGRfc2VnbWVudHMgKGNoYXIgKmRpciwgRklMRSAqb3V0LCBpbnQgY2hycCwgY2hhciAqbW9k
c1tdKQogICBGSUxFICppbjsKICAgY2hhciAqa2VybmVsX3BhdGg7CiAgIGdydWJfYWRkcl90IGdy
dWJfZW5kID0gMDsKLSAgb2ZmX3QgcGhkcm9mZjsKLSAgaW50IGk7CisgIG9mZl90IG9mZnNldDsK
KyAgaW50IGksIHBoZHJfc2l6ZTsKIAogICAvKiBSZWFkIEVMRiBoZWFkZXIuICAqLwogICBrZXJu
ZWxfcGF0aCA9IGdydWJfdXRpbF9nZXRfcGF0aCAoZGlyLCAia2VybmVsLmVsZiIpOwpAQCAtMTc3
LDggKzE3NywyMSBAQCBhZGRfc2VnbWVudHMgKGNoYXIgKmRpciwgRklMRSAqb3V0LCBpbnQgY2hy
cCwgY2hhciAqbW9kc1tdKQogCiAgIGdydWJfdXRpbF9yZWFkX2F0ICgmZWhkciwgc2l6ZW9mIChl
aGRyKSwgMCwgaW4pOwogICAKLSAgcGhkcnMgPSB4bWFsbG9jIChncnViX3RhcmdldF90b19ob3N0
MTYgKGVoZHIuZV9waGVudHNpemUpCi0JCSAgICogKGdydWJfdGFyZ2V0X3RvX2hvc3QxNiAoZWhk
ci5lX3BobnVtKSArIDIpKTsKKyAgb2Zmc2V0ID0gQUxJR05fVVAgKHNpemVvZiAoZWhkciksIHNp
emVvZiAobG9uZykpOworICBlaGRyLmVfcGhvZmYgPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIgKG9m
ZnNldCk7CisKKyAgcGhkcl9zaXplID0gKGdydWJfdGFyZ2V0X3RvX2hvc3QxNiAoZWhkci5lX3Bo
ZW50c2l6ZSkgKgorICAgICAgICAgICAgICAgZ3J1Yl90YXJnZXRfdG9faG9zdDE2IChlaGRyLmVf
cGhudW0pKTsKKworICBpZiAobW9kc1swXSAhPSBOVUxMKQorICAgIHBoZHJfc2l6ZSArPSBncnVi
X3RhcmdldF90b19ob3N0MTYgKGVoZHIuZV9waGVudHNpemUpOworCisgIGlmIChjaHJwKQorICAg
IHBoZHJfc2l6ZSArPSBncnViX3RhcmdldF90b19ob3N0MTYgKGVoZHIuZV9waGVudHNpemUpOwor
CisgIHBoZHJzID0geG1hbGxvYyAocGhkcl9zaXplKTsKKyAgb2Zmc2V0ICs9IEFMSUdOX1VQIChw
aGRyX3NpemUsIHNpemVvZiAobG9uZykpOworCiAgIC8qIENvcHkgYWxsIGV4aXN0aW5nIHNlZ21l
bnRzLiAgKi8KICAgZm9yIChpID0gMDsgaSA8IGdydWJfdGFyZ2V0X3RvX2hvc3QxNiAoZWhkci5l
X3BobnVtKTsgaSsrKQogICAgIHsKQEAgLTIwNyw4ICsyMjAsMTEgQEAgYWRkX3NlZ21lbnRzIChj
aGFyICpkaXIsIEZJTEUgKm91dCwgaW50IGNocnAsIGNoYXIgKm1vZHNbXSkKICAgCiAgICAgICBn
cnViX3V0aWxfcmVhZF9hdCAoc2VnbWVudF9pbWcsIGdydWJfdGFyZ2V0X3RvX2hvc3QzMiAocGhk
ci0+cF9maWxlc3opLAogCQkJIGdydWJfdGFyZ2V0X3RvX2hvc3QzMiAocGhkci0+cF9vZmZzZXQp
LCBpbik7CisKKyAgICAgIHBoZHItPnBfb2Zmc2V0ID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChv
ZmZzZXQpOwogICAgICAgZ3J1Yl91dGlsX3dyaXRlX2ltYWdlX2F0IChzZWdtZW50X2ltZywgZ3J1
Yl90YXJnZXRfdG9faG9zdDMyIChwaGRyLT5wX2ZpbGVzeiksCi0JCQkJZ3J1Yl90YXJnZXRfdG9f
aG9zdDMyIChwaGRyLT5wX29mZnNldCksIG91dCk7CisJCQkJb2Zmc2V0LCBvdXQpOworICAgICAg
b2Zmc2V0ICs9IEFMSUdOX1VQIChncnViX3RhcmdldF90b19ob3N0MzIgKHBoZHItPnBfZmlsZXN6
KSwgc2l6ZW9mIChsb25nKSk7CiAKICAgICAgIGZyZWUgKHNlZ21lbnRfaW1nKTsKICAgICB9CkBA
IC0yNDksMTQgKzI2NSwxMCBAQCBhZGRfc2VnbWVudHMgKGNoYXIgKmRpciwgRklMRSAqb3V0LCBp
bnQgY2hycCwgY2hhciAqbW9kc1tdKQogICBlaGRyLmVfc2hudW0gPSAwOwogICBlaGRyLmVfc2hz
dHJuZHggPSAwOwogCi0gIC8qIEFwcGVuZCBlbnRpcmUgc2VnbWVudCB0YWJsZSB0byB0aGUgZmls
ZS4gICovCi0gIHBoZHJvZmYgPSBBTElHTl9VUCAoZ3J1Yl91dGlsX2dldF9mcF9zaXplIChvdXQp
LCBzaXplb2YgKGxvbmcpKTsKLSAgZ3J1Yl91dGlsX3dyaXRlX2ltYWdlX2F0IChwaGRycywgZ3J1
Yl90YXJnZXRfdG9faG9zdDE2IChlaGRyLmVfcGhlbnRzaXplKQotCQkJICAgICogZ3J1Yl90YXJn
ZXRfdG9faG9zdDE2IChlaGRyLmVfcGhudW0pLCBwaGRyb2ZmLAotCQkJICAgIG91dCk7CisgIC8q
IFdyaXRlIGVudGlyZSBzZWdtZW50IHRhYmxlIHRvIHRoZSBmaWxlLiAgKi8KKyAgZ3J1Yl91dGls
X3dyaXRlX2ltYWdlX2F0IChwaGRycywgcGhkcl9zaXplLCBncnViX3RhcmdldF90b19ob3N0MzIg
KGVoZHIuZV9waG9mZiksIG91dCk7CiAKICAgLyogV3JpdGUgRUxGIGhlYWRlci4gICovCi0gIGVo
ZHIuZV9waG9mZiA9IGdydWJfaG9zdF90b190YXJnZXQzMiAocGhkcm9mZik7CiAgIGdydWJfdXRp
bF93cml0ZV9pbWFnZV9hdCAoJmVoZHIsIHNpemVvZiAoZWhkciksIDAsIG91dCk7CiAKICAgZnJl
ZSAocGhkcnMpOwo=
------=_Part_17040_1015279.1212421280573--


