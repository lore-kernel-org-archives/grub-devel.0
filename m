Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1alGoF-0004C8-Vv
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2016 10:09:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38904)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1alGo9-0004BR-Sx
	for grub-devel@gnu.org; Wed, 30 Mar 2016 10:09:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1alGo6-0007bz-J9
	for grub-devel@gnu.org; Wed, 30 Mar 2016 10:09:17 -0400
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:37171)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1alGo6-0007bo-8B
	for grub-devel@gnu.org; Wed, 30 Mar 2016 10:09:14 -0400
Received: by mail-wm0-x231.google.com with SMTP id p65so73830708wmp.0
	for <grub-devel@gnu.org>; Wed, 30 Mar 2016 07:09:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:subject:from:in-reply-to:date
	:content-transfer-encoding:message-id:references:to;
	bh=waq47Wlb3UVTT/vp7bk6RSHFy3FA8/Y/DD4IHELZyRo=;
	b=vEOxogJKJkQwijtyx+qzpSqQeTzPCoWX2G8A4WuJQnwrpWUD8aYEvoUfZW0qMCP8z1
	xz9JpCvaDytKTFGpv8jVd2QUEWI/urQVI5wyr/mBye/t7+6dTFeObEYkQ82GMIDrQaWN
	TDvQ0gPQ4esQHc2hKwKDrqKlrFybbXZ7nS+3E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:subject:from:in-reply-to:date
	:content-transfer-encoding:message-id:references:to;
	bh=waq47Wlb3UVTT/vp7bk6RSHFy3FA8/Y/DD4IHELZyRo=;
	b=lABWPVwh+ZkUtkUR0+Avq4AC3vOW1o3FsqMoTPQpBpspWbfH2YaEVHss8COZGidu/4
	34cAnxktE9zlSu599EUtFp87ZlxJNkhL0xsSS1mHcD5zZlvIS+ksOGxlsGaCohFizhUo
	3ghHV7VKk/IVS0gB7r3VAm7XPFBEE2oVgXXe2gtG9wCjZl1IR8HsgeATE3V+K23B8SNo
	o1sLtugHBYNNP6OEnQMqYD4lYJBt7mu/tBmRQeSjt7ZByOa9q+SfaXC14Lpdtah3Zubn
	oJez8J+rPJYZpjpy2MTm+J8cCEeHCIcZnxMdn/zSOx9XOR7jfpOoBKmUEYhPXzdXc6rn
	uluA==
X-Gm-Message-State: AD7BkJKfUIvxfUdPkTZiwitN9T8Pkz6utJtnJfz3SclF4ZMvIUocnR+fufyShDoM3dTvh2mj
X-Received: by 10.194.82.66 with SMTP id g2mr9676898wjy.161.1459346953646;
	Wed, 30 Mar 2016 07:09:13 -0700 (PDT)
Received: from [172.16.2.125] ([185.122.0.240])
	by smtp.gmail.com with ESMTPSA id
	u133sm4667915wmg.8.2016.03.30.07.09.12 for <grub-devel@gnu.org>
	(version=TLS1 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Wed, 30 Mar 2016 07:09:13 -0700 (PDT)
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 9.2 \(3112\))
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
From: Ignat Korchagin <ignat@cloudflare.com>
In-Reply-To: <CAA91j0XHd4LAd3u=OYTK8Q=aHY4UBgLbKv75G87zaNMGc7ChQg@mail.gmail.com>
Date: Wed, 30 Mar 2016 15:09:16 +0100
Content-Transfer-Encoding: quoted-printable
Message-Id: <C8482B7F-BC89-4927-A6F0-DE059B210638@cloudflare.com>
References: <C91F0381-2C9A-4A8A-AEE4-4743F238D34B@cloudflare.com>
	<56FB59AD.9020804@gmail.com>
	<CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
	<CAA91j0XHd4LAd3u=OYTK8Q=aHY4UBgLbKv75G87zaNMGc7ChQg@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3112)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Wed, 30 Mar 2016 14:09:22 -0000

Implemented as a separate function which should process arbitrary length =
data. As for tests, it seems that the easiest way is to add this =
signature to tests/file_filter. Not sure how should I send you the patch =
with binary data though.

