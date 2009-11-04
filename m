Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N5hlm-0003CH-Nd
	for mharc-grub-devel@gnu.org; Wed, 04 Nov 2009 10:27:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N5hlk-0003AL-Ah
	for grub-devel@gnu.org; Wed, 04 Nov 2009 10:27:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N5hlf-00037O-Fu
	for grub-devel@gnu.org; Wed, 04 Nov 2009 10:27:32 -0500
Received: from [199.232.76.173] (port=58525 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N5hlf-00037E-8k
	for grub-devel@gnu.org; Wed, 04 Nov 2009 10:27:27 -0500
Received: from sif.is.scarlet.be ([193.74.71.28]:54397)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <rubisher@scarlet.be>) id 1N5hle-0001rc-Lc
	for grub-devel@gnu.org; Wed, 04 Nov 2009 10:27:27 -0500
Received: from webmail.scarlet.be (gresham.is.scarlet.be [193.74.71.215])
	by sif.is.scarlet.be (8.14.2/8.14.2) with ESMTP id nA4FROfG027452
	for <grub-devel@gnu.org>; Wed, 4 Nov 2009 16:27:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=scarlet.be; s=scarlet;
	t=1257348444; bh=pAhpB8S1Kyg36hCbeprTgoXy6pTx2oFDVxb7/2GeBFE=;
	h=MIME-Version:Date:From:To:Subject:Message-ID:Content-Type;
	b=dhOaIlH/5/yjxoAOMAjhQxLhMuaAOXSggYyOrOUxAULdW6ucenGr/ePSgxTmRijjQ
	JP1tUDXSL3qTR7TahPgNM6R57wu1ZOT6cmo8mg2TrOZ9l7H12Vt7brqk6V6R1vXV7O
	l3rUfsRN970udr5nRypRLodh/vjHKjcS8xb/gSUM=
MIME-Version: 1.0
Received: from 57-67-177-38.mastercard.com [57.67.177.38]
	with HTTP/1.1 (POST); Wed, 04 Nov 2009 16:27:24 +0100
Date: Wed, 04 Nov 2009 16:27:24 +0100
From: rubisher <rubisher@scarlet.be>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <b7476defff34672a1fc76bb75da73b75@scarlet.be>
X-Sender: rubisher@scarlet.be
User-Agent: Scarlet Webmail
Content-Type: multipart/mixed;
	boundary="=_3b6dbcb7e332aea00dc2f4a6af0ba707"
X-DCC-scarlet.be-Metrics: sif 20001; Body=1 Fuz1=1 Fuz2=1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [patch proposal] cursor-on/off seems to me only available for olps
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
X-List-Received-Date: Wed, 04 Nov 2009 15:27:32 -0000

--=_3b6dbcb7e332aea00dc2f4a6af0ba707
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset=UTF-8

Hello all,

In another thread, I was annoying by strange and annoying messages
"cursor-on cursor-on word unknown" when booting any grub2 trunk, branch or
what ever release >= 1.97~beta3 on my lpar

After few reading on OpenFirmware, I figure out that's just because those
'word' (in forth's terms of my OF) are not implemented (as most probably
not more on some other OBP).

This follwong patch proposal works fine for my env but may be not the
better way to work.

Tia for further attention,
    J.

--- ./include/grub/ieee1275/ieee1275.h.orig     2009-11-02 
13:45:57.000000000 +0000
+++ ./include/grub/ieee1275/ieee1275.h  2009-11-04 11:30:12.000000000 
+0000
@@ -67,6 +67,7 @@
 
 extern grub_ieee1275_phandle_t EXPORT_VAR(grub_ieee1275_chosen);
 extern grub_ieee1275_ihandle_t EXPORT_VAR(grub_ieee1275_mmu);
+extern int EXPORT_VAR(grub_ieee1275_is_olpc);
 extern int (* EXPORT_VAR(grub_ieee1275_entry_fn)) (void *);
 
 enum grub_ieee1275_flag
--- ./kern/ieee1275/cmain.c.orig        2009-11-04 12:33:27.000000000 
+0000
+++ ./kern/ieee1275/cmain.c     2009-11-04 12:35:21.000000000 +0000
@@ -27,6 +27,7 @@
 
 grub_ieee1275_phandle_t grub_ieee1275_chosen;
 grub_ieee1275_ihandle_t grub_ieee1275_mmu;
+int grub_ieee1275_is_olpc=0;
 
 static grub_uint32_t grub_ieee1275_flags;
 

