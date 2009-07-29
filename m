Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MW1WD-0002es-Ud
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2009 01:16:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MW1WA-0002cj-Nw
	for grub-devel@gnu.org; Wed, 29 Jul 2009 01:15:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MW1W6-0002Yy-3t
	for grub-devel@gnu.org; Wed, 29 Jul 2009 01:15:58 -0400
Received: from [199.232.76.173] (port=59601 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MW1W5-0002Yp-R6
	for grub-devel@gnu.org; Wed, 29 Jul 2009 01:15:53 -0400
Received: from mail-gx0-f219.google.com ([209.85.217.219]:50170)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <j.auricchio@gmail.com>) id 1MW1W5-0002pJ-Il
	for grub-devel@gnu.org; Wed, 29 Jul 2009 01:15:53 -0400
Received: by gxk19 with SMTP id 19so1097707gxk.18
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 22:15:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:sender:received:message-id
	:from:to:content-type:mime-version:subject:date:x-mailer;
	bh=Xo3+I++oeWRAT7i+McCMJMLIpqQNk8z/eG6shHkIv10=;
	b=JQtEJckc6WlaH22aY/t22m0qXNx4ZiXL533zVFqRkTkNIbEBjNrWF6j+UEwnevp0rK
	a20PK5M0DXcqw+UeDIv4pAlYoa5ndn5nbqJxNbMBL1IryL9Bo04lxwAcvP3tOHThLGwQ
	fCWWyoEH7Q9teAmI3i62v7XdPA8REpCZiVdeA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=sender:message-id:from:to:content-type:mime-version:subject:date
	:x-mailer;
	b=HVfgcupItftvmAHlF3VhzmKQ1B+I8gAdcf6ZQ9oV7lbFQz47IkHxsbj9VOmgFw4z0i
	IJtvMr/IGntDQoLlRYxd+LQyeZijcNiwDjrH1PAffISbQ8VwU1oIUVZ7jQCOyGSbEh6O
	dQ2rr8Ct8bqCMDILpSO+gfloWnLNNiztSIV10=
Received: by 10.90.94.2 with SMTP id r2mr7725460agb.19.1248844552148;
	Tue, 28 Jul 2009 22:15:52 -0700 (PDT)
Received: from mail.definitelynotsafe.com (cpe-66-75-249-204.san.res.rr.com
	[66.75.249.204])
	by mx.google.com with ESMTPS id 34sm2863236agc.71.2009.07.28.22.15.51
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 28 Jul 2009 22:15:51 -0700 (PDT)
Sender: Joe Auricchio <j.auricchio@gmail.com>
Received: from [10.24.0.125] (unknown [10.24.0.1])
	(Authenticated sender: jauricch)
	by mail.definitelynotsafe.com (Postfix) with ESMTPSA id 4CFE917418
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 08:03:07 -0700 (PDT)
Message-Id: <DCE5739C-39C0-455F-8BEB-FC6A5FE4F42D@gmail.com>
From: Joe Auricchio <jauricchio@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-10--45590890
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Tue, 28 Jul 2009 22:15:48 -0700
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] gfxterm clear_char
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 29 Jul 2009 05:15:59 -0000


--Apple-Mail-10--45590890
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed
Content-Transfer-Encoding: 7bit

Hi,

Eine kleine gfxterm.c cleanup


--Apple-Mail-10--45590890
Content-Disposition: attachment;
	filename=gfxterm_clear_char.diff.txt
Content-Type: text/plain;
	x-unix-mode=0644;
	name="gfxterm_clear_char.diff.txt"
Content-Transfer-Encoding: quoted-printable

Index: src/term/gfxterm.c=0D
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0D
--- src.orig/term/gfxterm.c	2009-07-22 16:54:01.000000000 -0700=0D
+++ src/term/gfxterm.c	2009-07-24 17:15:15.000000000 -0700=0D
@@ -151,6 +151,16 @@=0D
 }=0D
 =0D
 static void=0D
+clear_char(struct grub_colored_char *c)=0D
+{=0D
+    c->code =3D ' ';=0D
+    c->fg_color =3D virtual_screen.fg_color;=0D
+    c->bg_color =3D virtual_screen.bg_color;=0D
+    c->width =3D 0;=0D
+    c->index =3D 0;=0D
+}=0D
+=0D
+static void=0D
 grub_virtual_screen_free (void)=0D
 {=0D
   /* If virtual screen has been allocated, free it.  */=0D
@@ -230,11 +240,7 @@=0D
   /* Clear out text buffer. */=0D
   for(i =3D 0; i < virtual_screen.columns * virtual_screen.rows; i++)=0D=

     {=0D
-      virtual_screen.text_buffer[i].code =3D ' ';=0D
-      virtual_screen.text_buffer[i].fg_color =3D =
virtual_screen.fg_color;=0D
-      virtual_screen.text_buffer[i].bg_color =3D =
virtual_screen.bg_color;=0D
-      virtual_screen.text_buffer[i].width =3D 0;=0D
-      virtual_screen.text_buffer[i].index =3D 0;=0D
+      clear_char (&(virtual_screen.text_buffer[i]));=0D
     }=0D
 =0D
   return grub_errno;=0D
@@ -581,11 +587,7 @@=0D
        i < virtual_screen.columns * virtual_screen.rows;=0D
        i++)=0D
     {=0D
-      virtual_screen.text_buffer[i].code =3D ' ';=0D
-      virtual_screen.text_buffer[i].fg_color =3D =
virtual_screen.fg_color;=0D
-      virtual_screen.text_buffer[i].bg_color =3D =
virtual_screen.bg_color;=0D
-      virtual_screen.text_buffer[i].width =3D 0;=0D
-      virtual_screen.text_buffer[i].index =3D 0;=0D
+      clear_char (&(virtual_screen.text_buffer[i]));=0D
     }=0D
 =0D
   /* Scroll physical screen.  */=0D
@@ -801,11 +803,7 @@=0D
 =0D
   for (i =3D 0; i < virtual_screen.columns * virtual_screen.rows; i++)=0D=

     {=0D
-      virtual_screen.text_buffer[i].code =3D ' ';=0D
-      virtual_screen.text_buffer[i].fg_color =3D =
virtual_screen.fg_color;=0D
-      virtual_screen.text_buffer[i].bg_color =3D =
virtual_screen.bg_color;=0D
-      virtual_screen.text_buffer[i].width =3D 0;=0D
-      virtual_screen.text_buffer[i].index =3D 0;=0D
+      clear_char (&(virtual_screen.text_buffer[i]));=0D
     }=0D
 =0D
   virtual_screen.cursor_x =3D virtual_screen.cursor_y =3D 0;=0D
Index: src/ChangeLog=0D
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0D
--- src.orig/ChangeLog	2009-07-24 17:15:24.000000000 -0700=0D
+++ src/ChangeLog	2009-07-24 17:18:11.000000000 -0700=0D
@@ -1,3 +1,10 @@=0D
+2009-07-24  Joe Auricchio  <jauricchio@gmail.com>=0D
+=0D
+	* term/gfxterm.c (clear_char): New function.=0D
+	(grub_virtual_screen_setup): Use clear_char.=0D
+	(scroll_up): Likewise.=0D
+	(grub_virtual_screen_cls): Likewise.=0D
+=0D
 2009-07-21  Vladimir Serbinenko  <phcoder@gmail.com>=0D
 =0D
 	UUID support for UFS=0D

--Apple-Mail-10--45590890
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed
Content-Transfer-Encoding: 7bit



--Apple-Mail-10--45590890--



