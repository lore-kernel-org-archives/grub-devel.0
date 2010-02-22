Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Njhsl-0003eP-Un
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2010 18:40:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Njhsj-0003dt-MP
	for grub-devel@gnu.org; Mon, 22 Feb 2010 18:40:05 -0500
Received: from [140.186.70.92] (port=40131 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Njhsi-0003dR-IG
	for grub-devel@gnu.org; Mon, 22 Feb 2010 18:40:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <nparhar@gmail.com>) id 1Njhsh-0007T5-LG
	for grub-devel@gnu.org; Mon, 22 Feb 2010 18:40:04 -0500
Received: from mail-iw0-f199.google.com ([209.85.223.199]:48093)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <nparhar@gmail.com>) id 1Njhsg-0007Ss-Iv
	for grub-devel@gnu.org; Mon, 22 Feb 2010 18:40:03 -0500
Received: by iwn37 with SMTP id 37so2892048iwn.24
	for <grub-devel@gnu.org>; Mon, 22 Feb 2010 15:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=ReznnO6trgtqGqdlzPANUYw9tLGFsIo1lpFVg5VF970=;
	b=vRpvrhnl8BD/WntDYv0GzbatjzqiGkapT1vCQULyRY4ESgKCEKAfTzKN5WXb29Ol/I
	HDwjsLbIF+mS8J/hPwCXYoOiP20YHozXSXXa8qaBru6BSXjfs0ds7vaFSc9OnVi7C5H/
	Mnmvvyx4iEVagLfwtARiHD/EE76C60HyaIu/M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=KUXtmh89hhqz1WI3lNd1f8ZbyMcF84AJMd7bMvFm+NynOR7FM/WTLYPJ2wltUtzV1x
	wrCfxsrrBHOgM03bojOxnPjueGPLN0mhbauvzFFUZfI/uiXszjO9zBQadH6YSkEUIOl3
	X9BG0H+gTh8ouOz8LIVetWqBB6IEZIrz4fIEQ=
MIME-Version: 1.0
Received: by 10.231.156.80 with SMTP id v16mr2295309ibw.79.1266882001506; Mon, 
	22 Feb 2010 15:40:01 -0800 (PST)
Date: Mon, 22 Feb 2010 15:40:01 -0800
Message-ID: <d04e16b71002221540p5664441auc4b1deb61839ecfd@mail.gmail.com>
From: Navdeep Parhar <nparhar@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=001636ed793fac12b8048038f3cd
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] grub + FreeBSD's loader(8) + ZFS root
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 22 Feb 2010 23:40:06 -0000

--001636ed793fac12b8048038f3cd
Content-Type: text/plain; charset=ISO-8859-1

Hello grub-devel,

Right now it's not possible to boot using FreeBSD's loader(8) from a ZFS
root filesystem.  Grub doesn't indicate to the loader that there is a
ZFS root involved and consequently the loader fails to find the kernel.
The attached patch fixes this.  It does not affect those that boot the
kernel directly.  This is only for users that want to boot using
FreeBSD's loader.

Why would you want to?  IMHO it is much simpler to boot indirectly using
the loader because in that case grub does not have to deal with
device.hints, kernel modules, kFreeBSD.xxx style variables,
/boot/zfs/zpool.cache, etc.  As a FreeBSD user, I'm used to putting this
information in the "normal" config files (/boot/loader.conf, device.hints,
etc.) and not in a grub.cfg file. Grub only needs to know where the loader
is, nothing else:

menuentry "FreeBSD 8" {
       search -s -l fbsd8
       kfreebsd -D /@/boot/zfsloader
}
(fbsd8 is the name of the ZFS root pool)

Let me know if you have any questions.  Once again, if you load the
kernel directly and want to load modules and set kFreeBSD.foo.bar=...
yourself, all that will continue to work.

Regards,
Navdeep

--001636ed793fac12b8048038f3cd
Content-Type: application/octet-stream; name="grub+zfsloader.diff"
Content-Disposition: attachment; filename="grub+zfsloader.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g5zwqdu10

