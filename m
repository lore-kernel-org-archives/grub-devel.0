Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqOme-0006Pw-6n
	for mharc-grub-devel@gnu.org; Tue, 10 Dec 2013 09:59:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54544)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VqOmX-0006DX-QE
	for grub-devel@gnu.org; Tue, 10 Dec 2013 09:59:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VqOmT-0006O8-1E
	for grub-devel@gnu.org; Tue, 10 Dec 2013 09:59:29 -0500
Received: from mail-qe0-f52.google.com ([209.85.128.52]:42357)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VqOmS-0006O4-TO
	for grub-devel@gnu.org; Tue, 10 Dec 2013 09:59:24 -0500
Received: by mail-qe0-f52.google.com with SMTP id ne12so4080071qeb.39
	for <grub-devel@gnu.org>; Tue, 10 Dec 2013 06:59:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=hVt7LrIerh0nv8/GpTG260Hn4yB+c4BVSpORqB7W28g=;
	b=FdDtx0r8vgiPtBjB+1Y0x2qH/53u95Km4cJ/vTTNw0k09wBnd5RVtJmrb61OrsGikP
	5oXIBW43o6ts2gKTWGhbCUcoeoV4sA/8fFqzuyxcgC3nyBVJbTVTvrvxiWUmsb89YLkG
	k6SGvM9r9juYYbiHgmVujjUmnrsY5FJ85Ypul9P93ao+451VZl+owqu5agwOnXGyoQzR
	tkpPRT55OAXzswArITi/RLFJnFUQRH70u86Fc9lpz0hF7jToQlsP97oXT72ckj+d79tR
	hSzyI7+ySOP1IwDzYF444YSv6Qurh5AUhh74m826FIvpMP8jDH4XLhG/S/K+vEYl+FkS
	76fg==
X-Gm-Message-State: ALoCoQmVwLVOjsfYpxUcgveer/i7ZHo88rOaoNj4npW3nDfvqZ5qNsYAbnBh7dEChXCkWz3tqNG0
X-Received: by 10.49.94.212 with SMTP id de20mr52013881qeb.51.1386687564291;
	Tue, 10 Dec 2013 06:59:24 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id o5sm42068903qeg.2.2013.12.10.06.59.22
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Tue, 10 Dec 2013 06:59:23 -0800 (PST)
Date: Tue, 10 Dec 2013 15:59:40 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: kern/efi/mm.c - MAX_USABLE_ADDRESS
Message-ID: <20131210145940.GF22356@rocoto.smurfnet.nu>
References: <20131209173036.GK24997@rocoto.smurfnet.nu>
	<52A61537.7030407@gmail.com>
	<20131209211720.GA22356@rocoto.smurfnet.nu>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="3MwIy2ne0vdjdPXF"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20131209211720.GA22356@rocoto.smurfnet.nu>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.128.52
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
X-List-Received-Date: Tue, 10 Dec 2013 14:59:34 -0000


--3MwIy2ne0vdjdPXF
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Mon, Dec 09, 2013 at 10:17:20PM +0100, Leif Lindholm wrote:
> On Mon, Dec 09, 2013 at 08:08:39PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> > > A simple fix would be to just stack the ifdefs, but a better one might
> > > be to move the define to one of <cpu/efi/memory.h> (which is currently
> > > a dummy for all platforms, simply including <efi/memory.h>) or types.h.
> > > 
> > cpu/efi/memory.h is a possibility. cpu/types.h isn't because it's, at
> > least partially, EFI limitation (due to EFI bugs), not CPU.
> 
> Ah, ok - that makes sense then.

How about the attached?

Compile tested for arm/arm64/i386/x86_64, runtime tested on arm64.

/
    Leif

--3MwIy2ne0vdjdPXF
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="0001-efi-mm-make-MAX_USABLE_ADDRESS-platform-specific.patch"

From 85e5e8576e944c2c7fb5d910f1b739e37f90d9ec Mon Sep 17 00:00:00 2001
From: Leif Lindholm <leif.lindholm@linaro.org>
Date: Tue, 10 Dec 2013 12:24:57 +0000
Subject: [PATCH] efi: mm: make MAX_USABLE_ADDRESS platform-specific

---
 ChangeLog                        |    5 +++++
 grub-core/kern/efi/mm.c          |   12 ++++--------
 include/grub/arm/efi/memory.h    |    5 +++++
 include/grub/arm64/efi/memory.h  |    5 +++++
 include/grub/i386/efi/memory.h   |    5 +++++
 include/grub/ia64/efi/memory.h   |    5 +++++
 include/grub/x86_64/efi/memory.h |    9 +++++++++
 7 files changed, 38 insertions(+), 8 deletions(-)

