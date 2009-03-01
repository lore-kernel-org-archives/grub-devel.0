Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LdkWG-0002nW-K9
	for mharc-grub-devel@gnu.org; Sun, 01 Mar 2009 07:11:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LdkWE-0002kN-PZ
	for grub-devel@gnu.org; Sun, 01 Mar 2009 07:11:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LdkWC-0002g0-M0
	for grub-devel@gnu.org; Sun, 01 Mar 2009 07:11:42 -0500
Received: from [199.232.76.173] (port=38461 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LdkWC-0002fn-H9
	for grub-devel@gnu.org; Sun, 01 Mar 2009 07:11:40 -0500
Received: from ti-out-0910.google.com ([209.85.142.186]:16693)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LdkWB-00052S-Ly
	for grub-devel@gnu.org; Sun, 01 Mar 2009 07:11:40 -0500
Received: by ti-out-0910.google.com with SMTP id j3so2452421tid.10
	for <grub-devel@gnu.org>; Sun, 01 Mar 2009 04:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=73tqz7q6ZWm1jxpLCqqyU0sjL2Vs/9iJdgTLhUrhQrc=;
	b=h2jeKDpya0Be/qzTrCezVeY23rs5VJkAcMezNPLF8/LpcGKVK6zBTV0G/JB0vSz4Uc
	z3Incpj+1MtKJcPVl/vK41e5s703gI++6bONPofSy3v2pQxizLsNzUKMqSu0Jq3mgxOT
	mXjja+UKUfEqlqWREzP7L73RizzC+O8IjI80Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=uiD9rWyRmhj0EOiX1EKkFAXUZmVzogdpbHolT5F2XsdRCY3XaVfXwENCGeg5HwMO9j
	TWY4FIGpjjiuqyAKlGLX/G2F5ALLnAmEW8VH78/dWM1vUoi820BDe/rhnjQypwIgr1ux
	Q8dOFviU7tNw4jpAK70BhiG0eWSGgtersanw8=
MIME-Version: 1.0
Received: by 10.110.11.4 with SMTP id 4mr5831649tik.47.1235909496511; Sun, 01 
	Mar 2009 04:11:36 -0800 (PST)
In-Reply-To: <49A80081.2090609@gmail.com>
References: <ca0f59980902270452h5cc66b58nae0b7f26c359c1ac@mail.gmail.com>
	<49A80081.2090609@gmail.com>
Date: Sun, 1 Mar 2009 20:11:36 +0800
Message-ID: <ca0f59980903010411v5482a367v3ac9511172b5171e@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e651fad0839f1604640d9a07
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Emulate the bios area in efi linux loader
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
X-List-Received-Date: Sun, 01 Mar 2009 12:11:43 -0000

--0016e651fad0839f1604640d9a07
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

This is an update patch, it checks ACPI 1 & 2.

-- 
Bean

--0016e651fad0839f1604640d9a07
Content-Type: application/octet-stream; name="efi_3.diff"
Content-Disposition: attachment; filename="efi_3.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_frroln1x0

ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmggYi9pbmNsdWRlL2dydWIvZWZpL2Fw
aS5oCmluZGV4IDUwNTU2YmYuLjFhNTY1NTQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkv
YXBpLmgKKysrIGIvaW5jbHVkZS9ncnViL2VmaS9hcGkuaApAQCAtODgsNiArODgsMjYgQEAKICAg
ICB7IDB4OGUsIDB4MzksIDB4MDAsIDB4YTAsIDB4YzksIDB4NjksIDB4NzIsIDB4M2IgfSBcCiAg
IH0KIAorI2RlZmluZSBHUlVCX0VGSV9NUFNfVEFCTEVfR1VJRAlcCisgIHsgMHhlYjlkMmQyZiwg
MHgyZDg4LCAweDExZDMsIFwKKyAgICB7IDB4OWEsIDB4MTYsIDB4MCwgMHg5MCwgMHgyNywgMHgz
ZiwgMHhjMSwgMHg0ZCB9IFwKKyAgfQorCisjZGVmaW5lIEdSVUJfRUZJX0FDUElfVEFCTEVfR1VJ
RAlcCisgIHsgMHhlYjlkMmQzMCwgMHgyZDg4LCAweDExZDMsIFwKKyAgICB7IDB4OWEsIDB4MTYs
IDB4MCwgMHg5MCwgMHgyNywgMHgzZiwgMHhjMSwgMHg0ZCB9IFwKKyAgfQorCisjZGVmaW5lIEdS
VUJfRUZJX0FDUElfMjBfVEFCTEVfR1VJRAlcCisgIHsgMHg4ODY4ZTg3MSwgMHhlNGYxLCAweDEx
ZDMsIFwKKyAgICB7IDB4YmMsIDB4MjIsIDB4MCwgMHg4MCwgMHhjNywgMHgzYywgMHg4OCwgMHg4
MSB9IFwKKyAgfQorCisjZGVmaW5lIEdSVUJfRUZJX1NNQklPU19UQUJMRV9HVUlECVwKKyAgeyAw
eGViOWQyZDMxLCAweDJkODgsIDB4MTFkMywgXAorICAgIHsgMHg5YSwgMHgxNiwgMHgwLCAweDkw
LCAweDI3LCAweDNmLCAweGMxLCAweDRkIH0gXAorICB9CisKIC8qIEVudW1lcmF0aW9ucy4gICov
CiBlbnVtIGdydWJfZWZpX3RpbWVyX2RlbGF5CiAgIHsKZGlmZiAtLWdpdCBhL2xvYWRlci9pMzg2
L2VmaS9saW51eC5jIGIvbG9hZGVyL2kzODYvZWZpL2xpbnV4LmMKaW5kZXggNDUyOGMyMS4uZDJh
YjZmNSAxMDA2NDQKLS0tIGEvbG9hZGVyL2kzODYvZWZpL2xpbnV4LmMKKysrIGIvbG9hZGVyL2kz
ODYvZWZpL2xpbnV4LmMKQEAgLTI4Myw2ICsyODMsNTcgQEAgZ3J1Yl9lODIwX2FkZF9yZWdpb24g
KHN0cnVjdCBncnViX2U4MjBfbW1hcCAqZTgyMF9tYXAsIGludCAqZTgyMF9udW0sCiAgICAgfQog
fQogCitzdGF0aWMgZ3J1Yl9lZmlfZ3VpZF90IGFjcGlfZ3VpZCA9IEdSVUJfRUZJX0FDUElfVEFC
TEVfR1VJRDsKK3N0YXRpYyBncnViX2VmaV9ndWlkX3QgYWNwaTJfZ3VpZCA9IEdSVUJfRUZJX0FD
UElfMjBfVEFCTEVfR1VJRDsKKworI2RlZmluZSBFQkRBX1NFR19BRERSCTB4NDBlCisjZGVmaW5l
IExPV19NRU1fQUREUgkweDQxMworI2RlZmluZSBGQUtFX0VCREFfU0VHCTB4OWZjMAorCitzdGF0
aWMgdm9pZAorZmFrZV9iaW9zX2RhdGEgKHZvaWQpCit7CisgIHVuc2lnbmVkIGk7CisgIHZvaWQg
KmFjcGk7CisgIGdydWJfdWludDE2X3QgKmViZGFfc2VnX3B0ciwgKmxvd19tZW1fcHRyOworCisg
IGFjcGkgPSAwOworICBmb3IgKGkgPSAwOyBpIDwgZ3J1Yl9lZmlfc3lzdGVtX3RhYmxlLT5udW1f
dGFibGVfZW50cmllczsgaSsrKQorICAgIHsKKyAgICAgIGdydWJfZWZpX2d1aWRfdCAqZ3VpZCA9
CisJJmdydWJfZWZpX3N5c3RlbV90YWJsZS0+Y29uZmlndXJhdGlvbl90YWJsZVtpXS52ZW5kb3Jf
Z3VpZDsKKworICAgICAgaWYgKCEgZ3J1Yl9tZW1jbXAgKGd1aWQsICZhY3BpMl9ndWlkLCBzaXpl
b2YgKGdydWJfZWZpX2d1aWRfdCkpKQorCXsKKwkgIGFjcGkgPSBncnViX2VmaV9zeXN0ZW1fdGFi
bGUtPmNvbmZpZ3VyYXRpb25fdGFibGVbaV0udmVuZG9yX3RhYmxlOworCSAgZ3J1Yl9wcmludGYg
KCJBQ1BJMjogJXBcbiIsIGFjcGkpOworCX0KKyAgICAgIGVsc2UgaWYgKCEgZ3J1Yl9tZW1jbXAg
KGd1aWQsICZhY3BpX2d1aWQsIHNpemVvZiAoZ3J1Yl9lZmlfZ3VpZF90KSkpCisJeworCSAgdm9p
ZCAqdDsKKworCSAgdCA9IGdydWJfZWZpX3N5c3RlbV90YWJsZS0+Y29uZmlndXJhdGlvbl90YWJs
ZVtpXS52ZW5kb3JfdGFibGU7CisJICBpZiAoISBhY3BpKQorCSAgICBhY3BpID0gdDsKKwkgIGdy
dWJfcHJpbnRmICgiQUNQSTogJXBcbiIsIHQpOworCX0KKyAgICB9CisKKyAgaWYgKGFjcGkgPT0g
MCkKKyAgICByZXR1cm47CisKKyAgZWJkYV9zZWdfcHRyID0gKGdydWJfdWludDE2X3QgKikgRUJE
QV9TRUdfQUREUjsKKyAgbG93X21lbV9wdHIgPSAoZ3J1Yl91aW50MTZfdCAqKSBMT1dfTUVNX0FE
RFI7CisKKyAgaWYgKCgqZWJkYV9zZWdfcHRyKSB8fCAoKmxvd19tZW1fcHRyKSkKKyAgICByZXR1
cm47CisKKyAgKmViZGFfc2VnX3B0ciA9IEZBS0VfRUJEQV9TRUc7CisgICpsb3dfbWVtX3B0ciA9
IEZBS0VfRUJEQV9TRUcgPj4gNjsKKworICBncnViX21lbWNweSAoKGNoYXIgKikgKEZBS0VfRUJE
QV9TRUcgPDwgNCksIGFjcGksIDEwMjQpOworfQorCiAjaWZkZWYgX194ODZfNjRfXwogc3RydWN0
CiB7CkBAIC0zMDIsNiArMzUzLDggQEAgZ3J1Yl9saW51eF9ib290ICh2b2lkKQogICBncnViX2Vm
aV9tZW1vcnlfZGVzY3JpcHRvcl90ICpkZXNjOwogICBpbnQgZTgyMF9udW07CiAgIAorICBmYWtl
X2Jpb3NfZGF0YSAoKTsKKwogICBwYXJhbXMgPSByZWFsX21vZGVfbWVtOwogCiAgIGdydWJfZHBy
aW50ZiAoImxpbnV4IiwgImNvZGUzMl9zdGFydCA9ICV4LCBpZHRfZGVzYyA9ICVseCwgZ2R0X2Rl
c2MgPSAlbHhcbiIsCkBAIC01MjIsOCArNTc1LDggQEAgZ3J1Yl9saW51eF9zZXR1cF92aWRlbyAo
c3RydWN0IGxpbnV4X2tlcm5lbF9wYXJhbXMgKnBhcmFtcykKIAogICBncnViX2VmaV9zZXRfdGV4
dF9tb2RlICgwKTsKICAgcGl4ZWwgPSBSR0JfTUFHSUM7Ci0gIGVmaV9jYWxsXzEwIChjLT5ibHQs
IGMsICZwaXhlbCwgR1JVQl9FRklfVUdBX1ZJREVPX0ZJTEwsCi0JICAgICAgIDAsIDAsIDAsIDAs
IDEsIGhlaWdodCwgMCk7CisgIGVmaV9jYWxsXzEwIChjLT5ibHQsIGMsIChzdHJ1Y3QgZ3J1Yl9l
ZmlfdWdhX3BpeGVsICopICZwaXhlbCwKKwkgICAgICAgR1JVQl9FRklfVUdBX1ZJREVPX0ZJTEws
IDAsIDAsIDAsIDAsIDEsIGhlaWdodCwgMCk7CiAgIHJldCA9IGZpbmRfZnJhbWVidWYgKCZmYl9i
YXNlLCAmbGluZV9sZW4pOwogICBncnViX2VmaV9zZXRfdGV4dF9tb2RlICgxKTsKIAo=
--0016e651fad0839f1604640d9a07--


