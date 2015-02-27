Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YRJOP-0002ce-HV
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2015 06:47:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36322)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRJOM-0002XN-6W
	for grub-devel@gnu.org; Fri, 27 Feb 2015 06:47:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRJOI-0002pa-Vx
	for grub-devel@gnu.org; Fri, 27 Feb 2015 06:47:38 -0500
Received: from mail-ie0-f178.google.com ([209.85.223.178]:39775)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRJOI-0002pW-SO
	for grub-devel@gnu.org; Fri, 27 Feb 2015 06:47:34 -0500
Received: by iecvy18 with SMTP id vy18so29690159iec.6
	for <grub-devel@gnu.org>; Fri, 27 Feb 2015 03:47:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=X6pIQupzxMZCjuThj6UKU5O5r5z1zdLOpjeTGgnIrpY=;
	b=moBZZqYN9XyJ5oCxF9MHLB8PmcyP/PPuRlVz5ZczDLTrhJ7iAuj/QlP8ioIcQlNjVG
	MetxY6Ksyg24E7GkcyOYK48A/aQRQCwlQvRS5DTNQvaeYdykiiTevtwK2OnaBZEHRULN
	BjbnuQcQLRa49rsA0PgHaJWmJYVTC8e2y8oKfKnfFlvyFYXx3Uo9QYU0J2KFsTxWLn9e
	C/90qAr38NcmjOuCHqfqAr/t9I1BxbJp9bRVODxMpvt/O8ZWcEyIhFZBSOu0b+Vk1QWt
	XnS5BYxrr2TbDdAii/qCGiQQeWO32qawQj8VoOAEebVZVsTm7TF1y7D8KWC4qXZZahjj
	69lg==
X-Gm-Message-State: ALoCoQmxaLIBIh1D+OedtqV5yXYiToFHwMblQhlNuj1ccw1C1NLxNYnt4yIyc3kIVl4tHgnZHJ6d
MIME-Version: 1.0
X-Received: by 10.50.107.36 with SMTP id gz4mr3458216igb.25.1425037653756;
	Fri, 27 Feb 2015 03:47:33 -0800 (PST)
Received: by 10.36.106.8 with HTTP; Fri, 27 Feb 2015 03:47:32 -0800 (PST)
Date: Fri, 27 Feb 2015 18:47:32 +0700
Message-ID: <CAG1y0sfR63XLP5dxoZjiBxFLEnoqv+-6HKAh-0G40TF21=y_qA@mail.gmail.com>
Subject: [PATCH] grub-extras/lua: add fs label to grub.enum_device
From: "Fajar A. Nugraha" <list@fajar.net>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=047d7b1117bf25e0200510106fa4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.178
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
X-List-Received-Date: Fri, 27 Feb 2015 11:47:39 -0000

--047d7b1117bf25e0200510106fa4
Content-Type: text/plain; charset=UTF-8

The original mail, in case it didn't get through (because I used the
wrong sender address):

On Fri, Feb 27, 2015 at 3:41 PM, Fajar A. Nugraha <work@fajar.net> wrote:
>
> Hi,
>
> Is this the right place to ask about possible enhancement to grub-lua?
>
> I'm looking to modify osdetect.lua with the ability to boot
> ubuntu-on-zfs setup. Most of the needed capabilities are already
> there. However I can't find how to get pool name from a device. Grub
> is already able to detect the pool name as label, and it shows up
> correctly when I use "probe -l". Would you be open to modifying
> grub_lib.c so that grub.enum_device will also pass fs label to the
> callback function (currently it pass device, fs, and uuid)?
>
> Or alternatively, in case I missed something obvious, is there a way
> capture the output of "probe -l" and use it on lua? grub.run only
> returns error code and error message.
>


And now for the patch. It's inline below (also attached, in case my
mail client mess this up), created against grub-extras master
(5d12c95d), tested on grub master (66b0e664). The new lua module was
tested by loading both the original osdetect.lua (enum_device (device,
fs, uuid)) and my modified version (function enum_device (device, fs,
uuid, label)), both run fine and the fs label was correctly populated
on my modified version.

diff -Naru grub-extras-master.orig/lua/grub_lib.c
grub-extras-master/lua/grub_lib.c
--- grub-extras-master.orig/lua/grub_lib.c 2013-12-25 01:06:47.000000000 +0700
+++ grub-extras-master/lua/grub_lib.c 2015-02-27 18:15:33.002264978 +0700
@@ -183,7 +183,27 @@
  }
     }

-  lua_call (state, 3, 1);
+  if (! fs->label)
+    lua_pushnil (state);
+  else
+    {
+      int err;
+      char *label;
+
+      err = fs->label (dev, &label);
+      if (err)
+ {
+  grub_errno = 0;
+  lua_pushnil (state);
+ }
+      else
+ {
+  lua_pushstring (state, label);
+  grub_free (label);
+ }
+    }
+
+  lua_call (state, 4, 1);
   result = lua_tointeger (state, -1);
   lua_pop (state, 1);
  }

--047d7b1117bf25e0200510106fa4
Content-Type: text/x-patch; charset=US-ASCII; name="lua_enum_device.patch"
Content-Disposition: attachment; filename="lua_enum_device.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_i6ni88pb0

ZGlmZiAtTmFydSBncnViLWV4dHJhcy1tYXN0ZXIub3JpZy9sdWEvZ3J1Yl9saWIuYyBncnViLWV4
dHJhcy1tYXN0ZXIvbHVhL2dydWJfbGliLmMKLS0tIGdydWItZXh0cmFzLW1hc3Rlci5vcmlnL2x1
YS9ncnViX2xpYi5jCTIwMTMtMTItMjUgMDE6MDY6NDcuMDAwMDAwMDAwICswNzAwCisrKyBncnVi
LWV4dHJhcy1tYXN0ZXIvbHVhL2dydWJfbGliLmMJMjAxNS0wMi0yNyAxODoxNTozMy4wMDIyNjQ5
NzggKzA3MDAKQEAgLTE4Myw3ICsxODMsMjcgQEAKIAkJfQogCSAgICB9CiAKLQkgIGx1YV9jYWxs
IChzdGF0ZSwgMywgMSk7CisJICBpZiAoISBmcy0+bGFiZWwpCisJICAgIGx1YV9wdXNobmlsIChz
dGF0ZSk7CisJICBlbHNlCisJICAgIHsKKwkgICAgICBpbnQgZXJyOworCSAgICAgIGNoYXIgKmxh
YmVsOworCisJICAgICAgZXJyID0gZnMtPmxhYmVsIChkZXYsICZsYWJlbCk7CisJICAgICAgaWYg
KGVycikKKwkJeworCQkgIGdydWJfZXJybm8gPSAwOworCQkgIGx1YV9wdXNobmlsIChzdGF0ZSk7
CisJCX0KKwkgICAgICBlbHNlCisJCXsKKwkJICBsdWFfcHVzaHN0cmluZyAoc3RhdGUsIGxhYmVs
KTsKKwkJICBncnViX2ZyZWUgKGxhYmVsKTsKKwkJfQorCSAgICB9CisKKwkgIGx1YV9jYWxsIChz
dGF0ZSwgNCwgMSk7CiAJICByZXN1bHQgPSBsdWFfdG9pbnRlZ2VyIChzdGF0ZSwgLTEpOwogCSAg
bHVhX3BvcCAoc3RhdGUsIDEpOwogCX0K
--047d7b1117bf25e0200510106fa4--

