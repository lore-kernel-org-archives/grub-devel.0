Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KkZcr-00022I-Ro
	for mharc-grub-devel@gnu.org; Tue, 30 Sep 2008 03:26:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KkZcp-0001zE-7D
	for grub-devel@gnu.org; Tue, 30 Sep 2008 03:26:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KkZcm-0001yU-VH
	for grub-devel@gnu.org; Tue, 30 Sep 2008 03:26:25 -0400
Received: from [199.232.76.173] (port=60529 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KkZcm-0001yR-QS
	for grub-devel@gnu.org; Tue, 30 Sep 2008 03:26:24 -0400
Received: from mx20.gnu.org ([199.232.41.8]:55765)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <pxwpxw8@gmail.com>) id 1KkZcm-0001IB-Mc
	for grub-devel@gnu.org; Tue, 30 Sep 2008 03:26:24 -0400
Received: from mu-out-0910.google.com ([209.85.134.190])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1KkZck-00051O-LU
	for grub-devel@gnu.org; Tue, 30 Sep 2008 03:26:22 -0400
Received: by mu-out-0910.google.com with SMTP id i2so2142775mue.6
	for <grub-devel@gnu.org>; Tue, 30 Sep 2008 00:26:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=moHr754a/V1aPF3HXGcWLQwqYj9tq3KJ77lcASHB3BM=;
	b=jSFRdmWt14ifqDwD6wFUlP61hrtcgYOgeg3JpZuRkqY++aTbvoFof1ZWWJqd82He39
	sLUVtTmMqps4X0embCiiszEOUwdfEtTUjJCzvul54OhnNRyCdU2VEDSxv+0Nhkue2qSP
	NCdhs06InoTczR0AzkBJO78UPfvcgtEhrGAWw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=kV3ILtLJO02sScj2Jdyw2DsGHCSSb1D+WQz2FiggZCJ67oPIsmKeJpULqTiLp4N2Pu
	Vi9S8PIu/hu5hQVn5x7IW3dXvnMgkIcmOwSsMGNcp/dZCxdr+gDysNO89CRxKJFtRJRQ
	yx8dZ7kknr2L8DeM1TDz78zO5OT7d5o+l5mIc=
Received: by 10.180.206.2 with SMTP id d2mr3012583bkg.26.1222759580653;
	Tue, 30 Sep 2008 00:26:20 -0700 (PDT)
Received: by 10.180.237.14 with HTTP; Tue, 30 Sep 2008 00:26:20 -0700 (PDT)
Message-ID: <48f46e890809300026mc0b8febn9d1d349216c3f48a@mail.gmail.com>
Date: Tue, 30 Sep 2008 17:26:20 +1000
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080928144648.GB26133@thorin>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_48620_23872168.1222759580639"
References: <48f46e890809280742r5d30324ei4f5ce3f0b4de11b3@mail.gmail.com>
	<20080928144648.GB26133@thorin>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Bug-fix elf.c powerpc ieee1275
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
X-List-Received-Date: Tue, 30 Sep 2008 07:26:27 -0000

------=_Part_48620_23872168.1222759580639
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

The change was between svn version 1421 and 1509 which had bugfixes,
in grub_elf32_load, and  grub_elf64_load.

admax@g5:~/src/grub$ diff -pu grub1421/kern/elf.c grub1509/kern/elf.c

--- grub1421/kern/elf.c    2008-09-30 14:49:46.000000000 +1000
+++ grub1509/kern/elf.c    2008-09-30 14:41:31.000000000 +1000

@@ -228,9 +232,9 @@ grub_elf32_load (grub_elf_t _elf, grub_e
     if (phdr->p_type != PT_LOAD)
       return 0;

-    load_addr = phdr->p_paddr;
     if (load_hook && load_hook (phdr, &load_addr))
       return 1;
+    load_addr = phdr->p_paddr;

     if (load_addr < load_base)
       load_base = load_addr;

@@ -407,9 +411,9 @@ grub_elf64_load (grub_elf_t _elf, grub_e
     if (phdr->p_type != PT_LOAD)
       return 0;

-    load_addr = phdr->p_paddr;
     if (load_hook && load_hook (phdr, &load_addr))
       return 1;
+    load_addr = phdr->p_paddr;

     if (load_addr < load_base)
       load_base = load_addr;

------------------------------------

------=_Part_48620_23872168.1222759580639
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr">The change was between svn version 1421 and 1509 which had bugfixes, <br>in grub_elf32_load, and&nbsp; grub_elf64_load.<br><br>admax@g5:~/src/grub$ diff -pu grub1421/kern/elf.c grub1509/kern/elf.c <br><br>--- grub1421/kern/elf.c&nbsp;&nbsp;&nbsp; 2008-09-30 14:49:46.000000000 +1000<br>
+++ grub1509/kern/elf.c&nbsp;&nbsp;&nbsp; 2008-09-30 14:41:31.000000000 +1000<br><br>@@ -228,9 +232,9 @@ grub_elf32_load (grub_elf_t _elf, grub_e<br>&nbsp;&nbsp;&nbsp;&nbsp; if (phdr-&gt;p_type != PT_LOAD)<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 0;<br>&nbsp;<br>-&nbsp;&nbsp;&nbsp; load_addr = phdr-&gt;p_paddr;<br>
&nbsp;&nbsp;&nbsp;&nbsp; if (load_hook &amp;&amp; load_hook (phdr, &amp;load_addr))<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 1;<br>+&nbsp;&nbsp;&nbsp; load_addr = phdr-&gt;p_paddr;<br>&nbsp;<br>&nbsp;&nbsp;&nbsp;&nbsp; if (load_addr &lt; load_base)<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; load_base = load_addr;<br><br>@@ -407,9 +411,9 @@ grub_elf64_load (grub_elf_t _elf, grub_e<br>
&nbsp;&nbsp;&nbsp;&nbsp; if (phdr-&gt;p_type != PT_LOAD)<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 0;<br>&nbsp;<br>-&nbsp;&nbsp;&nbsp; load_addr = phdr-&gt;p_paddr;<br>&nbsp;&nbsp;&nbsp;&nbsp; if (load_hook &amp;&amp; load_hook (phdr, &amp;load_addr))<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 1;<br>+&nbsp;&nbsp;&nbsp; load_addr = phdr-&gt;p_paddr;<br>
&nbsp;<br>&nbsp;&nbsp;&nbsp;&nbsp; if (load_addr &lt; load_base)<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; load_base = load_addr;<br><br>------------------------------------<br><br></div>

------=_Part_48620_23872168.1222759580639--


