Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VJR2a-0005cq-T1
	for mharc-grub-devel@gnu.org; Tue, 10 Sep 2013 12:43:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53047)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJR2V-0005cd-9h
	for grub-devel@gnu.org; Tue, 10 Sep 2013 12:43:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJR2Q-0000kM-I5
	for grub-devel@gnu.org; Tue, 10 Sep 2013 12:43:43 -0400
Received: from mail-ee0-f44.google.com ([74.125.83.44]:46871)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJR2Q-0000kG-Bl
	for grub-devel@gnu.org; Tue, 10 Sep 2013 12:43:38 -0400
Received: by mail-ee0-f44.google.com with SMTP id b47so4043351eek.31
	for <grub-devel@gnu.org>; Tue, 10 Sep 2013 09:43:37 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-disposition:user-agent;
	bh=5i3LiJiF+7tbKBExBKYTs4qX/a20EXvvS76XFOsNj+w=;
	b=iXwBehZ6VBXNzbSng9kNZ6JKxaYQoOsnmVBvL335Zydv2aL72ba9eY87gz/lwQ19J1
	87Uw7NbpkR9+nTshwWyDOFCtwT3le9iwY3K5UFLnAOUCQJAuJf7WfsoiNwaQjHWPOXX1
	Z7jJ4Tiw8XE3UWPhYoOiRjEL6KPenCUEvD+7w9gmRIKthBzg7GUiJvaOi6WHZgJc7Ni5
	5F4hfc4p/rCVYfMYQsSSNzAcu6adOAlEmH8pyI9K/y6jLevMAm1hXvJ/02rKEqrxVU9b
	eiIxzi/tu8uqSaOoISMPX9vj0Pkeeh8nIAZQEy+eWnwQ3Ef5uW5wXObYUkzgUP9B8SfX
	WJcA==
X-Gm-Message-State: ALoCoQkLJFEcBssOqiCeqoj80sVvMJ53xTXazmsrIftZircl3Q+gSwKU+n5HQfASCF5hRqqV5SkD
X-Received: by 10.14.109.66 with SMTP id r42mr13794162eeg.43.1378831417385;
	Tue, 10 Sep 2013 09:43:37 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id p5sm32691654eeg.5.1969.12.31.16.00.00
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Tue, 10 Sep 2013 09:43:36 -0700 (PDT)
Date: Tue, 10 Sep 2013 18:43:40 +0200
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Subject: Fixes and cleanup of ARM cache maintenance code
Message-ID: <20130910164340.GB2737@rocoto.smurfnet.nu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.44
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
X-List-Received-Date: Tue, 10 Sep 2013 16:43:48 -0000

The current version of ARM cache maintenance code contains a few bugs,
preventing GRUB from running properly on my hardware platforms.

Main issues are that clean_dcache_range/invalidate_icache_range use the
addresses of grub_arch_cache_dlinesz/grub_arch_cache_ilinesz rather
than the values read in probe_caches().

ChangeLog:
2013-09-10  Leif Lindholm  <leif.lindholm@linaro.org>
	* kern/arm/cache.S: correct access to ilinesz/dlinesz variables
	                    clean up stack manipulation (sync_caches_armv*)

=== modified file 'grub-core/kern/arm/cache.S'
--- grub-core/kern/arm/cache.S	2013-05-16 23:33:22 +0000
+++ grub-core/kern/arm/cache.S	2013-09-10 16:30:20 +0000
@@ -37,6 +37,7 @@
 clean_dcache_range:
 	@ Clean data cache for range to point-of-unification
 	ldr	r2, =EXT_C(grub_arch_cache_dlinesz)
+	ldr	r2, [r2]
 	sub	r3, r2, #1		@ align "beg" to start of line
 	mvn	r3, r3
 	and	r0, r0, r3
@@ -57,6 +58,7 @@
 invalidate_icache_range:
 	@ Invalidate instruction cache for range to point-of-unification
 	ldr	r2, =EXT_C(grub_arch_cache_ilinesz)
+	ldr	r2, [r2]
 	sub	r3, r2, #1		@ align "beg" to start of line
 	mvn	r3, r3
 	and	r0, r0, r3
@@ -77,14 +79,13 @@
 #else
 FUNCTION(grub_arch_sync_caches_armv7)
 #endif
+	DSB
 	add	r1, r0, r1
-	DSB
-	push	{r0-r1, r4-r6, lr}
-	ldrdeq	r0, r1, [sp]
+	push	{r0-r2, lr}
 	bl	clean_dcache_range
 	pop	{r0, r1}
 	bl	invalidate_icache_range
-	pop	{r4-r6, pc}
+	pop	{r2, pc}
 
 #ifdef ARMV6
 FUNCTION(grub_arm_disable_caches_mmu_armv6)
 

