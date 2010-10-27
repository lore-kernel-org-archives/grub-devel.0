Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PBBhu-0006Np-C7
	for mharc-grub-devel@gnu.org; Wed, 27 Oct 2010 15:30:46 -0400
Received: from [140.186.70.92] (port=54999 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PBBhr-0006Kh-9H
	for grub-devel@gnu.org; Wed, 27 Oct 2010 15:30:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <evan@ebroder.net>) id 1PBBh7-0008A2-9R
	for grub-devel@gnu.org; Wed, 27 Oct 2010 15:29:58 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:55621)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <evan@ebroder.net>) id 1PBBh7-00089v-5x
	for grub-devel@gnu.org; Wed, 27 Oct 2010 15:29:57 -0400
Received: by qwi2 with SMTP id 2so1062112qwi.0
	for <grub-devel@gnu.org>; Wed, 27 Oct 2010 12:29:56 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.229.73.193 with SMTP id r1mr9629970qcj.257.1288207796129; Wed,
	27 Oct 2010 12:29:56 -0700 (PDT)
Received: by 10.229.91.213 with HTTP; Wed, 27 Oct 2010 12:29:56 -0700 (PDT)
X-Originating-IP: [138.210.92.194]
Date: Wed, 27 Oct 2010 15:29:56 -0400
Message-ID: <AANLkTikXRauqptdwuhZa9z+=BH_pwVLqppU5WwK9q+G8@mail.gmail.com>
From: Evan Broder <evan@ebroder.net>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=0016364ee02215d05e04939e40dc
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] PCI device enumeration for lua
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 27 Oct 2010 19:30:44 -0000

--0016364ee02215d05e04939e40dc
Content-Type: text/plain; charset=ISO-8859-1

Hi -
    This patch adds anew enum_pci(callback) function to the Lua grub
library for enumerating devices on the PCI bus. This is not currently
possible because there's no way to get the output of a command from
grub.run.

While I think that would be useful to have in the more general case,
in this particular case using the internal grub_pci_iterate function
is better, because it keeps Lua code from having to parse the lengthy
output from the lspci command.

The callback function passed to enum_pci is called once for each
device found: the bus index, the device index, the function index, the
PCI ID as a single numeric value, and the device class.

Thanks,
 - Evan

--0016364ee02215d05e04939e40dc
Content-Type: application/octet-stream; name="grub_lua_enum_pci.diff"
Content-Disposition: attachment; filename="grub_lua_enum_pci.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gfslmct30

