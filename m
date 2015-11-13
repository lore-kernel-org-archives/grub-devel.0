Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZxHbv-0005V1-4J
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2015 11:54:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51111)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kvlasov@odin.com>) id 1ZxHbs-0005Up-DJ
	for grub-devel@gnu.org; Fri, 13 Nov 2015 11:54:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kvlasov@odin.com>) id 1ZxHbp-0001AG-7n
	for grub-devel@gnu.org; Fri, 13 Nov 2015 11:54:00 -0500
Received: from relay.parallels.com ([195.214.232.42]:55957)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kvlasov@odin.com>) id 1ZxHbp-00018F-0Z
	for grub-devel@gnu.org; Fri, 13 Nov 2015 11:53:57 -0500
Received: from [10.67.48.55] (helo=mail.parallels.net)
	by relay.parallels.com with esmtps
	(TLSv1.2:ECDHE-RSA-AES256-SHA384:256) (Exim 4.86)
	(envelope-from <kvlasov@odin.com>) id 1ZxHGH-0003AM-6u
	for grub-devel@gnu.org; Fri, 13 Nov 2015 19:31:41 +0300
Received: from dhcp-10-30-29-140.sw.ru (10.30.29.140) by
	MSK-EXCH1.sw.swsoft.com (10.67.48.55) with Microsoft SMTP Server (TLS)
	id 15.0.1130.7; Fri, 13 Nov 2015 17:31:37 +0100
Date: Fri, 13 Nov 2015 19:31:32 +0300
From: Konstantin Vlasov <kvlasov@odin.com>
Organization: Parallels/Odin
X-Priority: 3 (Normal)
Message-ID: <324294321.20151113193132@odin.com>
To: <grub-devel@gnu.org>
Subject: Patch for terminal definition in gfx themes
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="----------011085243211A95A1"
X-ClientProxiedBy: US-EXCH2.sw.swsoft.com (10.255.249.46) To
	MSK-EXCH1.sw.swsoft.com (10.67.48.55)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 195.214.232.42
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
X-List-Received-Date: Fri, 13 Nov 2015 16:54:01 -0000

------------011085243211A95A1
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi,

I discovered that terminal size and position in GFX themes are calculated 
incorrectly: proportional units for terminal-top and terminal-height values are 
calculated from the screen width, not height as one would expect.

I attached the patch for fixing it.


-- 
Best regards,
 Konstantin                          mailto:kvlasov@odin.com
------------011085243211A95A1
Content-Type: application/octet-stream;
	name="grub-gfx-terminal-sizes-fix.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename="grub-gfx-terminal-sizes-fix.patch"

ZGlmZiAtLWdpdCBhL2dydWItY29yZS9nZnhtZW51L3RoZW1lX2xvYWRlci5jIGIvZ3J1Yi1j
b3JlL2dmeG1lbnUvdGhlbWVfbG9hZGVyLmMKaW5kZXggMWE2ZWQxZC4uMDI5NzgzOSAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2dmeG1lbnUvdGhlbWVfbG9hZGVyLmMKKysrIGIvZ3J1Yi1j
b3JlL2dmeG1lbnUvdGhlbWVfbG9hZGVyLmMKQEAgLTI1NCw5ICsyNTQsOSBAQCB0aGVtZV9z
ZXRfc3RyaW5nIChncnViX2dmeG1lbnVfdmlld190IHZpZXcsCiAgIGVsc2UgaWYgKCEgZ3J1
Yl9zdHJjbXAgKCJ0ZXJtaW5hbC10b3AiLCBuYW1lKSkKICAgICB7CiAgICAgICB1bnNpZ25l
ZCBpbnQgdG1wOwogICAgICAgaW50IGVyciA9IHRoZW1lX2dldF91bnNpZ25lZF9pbnRfZnJv
bV9wcm9wb3J0aW9uYWwgKHZhbHVlLAotICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHZpZXctPnNjcmVlbi53aWR0aCwKKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB2
aWV3LT5zY3JlZW4uaGVpZ2h0LAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICZ0bXApOwogICAgICAgaWYgKGVyciAhPSBHUlVC
X0VSUl9OT05FKQogICAgICAgICByZXR1cm4gZXJyOwogICAgICAgdmlldy0+dGVybWluYWxf
cmVjdC55ID0gdG1wOwpAQCAtMjc0LDkgKzI3NCw5IEBAIHRoZW1lX3NldF9zdHJpbmcgKGdy
dWJfZ2Z4bWVudV92aWV3X3QgdmlldywKICAgZWxzZSBpZiAoISBncnViX3N0cmNtcCAoInRl
cm1pbmFsLWhlaWdodCIsIG5hbWUpKQogICAgIHsKICAgICAgIHVuc2lnbmVkIGludCB0bXA7
CiAgICAgICBpbnQgZXJyID0gdGhlbWVfZ2V0X3Vuc2lnbmVkX2ludF9mcm9tX3Byb3BvcnRp
b25hbCAodmFsdWUsCi0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgdmlldy0+c2NyZWVuLndpZHRoLAorICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHZpZXctPnNjcmVl
bi5oZWlnaHQsCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgJnRtcCk7CiAgICAgICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUp
CiAgICAgICAgIHJldHVybiBlcnI7CiAgICAgICB2aWV3LT50ZXJtaW5hbF9yZWN0LmhlaWdo
dCA9IHRtcDsK
------------011085243211A95A1--