ZGlmZiAtciA1OTgxNGM0ZmVkNDAgLXIgMjE2OTJhNTFjZWJiIGxvYWRlci9pMzg2L2JzZC5jCi0t
LSBhL2xvYWRlci9pMzg2L2JzZC5jCVRodSBGZWIgMTggMTM6NDQ6MjUgMjAxMCAtMDgwMAorKysg
Yi9sb2FkZXIvaTM4Ni9ic2QuYwlTdW4gRmViIDIxIDE2OjM0OjM5IDIwMTAgLTA4MDAKQEAgLTU0
LDYgKzU0LDcgQEAKIHN0YXRpYyBncnViX2RsX3QgbXlfbW9kOwogc3RhdGljIGdydWJfYWRkcl90
IGVudHJ5LCBlbnRyeV9oaSwga2Vybl9zdGFydCwga2Vybl9lbmQ7CiBzdGF0aWMgZ3J1Yl91aW50
MzJfdCBib290ZmxhZ3M7CitzdGF0aWMgZ3J1Yl91aW50NjRfdCB6cG9vbF9ndWlkID0gMDsKIHN0
YXRpYyBjaGFyICptb2RfYnVmOwogc3RhdGljIGdydWJfdWludDMyX3QgbW9kX2J1Zl9sZW4sIG1v
ZF9idWZfbWF4LCBrZXJuX2VuZF9tZG9mczsKIHN0YXRpYyBpbnQgaXNfZWxmX2tlcm5lbCwgaXNf
NjRiaXQ7CkBAIC01NTksNyArNTYwLDcgQEAKICAgICB9CiAgIGVsc2UKICAgICBncnViX3VuaXhf
cmVhbF9ib290IChlbnRyeSwgYm9vdGZsYWdzIHwgRlJFRUJTRF9SQl9CT09USU5GTywgYm9vdGRl
diwKLQkJCSAwLCAwLCAwLCAmYmksIGJpLnRhZ3MsIGtlcm5fZW5kKTsKKwkJCSB6cG9vbF9ndWlk
ID8gNCA6IDAsIHpwb29sX2d1aWQsICZiaSwgYmkudGFncywga2Vybl9lbmQpOwogCiAgIC8qIE5v
dCByZWFjaGVkLiAgKi8KICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CkBAIC03NDIsNiArNzQzLDcg
QEAKIAogICBncnViX2ZyZWUgKG5ldGJzZF9yb290KTsKICAgbmV0YnNkX3Jvb3QgPSBOVUxMOwor
ICB6cG9vbF9ndWlkID0gMDsKIAogICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKIH0KQEAgLTk1NCw2
ICs5NTYsMzAgQEAKICAgcmV0dXJuIHJlc3VsdDsKIH0KIAorc3RhdGljIHZvaWQKK2dydWJfZmV0
Y2hfenBvb2xfZ3VpZCh2b2lkKQoreworICBncnViX2RldmljZV90IGRldjsKKyAgZ3J1Yl9mc190
IGZzOworICBjaGFyICp1dWlkID0gTlVMTDsKKworICBkZXYgPSBncnViX2RldmljZV9vcGVuIChO
VUxMKTsKKyAgaWYgKCEgZGV2KQorICAgIHJldHVybjsKKworICBmcyA9IGdydWJfZnNfcHJvYmUg
KGRldik7CisgIGlmICghIGZzKQorICAgIHJldHVybjsKKworICBpZiAoZ3J1Yl9zdHJjbXAoZnMt
Pm5hbWUsICJ6ZnMiKSAhPSAwIHx8CisgICAgICAhIGZzLT51dWlkIHx8IGZzLT51dWlkIChkZXYs
ICZ1dWlkKSB8fCAhdXVpZCkKKyAgICByZXR1cm47CisKKyAgenBvb2xfZ3VpZCA9IGdydWJfc3Ry
dG91bGwodXVpZCwgTlVMTCwgMTYpOworCisgIGdydWJfZnJlZSAodXVpZCk7Cit9CisKIHN0YXRp
YyBncnViX2Vycl90CiBncnViX2NtZF9mcmVlYnNkIChncnViX2V4dGNtZF90IGNtZCwgaW50IGFy
Z2MsIGNoYXIgKmFyZ3ZbXSkKIHsKQEAgLTEwMTIsNiArMTAzOCw3IEBACiAJICAgIHJldHVybiBl
cnI7CiAJfQogICAgICAgZ3J1Yl9sb2FkZXJfc2V0IChncnViX2ZyZWVic2RfYm9vdCwgZ3J1Yl9i
c2RfdW5sb2FkLCAxKTsKKyAgICAgIGdydWJfZmV0Y2hfenBvb2xfZ3VpZCgpOwogICAgIH0KIAog
ICByZXR1cm4gZ3J1Yl9lcnJubzsK
--001636ed793fac12b8048038f3cd--


