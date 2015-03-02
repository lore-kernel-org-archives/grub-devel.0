Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YSM5T-00013B-5j
	for mharc-grub-devel@gnu.org; Mon, 02 Mar 2015 03:52:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44030)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YSM5Q-00010t-VC
	for grub-devel@gnu.org; Mon, 02 Mar 2015 03:52:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YSM5M-0007r5-95
	for grub-devel@gnu.org; Mon, 02 Mar 2015 03:52:24 -0500
Received: from mail-ie0-f178.google.com ([209.85.223.178]:33474)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YSM5M-0007p9-48
	for grub-devel@gnu.org; Mon, 02 Mar 2015 03:52:20 -0500
Received: by iecar1 with SMTP id ar1so46108834iec.0
	for <grub-devel@gnu.org>; Mon, 02 Mar 2015 00:52:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=e4jbNQPpyPwRm9XwTrwFAzzW6iVv5VFAIqwZIiK9GaU=;
	b=cv3g0Osf+n1PKXDUWQsXje7+wNsCSUvk8doVA4Q0/sOIY8Qh9Ivov15Tmy/aH9qFF4
	CDSHSCxa5ccC1hV6M3Mvt+1/IWvV4snXRaXfVfgguBrW89BJivWJR6I22LLYaNEa8yMu
	j4dlG6lOvV6LsVWzKj/QnhCgIMrkJEbzI+FOAEtgVtb6TZ7RaO4r6/ZCvRjUVlc3f/NJ
	oSYBBnwU/IHGy5e5geyU3nCsX3u3UfAeidNnvJlycVviigMSHUMUxRlbHuZZfF413/P5
	8L7jXTBt3KmxSNkfZSS73FhgGZRfTUxtKIngy+xBahdiHY+AWe+1ejVVSEQeV+VPVmhi
	1/ZQ==
X-Gm-Message-State: ALoCoQn4leemKdGkYSGWsnCfVlmZwGyCsmkuG2EmgAHOFIjjKPtiFcwmB9n2CqUv+EYT6j8fIk+p
MIME-Version: 1.0
X-Received: by 10.43.126.196 with SMTP id gx4mr29678189icc.40.1425286338958;
	Mon, 02 Mar 2015 00:52:18 -0800 (PST)
Received: by 10.36.106.8 with HTTP; Mon, 2 Mar 2015 00:52:18 -0800 (PST)
Date: Mon, 2 Mar 2015 15:52:18 +0700
Message-ID: <CAG1y0sfKvtXDSEVdw8xXSipUhbMFSr24OsFVriCb4tOxj6oYzw@mail.gmail.com>
Subject: Re: [PATCH] v2: grub-extras/lua: add fs label to grub.enum_device
From: "Fajar A. Nugraha" <list@fajar.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001a11c1fe14f009a805104a55b7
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
X-List-Received-Date: Mon, 02 Mar 2015 08:52:25 -0000

--001a11c1fe14f009a805104a55b7
Content-Type: text/plain; charset=UTF-8

changes from v1: add *label NULL check

This patch modifies grub_lib.c to add fs label as fourth return value
to grub.enum_device. This can be used on osdetect.lua to create OS
description that is easier to understand, as well as providing pool
names for root-on-zfs setup.

Patch inline and attached. Indentation might look weird do to mixed
use of tab and space (mostly copied from current fs uuid code). Is
there a preference for either style? Should I convert all tabs to
spaces at least for this patch?

diff -Naru grub-extras-master.orig/lua/grub_lib.c
grub-extras-master/lua/grub_lib.c
--- grub-extras-master.orig/lua/grub_lib.c 2013-12-25 01:06:47.000000000 +0700
+++ grub-extras-master/lua/grub_lib.c 2015-03-02 15:10:14.007284753 +0700
@@ -183,7 +183,34 @@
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
+  if (label == NULL)
+    {
+      lua_pushnil (state);
+    }
+  else
+    {
+      lua_pushstring (state, label);
+    }
+  grub_free (label);
+ }
+    }
+
+  lua_call (state, 4, 1);
   result = lua_tointeger (state, -1);
   lua_pop (state, 1);
  }

--001a11c1fe14f009a805104a55b7
Content-Type: text/x-patch; charset=US-ASCII; name="lua_enum_device.patch"
Content-Disposition: attachment; filename="lua_enum_device.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_i6rl8yam1

ZGlmZiAtTmFydSBncnViLWV4dHJhcy1tYXN0ZXIub3JpZy9sdWEvZ3J1Yl9saWIuYyBncnViLWV4
dHJhcy1tYXN0ZXIvbHVhL2dydWJfbGliLmMKLS0tIGdydWItZXh0cmFzLW1hc3Rlci5vcmlnL2x1
YS9ncnViX2xpYi5jCTIwMTMtMTItMjUgMDE6MDY6NDcuMDAwMDAwMDAwICswNzAwCisrKyBncnVi
LWV4dHJhcy1tYXN0ZXIvbHVhL2dydWJfbGliLmMJMjAxNS0wMy0wMiAxNToxMDoxNC4wMDcyODQ3
NTMgKzA3MDAKQEAgLTE4Myw3ICsxODMsMzQgQEAKIAkJfQogCSAgICB9CiAKLQkgIGx1YV9jYWxs
IChzdGF0ZSwgMywgMSk7CisJICBpZiAoISBmcy0+bGFiZWwpCisJICAgIGx1YV9wdXNobmlsIChz
dGF0ZSk7CisJICBlbHNlCisJICAgIHsKKwkgICAgICBpbnQgZXJyOworCSAgICAgIGNoYXIgKmxh
YmVsOworCisJICAgICAgZXJyID0gZnMtPmxhYmVsIChkZXYsICZsYWJlbCk7CisJICAgICAgaWYg
KGVycikKKwkJeworCQkgIGdydWJfZXJybm8gPSAwOworCQkgIGx1YV9wdXNobmlsIChzdGF0ZSk7
CisJCX0KKwkgICAgICBlbHNlCisJCXsKKwkJICBpZiAobGFiZWwgPT0gTlVMTCkKKwkJICAgIHsK
KwkJICAgICAgbHVhX3B1c2huaWwgKHN0YXRlKTsKKwkJICAgIH0KKwkJICBlbHNlCisJCSAgICB7
CisJCSAgICAgIGx1YV9wdXNoc3RyaW5nIChzdGF0ZSwgbGFiZWwpOworCQkgICAgfQorCQkgIGdy
dWJfZnJlZSAobGFiZWwpOworCQl9CisJICAgIH0KKworCSAgbHVhX2NhbGwgKHN0YXRlLCA0LCAx
KTsKIAkgIHJlc3VsdCA9IGx1YV90b2ludGVnZXIgKHN0YXRlLCAtMSk7CiAJICBsdWFfcG9wIChz
dGF0ZSwgMSk7CiAJfQo=
--001a11c1fe14f009a805104a55b7--