diff --git a/grub-core/commands/verify.c b/grub-core/commands/verify.c
index 166d0aa..cc8fa39 100644
--- a/grub-core/commands/verify.c
+++ b/grub-core/commands/verify.c
@@ -445,6 +445,88 @@ rsa_pad (gcry_mpi_t *hmpi, grub_uint8_t *hval,
   return ret;
 }
=20
+static grub_uint64_t
+grub_subpacket_keyid_search (grub_file_t f, grub_ssize_t sub_len,
+			     const gcry_md_spec_t *hash, void *context)
+{
+  grub_uint64_t keyid =3D 0;
+  grub_uint8_t *readbuf =3D NULL;
+
+  while (sub_len > 0)
+    {
+      grub_uint8_t szid[5];
+      grub_size_t sz_len;
+      grub_size_t l;
+
+      grub_ssize_t r =3D grub_file_read (f, szid, 1);
+      if (r !=3D 1)
+        return 0;
+
+      if (szid[0] < 192)
+	     {
+          l =3D szid[0];
+          sz_len =3D 1;
+        }
+      else if (szid[0] < 255)
+        {
+          r =3D grub_file_read (f, szid + 1, 1);
+          if (r !=3D 1)
+            return 0;
+
+          l =3D (((szid[0] & ~192) << GRUB_CHAR_BIT) | szid[1]) + 192;
+          sz_len =3D 2;
+        }
+      else
+        {
+          r =3D grub_file_read (f, szid + 1, 4);
+          if (r !=3D 4)
+            return 0;
+
+          l =3D grub_be_to_cpu32 (grub_get_unaligned32 (szid + 1));
+          sz_len =3D 5;
+        }
+
+      readbuf =3D grub_zalloc (l);
+      if (!readbuf)
+        return 0;
+
+      r =3D grub_file_read (f, readbuf, l);
+      if (r <=3D 0)
+        goto fail;
+
+      while ((grub_size_t)r < l)
+        {
+          grub_ssize_t rr =3D grub_file_read (f, readbuf + r, l - =
(grub_size_t)r);
+          if (rr <=3D 0)
+            goto fail;
+          r +=3D rr;
+        }
+
+      if (*readbuf =3D=3D 0x10 && l >=3D 8)
+        keyid =3D grub_get_unaligned64 (readbuf + 1);
+
+      if (hash && context)
+        {
+          hash->write (context, szid, sz_len);
+          hash->write (context, readbuf, l);
+        }
+
+      grub_free (readbuf);
+      readbuf =3D NULL;
+
+      sub_len -=3D sz_len + l;
+    }
+
+fail:
+  if (readbuf)
+    {
+      grub_free (readbuf);
+      return 0;
+    }
+
+  return keyid;
+}
+
 static grub_err_t
 grub_verify_signature_real (char *buf, grub_size_t size,
 			    grub_file_t f, grub_file_t sig,
@@ -532,17 +614,7 @@ grub_verify_signature_real (char *buf, grub_size_t =
size,
=20
     hash->write (context, &v, sizeof (v));
     hash->write (context, &v4, sizeof (v4));
-    while (rem)
-      {
-	r =3D grub_file_read (sig, readbuf,
-			    rem < READBUF_SIZE ? rem : READBUF_SIZE);
-	if (r < 0)
-	  goto fail;
-	if (r =3D=3D 0)
-	  break;
-	hash->write (context, readbuf, r);
-	rem -=3D r;
-      }
+    keyid =3D grub_subpacket_keyid_search (sig, rem, hash, context);
     hash->write (context, &v, sizeof (v));
     s =3D 0xff;
     hash->write (context, &s, sizeof (s));
@@ -550,37 +622,11 @@ grub_verify_signature_real (char *buf, grub_size_t =
size,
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
+    if (keyid =3D=3D 0)
+      keyid =3D grub_subpacket_keyid_search (sig, rem, NULL, NULL);
+    else
+      grub_subpacket_keyid_search (sig, rem, NULL, NULL);
=20
     hash->final (context);
=20


