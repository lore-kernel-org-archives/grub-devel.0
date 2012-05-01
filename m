Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SPICv-0003Lg-HM
	for mharc-grub-devel@gnu.org; Tue, 01 May 2012 14:53:53 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45678)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPICr-0003Bc-Rm
	for grub-devel@gnu.org; Tue, 01 May 2012 14:53:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPICo-0005V2-RO
	for grub-devel@gnu.org; Tue, 01 May 2012 14:53:49 -0400
Received: from mail-qa0-f41.google.com ([209.85.216.41]:64908)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPICo-0005Uj-HF
	for grub-devel@gnu.org; Tue, 01 May 2012 14:53:46 -0400
Received: by qabg27 with SMTP id g27so2539232qab.0
	for <grub-devel@gnu.org>; Tue, 01 May 2012 11:53:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=WhHEajf/irrhG7FRYazhB1rcRDbKrs5KmvQVV4+EBus=;
	b=GopOCKXDWTOahUVUZMzhRqCfdCN6Tq0wJ4IhuRnYkJKH4BP8V6Wc4pHraAksRHxvL4
	npLmBPFOzMx7XNxvzhFujCVA/TKo76h0HjbTgstcy2d0dy1ZBnNmAr+jCPDkd5u4WK5m
	G2A6qnBQLzkO8i2BO3tWKYarvPD1vHZ6gvUI3titTmjQEYeGnCBh8jxIsbB1gBLKuxAB
	XUawjVDXp+wg8scgfd96ItxZMX5jrFUrTHtm40J9qQf55ND3N2OBY4zXUUnplFF11Dla
	qfklEmUNFWQuIvqEqeOJc3ApWl8mYWVsIHpiQdJVcaAUdQQvydifnV9w90qFZFUZFph0
	jKyQ==
MIME-Version: 1.0
Received: by 10.224.52.68 with SMTP id h4mr21823601qag.55.1335898423877; Tue,
	01 May 2012 11:53:43 -0700 (PDT)
Received: by 10.229.222.197 with HTTP; Tue, 1 May 2012 11:53:43 -0700 (PDT)
Date: Wed, 2 May 2012 02:53:43 +0800
Message-ID: <CAF-6-Q3wDjwHRCmuAgc8BWkJaASjOH7RULbyxU7N0qywigSA7Q@mail.gmail.com>
Subject: Mysterious memory corruption bug
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=20cf3074afa802df3804befe17ad
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.41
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
X-List-Received-Date: Tue, 01 May 2012 18:53:52 -0000

--20cf3074afa802df3804befe17ad
Content-Type: text/plain; charset=ISO-8859-1

Hi,

Thanks to Vladimir's memory patch, it's actually quite easy to
reproduce mysterious issue.

First, there are two memory leaks in ip.c.

It allocates the rsm but never frees it. free_rsm frees its content,
but not the pointer itself. You can see it in printmem at ip.c:473
      rsm = grub_malloc (sizeof (*rsm));

Another problem is at ip.c:594:
  return handle_dgram (ret, card, src_hwaddress,
			       hwaddress, proto, &source, &dest,
			       ttl);
here, ret is netbuff. grub_netbuff_alloc get a buffer for both data
and header (data go first), so when it frees the data pointer, the
header goes away as well. But here, the header is allocated separately
so that it's not free using , you can see it from printmem at ip.c:580
      ret = grub_malloc (sizeof (*ret));

Now here's the tricky part, when i fix both problem, it actually when
you call this: (memdisk size is 19,180, just in case it matters).

testspeed /memdisk

So there must be a memory corruption somewhere. (It will not halt if
you skip the the second leak, but you can see the remaining buffer in
printmem).

BTW, you should add a grub_free_fragment call in testspeed to free the
rsm cache, just to make the printmem output a little cleaner.

These are the modules used to generate grub.efi, just in case it's relevant.

/grub-mkimage -d grub-core -o grub.efi -O x86_64-efi chain boot test
fat ntfs part_msdos normal ls echo efinet tftp http efinet reboot
testspeed printmem

-- 
Best wishes
Bean

--20cf3074afa802df3804befe17ad
Content-Type: text/plain; charset=US-ASCII; name="test.txt"
Content-Disposition: attachment; filename="test.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_h1parolb0

