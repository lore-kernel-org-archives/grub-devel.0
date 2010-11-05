Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PEUMn-0000Qr-EQ
	for mharc-grub-devel@gnu.org; Fri, 05 Nov 2010 18:02:37 -0400
Received: from [140.186.70.92] (port=44559 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PEUMk-0000OO-KX
	for grub-devel@gnu.org; Fri, 05 Nov 2010 18:02:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <evan@ebroder.net>) id 1PEUMj-0002z7-FV
	for grub-devel@gnu.org; Fri, 05 Nov 2010 18:02:34 -0400
Received: from mail-qy0-f176.google.com ([209.85.216.176]:34922)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <evan@ebroder.net>) id 1PEUMj-0002z3-DM
	for grub-devel@gnu.org; Fri, 05 Nov 2010 18:02:33 -0400
Received: by qyk4 with SMTP id 4so2970833qyk.0
	for <grub-devel@gnu.org>; Fri, 05 Nov 2010 15:02:32 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.224.67.82 with SMTP id q18mr1460815qai.358.1288994552487; Fri,
	05 Nov 2010 15:02:32 -0700 (PDT)
Received: by 10.229.74.80 with HTTP; Fri, 5 Nov 2010 15:02:32 -0700 (PDT)
X-Originating-IP: [64.134.225.75]
In-Reply-To: <AANLkTikXRauqptdwuhZa9z+=BH_pwVLqppU5WwK9q+G8@mail.gmail.com>
References: <AANLkTikXRauqptdwuhZa9z+=BH_pwVLqppU5WwK9q+G8@mail.gmail.com>
Date: Fri, 5 Nov 2010 15:02:32 -0700
Message-ID: <AANLkTimfa9RcibJ0=8Cj-cOeTafqdUTZkagBYj+rYODW@mail.gmail.com>
From: Evan Broder <evan@ebroder.net>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=0015175cbac06b20bf0494556e57
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] PCI device enumeration for lua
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
X-List-Received-Date: Fri, 05 Nov 2010 22:02:35 -0000

--0015175cbac06b20bf0494556e57
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Wed, Oct 27, 2010 at 12:29 PM, Evan Broder <evan@ebroder.net> wrote:
> Hi -
> =A0 =A0This patch adds anew enum_pci(callback) function to the Lua grub
> library for enumerating devices on the PCI bus. This is not currently
> possible because there's no way to get the output of a command from
> grub.run.
>
> While I think that would be useful to have in the more general case,
> in this particular case using the internal grub_pci_iterate function
> is better, because it keeps Lua code from having to parse the lengthy
> output from the lspci command.
>
> The callback function passed to enum_pci is called once for each
> device found: the bus index, the device index, the function index, the
> PCI ID as a single numeric value, and the device class.

Hi again -
    Having actually tried to work with this patch, I realized that I
wanted a little more information passed into the callback function. I
also realized that it's rather difficult to do things like separating
the vendor and device IDs in Lua, since it lacks bitwise operators. My
new patch passes 9 arguments to the callback function: bus index,
device index, function index, primary vendor ID, primary device ID,
subsystem vendor ID, subsystem device ID, base class, and sub-class.

Thanks,
 - Evan

--0015175cbac06b20bf0494556e57
Content-Type: application/octet-stream; name="grub_lua_enum_pci.diff"
Content-Disposition: attachment; filename="grub_lua_enum_pci.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gg5m2ifq0

