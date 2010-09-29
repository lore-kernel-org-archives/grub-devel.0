Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0qBB-0000fj-3Y
	for mharc-grub-devel@gnu.org; Wed, 29 Sep 2010 02:30:13 -0400
Received: from [140.186.70.92] (port=51584 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0qB7-0000e6-Ik
	for grub-devel@gnu.org; Wed, 29 Sep 2010 02:30:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <vinaur@gmail.com>) id 1P0qB6-0001IY-Df
	for grub-devel@gnu.org; Wed, 29 Sep 2010 02:30:09 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:46559)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <vinaur@gmail.com>) id 1P0qB6-0001IF-BJ
	for grub-devel@gnu.org; Wed, 29 Sep 2010 02:30:08 -0400
Received: by qwb8 with SMTP id 8so148724qwb.0
	for <grub-devel@gnu.org>; Tue, 28 Sep 2010 23:30:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=2KPCfR1wp0rRG57bw56QKnfHzeMx1/4Y32Lrcl6BRUk=;
	b=wl9W2hFeuiDPJ/QqWriayObP4eg/Kbz2lKIr+F2yvmt+nASLMFinvI+wE3ARHwmfuE
	m7tzcxqVAC5/MdqSyVngifmKWLCKtMMGmFdVDvcJhCH5Ln5uT/ZpbPgvdUCzfGtTn90+
	hiqsz/ILNtyW8D5Wsmikazi5gWfhujlWbAxZw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=RpjzdNKIYS5oZX82WxMGkGqacGA9OzrqMYMYN+snaqIS14KVZgJYZr3mYd8ywNInHz
	zseGWxSfe4CwjHivc2WusjvDtT3RGr/5y/eJKPb3yuKFgITHxqPGDRYAKw6n2NAtItfg
	nnJBhtVTzlDhCa/eMDQT1ldz/R8K9kRR9oqlE=
Received: by 10.220.121.139 with SMTP id h11mr252450vcr.163.1285741804032;
	Tue, 28 Sep 2010 23:30:04 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.220.100.205 with HTTP; Tue, 28 Sep 2010 23:29:43 -0700 (PDT)
From: Aurimas Vinckevicius <vinaur@gmail.com>
Date: Wed, 29 Sep 2010 01:29:43 -0500
Message-ID: <AANLkTik-3zjJ+V7hg5JYqdwZ9X+gFLnkAwQfbu-viH11@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=0016369f9cfd80923204916017d5
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Documentation update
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
X-List-Received-Date: Wed, 29 Sep 2010 06:30:10 -0000

--0016369f9cfd80923204916017d5
Content-Type: multipart/alternative; boundary=0016369f9cfd80922a04916017d3

--0016369f9cfd80922a04916017d3
Content-Type: text/plain; charset=ISO-8859-1

GRUB_SAVEDEFAULT and grub-reboot with GRUB_DEFAULT=saved do not work if
grubenv file resides on an LVM partition or a RAID device, since those
cannot be written to. This patch adds a note regarding this issue into the
manual.

This is my first patch submission, so please let me know if I messed
something up. Thanks!

Aurimas

--0016369f9cfd80922a04916017d3
Content-Type: text/html; charset=ISO-8859-1

GRUB_SAVEDEFAULT and grub-reboot with GRUB_DEFAULT=saved do not work if grubenv file resides on an LVM partition or a RAID device, since those cannot be written to. This patch adds a note regarding this issue into the manual.<br>

<br>This is my first patch submission, so please let me know if I messed something up. Thanks!<br><br>Aurimas<br>

--0016369f9cfd80922a04916017d3--
--0016369f9cfd80923204916017d5
Content-Type: text/x-patch; charset=US-ASCII; name="grub.texi.patch"
Content-Disposition: attachment; filename="grub.texi.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gentejxk0

LS0tIGdydWIub2xkLnRleGkJMjAxMC0wOS0yOSAwMDo0NjoxNy4wMzI1MDM0MzggLTA1MDAKKysr
IGdydWIudGV4aQkyMDEwLTA5LTI5IDAxOjI1OjE2LjcyMjg3ODg4MiAtMDUwMApAQCAtMTAwMiw2
ICsxMDAyLDEwIEBAIElmIHlvdSBzZXQgdGhpcyB0byBAc2FtcHtzYXZlZH0sIHRoZW4gdGgKIHNh
dmVkIGJ5IEBzYW1we0dSVUJfU0FWRURFRkFVTFR9LCBAY29tbWFuZHtncnViLXNldC1kZWZhdWx0
fSwgb3IKIEBjb21tYW5ke2dydWItcmVib290fS4KIAorQ3VycmVudGx5IHVzaW5nIEBjb21tYW5k
e2dydWItcmVib290fSB3aXRoIEdSVUJfREVGQVVMVCBzZXQgdG8gQHNhbXB7c2F2ZWR9Cit3aWxs
IG5vdCByZXZlcnQgdG8gdGhlIG9yaWdpbmFsIGVudHJ5IHVwb24gc3Vic2VxdWVudCByZWJvb3Qg
aWYgdGhlIGdydWJlbnYKK2ZpbGUgcmVzaWRlcyBvbiBhbiBMVk0gcGFydGl0aW9uIG9yIGEgUkFJ
RCBkZXZpY2UuCisKIFRoZSBkZWZhdWx0IGlzIEBzYW1wezB9LgogCiBAaXRlbSBHUlVCX1NBVkVE
RUZBVUxUCkBAIC0xMDExLDYgKzEwMTUsOSBAQCB1c2VmdWwgaWYgQHNhbXB7R1JVQl9ERUZBVUxU
PXNhdmVkfTsgaXQgCiBAc2FtcHtHUlVCX0RFRkFVTFQ9c2F2ZWR9IGlzIHVzZWZ1bCB3aXRob3V0
IHRoaXMgb3B0aW9uLCBpbiBjb25qdW5jdGlvbiB3aXRoCiBAY29tbWFuZHtncnViLXNldC1kZWZh
dWx0fSBvciBAY29tbWFuZHtncnViLXJlYm9vdH0uICBVbnNldCBieSBkZWZhdWx0LgogCitDdXJy
ZW50bHkgdGhpcyBvcHRpb24gZG9lcyBub3Qgd29yayBpZiB0aGUgZ3J1YmVudiBmaWxlIChnZW5l
cmFsbHkgZm91bmQgaW4KK3RoZSAvYm9vdC9ncnViIGRpcmVjdG9yeSkgcmVzaWRlcyBvbiBhbiBM
Vk0gcGFydGl0aW9uIG9yIGEgUkFJRCBkZXZpY2UuCisKIEBpdGVtIEdSVUJfVElNRU9VVAogQm9v
dCB0aGUgZGVmYXVsdCBlbnRyeSB0aGlzIG1hbnkgc2Vjb25kcyBhZnRlciB0aGUgbWVudSBpcyBk
aXNwbGF5ZWQsIHVubGVzcwogYSBrZXkgaXMgcHJlc3NlZC4gIFRoZSBkZWZhdWx0IGlzIEBzYW1w
ezV9LiAgU2V0IHRvIEBzYW1wezB9IHRvIGJvb3QK
--0016369f9cfd80923204916017d5--

