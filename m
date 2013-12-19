Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtaQM-00049n-D6
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 05:01:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54186)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VtaQC-000495-JC
	for grub-devel@gnu.org; Thu, 19 Dec 2013 05:01:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VtaQ4-00082c-1B
	for grub-devel@gnu.org; Thu, 19 Dec 2013 05:01:36 -0500
Received: from weald.air.saab.se ([136.163.212.3]:51796)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VtaQ3-00080p-Mj
	for grub-devel@gnu.org; Thu, 19 Dec 2013 05:01:27 -0500
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id rBJA1G8k016007
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 11:01:16 +0100
Received: from corpappl743.corp.saab.se ([136.163.101.18])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id rBJA1BmO009438
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 11:01:11 +0100
Received: from CORPAPPL747.corp.saab.se ([169.254.4.221]) by
	corpappl743.corp.saab.se ([136.163.101.18]) with mapi id 14.03.0174.001;
	Thu, 19 Dec 2013 11:01:11 +0100
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: [PATCH]: xHCI/EHCI - Windows - BIOS bug interaction.
Thread-Topic: [PATCH]: xHCI/EHCI - Windows - BIOS bug interaction.
Thread-Index: Ac78n2jE0i0yH6muTUOJx/wkwYLbKw==
Date: Thu, 19 Dec 2013 10:01:11 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F9647AC@corpappl747.corp.saab.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: multipart/mixed;
	boundary="_002_BBCDB0B9B472124D9EED8CB900AA04CA1F9647ACcorpappl747corp_"
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: rBJA1BmO009438
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.293, required 5, BAYES_00 -0.50,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1388052071.78182@9iSdEgTkPjuscfHgwuQ+zA
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Thu, 19 Dec 2013 11:01:16 +0100 (CET)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 19 Dec 2013 10:01:45 -0000

--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F9647ACcorpappl747corp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi.

Request for comments (patch is a local repository patch) so far:

I noticed on some Dell 7010 machines the following behaviour with GRUB.

Machine is cold-booted. - > USB keyboard works in GRUB -> Windows boots -> =
Windows does warm reboot -> USB keyboard does not work in GRUB.
This only happens in the ports marked superspeed on the machine.
A quick dig into the subject revealed something of interest that Sarah Shar=
p added to Linux a while ago.
The problem is that Windows seems to leave the the SS ports in SS mode when=
 rebooting and a BIOS bug(?) on warm boot leads to not setting the SS ports=
 in 2.0 mode.
So in the ehci driver I identified the xHCI controller, disabled it and set=
 all ports in 2.0 mode in the port routing register, much like Linux does.
This is a little odd, but I think GRUB needs this because it does not prope=
rly handle xHCI yet. GRUB needs to make sure that all ports are available a=
s 2.0 mode ports.
It seems to fix my problems atleast.

Index: grub-core/bus/usb/ehci.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- grub-core/bus/usb/ehci.c    (revision 6009)
+++ grub-core/bus/usb/ehci.c    (working copy)
@@ -41,6 +41,8 @@
  */

 #define GRUB_EHCI_PCI_SBRN_REG  0x60
+#define GRUB_XHCI_PCI_XUSB2PR   0xD0
+#define GRUB_XHCI_PCI_USB3_PSSEN 0xD8

 /* Capability registers offsets */
 enum
@@ -507,6 +509,21 @@
       subclass =3D (class_code >> 8) & 0xFF;
       class =3D class_code >> 16;

+      /* This is an xHCI controller.
+       * Since GRUB does not currently handle xHCI we need
+       * to make sure it is disabled and the ports put in 2.0 mode.
+       * To be removed when xHCI is properly introduced.
+       */
+      if (class =3D=3D 0x0c && subclass =3D=3D 0x03 && interf =3D=3D 0x30)
+        {
+          addr =3D grub_pci_make_address (dev, GRUB_XHCI_PCI_USB3_PSSEN);
+          grub_pci_write_word (addr, 0x0);
+          grub_pci_read_word(addr);
+          addr =3D grub_pci_make_address (dev, GRUB_XHCI_PCI_XUSB2PR);
+          grub_pci_write_word (addr, 0x0);
+          grub_pci_read_word(addr);
+        }
+
       /* If this is not an EHCI controller, just return.  */
       if (class !=3D 0x0c || subclass !=3D 0x03 || interf !=3D 0x20)
        return 0;