PT09IG1vZGlmaWVkIGZpbGUgJ2dydWItY29yZS9uZXQvaXAuYycKLS0tIGdydWItY29yZS9uZXQv
aXAuYwkyMDEyLTAyLTA5IDIyOjQzOjQzICswMDAwCisrKyBncnViLWNvcmUvbmV0L2lwLmMJMjAx
Mi0wNS0wMSAxODoyODo1OSArMDAwMApAQCAtMjQwLDcgKzI0MCw3IEBACiAJRk9SX05FVF9ORVRX
T1JLX0xFVkVMX0lOVEVSRkFDRVMgKGluZikKIAkgIGlmIChpbmYtPmNhcmQgPT0gY2FyZAogCSAg
ICAgICYmIGluZi0+YWRkcmVzcy50eXBlID09IEdSVUJfTkVUX05FVFdPUktfTEVWRUxfUFJPVE9D
T0xfREhDUF9SRUNWCi0JICAgICAgJiYgZ3J1Yl9uZXRfaHdhZGRyX2NtcCAoJmluZi0+aHdhZGRy
ZXNzLCBod2FkZHJlc3MpID09IDApCisJICAgICAgJiYgaW5mLT5od2FkZHJlc3MudHlwZSA9PSBH
UlVCX05FVF9MSU5LX0xFVkVMX1BST1RPQ09MX0VUSEVSTkVUKQogCSAgICB7CiAJICAgICAgaWYg
KHVkcGgtPmNoa3N1bSkKIAkJewpAQCAtMjU3LDE4ICsyNTcsMjUgQEAKIAkJCQkgICAgIkV4cGVj
dGVkICV4LCBnb3QgJXhcbiIsIAogCQkJCSAgICBncnViX2JlX3RvX2NwdTE2IChleHBlY3RlZCks
CiAJCQkJICAgIGdydWJfYmVfdG9fY3B1MTYgKGNoaykpOwotCQkgICAgICBncnViX25ldGJ1ZmZf
ZnJlZSAobmIpOwotCQkgICAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKKwkJICAgICAgYnJlYWs7
CiAJCSAgICB9CiAJCSAgdWRwaC0+Y2hrc3VtID0gY2hrOwogCQl9CiAKIAkgICAgICBlcnIgPSBn
cnViX25ldGJ1ZmZfcHVsbCAobmIsIHNpemVvZiAoKnVkcGgpKTsKIAkgICAgICBpZiAoZXJyKQot
CQlyZXR1cm4gZXJyOwotCSAgICAgIGdydWJfbmV0X3Byb2Nlc3NfZGhjcCAobmIsIGluZi0+Y2Fy
ZCk7Ci0JICAgICAgZ3J1Yl9uZXRidWZmX2ZyZWUgKG5iKTsKLQkgICAgICByZXR1cm4gR1JVQl9F
UlJfTk9ORTsKKwkJeworCQkgIGdydWJfbmV0YnVmZl9mcmVlIChuYik7CisJCSAgcmV0dXJuIGVy
cjsKKwkJfQorCSAgICAgIHN0cnVjdCBncnViX25ldF9ib290cF9wYWNrZXQgKmRoY3AgPQorCQko
c3RydWN0IGdydWJfbmV0X2Jvb3RwX3BhY2tldCAqKSBuYi0+ZGF0YTsKKwkgICAgICBpZiAoZ3J1
Yl9tZW1jbXAoaW5mLT5od2FkZHJlc3MubWFjLCAmZGhjcC0+bWFjX2FkZHIsCisJCQkgICAgICBz
aXplb2YoaW5mLT5od2FkZHJlc3MubWFjKSkgPT0gMCkKKwkJeworCQkgIGdydWJfbmV0X3Byb2Nl
c3NfZGhjcCAobmIsIGluZi0+Y2FyZCk7CisJCSAgYnJlYWs7CisJCX0KIAkgICAgfQogCWdydWJf
bmV0YnVmZl9mcmVlIChuYik7CiAJcmV0dXJuIEdSVUJfRVJSX05PTkU7CkBAIC0zNDQsMTkgKzM1
MSwzNCBAQAogICAgIH0KICAgZ3J1Yl9mcmVlIChyc20tPmFzbV9idWZmZXIpOwogICBncnViX3By
aW9yaXR5X3F1ZXVlX2Rlc3Ryb3kgKHJzbS0+cHEpOworICBncnViX2ZyZWUgKHJzbSk7CiB9CiAK
IHN0YXRpYyB2b2lkCiBmcmVlX29sZF9mcmFnbWVudHMgKHZvaWQpCiB7Ci0gIHN0cnVjdCByZWFz
c2VtYmxlICpyc20sICoqcHJldjsKKyAgc3RydWN0IHJlYXNzZW1ibGUgKnJzbSwgKipwcmV2LCAq
dG1wOwogICBncnViX3VpbnQ2NF90IGxpbWl0X3RpbWUgPSBncnViX2dldF90aW1lX21zICgpIC0g
OTAwMDA7CiAKLSAgZm9yIChwcmV2ID0gJnJlYXNzZW1ibGVzLCByc20gPSAqcHJldjsgcnNtOyBw
cmV2ID0gJnJzbS0+bmV4dCwgcnNtID0gKnByZXYpCisgIGZvciAocHJldiA9ICZyZWFzc2VtYmxl
cywgcnNtID0gKnByZXY7IHJzbTsKKyAgICAgICBwcmV2ID0gJnJzbS0+bmV4dCwgcnNtID0gKnBy
ZXYsIGZyZWVfcnNtICh0bXApKQogICAgIGlmIChyc20tPmxhc3RfdGltZSA8IGxpbWl0X3RpbWUp
CiAgICAgICB7CiAJKnByZXYgPSByc20tPm5leHQ7Ci0JZnJlZV9yc20gKHJzbSk7CisJdG1wID0g
cnNtOwkKKyAgICAgIH0KK30KKwordm9pZAorZ3J1Yl9mcmVlX2ZyYWdtZW50cyAodm9pZCkKK3sK
KyAgc3RydWN0IHJlYXNzZW1ibGUgKnJzbSwgKipwcmV2LCAqdG1wOworCisgIGZvciAocHJldiA9
ICZyZWFzc2VtYmxlcywgcnNtID0gKnByZXY7IHJzbTsKKyAgICAgICBwcmV2ID0gJnJzbS0+bmV4
dCwgcnNtID0gKnByZXYsIGZyZWVfcnNtICh0bXApKQorICAgICAgeworCSpwcmV2ID0gcnNtLT5u
ZXh0OworCXRtcCA9IHJzbTsKICAgICAgIH0KIH0KIApAQCAtNTcwLDkgKzU5MiwxNCBAQAogICAg
ICAgZGVzdC50eXBlID0gR1JVQl9ORVRfTkVUV09SS19MRVZFTF9QUk9UT0NPTF9JUFY0OwogICAg
ICAgZGVzdC5pcHY0ID0gZHN0OwogCi0gICAgICByZXR1cm4gaGFuZGxlX2RncmFtIChyZXQsIGNh
cmQsIHNyY19od2FkZHJlc3MsCi0JCQkgICBod2FkZHJlc3MsIHByb3RvLCAmc291cmNlLCAmZGVz
dCwKLQkJCSAgIHR0bCk7CisgICAgICB7CisJZ3J1Yl9lcnJfdCByZXN1bHQ7CQorCXJlc3VsdCA9
IGhhbmRsZV9kZ3JhbSAocmV0LCBjYXJkLCBzcmNfaHdhZGRyZXNzLAorCQkJICAgICAgIGh3YWRk
cmVzcywgcHJvdG8sICZzb3VyY2UsICZkZXN0LAorCQkJICAgICAgIHR0bCk7CisJZ3J1Yl9mcmVl
IChyZXQpOworCXJldHVybiByZXN1bHQ7CisgICAgICB9CiAgICAgfQogfQogCgo9PT0gbW9kaWZp
ZWQgZmlsZSAnZ3J1Yi1jb3JlL25ldC90ZnRwLmMnCi0tLSBncnViLWNvcmUvbmV0L3RmdHAuYwky
MDEyLTAyLTEyIDE4OjExOjA2ICswMDAwCisrKyBncnViLWNvcmUvbmV0L3RmdHAuYwkyMDEyLTA1
LTAxIDE3OjIyOjM1ICswMDAwCkBAIC0zMjAsOSArMzIwLDkgQEAKICAgcnJxbGVuICs9IGdydWJf
c3RybGVuICgiYmxrc2l6ZSIpICsgMTsKICAgcnJxICs9IGdydWJfc3RybGVuICgiYmxrc2l6ZSIp
ICsgMTsKIAotICBncnViX3N0cmNweSAocnJxLCAiMTAyNCIpOwotICBycnFsZW4gKz0gZ3J1Yl9z
dHJsZW4gKCIxMDI0IikgKyAxOwotICBycnEgKz0gZ3J1Yl9zdHJsZW4gKCIxMDI0IikgKyAxOwor
ICBncnViX3N0cmNweSAocnJxLCAiNDA5NiIpOworICBycnFsZW4gKz0gZ3J1Yl9zdHJsZW4gKCI0
MDk2IikgKyAxOworICBycnEgKz0gZ3J1Yl9zdHJsZW4gKCI0MDk2IikgKyAxOwogCiAgIGdydWJf
c3RyY3B5IChycnEsICJ0c2l6ZSIpOwogICBycnFsZW4gKz0gZ3J1Yl9zdHJsZW4gKCJ0c2l6ZSIp
ICsgMTsKCg==
--20cf3074afa802df3804befe17ad--

