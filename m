Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZCZRW-0008V2-2A
	for mharc-grub-devel@gnu.org; Tue, 07 Jul 2015 16:26:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53728)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <luc.vanrompaey@gmail.com>) id 1ZCZRT-0008UY-JE
	for grub-devel@gnu.org; Tue, 07 Jul 2015 16:26:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <luc.vanrompaey@gmail.com>) id 1ZCZRR-0003ac-8Y
	for grub-devel@gnu.org; Tue, 07 Jul 2015 16:26:11 -0400
Received: from mail-la0-x22c.google.com ([2a00:1450:4010:c03::22c]:35156)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <luc.vanrompaey@gmail.com>) id 1ZCZRR-0003Zm-0W
	for grub-devel@gnu.org; Tue, 07 Jul 2015 16:26:09 -0400
Received: by labgy5 with SMTP id gy5so58109962lab.2
	for <grub-devel@gnu.org>; Tue, 07 Jul 2015 13:26:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=v9M3D+pb2XWi/IQfE6ivxh09yLOU2+di7Oq+d6zeF7c=;
	b=Owrntcv2gjFyPhDe8eIr/rmwOXSQTtgTJf1xIvcxWcPo3eu2BtYMW+NNx8bDITQkt1
	ztab9Y+yNs05PsgIkUtShaqJ4i/YxODd8RR4YDuP9x9ugyyOTvL5Pd0d9l2Q8zJk2mBG
	ZIqDyd7why1Bw85q43GMlQjOpYcUTmoa/VgB7O6uhh8tylsE3YkKa/zE/V36a3oVCRAD
	xUpCzRWVJRPgcV4YyJ8tcoKbXqGyUxalmjJGRaMPUHb1il0grl5RM+xGWILbhFqNdhx6
	tDhKur9CxsyPBNgFnCQgjEwKB8CgfWZH4O2ADFEboQzlI0qnhj5LM0j3ieoJD+IsWZpr
	tyFA==
MIME-Version: 1.0
X-Received: by 10.112.147.201 with SMTP id tm9mr5676005lbb.40.1436300766611;
	Tue, 07 Jul 2015 13:26:06 -0700 (PDT)
Received: by 10.114.93.39 with HTTP; Tue, 7 Jul 2015 13:26:06 -0700 (PDT)
Date: Tue, 7 Jul 2015 22:26:06 +0200
Message-ID: <CACLujjwv=YQ2B53+ncAboWY+bUeghE1p7fNkHVk3jzaTmFzd3w@mail.gmail.com>
Subject: [PATCH] update URL to bios_data_area.html on comment line
From: Luc Van Rompaey <luc.vanrompaey@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=047d7b34391afc0f99051a4ed4c9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22c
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
X-List-Received-Date: Tue, 07 Jul 2015 20:26:12 -0000

--047d7b34391afc0f99051a4ed4c9
Content-Type: text/plain; charset=UTF-8

The URL to the bios_data_area.html web page, as given on a comment line
in the i386/pc/memory.h header file,  is dead.  Replace it with the new
location of the page.

---
 include/grub/i386/pc/memory.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/grub/i386/pc/memory.h b/include/grub/i386/pc/memory.h
index d0c5c20..4ca947d 100644
--- a/include/grub/i386/pc/memory.h
+++ b/include/grub/i386/pc/memory.h
@@ -45,7 +45,7 @@

 #ifndef ASM_FILE

-/* See http://heim.ifi.uio.no/~stanisls/helppc/bios_data_area.html for a
+/* See http://stanislavs.org/helppc/bios_data_area.html for a
    description of the BIOS Data Area layout.  */
 struct grub_machine_bios_data_area
 {
-- 
2.1.4

--047d7b34391afc0f99051a4ed4c9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">The URL to the bios_data_area.html web page, as given on a=
 comment line<br>in the i386/pc/memory.h header file,=C2=A0 is dead.=C2=A0 =
Replace it with the new<br>location of the page.<br><br>---<br>=C2=A0includ=
e/grub/i386/pc/memory.h | 2 +-<br>=C2=A01 file changed, 1 insertion(+), 1 d=
eletion(-)<br><br>diff --git a/include/grub/i386/pc/memory.h b/include/grub=
/i386/pc/memory.h<br>index d0c5c20..4ca947d 100644<br>--- a/include/grub/i3=
86/pc/memory.h<br>+++ b/include/grub/i386/pc/memory.h<br>@@ -45,7 +45,7 @@<=
br>=C2=A0<br>=C2=A0#ifndef ASM_FILE<br>=C2=A0<br>-/* See <a href=3D"http://=
heim.ifi.uio.no/~stanisls/helppc/bios_data_area.html">http://heim.ifi.uio.n=
o/~stanisls/helppc/bios_data_area.html</a> for a<br>+/* See <a href=3D"http=
://stanislavs.org/helppc/bios_data_area.html">http://stanislavs.org/helppc/=
bios_data_area.html</a> for a<br>=C2=A0=C2=A0=C2=A0 description of the BIOS=
 Data Area layout.=C2=A0 */<br>=C2=A0struct grub_machine_bios_data_area<br>=
=C2=A0{<br>-- <br>2.1.4<br><br></div>

--047d7b34391afc0f99051a4ed4c9--

