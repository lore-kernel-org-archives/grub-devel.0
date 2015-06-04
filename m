Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z0Xdk-0001M6-3X
	for mharc-grub-devel@gnu.org; Thu, 04 Jun 2015 12:05:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50391)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Z0Xde-0001Il-22
	for grub-devel@gnu.org; Thu, 04 Jun 2015 12:05:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Z0XdX-0007mI-UG
	for grub-devel@gnu.org; Thu, 04 Jun 2015 12:05:01 -0400
Received: from nk11p03mm-asmtpout002.mac.com ([17.158.232.237]:60514
	helo=nk11p03mm-asmtp002.mac.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Z0XdX-0007ll-O7
	for grub-devel@gnu.org; Thu, 04 Jun 2015 12:04:55 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp002.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NPF00DJJGNY4V50@nk11p03mm-asmtp002.mac.com> for
	grub-devel@gnu.org; Thu, 04 Jun 2015 16:04:49 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.14.151,1.0.33,0.0.0000
	definitions=2015-06-04_08:2015-06-03, 2015-06-04,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=2 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1506040211
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
Subject: Re: multiboot2.h & multiboot_header_tag_module_align
From: Toomas Soome <tsoome@me.com>
In-reply-to: <55706F68.5080100@gmail.com>
Date: Thu, 04 Jun 2015 19:04:46 +0300
Content-transfer-encoding: quoted-printable
Message-id: <BC265572-A17F-45D5-AAEF-E92B3B8D757A@me.com>
References: <B82A32A2-6542-40DC-9271-B42E9184AB17@me.com>
	<55706F68.5080100@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.237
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
X-List-Received-Date: Thu, 04 Jun 2015 16:05:06 -0000


> On 04.06.2015, at 18:31, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:
>=20
> On 04.06.2015 14:18, Toomas Soome wrote:
>> hi!
>>=20
>> i know this tag (multiboot_header_tag_module_align) is not really =
used, but it still would be nice if the copy/paste error of the actual =
structure would be fixed;)
>>=20
> Can you propose a patch?
>> rgds,

as its header tag, i think following should be it; header tags have =
16bit ints for type and flags, 32bit size and based on name, this tag is =
to request bootloader to use specified alignment, so the data field =
should be 32bit uint as well (default MULTIBOOT_MOD_ALIGN is =
0x00001000).

diff --git a/include/multiboot2.h b/include/multiboot2.h
index 3ccff15..e3064da 100644
--- a/include/multiboot2.h
+++ b/include/multiboot2.h
@@ -156,9 +156,7 @@ struct multiboot_header_tag_module_align
   multiboot_uint16_t type;
   multiboot_uint16_t flags;
   multiboot_uint32_t size;
-  multiboot_uint32_t width;
-  multiboot_uint32_t height;
-  multiboot_uint32_t depth;
+  multiboot_uint32_t align;
 };
=20
 struct multiboot_color



