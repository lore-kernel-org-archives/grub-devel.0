Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1atHrs-0006dK-5g
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2016 12:54:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40541)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1atHrm-0006SZ-IY
	for grub-devel@gnu.org; Thu, 21 Apr 2016 12:54:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1atHrl-0004eA-BX
	for grub-devel@gnu.org; Thu, 21 Apr 2016 12:54:10 -0400
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:38529)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1atHrl-0004dk-0r
	for grub-devel@gnu.org; Thu, 21 Apr 2016 12:54:09 -0400
Received: by mail-wm0-x22f.google.com with SMTP id u206so142537313wme.1
	for <grub-devel@gnu.org>; Thu, 21 Apr 2016 09:54:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:subject:from:in-reply-to:date
	:content-transfer-encoding:message-id:references:to;
	bh=DzIVx5BnKYB82Qj5aMfz4OLuHHUWvZdowlA6dvLODOA=;
	b=JmVbg124ZiYfKTfnwhoAZw6gTsZyWsePHjUKZLPlUqu4yOHfdcC/25nxKpKHVgcLf0
	TE4QUiyYfJ9cYChado8f6/Jbi6fALJRGcOJCJT01/0x9mdVITpnueFwFVRqSXg6qg0pd
	TnIRNQdVFbxQUhjm+SH7JX+G8khqX7d7ftJsY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:subject:from:in-reply-to:date
	:content-transfer-encoding:message-id:references:to;
	bh=DzIVx5BnKYB82Qj5aMfz4OLuHHUWvZdowlA6dvLODOA=;
	b=RGpR7Lppff+chlu60S40v8sPb+YLqnhMZr//x8jse4ClUCVNl6+mB8VOTMA84DEFod
	f0WuL0MebsJk/5JMMyBCttUUDtwcxctBaH4clEfdkQI1HJ2FKVNq7AF0BiV7HkMHC0UX
	H4BB+38xJKEfWgL3REtu3RYlSZak5ERJuxMIoRr+JXE+dTll5tMdhVZWTsqOq4YHZt+U
	Ffs3/lqjhEKdwpLsYuRUy+nh5Bp5NRKhyu6pZJlh4xif3HrpsBSuAZaHQhsTBx5zcast
	IB88c8gu9mgB5Li2LQ/HCCBSKDirhq/1+u5oWjjYcZZ/Iyhe1vfiMz5RpgJiDZgKsXbm
	Aq+g==
X-Gm-Message-State: AOPr4FUoc1KDa95VBQppWOdA/it23tYX0zKUy0wGfd0H2CKrkPH3CcTVKV/I+kBNPT0NT1yf
X-Received: by 10.28.212.71 with SMTP id l68mr38148673wmg.22.1461257647766;
	Thu, 21 Apr 2016 09:54:07 -0700 (PDT)
Received: from ?IPv6:2a06:98c0:1000:1200:54e9:93d8:552e:22a5?
	([2a06:98c0:1000:1200:54e9:93d8:552e:22a5])
	by smtp.gmail.com with ESMTPSA id gt7sm3742182wjc.1.2016.04.21.09.54.06
	for <grub-devel@gnu.org>
	(version=TLS1 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Thu, 21 Apr 2016 09:54:06 -0700 (PDT)
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
From: Ignat Korchagin <ignat@cloudflare.com>
In-Reply-To: <CALrw=nHq+2kova4Lt+MawyF4+iaVHh4syVVYjkZgvNwweLpZ8Q@mail.gmail.com>
Date: Thu, 21 Apr 2016 17:54:07 +0100
Content-Transfer-Encoding: quoted-printable
Message-Id: <46B0C4EA-6158-4F12-A6EE-D2903327C8DB@cloudflare.com>
References: <C91F0381-2C9A-4A8A-AEE4-4743F238D34B@cloudflare.com>
	<56FB59AD.9020804@gmail.com>
	<CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
	<CAA91j0XHd4LAd3u=OYTK8Q=aHY4UBgLbKv75G87zaNMGc7ChQg@mail.gmail.com>
	<C8482B7F-BC89-4927-A6F0-DE059B210638@cloudflare.com>
	<570884B6.2000302@gmail.com>
	<CALrw=nFvZQsjiCZiVZt=RPw8iUtuteexVLXGErayuZ_1HUUgMQ@mail.gmail.com>
	<CALrw=nHq+2kova4Lt+MawyF4+iaVHh4syVVYjkZgvNwweLpZ8Q@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3124)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22f
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Apr 2016 16:54:14 -0000

Best of both worlds: I left the READBUF_SIZE as is for the rest of the =
code, but rather reallocate the buffer with appropriate length for =
subpackets specifically. Hashing is outside of the keyid search =
function, so the name is good this time.

Still did not get your response about PGP private test key. If it is not =
available, I can regenerate it and resign all test files for future use.