PT09IG1vZGlmaWVkIGZpbGUgJ2dydWJfbGliLmMnCi0tLSBncnViX2xpYi5jCTIwMTAtMDktMjEg
MTg6MDA6MTUgKzAwMDAKKysrIGdydWJfbGliLmMJMjAxMC0xMS0wNSAyMDo0MDowMSArMDAwMApA
QCAtMjcsNiArMjcsNyBAQAogI2luY2x1ZGUgPGdydWIvbm9ybWFsLmg+CiAjaW5jbHVkZSA8Z3J1
Yi9maWxlLmg+CiAjaW5jbHVkZSA8Z3J1Yi9kZXZpY2UuaD4KKyNpbmNsdWRlIDxncnViL3BjaS5o
PgogCiAvKiBVcGRhdGVzIHRoZSBnbG9iYWxzIGdydWJfZXJybm8gYW5kIGdydWJfbXNnLCBsZWF2
aW5nIHRoZWlyIHZhbHVlcyBvbiB0aGUgCiAgICB0b3Agb2YgdGhlIHN0YWNrLCBhbmQgY2xlYXJz
IGdydWJfZXJybm8uIFdoZW4gZ3J1Yl9lcnJubyBpcyB6ZXJvLCBncnViX21zZwpAQCAtMjUxLDYg
KzI1Miw1MyBAQAogfQogCiBzdGF0aWMgaW50CitncnViX2x1YV9lbnVtX3BjaSAobHVhX1N0YXRl
ICpzdGF0ZSkKK3sKKyAgYXV0byBpbnQgTkVTVEVEX0ZVTkNfQVRUUiBlbnVtX3BjaSAoZ3J1Yl9w
Y2lfZGV2aWNlX3QgZGV2LCBncnViX3BjaV9pZF90IHBjaWlkKTsKKyAgaW50IE5FU1RFRF9GVU5D
X0FUVFIgZW51bV9wY2kgKGdydWJfcGNpX2RldmljZV90IGRldiwgZ3J1Yl9wY2lfaWRfdCBwY2lp
ZCkKKyAgeworICAgIGludCByZXN1bHQ7CisgICAgZ3J1Yl9wY2lfYWRkcmVzc190IGFkZHI7Cisg
ICAgZ3J1Yl9wY2lfaWRfdCBzdWJfcGNpaWQ7CisgICAgZ3J1Yl91aW50MzJfdCBjbGFzczsKKwor
ICAgIGx1YV9wdXNodmFsdWUgKHN0YXRlLCAxKTsKKyAgICBsdWFfcHVzaGludGVnZXIgKHN0YXRl
LCBncnViX3BjaV9nZXRfYnVzIChkZXYpKTsKKyAgICBsdWFfcHVzaGludGVnZXIgKHN0YXRlLCBn
cnViX3BjaV9nZXRfZGV2aWNlIChkZXYpKTsKKyAgICBsdWFfcHVzaGludGVnZXIgKHN0YXRlLCBn
cnViX3BjaV9nZXRfZnVuY3Rpb24gKGRldikpOworCisgICAgLyogdmVuZG9yIElEICovCisgICAg
bHVhX3B1c2hpbnRlZ2VyIChzdGF0ZSwgcGNpaWQgJiAweEZGRkYpOworICAgIC8qIGRldmljZSBJ
RCAqLworICAgIGx1YV9wdXNoaW50ZWdlciAoc3RhdGUsIHBjaWlkID4+IDE2KTsKKworICAgIGFk
ZHIgPSBncnViX3BjaV9tYWtlX2FkZHJlc3MgKGRldiwgR1JVQl9QQ0lfUkVHX1NVQlZFTkRPUik7
CisgICAgc3ViX3BjaWlkID0gZ3J1Yl9wY2lfcmVhZCAoYWRkcik7CisgICAgLyogc3VidmVuZG9y
IElEICovCisgICAgbHVhX3B1c2hpbnRlZ2VyIChzdGF0ZSwgc3ViX3BjaWlkICYgMHhGRkZGKTsK
KyAgICAvKiBzdWJkZXZpY2UgSUQgKi8KKyAgICBsdWFfcHVzaGludGVnZXIgKHN0YXRlLCBzdWJf
cGNpaWQgPj4gMTYpOworCisgICAgYWRkciA9IGdydWJfcGNpX21ha2VfYWRkcmVzcyAoZGV2LCBH
UlVCX1BDSV9SRUdfQ0xBU1MpOworICAgIGNsYXNzID0gZ3J1Yl9wY2lfcmVhZCAoYWRkcik7Cisg
ICAgLyogYmFzZSBjbGFzcyAqLworICAgIGx1YV9wdXNoaW50ZWdlciAoc3RhdGUsIGNsYXNzID4+
IDI0KTsKKyAgICAvKiBzdWIgY2xhc3MgKi8KKyAgICBsdWFfcHVzaGludGVnZXIgKHN0YXRlLCAw
eEZGICYgKGNsYXNzID4+IDE2KSk7CisKKyAgICBsdWFfY2FsbCAoc3RhdGUsIDksIDEpOworICAg
IHJlc3VsdCA9IGx1YV90b2ludGVnZXIgKHN0YXRlLCAtMSk7CisgICAgbHVhX3BvcCAoc3RhdGUs
IDEpOworCisgICAgcmV0dXJuIHJlc3VsdDsKKyAgfQorCisgIGx1YUxfY2hlY2t0eXBlIChzdGF0
ZSwgMSwgTFVBX1RGVU5DVElPTik7CisgIGdydWJfcGNpX2l0ZXJhdGUgKGVudW1fcGNpKTsKKyAg
cmV0dXJuIHB1c2hfcmVzdWx0IChzdGF0ZSk7Cit9CisKK3N0YXRpYyBpbnQKIGdydWJfbHVhX2Zp
bGVfb3BlbiAobHVhX1N0YXRlICpzdGF0ZSkKIHsKICAgZ3J1Yl9maWxlX3QgZmlsZTsKQEAgLTQ0
Niw2ICs0OTQsNyBAQAogICAgIHsic2V0ZW52IiwgZ3J1Yl9sdWFfc2V0ZW52fSwKICAgICB7ImVu
dW1fZGV2aWNlIiwgZ3J1Yl9sdWFfZW51bV9kZXZpY2V9LAogICAgIHsiZW51bV9maWxlIiwgZ3J1
Yl9sdWFfZW51bV9maWxlfSwKKyAgICB7ImVudW1fcGNpIiwgZ3J1Yl9sdWFfZW51bV9wY2l9LAog
ICAgIHsiZmlsZV9vcGVuIiwgZ3J1Yl9sdWFfZmlsZV9vcGVufSwKICAgICB7ImZpbGVfY2xvc2Ui
LCBncnViX2x1YV9maWxlX2Nsb3NlfSwKICAgICB7ImZpbGVfc2VlayIsIGdydWJfbHVhX2ZpbGVf
c2Vla30sCgo=
--0015175cbac06b20bf0494556e57--

