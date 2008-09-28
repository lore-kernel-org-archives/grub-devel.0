Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KjxTu-0002LV-Kk
	for mharc-grub-devel@gnu.org; Sun, 28 Sep 2008 10:42:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KjxTt-0002KG-3O
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:42:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KjxTr-0002JI-9u
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:42:40 -0400
Received: from [199.232.76.173] (port=42884 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KjxTr-0002JE-6M
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:42:39 -0400
Received: from fk-out-0910.google.com ([209.85.128.187]:31083)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1KjxTq-00013w-M6
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:42:39 -0400
Received: by fk-out-0910.google.com with SMTP id 18so1684299fkq.10
	for <grub-devel@gnu.org>; Sun, 28 Sep 2008 07:42:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=ZHNF74blrJ7t1t74lcGGiTGwHpLliCBmYgZLipIIdkw=;
	b=QA1DNKLEE72ICoeWed3uyobbZ3BVMxfXtiB8lINLryVMo4IZoIHkztecUomfPQv6e5
	chtw8/Hlncf9oti5F6vatHunrg3sB3ErtqS7RyocP08IiStfjlrHbtUQ/GJK+g1ghqSb
	FGxTl9lr/IAVUp3/BkF9c8caGxZI5RJKI3Ix4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=kq8mrRjv5wB3UAuM0ZEES9VCW8oGlYN1ERh2Cy8/TeP6vH9BdIYSsZ/6/hH9ZD8ZFn
	jz0kgIr47/3GXyzwkF78yIc/B4NOj5Xaw0/s0qV4qrYYm9KJCMCFwXkviNC1/HNI5FDM
	V98jkNXziAoEPZaB3TIutovtR5dKKW5M5mdOM=
Received: by 10.181.22.8 with SMTP id z8mr1772356bki.78.1222612956371;
	Sun, 28 Sep 2008 07:42:36 -0700 (PDT)
Received: by 10.180.237.14 with HTTP; Sun, 28 Sep 2008 07:42:36 -0700 (PDT)
Message-ID: <48f46e890809280742r5d30324ei4f5ce3f0b4de11b3@mail.gmail.com>
Date: Mon, 29 Sep 2008 00:42:36 +1000
From: "peter cros" <pxwpxw8@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_24641_907616.1222612956360"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Bug-fix elf.c powerpc ieee1275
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
X-List-Received-Date: Sun, 28 Sep 2008 14:42:41 -0000

------=_Part_24641_907616.1222612956360
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

There is a bug in /kern/elf.c/ (target powerpc, platform ieee1275),
causing load linux to fail on my powerpc64 g5 and ibook g4 32bit.

Here is a diff of the fix I found necessary for rev 1878 (bug has existed in
previous versions).

It was a one liner -

diff -pu grubsvn/kern grubtry/kern/elf.c
---------------------------------------------
--- grubsvn/kern/elf.c    2008-09-28 17:27:56.000000000 +1000
+++ grubtry/kern/elf.c    2008-09-28 23:16:38.000000000 +1000
@@ -234,7 +234,7 @@ grub_elf32_load (grub_elf_t _elf, grub_e

     if (load_hook && load_hook (phdr, &load_addr))
       return 1;
-    load_addr = phdr->p_paddr;
+/** pxwdebug - not required -  load_addr = phdr->p_paddr; **/

     if (load_addr < load_base)
       load_base = load_addr;
@@ -413,8 +413,7 @@ grub_elf64_load (grub_elf_t _elf, grub_e

     if (load_hook && load_hook (phdr, &load_addr))
       return 1;
-    load_addr = phdr->p_paddr;
-
+/**pxwdebug - not required -     load_addr = phdr->p_paddr; **/
     if (load_addr < load_base)
       load_base = load_addr;
---------------------------------------------
pcros.

------=_Part_24641_907616.1222612956360
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr">Hi, <br><br>There is a bug in /kern/elf.c/ (target powerpc, platform ieee1275),<br>causing load linux to fail on my powerpc64 g5 and ibook g4 32bit.<br><br>Here is a diff of the fix I found necessary for rev 1878 (bug has existed in previous versions).<br>
<br>It was a one liner -<br><br>diff -pu grubsvn/kern grubtry/kern/elf.c <br>---------------------------------------------<br>--- grubsvn/kern/elf.c&nbsp;&nbsp;&nbsp; 2008-09-28 17:27:56.000000000 +1000<br>+++ grubtry/kern/elf.c&nbsp;&nbsp;&nbsp; 2008-09-28 23:16:38.000000000 +1000<br>
@@ -234,7 +234,7 @@ grub_elf32_load (grub_elf_t _elf, grub_e<br>&nbsp;<br>&nbsp;&nbsp;&nbsp;&nbsp; if (load_hook &amp;&amp; load_hook (phdr, &amp;load_addr))<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 1;<br>-&nbsp;&nbsp;&nbsp; load_addr = phdr-&gt;p_paddr;<br>+/** pxwdebug - not required -&nbsp; load_addr = phdr-&gt;p_paddr; **/<br>
&nbsp;<br>&nbsp;&nbsp;&nbsp;&nbsp; if (load_addr &lt; load_base)<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; load_base = load_addr;<br>@@ -413,8 +413,7 @@ grub_elf64_load (grub_elf_t _elf, grub_e<br>&nbsp;<br>&nbsp;&nbsp;&nbsp;&nbsp; if (load_hook &amp;&amp; load_hook (phdr, &amp;load_addr))<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 1;<br>
-&nbsp;&nbsp;&nbsp; load_addr = phdr-&gt;p_paddr;<br>-<br>+/**pxwdebug - not required -&nbsp;&nbsp;&nbsp; &nbsp;load_addr = phdr-&gt;p_paddr; **/<br>&nbsp;&nbsp;&nbsp;&nbsp; if (load_addr &lt; load_base)<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; load_base = load_addr;<br>---------------------------------------------<br>
pcros.<br><br></div>

------=_Part_24641_907616.1222612956360--