Regards,
Christian



--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F9647ACcorpappl747corp_
Content-Type: application/octet-stream; name="xhcifix.patch"
Content-Description: xhcifix.patch
Content-Disposition: attachment; filename="xhcifix.patch"; size=2681;
	creation-date="Thu, 19 Dec 2013 09:57:14 GMT";
	modification-date="Thu, 19 Dec 2013 09:57:14 GMT"
Content-Transfer-Encoding: base64

SW5kZXg6IGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo9PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09Ci0tLSBncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYJKHJldmlzaW9uIDYwMDkpCisrKyBncnViLWNvcmUvTWFrZWZp
bGUuY29yZS5kZWYJKHdvcmtpbmcgY29weSkKQEAgLTc1Niw2ICs3NTYsMTcgQEAKIH07CiAKIG1v
ZHVsZSA9IHsKKyAgbmFtZSA9IHVzYnRlc3Q7CisgIGNvbW1vbiA9IGNvbW1hbmRzL3VzYnRlc3Qu
YzsKKyAgZW5hYmxlID0gdXNiOworfTsKKworbW9kdWxlID0geworICBuYW1lID0gdmlkZW9pbmZv
OworICBjb21tb24gPSBjb21tYW5kcy92aWRlb2luZm8uYzsKK307CisKK21vZHVsZSA9IHsKICAg
bmFtZSA9IHNjc2k7CiAgIGNvbW1vbiA9IGRpc2svc2NzaS5jOwogfTsKSW5kZXg6IGdydWItY29y
ZS9zb2UvZWUuYwo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09Ci0tLSBncnViLWNvcmUvc29lL2VlLmMJKHJldmlzaW9uIDYw
MDkpCisrKyBncnViLWNvcmUvc29lL2VlLmMJKHdvcmtpbmcgY29weSkKQEAgLTEzMSw3ICsxMzEs
NyBAQAogc3RhdGljIGdydWJfZXJyX3QKIGVlX3Rlc3RfZWUoZ3J1Yl9kaXNrX3QgZGlzaykKIHsK
LSAgICBjaGFyIGJ1ZltHUlVCX0RJU0tfU0VDVE9SX1NJWkVdOworICAgIGNoYXIgYnVmW0dSVUJf
RElTS19TRUNUT1JfU0laRSAqIDI1Nl07CiAgICAgZ3J1Yl91aW50MTZfdCAqaWR3OwogICAgIGdy
dWJfdWludDE2X3Qgc2VjdXJpdHk7CiAKSW5kZXg6IGdydWItY29yZS9ub3JtYWwvbWFpbi5jCj09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT0KLS0tIGdydWItY29yZS9ub3JtYWwvbWFpbi5jCShyZXZpc2lvbiA2MDA5KQorKysg
Z3J1Yi1jb3JlL25vcm1hbC9tYWluLmMJKHdvcmtpbmcgY29weSkKQEAgLTM1NCwxNSArMzU0LDEy
IEBACiAKIC8qIFRoaXMgc3RhcnRzIHRoZSBub3JtYWwgbW9kZS4gICovCiB2b2lkCi1fX2F0dHJp
YnV0ZV9fKChub3JldHVybikpIGdydWJfZW50ZXJfbm9ybWFsX21vZGUgKGNvbnN0IGNoYXIgKmNv
bmZpZykKK2dydWJfZW50ZXJfbm9ybWFsX21vZGUgKGNvbnN0IGNoYXIgKmNvbmZpZykKIHsKICAg
Z3J1Yl9ib290X3RpbWUgKCJFbnRlcmluZyBub3JtYWwgbW9kZSIpOwogICBuZXN0ZWRfbGV2ZWwr
KzsKICAgZ3J1Yl9ub3JtYWxfZXhlY3V0ZSAoY29uZmlnLCAwLCAwKTsKIAotICAvKiBXZSBkb250
IHdhbnQgbm8gc3Rpbmtpbicgc2hlbGwgKi8KLSAgZ3J1Yl9yZWJvb3QoKTsKLQogICBncnViX2Jv
b3RfdGltZSAoIkVudGVyaW5nIHNoZWxsIik7CiAgIGdydWJfY21kbGluZV9ydW4gKDApOwogICBu
ZXN0ZWRfbGV2ZWwtLTsKSW5kZXg6IGdydWItY29yZS9idXMvdXNiL2VoY2kuYwo9PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
Ci0tLSBncnViLWNvcmUvYnVzL3VzYi9laGNpLmMJKHJldmlzaW9uIDYwMDkpCisrKyBncnViLWNv
cmUvYnVzL3VzYi9laGNpLmMJKHdvcmtpbmcgY29weSkKQEAgLTQxLDYgKzQxLDggQEAKICAqLwog
CiAjZGVmaW5lIEdSVUJfRUhDSV9QQ0lfU0JSTl9SRUcgIDB4NjAKKyNkZWZpbmUgR1JVQl9YSENJ
X1BDSV9YVVNCMlBSICAgMHhEMAorI2RlZmluZSBHUlVCX1hIQ0lfUENJX1VTQjNfUFNTRU4gMHhE
OAogCiAvKiBDYXBhYmlsaXR5IHJlZ2lzdGVycyBvZmZzZXRzICovCiBlbnVtCkBAIC01MDcsNiAr
NTA5LDIxIEBACiAgICAgICBzdWJjbGFzcyA9IChjbGFzc19jb2RlID4+IDgpICYgMHhGRjsKICAg
ICAgIGNsYXNzID0gY2xhc3NfY29kZSA+PiAxNjsKIAorICAgICAgLyogVGhpcyBpcyBhbiB4SENJ
IGNvbnRyb2xsZXIuCisgICAgICAgKiBTaW5jZSBHUlVCIGRvZXMgbm90IGN1cnJlbnRseSBoYW5k
bGUgeEhDSSB3ZSBuZWVkCisgICAgICAgKiB0byBtYWtlIHN1cmUgaXQgaXMgZGlzYWJsZWQgYW5k
IHRoZSBwb3J0cyBwdXQgaW4gMi4wIG1vZGUuCisgICAgICAgKiBUbyBiZSByZW1vdmVkIHdoZW4g
eEhDSSBpcyBwcm9wZXJseSBpbnRyb2R1Y2VkLgorICAgICAgICovCisgICAgICBpZiAoY2xhc3Mg
PT0gMHgwYyAmJiBzdWJjbGFzcyA9PSAweDAzICYmIGludGVyZiA9PSAweDMwKSAKKyAgICAgICAg
eworICAgICAgICAgIGFkZHIgPSBncnViX3BjaV9tYWtlX2FkZHJlc3MgKGRldiwgR1JVQl9YSENJ
X1BDSV9VU0IzX1BTU0VOKTsKKyAgICAgICAgICBncnViX3BjaV93cml0ZV93b3JkIChhZGRyLCAw
eDApOworICAgICAgICAgIGdydWJfcGNpX3JlYWRfd29yZChhZGRyKTsKKyAgICAgICAgICBhZGRy
ID0gZ3J1Yl9wY2lfbWFrZV9hZGRyZXNzIChkZXYsIEdSVUJfWEhDSV9QQ0lfWFVTQjJQUik7Cisg
ICAgICAgICAgZ3J1Yl9wY2lfd3JpdGVfd29yZCAoYWRkciwgMHgwKTsKKyAgICAgICAgICBncnVi
X3BjaV9yZWFkX3dvcmQoYWRkcik7CisgICAgICAgIH0KKwogICAgICAgLyogSWYgdGhpcyBpcyBu
b3QgYW4gRUhDSSBjb250cm9sbGVyLCBqdXN0IHJldHVybi4gICovCiAgICAgICBpZiAoY2xhc3Mg
IT0gMHgwYyB8fCBzdWJjbGFzcyAhPSAweDAzIHx8IGludGVyZiAhPSAweDIwKQogCXJldHVybiAw
Owo=

--_002_BBCDB0B9B472124D9EED8CB900AA04CA1F9647ACcorpappl747corp_--