@@ -58,7 +59,6 @@
   grub_uint32_t realmode = 0;
   char tmp[32];
   int is_smartfirmware = 0;
-  int is_olpc = 0;
 
   grub_ieee1275_finddevice ("/", &root);
   grub_ieee1275_finddevice ("/options", &options);
@@ -77,7 +77,7 @@
   rc = grub_ieee1275_get_property (root, "architecture",
                                   tmp, sizeof (tmp), 0);
   if (rc >= 0 && !grub_strcmp (tmp, "OLPC"))
-    is_olpc = 1;
+    grub_ieee1275_is_olpc = 1;
 
   if (is_smartfirmware)
     {
@@ -111,7 +111,7 @@
        }
     }
 
-  if (is_olpc)
+  if (grub_ieee1275_is_olpc)
     {
       /* OLPC / XO laptops have three kinds of storage devices:
 
--- term/ieee1275/ofconsole.c.orig      2009-11-02 13:45:58.000000000 
+0000
+++ term/ieee1275/ofconsole.c   2009-11-04 12:19:45.000000000 +0000
@@ -324,11 +324,14 @@
 static void
 grub_ofconsole_setcursor (int on)
 {
-  /* Understood by the Open Firmware flavour in OLPC.  */
-  if (on)
-    grub_ieee1275_interpret ("cursor-on", 0);
-  else
-    grub_ieee1275_interpret ("cursor-off", 0);
+  if (grub_ieee1275_is_olpc)
+    {
+      /* Understood by the Open Firmware flavour in OLPC.  */
+      if (on)
+        grub_ieee1275_interpret ("cursor-on", 0);
+      else
+        grub_ieee1275_interpret ("cursor-off", 0);
+    }
 }
 
 static void



--=_3b6dbcb7e332aea00dc2f4a6af0ba707
Content-Transfer-Encoding: base64
Content-Type: text/html; charset=UTF-8;
 name="Message en HTML";
Content-Disposition: attachment;
 filename="Message en HTML";