diff --git a/ChangeLog b/ChangeLog
index aa4c05c..fef366a 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,8 @@
+2013-12-10  Leif Lindholm <leif.lindholm@linaro.org>
+
+	* make MAX_USABLE_ADDRESS platform-specific
+	* grub-core/kern/efi/mm.c: add Vladimir's new BYTES_TO_PAGES_DOWN macro.
+
 2013-12-09  Jon McCune <jonmccune@google.com>
 
 	* Add --no-rs-codes flag to optionally disable reed-solomon codes
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 6e9dace..3ba69f8 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -21,6 +21,7 @@
 #include <grub/mm.h>
 #include <grub/efi/api.h>
 #include <grub/efi/efi.h>
+#include <grub/cpu/efi/memory.h>
 
 #if defined (__i386__) || defined (__x86_64__)
 #include <grub/pci.h>
@@ -30,14 +31,9 @@
   ((grub_efi_memory_descriptor_t *) ((char *) (desc) + (size)))
 
 #define BYTES_TO_PAGES(bytes)	(((bytes) + 0xfff) >> 12)
+#define BYTES_TO_PAGES_DOWN(bytes)	((bytes) >> 12)
 #define PAGES_TO_BYTES(pages)	((pages) << 12)
 
-#if defined (__code_model_large__) || !defined (__x86_64__)
-#define MAX_USABLE_ADDRESS 0xffffffff
-#else
-#define MAX_USABLE_ADDRESS 0x7fffffff
-#endif
-
 /* The size of a memory map obtained from the firmware. This must be
    a multiplier of 4KB.  */
 #define MEMORY_MAP_SIZE	0x3000
@@ -343,9 +339,9 @@ filter_memory_map (grub_efi_memory_descriptor_t *memory_map,
 #if 1
 	  if (BYTES_TO_PAGES (filtered_desc->physical_start)
 	      + filtered_desc->num_pages
-	      > BYTES_TO_PAGES (MAX_USABLE_ADDRESS+1LL))
+	      > BYTES_TO_PAGES_DOWN (MAX_USABLE_ADDRESS))
 	    filtered_desc->num_pages
-	      = (BYTES_TO_PAGES (MAX_USABLE_ADDRESS+1LL)
+	      = (BYTES_TO_PAGES_DOWN (MAX_USABLE_ADDRESS)
 		 - BYTES_TO_PAGES (filtered_desc->physical_start));
 #endif
 
diff --git a/include/grub/arm/efi/memory.h b/include/grub/arm/efi/memory.h
index c9a61bb..1968b3b 100644
--- a/include/grub/arm/efi/memory.h
+++ b/include/grub/arm/efi/memory.h
@@ -1 +1,6 @@
+#ifndef GRUB_MEMORY_CPU_HEADER
 #include <grub/efi/memory.h>
+
+#define MAX_USABLE_ADDRESS 0xffffffff
+
+#endif /* ! GRUB_MEMORY_CPU_HEADER */
diff --git a/include/grub/arm64/efi/memory.h b/include/grub/arm64/efi/memory.h
index c9a61bb..8340083 100644
--- a/include/grub/arm64/efi/memory.h
+++ b/include/grub/arm64/efi/memory.h
@@ -1 +1,6 @@
+#ifndef GRUB_MEMORY_CPU_HEADER
 #include <grub/efi/memory.h>
+
+#define MAX_USABLE_ADDRESS 0xffffffffffffULL
+
+#endif /* ! GRUB_MEMORY_CPU_HEADER */
diff --git a/include/grub/i386/efi/memory.h b/include/grub/i386/efi/memory.h
index c9a61bb..1968b3b 100644
--- a/include/grub/i386/efi/memory.h
+++ b/include/grub/i386/efi/memory.h
@@ -1 +1,6 @@
+#ifndef GRUB_MEMORY_CPU_HEADER
 #include <grub/efi/memory.h>
+
+#define MAX_USABLE_ADDRESS 0xffffffff
+
+#endif /* ! GRUB_MEMORY_CPU_HEADER */
diff --git a/include/grub/ia64/efi/memory.h b/include/grub/ia64/efi/memory.h
index c9a61bb..1968b3b 100644
--- a/include/grub/ia64/efi/memory.h
+++ b/include/grub/ia64/efi/memory.h
@@ -1 +1,6 @@
+#ifndef GRUB_MEMORY_CPU_HEADER
 #include <grub/efi/memory.h>
+
+#define MAX_USABLE_ADDRESS 0xffffffff
+
+#endif /* ! GRUB_MEMORY_CPU_HEADER */
diff --git a/include/grub/x86_64/efi/memory.h b/include/grub/x86_64/efi/memory.h
index c9a61bb..ed1e640 100644
--- a/include/grub/x86_64/efi/memory.h
+++ b/include/grub/x86_64/efi/memory.h
@@ -1 +1,10 @@
+#ifndef GRUB_MEMORY_CPU_HEADER
 #include <grub/efi/memory.h>
+
+#if defined (__code_model_large__)
+#define MAX_USABLE_ADDRESS 0xffffffff
+#else
+#define MAX_USABLE_ADDRESS 0x7fffffff
+#endif
+
+#endif /* ! GRUB_MEMORY_CPU_HEADER */
-- 
1.7.10.4


--3MwIy2ne0vdjdPXF--

