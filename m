Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1akyug-0006k2-HI
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2016 15:02:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38067)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1akyue-0006h7-9C
	for grub-devel@gnu.org; Tue, 29 Mar 2016 15:02:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1akyud-0003jp-2o
	for grub-devel@gnu.org; Tue, 29 Mar 2016 15:02:48 -0400
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:38482)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1akyuc-0003jd-S6
	for grub-devel@gnu.org; Tue, 29 Mar 2016 15:02:47 -0400
Received: by mail-wm0-x236.google.com with SMTP id 20so40172636wmh.1
	for <grub-devel@gnu.org>; Tue, 29 Mar 2016 12:02:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=from:content-transfer-encoding:subject:message-id:date:to
	:mime-version; bh=8K5SyeSaqa3Nsuk/opxocDyYdsvAksyTd+0rOKyadSk=;
	b=KV8w7fNlnDpHN4XNQJ4PVCqI6UYkBnfvGbbQX78UY3CLQA3OJ9g+xv15yQMw3+P3ee
	L+3EvEcmOGDwCYoxqF9Gv88Y+uxrtYeWWd4zvwm6mvjGRllQAhTKGEB5vCs2Qm3kWYkY
	J8YENge8Y3AAE1ZKhQ8zXb8nAhN0gBb3HXA+4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:from:content-transfer-encoding:subject
	:message-id:date:to:mime-version;
	bh=8K5SyeSaqa3Nsuk/opxocDyYdsvAksyTd+0rOKyadSk=;
	b=lv8WRdfbxlnUH+YJm7fRzQTwcP6axcuO+dR95bNl2349VSBMo8d3ypAVYsHYGddOYJ
	GBaVIm1p4NixO2VYoVYuA17ezxSur7FLw/BHScUStTZIFq8YsL4ezsKhv0Og9PrnOz/M
	9OHGlQrE+UuIxPTYJRYpMVj8OEkKqtTrlDp+KegPOcwISSJG+YZNtHg4d9LJ5maJHnBn
	YUDoJSGTrc3m87ki0nhL5v9SAm0tZyWbQJBYHoALjwxX150mW76LowZm69FFm9RSRfqe
	5MXXVfci2BQCLpujQzMyoCwyLjV4c/rdLTIKFUkuVbmekl/8DPjMFE8s5KFK7YvVYn4D
	s6tw==
X-Gm-Message-State: AD7BkJKLDgTgMkaGe6QNvsyIrxuRZfl7eqYq+y02vEzZy+Rwtb+vo17fpWHvODyITjMeieoU
X-Received: by 10.28.176.133 with SMTP id z127mr18986770wme.66.1459278165939; 
	Tue, 29 Mar 2016 12:02:45 -0700 (PDT)
Received: from ?IPv6:2a06:98c0:1000:1200:400a:605b:1be4:8b0e?
	([2a06:98c0:1000:1200:400a:605b:1be4:8b0e])
	by smtp.gmail.com with ESMTPSA id
	v5sm15860281wmg.16.2016.03.29.12.02.45 for <grub-devel@gnu.org>
	(version=TLS1 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Tue, 29 Mar 2016 12:02:45 -0700 (PDT)
From: Ignat Korchagin <ignat@cloudflare.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Subject: [PATCH] verify: search keyid in hashed signature subpackets
Message-Id: <C91F0381-2C9A-4A8A-AEE4-4743F238D34B@cloudflare.com>
Date: Tue, 29 Mar 2016 20:02:46 +0100
To: grub-devel@gnu.org
Mime-Version: 1.0 (Mac OS X Mail 9.2 \(3112\))
X-Mailer: Apple Mail (2.3112)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Tue, 29 Mar 2016 19:02:49 -0000

Currently GRUB2 verify logic searches PGP keyid only in unhashed =
subpackets of PGP signature packet. As a result, signatures generated =
with GoLang openpgp package =
(https://godoc.org/golang.org/x/crypto/openpgp) could not be verified, =
because this package puts keyid in hashed subpackets and GRUB code never =
initializes the keyid variable, therefore is not able to find =
"verification key" with id 0x0.

diff --git a/grub-core/commands/verify.c b/grub-core/commands/verify.c
index 166d0aa..dde37c4 100644
--- a/grub-core/commands/verify.c
+++ b/grub-core/commands/verify.c
@@ -532,33 +532,15 @@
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
-    hash->write (context, &v, sizeof (v));
-    s =3D 0xff;
-    hash->write (context, &s, sizeof (s));
-    hash->write (context, &headlen, sizeof (headlen));
-    r =3D grub_file_read (sig, &unhashed_sub, sizeof (unhashed_sub));
-    if (r !=3D sizeof (unhashed_sub))
+    if (rem > READBUF_SIZE)
+      goto fail;
+    r =3D grub_file_read (sig, readbuf, rem);
+    if (r !=3D rem)
       goto fail;
     {
       grub_uint8_t *ptr;
       grub_uint32_t l;
-      rem =3D grub_be_to_cpu16 (unhashed_sub);
-      if (rem > READBUF_SIZE)
-	goto fail;
-      r =3D grub_file_read (sig, readbuf, rem);
-      if (r !=3D rem)
-	goto fail;
+
       for (ptr =3D readbuf; ptr < readbuf + rem; ptr +=3D l)
 	{
 	  if (*ptr < 192)
@@ -581,6 +563,46 @@
 	    keyid =3D grub_get_unaligned64 (ptr + 1);
 	}
     }
+    hash->write (context, readbuf, r);
+    hash->write (context, &v, sizeof (v));
+    s =3D 0xff;
+    hash->write (context, &s, sizeof (s));
+    hash->write (context, &headlen, sizeof (headlen));
+    r =3D grub_file_read (sig, &unhashed_sub, sizeof (unhashed_sub));
+    if (r !=3D sizeof (unhashed_sub))
+      goto fail;
+    if (keyid =3D=3D 0)
+      {
+        grub_uint8_t *ptr;
+        grub_uint32_t l;
+        rem =3D grub_be_to_cpu16 (unhashed_sub);
+        if (rem > READBUF_SIZE)
+	  goto fail;
+        r =3D grub_file_read (sig, readbuf, rem);
+        if (r !=3D rem)
+	  goto fail;
+        for (ptr =3D readbuf; ptr < readbuf + rem; ptr +=3D l)
+	  {
+	    if (*ptr < 192)
+	      l =3D *ptr++;
+	    else if (*ptr < 255)
+	      {
+	        if (ptr + 1 >=3D readbuf + rem)
+		  break;
+	        l =3D (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + =
192;
+	        ptr +=3D 2;
+	      }
+	    else
+	      {
+	        if (ptr + 5 >=3D readbuf + rem)
+		  break;
+	        l =3D grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
+	        ptr +=3D 5;
+	      }
+	    if (*ptr =3D=3D 0x10 && l >=3D 8)
+	      keyid =3D grub_get_unaligned64 (ptr + 1);
+	  }
+      }
=20
     hash->final (context);
=20