DQo8YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4tLS0gLi91dGlsL2dydWItbWtj
b25maWdfbGliLmluLm9yaWcNCiZuYnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwOzIwMDktMTEtMDQg
MTA6MzQ6MjcuMDAwMDAwMDAwICswMDAwPC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291
cmllciBOZXciPisrKyAuL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4gJm5ic3A7DQombmJzcDsg
Jm5ic3A7ICZuYnNwOzIwMDktMTEtMDQgMTA6NDI6MDEuMDAwMDAwMDAwICswMDAwPC9mb250Pjxi
cj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPkBAIC0zMiw3ICszMiw3IEBAPC9mb250
Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwOzwvZm9udD48YnI+PGZv
bnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4mbmJzcDttYWtlX3N5c3RlbV9wYXRoX3JlbGF0
aXZlX3RvX2l0c19yb290DQooKTwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIg
TmV3Ij4mbmJzcDt7PC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPi0g
Jm5ic3A7cGF0aCA9ICZxdW90O2BncnViLW1rcmVscGF0aA0KJDFgJnF1b3Q7PC9mb250Pjxicj48
Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPisgJm5ic3A7cGF0aD0mcXVvdDtgZ3J1Yi1t
a3JlbHBhdGgNCiQxYCZxdW90OzwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIg
TmV3Ij4mbmJzcDs8L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVyIE5ldyI+Jm5i
c3A7ICZuYnNwO2Nhc2UgJnF1b3Q7YHVuYW1lIDImZ3Q7L2Rldi9udWxsYCZxdW90Ow0KaW48L2Zv
bnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVyIE5ldyI+Jm5ic3A7ICZuYnNwOyAmbmJz
cDtDWUdXSU4qKTwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9InNhbnMtc2VyaWYiPj09PSAm
bHQ7Jmd0OyA9PT08L2ZvbnQ+PGJyPjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXci
Pi0tLSAuL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oLm9yaWcNCiZuYnNwOyAmbmJz
cDsgJm5ic3A7ICZuYnNwOzIwMDktMTEtMDIgMTM6NDU6NTcuMDAwMDAwMDAwICswMDAwPC9mb250
Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPisrKyAuL2luY2x1ZGUvZ3J1Yi9p
ZWVlMTI3NS9pZWVlMTI3NS5oDQombmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsyMDA5LTExLTA0
IDExOjMwOjEyLjAwMDAwMDAwMCArMDAwMDwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNv
dXJpZXIgTmV3Ij5AQCAtNjcsNiArNjcsNyBAQDwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9
IkNvdXJpZXIgTmV3Ij4mbmJzcDs8L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVy
IE5ldyI+Jm5ic3A7ZXh0ZXJuIGdydWJfaWVlZTEyNzVfcGhhbmRsZV90DQpFWFBPUlRfVkFSKGdy
dWJfaWVlZTEyNzVfY2hvc2VuKTs8L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVy
IE5ldyI+Jm5ic3A7ZXh0ZXJuIGdydWJfaWVlZTEyNzVfaWhhbmRsZV90DQpFWFBPUlRfVkFSKGdy
dWJfaWVlZTEyNzVfbW11KTs8L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVyIE5l
dyI+K2V4dGVybiBpbnQgRVhQT1JUX1ZBUihncnViX2llZWUxMjc1X2lzX29scGMpOzwvZm9udD48
YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4mbmJzcDtleHRlcm4gaW50ICgqIEVY
UE9SVF9WQVIoZ3J1Yl9pZWVlMTI3NV9lbnRyeV9mbikpDQoodm9pZCAqKTs8L2ZvbnQ+PGJyPjxm
b250IHNpemU9MiBmYWNlPSJDb3VyaWVyIE5ldyI+Jm5ic3A7PC9mb250Pjxicj48Zm9udCBzaXpl
PTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwO2VudW0gZ3J1Yl9pZWVlMTI3NV9mbGFnPC9mb250
Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPi0tLSAuL2tlcm4vaWVlZTEyNzUv
Y21haW4uYy5vcmlnICZuYnNwOw0KJm5ic3A7ICZuYnNwOyAmbmJzcDsyMDA5LTExLTA0IDEyOjMz
OjI3LjAwMDAwMDAwMCArMDAwMDwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIg
TmV3Ij4rKysgLi9rZXJuL2llZWUxMjc1L2NtYWluLmMgJm5ic3A7DQombmJzcDsgJm5ic3A7ICZu
YnNwOzIwMDktMTEtMDQgMTI6MzU6MjEuMDAwMDAwMDAwICswMDAwPC9mb250Pjxicj48Zm9udCBz
aXplPTIgZmFjZT0iQ291cmllciBOZXciPkBAIC0yNyw2ICsyNyw3IEBAPC9mb250Pjxicj48Zm9u
dCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwOzwvZm9udD48YnI+PGZvbnQgc2l6ZT0y
IGZhY2U9IkNvdXJpZXIgTmV3Ij4mbmJzcDtncnViX2llZWUxMjc1X3BoYW5kbGVfdCBncnViX2ll
ZWUxMjc1X2Nob3Nlbjs8L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVyIE5ldyI+
Jm5ic3A7Z3J1Yl9pZWVlMTI3NV9paGFuZGxlX3QgZ3J1Yl9pZWVlMTI3NV9tbXU7PC9mb250Pjxi
cj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPitpbnQgZ3J1Yl9pZWVlMTI3NV9pc19v
bHBjPTA7PC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwOzwv
Zm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4mbmJzcDtzdGF0aWMgZ3J1
Yl91aW50MzJfdCBncnViX2llZWUxMjc1X2ZsYWdzOzwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZh
Y2U9IkNvdXJpZXIgTmV3Ij4mbmJzcDs8L2ZvbnQ+PGJyPjxicj48Zm9udCBzaXplPTIgZmFjZT0i
Q291cmllciBOZXciPkBAIC01OCw3ICs1OSw2IEBAPC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFj
ZT0iQ291cmllciBOZXciPiZuYnNwOyAmbmJzcDtncnViX3VpbnQzMl90IHJlYWxtb2RlDQo9IDA7
PC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwOyAmbmJzcDtj
aGFyIHRtcFszMl07PC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPiZu
YnNwOyAmbmJzcDtpbnQgaXNfc21hcnRmaXJtd2FyZSA9DQowOzwvZm9udD48YnI+PGZvbnQgc2l6
ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4tICZuYnNwO2ludCBpc19vbHBjID0gMDs8L2ZvbnQ+PGJy
Pjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVyIE5ldyI+Jm5ic3A7PC9mb250Pjxicj48Zm9udCBz
aXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwOyAmbmJzcDtncnViX2llZWUxMjc1X2ZpbmRk
ZXZpY2UNCigmcXVvdDsvJnF1b3Q7LCAmYW1wO3Jvb3QpOzwvZm9udD48YnI+PGZvbnQgc2l6ZT0y
IGZhY2U9IkNvdXJpZXIgTmV3Ij4mbmJzcDsgJm5ic3A7Z3J1Yl9pZWVlMTI3NV9maW5kZGV2aWNl
DQooJnF1b3Q7L29wdGlvbnMmcXVvdDssICZhbXA7b3B0aW9ucyk7PC9mb250Pjxicj48Zm9udCBz
aXplPTIgZmFjZT0iQ291cmllciBOZXciPkBAIC03Nyw3ICs3Nyw3IEBAPC9mb250Pjxicj48Zm9u
dCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwOyAmbmJzcDtyYyA9IGdydWJfaWVlZTEy
NzVfZ2V0X3Byb3BlcnR5DQoocm9vdCwgJnF1b3Q7YXJjaGl0ZWN0dXJlJnF1b3Q7LDwvZm9udD48
YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4mbmJzcDsgJm5ic3A7ICZuYnNwOyAm
bmJzcDsgJm5ic3A7DQombmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAm
bmJzcDsgJm5ic3A7DQombmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7IHRtcCwgJm5i
c3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7c2l6ZW9mDQoodG1wKSwgMCk7PC9mb250Pjxicj48Zm9u
dCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwOyAmbmJzcDtpZiAocmMgJmd0Oz0gMCAm
YW1wOyZhbXA7DQohZ3J1Yl9zdHJjbXAgKHRtcCwgJnF1b3Q7T0xQQyZxdW90OykpPC9mb250Pjxi
cj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPi0gJm5ic3A7ICZuYnNwO2lzX29scGMg
PSAxOzwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4rICZuYnNwOyAm
bmJzcDtncnViX2llZWUxMjc1X2lzX29scGMNCj0gMTs8L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBm
YWNlPSJDb3VyaWVyIE5ldyI+Jm5ic3A7PC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291
cmllciBOZXciPiZuYnNwOyAmbmJzcDtpZiAoaXNfc21hcnRmaXJtd2FyZSk8L2ZvbnQ+PGJyPjxm
b250IHNpemU9MiBmYWNlPSJDb3VyaWVyIE5ldyI+Jm5ic3A7ICZuYnNwOyAmbmJzcDt7PC9mb250
Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPkBAIC0xMTEsNyArMTExLDcgQEA8
L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVyIE5ldyI+Jm5ic3A7ICZuYnNwOyAm
bmJzcDsgJm5ic3A7ICZuYnNwO308L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVy
IE5ldyI+Jm5ic3A7ICZuYnNwOyAmbmJzcDt9PC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0i
Q291cmllciBOZXciPiZuYnNwOzwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIg
TmV3Ij4tICZuYnNwO2lmIChpc19vbHBjKTwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNv
dXJpZXIgTmV3Ij4rICZuYnNwO2lmIChncnViX2llZWUxMjc1X2lzX29scGMpPC9mb250Pjxicj48
Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwOyAmbmJzcDsgJm5ic3A7ezwvZm9u
dD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4mbmJzcDsgJm5ic3A7ICZuYnNw
OyAmbmJzcDsvKiBPTFBDDQovIFhPIGxhcHRvcHMgaGF2ZSB0aHJlZSBraW5kcyBvZiBzdG9yYWdl
IGRldmljZXM6PC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNw
OzwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4tLS0gdGVybS9pZWVl
MTI3NS9vZmNvbnNvbGUuYy5vcmlnDQombmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsyMDA5LTEx
LTAyIDEzOjQ1OjU4LjAwMDAwMDAwMCArMDAwMDwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9
IkNvdXJpZXIgTmV3Ij4rKysgdGVybS9pZWVlMTI3NS9vZmNvbnNvbGUuYyAmbmJzcDsNCiZuYnNw
OyAmbmJzcDsgJm5ic3A7MjAwOS0xMS0wNCAxMjoxOTo0NS4wMDAwMDAwMDAgKzAwMDA8L2ZvbnQ+
PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVyIE5ldyI+QEAgLTMyNCwxMSArMzI0LDE0IEBA
PC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwO3N0YXRpYyB2
b2lkPC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwO2dydWJf
b2Zjb25zb2xlX3NldGN1cnNvciAoaW50DQpvbik8L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNl
PSJDb3VyaWVyIE5ldyI+Jm5ic3A7ezwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJp
ZXIgTmV3Ij4tICZuYnNwOy8qIFVuZGVyc3Rvb2QgYnkgdGhlIE9wZW4gRmlybXdhcmUNCmZsYXZv
dXIgaW4gT0xQQy4gJm5ic3A7Ki88L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVy
IE5ldyI+LSAmbmJzcDtpZiAob24pPC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmll
ciBOZXciPi0gJm5ic3A7ICZuYnNwO2dydWJfaWVlZTEyNzVfaW50ZXJwcmV0DQooJnF1b3Q7Y3Vy
c29yLW9uJnF1b3Q7LCAwKTs8L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVyIE5l
dyI+LSAmbmJzcDtlbHNlPC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXci
Pi0gJm5ic3A7ICZuYnNwO2dydWJfaWVlZTEyNzVfaW50ZXJwcmV0DQooJnF1b3Q7Y3Vyc29yLW9m
ZiZxdW90OywgMCk7PC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291cmllciBOZXciPisg
Jm5ic3A7aWYgKGdydWJfaWVlZTEyNzVfaXNfb2xwYyk8L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBm
YWNlPSJDb3VyaWVyIE5ldyI+KyAmbmJzcDsgJm5ic3A7ezwvZm9udD48YnI+PGZvbnQgc2l6ZT0y
IGZhY2U9IkNvdXJpZXIgTmV3Ij4rICZuYnNwOyAmbmJzcDsgJm5ic3A7LyogVW5kZXJzdG9vZA0K
YnkgdGhlIE9wZW4gRmlybXdhcmUgZmxhdm91ciBpbiBPTFBDLiAmbmJzcDsqLzwvZm9udD48YnI+
PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4rICZuYnNwOyAmbmJzcDsgJm5ic3A7aWYg
KG9uKTwvZm9udD48YnI+PGZvbnQgc2l6ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4rICZuYnNwOyAm
bmJzcDsgJm5ic3A7ICZuYnNwO2dydWJfaWVlZTEyNzVfaW50ZXJwcmV0DQooJnF1b3Q7Y3Vyc29y
LW9uJnF1b3Q7LCAwKTs8L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJDb3VyaWVyIE5ldyI+
KyAmbmJzcDsgJm5ic3A7ICZuYnNwO2Vsc2U8L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBmYWNlPSJD
b3VyaWVyIE5ldyI+KyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDtncnViX2llZWUxMjc1X2lu
dGVycHJldA0KKCZxdW90O2N1cnNvci1vZmYmcXVvdDssIDApOzwvZm9udD48YnI+PGZvbnQgc2l6
ZT0yIGZhY2U9IkNvdXJpZXIgTmV3Ij4rICZuYnNwOyAmbmJzcDt9PC9mb250Pjxicj48Zm9udCBz
aXplPTIgZmFjZT0iQ291cmllciBOZXciPiZuYnNwO308L2ZvbnQ+PGJyPjxmb250IHNpemU9MiBm
YWNlPSJDb3VyaWVyIE5ldyI+Jm5ic3A7PC9mb250Pjxicj48Zm9udCBzaXplPTIgZmFjZT0iQ291
cmllciBOZXciPiZuYnNwO3N0YXRpYyB2b2lkPC9mb250PjxCUj4NCjxCUj4NCkNPTkZJREVOVElB
TElUWSBOT1RJQ0U8QlI+DQpUaGlzIGUtbWFpbCBtZXNzYWdlIGFuZCBhbnkgYXR0YWNobWVudHMg
YXJlIG9ubHkgZm9yIHRoZSB1c2Ugb2YgdGhlIGludGVuZGVkIHJlY2lwaWVudCBhbmQgbWF5IGNv
bnRhaW4gaW5mb3JtYXRpb24gdGhhdCBpcyBwcml2aWxlZ2VkLCBjb25maWRlbnRpYWwgb3IgZXhl
bXB0IGZyb20gZGlzY2xvc3VyZSB1bmRlciBhcHBsaWNhYmxlIGxhdy4gSWYgeW91IGFyZSBub3Qg
dGhlIGludGVuZGVkIHJlY2lwaWVudCwgYW55IGRpc2Nsb3N1cmUsIGRpc3RyaWJ1dGlvbiBvciBv
dGhlciB1c2Ugb2YgdGhpcyBlLW1haWwgbWVzc2FnZSBvciBhdHRhY2htZW50cyBpcyBwcm9oaWJp
dGVkLiBJZiB5b3UgaGF2ZSByZWNlaXZlZCB0aGlzIGUtbWFpbCBtZXNzYWdlIGluIGVycm9yLCBw
bGVhc2UgZGVsZXRlIGFuZCBub3RpZnkgdGhlIHNlbmRlciBpbW1lZGlhdGVseS4gVGhhbmsgeW91
LjxCUj4=
--=_3b6dbcb7e332aea00dc2f4a6af0ba707--



