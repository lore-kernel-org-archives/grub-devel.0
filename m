Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KkaNt-0005Px-77
	for mharc-grub-devel@gnu.org; Tue, 30 Sep 2008 04:15:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KkaNq-0005Pr-H4
	for grub-devel@gnu.org; Tue, 30 Sep 2008 04:15:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KkaNo-0005PI-KX
	for grub-devel@gnu.org; Tue, 30 Sep 2008 04:15:01 -0400
Received: from [199.232.76.173] (port=60221 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KkaNo-0005PF-EE
	for grub-devel@gnu.org; Tue, 30 Sep 2008 04:15:00 -0400
Received: from rv-out-0708.google.com ([209.85.198.242]:55482)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KkaNo-0000RG-H5
	for grub-devel@gnu.org; Tue, 30 Sep 2008 04:15:00 -0400
Received: by rv-out-0708.google.com with SMTP id k29so2896025rvb.6
	for <grub-devel@gnu.org>; Tue, 30 Sep 2008 01:14:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=lK2rVw9IFUEK9CUbL+CcE+v68Z/dly3NcWSjYXd8fA8=;
	b=ejvLNUeozqIInq5vTsv8PUS4PVJgwJPKXwcB12er9hPYGCzdha7dqYiKMC/oo6hrVY
	QAfFXNJ1Tm+ppF4dwkpn4onvIAiNapMdVV1B5jhVkjByziBba5+t5efxWw9NWFXkNzw9
	E9P+FRePlj+YFqBGfEsCS6zA7z3SQUrTtG80o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=V76ixjRCHowfgbdMZ1B6tFnNtrC/KdWvb70L3gHOKxhzVjjKUfU5o2yvBNv9Gdu/qx
	4M/hp2Lo9n4RI3RMEkz/YhrRbq6dqYeCntmxox/I/uv9AfaOZ14uG1UuG1cboYRKGrOB
	+D4WwVeDf8Rm09kO6uMz42Q5Dhv5TsMmmUops=
Received: by 10.114.196.1 with SMTP id t1mr7187584waf.80.1222762498787;
	Tue, 30 Sep 2008 01:14:58 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 30 Sep 2008 01:14:58 -0700 (PDT)
Message-ID: <ca0f59980809300114u71ba41f6pd2b9bd1e8d153b5d@mail.gmail.com>
Date: Tue, 30 Sep 2008 16:14:58 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48f46e890809300026mc0b8febn9d1d349216c3f48a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48f46e890809280742r5d30324ei4f5ce3f0b4de11b3@mail.gmail.com>
	<20080928144648.GB26133@thorin>
	<48f46e890809300026mc0b8febn9d1d349216c3f48a@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Tue, 30 Sep 2008 08:15:02 -0000

On Tue, Sep 30, 2008 at 3:26 PM, peter cros <pxwpxw8@gmail.com> wrote:
> The change was between svn version 1421 and 1509 which had bugfixes,
> in grub_elf32_load, and  grub_elf64_load.

Hi,

The patch is for bsd loader, but it seems it uses the wrong method to
change load address. This is the right patch:

2008-09-30  Bean  <bean123ch@gmail.com>

	* kern/elf.c (grub_elf32_load): Revert to previous code.
	(grub_elf64_load): Likewise.

	* loader/i386/bsd.c (grub_bsd_elf32_hook): Change return address.

diff --git a/kern/elf.c b/kern/elf.c
index 2b1e223..8ddf9e5 100644
--- a/kern/elf.c
+++ b/kern/elf.c
@@ -232,9 +232,9 @@ grub_elf32_load (grub_elf_t _elf,
grub_elf32_load_hook_t _load_hook,
     if (phdr->p_type != PT_LOAD)
       return 0;

+    load_addr = phdr->p_paddr;
     if (load_hook && load_hook (phdr, &load_addr))
       return 1;
-    load_addr = phdr->p_paddr;

     if (load_addr < load_base)
       load_base = load_addr;
@@ -411,9 +411,9 @@ grub_elf64_load (grub_elf_t _elf,
grub_elf64_load_hook_t _load_hook,
     if (phdr->p_type != PT_LOAD)
       return 0;

+    load_addr = phdr->p_paddr;
     if (load_hook && load_hook (phdr, &load_addr))
       return 1;
-    load_addr = phdr->p_paddr;

     if (load_addr < load_base)
       load_base = load_addr;
diff --git a/loader/i386/bsd.c b/loader/i386/bsd.c
index 4966afa..25d0f59 100644
--- a/loader/i386/bsd.c
+++ b/loader/i386/bsd.c
@@ -454,7 +454,7 @@ grub_bsd_load_aout (grub_file_t file)
 }

 static grub_err_t
-grub_bsd_elf32_hook (Elf32_Phdr * phdr, UNUSED grub_addr_t * addr)
+grub_bsd_elf32_hook (Elf32_Phdr * phdr, grub_addr_t * addr)
 {
   Elf32_Addr paddr;

@@ -472,6 +472,8 @@ grub_bsd_elf32_hook (Elf32_Phdr * phdr, UNUSED
grub_addr_t * addr)
   if (paddr + phdr->p_memsz > kern_end)
     kern_end = paddr + phdr->p_memsz;

+  *addr = paddr;
+
   return GRUB_ERR_NONE;
 }

-- 
Bean