diff --git a/grub-core/commands/verify.c b/grub-core/commands/verify.c
index 4268eaa..91e1da6 100644
--- a/grub-core/commands/verify.c
+++ b/grub-core/commands/verify.c
@@ -445,6 +445,38 @@
   return ret;
 }
=20
+static grub_uint64_t
+grub_subpacket_keyid_search (const grub_uint8_t * sub, grub_ssize_t =
sub_len)
+{
+  const grub_uint8_t *ptr;
+  grub_uint32_t l;
+  grub_uint64_t keyid =3D 0;
+
+  for (ptr =3D sub; ptr < sub + sub_len; ptr +=3D l)
+    {
+      if (*ptr < 192)
+	l =3D *ptr++;
+      else if (*ptr < 255)
+	{
+	  if (ptr + 1 >=3D sub + sub_len)
+	    break;
+	  l =3D (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 192;
+	  ptr +=3D 2;
+	}
+      else
+	{
+	  if (ptr + 5 >=3D sub + sub_len)
+	    break;
+	  l =3D grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
+	  ptr +=3D 5;
+	}
+      if (*ptr =3D=3D 0x10 && l >=3D 8)
+	keyid =3D grub_get_unaligned64 (ptr + 1);
+    }
+
+  return keyid;
+}
+
 static grub_err_t
 grub_verify_signature_real (char *buf, grub_size_t size,
 			    grub_file_t f, grub_file_t sig,
@@ -529,20 +561,31 @@
 	    break;
 	  hash->write (context, readbuf, r);
 	}
+    grub_free (readbuf);
+
+    readbuf =3D grub_malloc (rem);
+    if (!readbuf)
+      goto fail;
=20
     hash->write (context, &v, sizeof (v));
     hash->write (context, &v4, sizeof (v4));
-    while (rem)
+
+    r =3D 0;
+    while (r < rem)
       {
-	r =3D grub_file_read (sig, readbuf,
-			    rem < READBUF_SIZE ? rem : READBUF_SIZE);
-	if (r < 0)
+	grub_ssize_t rr =3D grub_file_read (sig, readbuf + r, rem - r);
+	if (rr < 0)
 	  goto fail;
-	if (r =3D=3D 0)
+	if (rr =3D=3D 0)
 	  break;
-	hash->write (context, readbuf, r);
-	rem -=3D r;
+	r +=3D rr;
       }
+    if (r !=3D rem)
+      goto fail;
+    hash->write (context, readbuf, rem);
+    keyid =3D grub_subpacket_keyid_search (readbuf, rem);
+    grub_free (readbuf);
+
     hash->write (context, &v, sizeof (v));
     s =3D 0xff;
     hash->write (context, &s, sizeof (s));
@@ -550,40 +593,34 @@
     r =3D grub_file_read (sig, &unhashed_sub, sizeof (unhashed_sub));
     if (r !=3D sizeof (unhashed_sub))
       goto fail;
-    {
-      grub_uint8_t *ptr;
-      grub_uint32_t l;
-      rem =3D grub_be_to_cpu16 (unhashed_sub);
-      if (rem > READBUF_SIZE)
-	goto fail;
-      r =3D grub_file_read (sig, readbuf, rem);
-      if (r !=3D rem)
-	goto fail;
-      for (ptr =3D readbuf; ptr < readbuf + rem; ptr +=3D l)
-	{
-	  if (*ptr < 192)
-	    l =3D *ptr++;
-	  else if (*ptr < 255)
-	    {
-	      if (ptr + 1 >=3D readbuf + rem)
-		break;
-	      l =3D (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 192;
-	      ptr +=3D 2;
-	    }
-	  else
-	    {
-	      if (ptr + 5 >=3D readbuf + rem)
-		break;
-	      l =3D grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
-	      ptr +=3D 5;
-	    }
-	  if (*ptr =3D=3D 0x10 && l >=3D 8)
-	    keyid =3D grub_get_unaligned64 (ptr + 1);
-	}
-    }
+    rem =3D grub_be_to_cpu16 (unhashed_sub);
+    readbuf =3D grub_malloc (rem);
+    if (!readbuf)
+      goto fail;
+
+    r =3D 0;
+    while (r < rem)
+      {
+	grub_ssize_t rr =3D grub_file_read (sig, readbuf + r, rem - r);
+	if (rr < 0)
+	  goto fail;
+	if (rr =3D=3D 0)
+	  break;
+	r +=3D rr;
+      }
+    if (r !=3D rem)
+      goto fail;
+
+    if (keyid =3D=3D 0)
+      keyid =3D grub_subpacket_keyid_search (readbuf, rem);
+    grub_free (readbuf);
=20
     hash->final (context);
=20
+    readbuf =3D grub_zalloc (READBUF_SIZE);
+    if (!readbuf)
+      goto fail;
+
     grub_dprintf ("crypt", "alive\n");
=20
     hval =3D hash->read (context);


