Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDNFw-0004tE-5F
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 14:38:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDNFu-0004qH-F1
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:38:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDNFp-0004jz-KD
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:38:05 -0400
Received: from [199.232.76.173] (port=57102 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDNFp-0004jW-BJ
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:38:01 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:52189)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oliver.henshaw@gmail.com>) id 1MDNFo-0005jL-NU
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:38:00 -0400
Received: by ewy6 with SMTP id 6so5563803ewy.42
	for <grub-devel@gnu.org>; Sun, 07 Jun 2009 11:37:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=3KwJvNfSOJ6G6s2gImnlcC1xOF1gXJwNRKDWyRYx3Y4=;
	b=lYAWvekfcH9eqCDhTPS8oVxh8RTT4fwV/9/Z038x0TJlt/XDYuV1PepEszdzeT+EF6
	gjx52maoRvrv4tsWPtzL4desgQHg7ORXy5vtbMV0MGF+wb8ePyd1HRTGNwR52AeW7eLc
	ru5eeUdBUukXqqrrRnUlK6+bi8sUJmu+mn9kg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=xECl1fc7zmGfwCQIrR2UJ+gJAl1f+TlUicWABYoJiVZ8n3W0COK/Sk43zBCqxa7Y2/
	Er+7MIs11EI8OI6UEtLAyqCNAE+EbL/+gvWXoEFeOrv+l0S26D85sJvV05bR6TIIzneQ
	P9HLuot8EEB57OcautyZoiCGfiVASSFfxOma8=
MIME-Version: 1.0
Received: by 10.216.39.85 with SMTP id c63mr1990269web.103.1244399879316; Sun, 
	07 Jun 2009 11:37:59 -0700 (PDT)
Date: Sun, 7 Jun 2009 19:37:58 +0100
Message-ID: <6d6c12960906071137k6b66ec89iabd5efeb7aec8cb7@mail.gmail.com>
From: Oliver Henshaw <oliver.henshaw@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=0016365ee476c3f7af046bc66c5d
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Link usb controller struct only when initialised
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
X-List-Received-Date: Sun, 07 Jun 2009 18:38:06 -0000

--0016365ee476c3f7af046bc66c5d
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

When controller initialisation is aborted in grub_uhci_pci_iter
(grub_ohci_pci_iter) control
jumps to "fail:", where any allocated memory is freed. However, the
struct grub_uhci *u
(struct grub_ohci *o) for that controller remains linked to the list
of UHCI (OHCI)
controllers. This causes problems later, when grub iterates over
controllers to initialise
their ports.

The solution is to link only when the usb controller is successfully
initialised, and just
before returning from the function.

This patch is tested with real hardware and with qemu and the rescue image.


Thanks,
Oliver

--0016365ee476c3f7af046bc66c5d
Content-Type: text/x-patch; charset=US-ASCII; name="usb-link-struct-after-init.patch"
Content-Disposition: attachment; filename="usb-link-struct-after-init.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvo3ic4o0

Q2hhbmdlTG9nOgoKICAgICAgICAqIGJ1cy91c2Ivb2hjaS5jOiBMaW5rIHN0cnVjdCBvbmx5IGFm
dGVyIGluaXRpYWxpc2luZyBjb250cm9sbGVyLgogICAgICAgICogYnVzL3VzYi91aGNpLmM6IExp
a2V3aXNlLgoKSW5kZXg6IGJ1cy91c2Ivb2hjaS5jCj09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KLS0tIGJ1cy91c2Ivb2hj
aS5jCShyZXZpc2lvbiAyMjE2KQorKysgYnVzL3VzYi9vaGNpLmMJKHdvcmtpbmcgY29weSkKQEAg
LTE1Myw5ICsxNTMsNiBAQCBncnViX29oY2lfcGNpX2l0ZXIgKGludCBidXMsIGludCBkZXZpY2Us
IGludCBmdW5jLAogICBpZiAoISBvKQogICAgIHJldHVybiAxOwogCi0gIC8qIExpbmsgaW4gdGhl
IE9IQ0kuICAqLwotICBvLT5uZXh0ID0gb2hjaTsKLSAgb2hjaSA9IG87CiAgIG8tPmlvYmFzZSA9
IChncnViX3VpbnQzMl90ICopIGJhc2U7CiAKICAgLyogUmVzZXJ2ZSBtZW1vcnkgZm9yIHRoZSBI
Q0NBLiAgKi8KQEAgLTE4OSw2ICsxODYsMTAgQEAgZ3J1Yl9vaGNpX3BjaV9pdGVyIChpbnQgYnVz
LCBpbnQgZGV2aWNlLCBpbnQgZnVuYywKICAgZ3J1Yl9kcHJpbnRmICgib2hjaSIsICJPSENJIGVu
YWJsZTogMHglMDJ4XG4iLAogCQkoZ3J1Yl9vaGNpX3JlYWRyZWczMiAobywgR1JVQl9PSENJX1JF
R19DT05UUk9MKSA+PiA2KSAmIDMpOwogIAorICAvKiBsaW5rIHRvIG9oY2kgbm93IHRoYXQgaW5p
dGlhbGlzYXRpb24gaXMgc3VjY2Vzc2Z1bC4gKi8KKyAgby0+bmV4dCA9IG9oY2k7CisgIG9oY2kg
PSBvOworCiAgIHJldHVybiAwOwogCiAgZmFpbDoKSW5kZXg6IGJ1cy91c2IvdWhjaS5jCj09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT0KLS0tIGJ1cy91c2IvdWhjaS5jCShyZXZpc2lvbiAyMjE2KQorKysgYnVzL3VzYi91aGNp
LmMJKHdvcmtpbmcgY29weSkKQEAgLTE3Myw4ICsxNzMsNiBAQCBncnViX3VoY2lfcGNpX2l0ZXIg
KGludCBidXMsIGludCBkZXZpY2UsIGludCBmdW5jLAogICBpZiAoISB1KQogICAgIHJldHVybiAx
OwogCi0gIHUtPm5leHQgPSB1aGNpOwotICB1aGNpID0gdTsKICAgdS0+aW9iYXNlID0gYmFzZSAm
IEdSVUJfVUhDSV9JT01BU0s7CiAgIHUtPmZyYW1lbGlzdCA9IDA7CiAgIHUtPnFoID0gMDsKQEAg
LTI4Nyw2ICsyODUsMTAgQEAgZ3J1Yl91aGNpX3BjaV9pdGVyIChpbnQgYnVzLCBpbnQgZGV2aWNl
LCBpbnQgZnVuYywKICAgfQogI2VuZGlmCiAKKyAgLyogbGluayB0byB1aGNpIG5vdyB0aGF0IGlu
aXRpYWxpc2F0aW9uIGlzIHN1Y2Nlc3NmdWwuICovCisgIHUtPm5leHQgPSB1aGNpOworICB1aGNp
ID0gdTsKKwogICByZXR1cm4gMDsKIAogIGZhaWw6Cg==
--0016365ee476c3f7af046bc66c5d--