PT09IG1vZGlmaWVkIGZpbGUgJ2dydWJfbGliLmMnCi0tLSBncnViX2xpYi5jCTIwMTAtMDktMjEg
MTg6MDA6MTUgKzAwMDAKKysrIGdydWJfbGliLmMJMjAxMC0xMC0yNyAxOToyNTozNyArMDAwMApA
QCAtMjcsNiArMjcsNyBAQAogI2luY2x1ZGUgPGdydWIvbm9ybWFsLmg+CiAjaW5jbHVkZSA8Z3J1
Yi9maWxlLmg+CiAjaW5jbHVkZSA8Z3J1Yi9kZXZpY2UuaD4KKyNpbmNsdWRlIDxncnViL3BjaS5o
PgogCiAvKiBVcGRhdGVzIHRoZSBnbG9iYWxzIGdydWJfZXJybm8gYW5kIGdydWJfbXNnLCBsZWF2
aW5nIHRoZWlyIHZhbHVlcyBvbiB0aGUgCiAgICB0b3Agb2YgdGhlIHN0YWNrLCBhbmQgY2xlYXJz
IGdydWJfZXJybm8uIFdoZW4gZ3J1Yl9lcnJubyBpcyB6ZXJvLCBncnViX21zZwpAQCAtMjUxLDYg
KzI1MiwzOCBAQAogfQogCiBzdGF0aWMgaW50CitncnViX2x1YV9lbnVtX3BjaSAobHVhX1N0YXRl
ICpzdGF0ZSkKK3sKKyAgYXV0byBpbnQgTkVTVEVEX0ZVTkNfQVRUUiBlbnVtX3BjaSAoZ3J1Yl9w
Y2lfZGV2aWNlX3QgZGV2LCBncnViX3BjaV9pZF90IHBjaWlkKTsKKyAgaW50IE5FU1RFRF9GVU5D
X0FUVFIgZW51bV9wY2kgKGdydWJfcGNpX2RldmljZV90IGRldiwgZ3J1Yl9wY2lfaWRfdCBwY2lp
ZCkKKyAgeworICAgIGludCByZXN1bHQ7CisgICAgZ3J1Yl9wY2lfYWRkcmVzc190IGFkZHI7Cisg
ICAgZ3J1Yl91aW50MzJfdCBjbGFzczsKKworICAgIGx1YV9wdXNodmFsdWUgKHN0YXRlLCAxKTsK
KyAgICBsdWFfcHVzaGludGVnZXIgKHN0YXRlLCBncnViX3BjaV9nZXRfYnVzIChkZXYpKTsKKyAg
ICBsdWFfcHVzaGludGVnZXIgKHN0YXRlLCBncnViX3BjaV9nZXRfZGV2aWNlIChkZXYpKTsKKyAg
ICBsdWFfcHVzaGludGVnZXIgKHN0YXRlLCBncnViX3BjaV9nZXRfZnVuY3Rpb24gKGRldikpOwor
ICAgIGx1YV9wdXNoaW50ZWdlciAoc3RhdGUsIHBjaWlkKTsKKworICAgIGFkZHIgPSBncnViX3Bj
aV9tYWtlX2FkZHJlc3MgKGRldiwgR1JVQl9QQ0lfUkVHX0NMQVNTKTsKKyAgICBjbGFzcyA9IGdy
dWJfcGNpX3JlYWQgKGFkZHIpOworICAgIGx1YV9wdXNoaW50ZWdlciAoc3RhdGUsIGNsYXNzKTsK
KworICAgIGx1YV9jYWxsIChzdGF0ZSwgNSwgMSk7CisgICAgcmVzdWx0ID0gbHVhX3RvaW50ZWdl
ciAoc3RhdGUsIC0xKTsKKyAgICBsdWFfcG9wIChzdGF0ZSwgMSk7CisKKyAgICByZXR1cm4gcmVz
dWx0OworICB9CisKKyAgbHVhTF9jaGVja3R5cGUgKHN0YXRlLCAxLCBMVUFfVEZVTkNUSU9OKTsK
KyAgZ3J1Yl9wY2lfaXRlcmF0ZSAoZW51bV9wY2kpOworICByZXR1cm4gcHVzaF9yZXN1bHQgKHN0
YXRlKTsKK30KKworc3RhdGljIGludAogZ3J1Yl9sdWFfZmlsZV9vcGVuIChsdWFfU3RhdGUgKnN0
YXRlKQogewogICBncnViX2ZpbGVfdCBmaWxlOwpAQCAtNDQ2LDYgKzQ3OSw3IEBACiAgICAgeyJz
ZXRlbnYiLCBncnViX2x1YV9zZXRlbnZ9LAogICAgIHsiZW51bV9kZXZpY2UiLCBncnViX2x1YV9l
bnVtX2RldmljZX0sCiAgICAgeyJlbnVtX2ZpbGUiLCBncnViX2x1YV9lbnVtX2ZpbGV9LAorICAg
IHsiZW51bV9wY2kiLCBncnViX2x1YV9lbnVtX3BjaX0sCiAgICAgeyJmaWxlX29wZW4iLCBncnVi
X2x1YV9maWxlX29wZW59LAogICAgIHsiZmlsZV9jbG9zZSIsIGdydWJfbHVhX2ZpbGVfY2xvc2V9
LAogICAgIHsiZmlsZV9zZWVrIiwgZ3J1Yl9sdWFfZmlsZV9zZWVrfSwKCg==
--0016364ee02215d05e04939e40dc--

