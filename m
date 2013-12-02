Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnRCR-0004Fc-Ez
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 05:57:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39248)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VnRCL-00047U-6d
	for grub-devel@gnu.org; Mon, 02 Dec 2013 05:57:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VnRCG-0007z1-OK
	for grub-devel@gnu.org; Mon, 02 Dec 2013 05:57:53 -0500
Received: from mail-wi0-f181.google.com ([209.85.212.181]:63083)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VnRCG-0007yj-Fe
	for grub-devel@gnu.org; Mon, 02 Dec 2013 05:57:48 -0500
Received: by mail-wi0-f181.google.com with SMTP id hq4so4560524wib.8
	for <grub-devel@gnu.org>; Mon, 02 Dec 2013 02:57:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=7WDGRi3oNVG5/g6oMuIHNww8wksiyQBJv608wL11qhk=;
	b=AmEy6uJj51n61UIXm4JcVc5QyPb4KflCM87raMcUS+tlyOE1wWu1x/ysFwjCtFny6L
	zIZcMRsZhN40C+Ie5jM6M90xuXKcEzGAPuvupb026hsLPpEt7kW7rakJXfgPCIB4ezt4
	F47zYflMmKHPLL1GvaYcabh//nVRl+Je+nUPRF7jJjmh4kJ7cQvAribHqk2SFjqPiq47
	7/JUMutLsbUAz5o12xBCPSZ9TNDyUFTf8O4E3YR1ghbtiD0eER+PkpX2opraXUdpPsEs
	y86DXg/rILa354drL7tz/PcB5jYPgIPCoVrU7ew61NYIVnD3h+P+jfrS8AzN5lKTfujQ
	NbAA==
X-Gm-Message-State: ALoCoQkjnJLlj6CLKYBP7aKN/n89grYhclhCmsESJ+h1YvlFBDRrt1r5BDUowZJzJGCejVgrYx0p
X-Received: by 10.180.183.72 with SMTP id ek8mr17780449wic.49.1385981867247;
	Mon, 02 Dec 2013 02:57:47 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id d2sm16514476wik.11.2013.12.02.02.57.45
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 02 Dec 2013 02:57:46 -0800 (PST)
Date: Mon, 2 Dec 2013 11:58:02 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH, RFC, RFT] ARM relocation fixes
Message-ID: <20131202105802.GB24997@rocoto.smurfnet.nu>
References: <529AD1E8.8010305@gmail.com>
	<20131202105330.GA24997@rocoto.smurfnet.nu>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="CdrF4e02JqNVZeln"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20131202105330.GA24997@rocoto.smurfnet.nu>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.181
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
X-List-Received-Date: Mon, 02 Dec 2013 10:57:57 -0000


--CdrF4e02JqNVZeln
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

*cough*

With actual attachment.

On Mon, Dec 02, 2013 at 11:53:31AM +0100, Leif Lindholm wrote:
> On Sun, Dec 01, 2013 at 07:06:32AM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> > Current ARM relocation doesn't handle the cases when the relocation cant
> > be satisfied directly (like thumb call over 1M of distance or jump24 to
> > thumb mode. Attached patch adds missing tampoline and missing relocation
> > handling to EFI code (it didn't allow to use ARM (no-Thumb) binary with
> > EFI).
> > I couldn't test it on either arm-efi or ARM64
> 
> Amusingly, I wrote the attached on Saturday, based on a bug report
> from Jon Masters @ Red Hat. Although an unlikely corner case, it does
> probably need the addition of grub_arch_dl_get_tramp_got_size() from
> your implementation in order to ensure the "veneers"[1] don't end up
> in a heap region different to and too far away from the one the module
> is loaded into.
> 
> I'll have a look and a poke on both 32- and 64-bit stuff and respond..
> 
> I would say the modifications to grub-mkimage for arm64 are probably
> unnessecary: AArch64 relative branch range is +-128MB, and I don't
> think we'll see grub kernel images that big.
> 
> /
>     Leif
> 
> [1]
> ARM terminology - "trampolines" for ARM refers to something generated
> on the stack, which we don't see anymore since the nested functions were
> removed.

--CdrF4e02JqNVZeln
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="0001-arm64-dl-generate-veneers-for-out-of-range-relocatio.patch"

From 8d7948641b864168acc67cf0a4834585b3242748 Mon Sep 17 00:00:00 2001
From: Leif Lindholm <leif.lindholm@linaro.org>
Date: Sat, 30 Nov 2013 13:05:34 +0000
Subject: [PATCH] arm64: dl: generate veneers for out-of-range relocations

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/kern/arm64/dl_helper.c |   45 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/grub-core/kern/arm64/dl_helper.c b/grub-core/kern/arm64/dl_helper.c
index ae4bce8..a473661 100644
--- a/grub-core/kern/arm64/dl_helper.c
+++ b/grub-core/kern/arm64/dl_helper.c
@@ -17,6 +17,7 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <grub/cache.h>
 #include <grub/dl.h>
 #include <grub/elf.h>
 #include <grub/misc.h>
@@ -32,6 +33,46 @@ sign_compress_offset (grub_ssize_t offset, int bitpos)
 }
 
 /*
+ * AArch64 relative branch offset range is +-128MB.
+ * Modules are loaded onto the heap, which may be further away from the
+ * kernel than this. The workaround for this is in ARM-terminology called
+ * a "veneer" - a short sequence of a literal load, a branch to register
+ * and immediately following: the literal (64-bit aligned) 64-bit value.
+ */
+#ifndef GRUB_UTIL
+#define VENEER_LOAD 0x58000050 /* LDR  x16, [PC + 8] */
+#define VENEER_JUMP 0xd61f0200 /* BR   x16  */
+struct veneer {
+  grub_uint32_t load;
+  grub_uint32_t jump;
+  Elf64_Addr target;
+};
+
+static grub_err_t
+add_veneer (grub_uint32_t *place, Elf64_Addr adjust)
+{
+  struct veneer *current;
+  grub_err_t retval;
+
+  current = grub_malloc (sizeof(struct veneer));
+  if (!current)
+    return GRUB_ERR_OUT_OF_MEMORY;
+
+  current->load = VENEER_LOAD;
+  current->jump = VENEER_JUMP;
+  current->target = adjust;
+
+  retval = grub_arm64_reloc_xxxx26 (place, (Elf64_Addr) current);
+  if (retval == GRUB_ERR_NONE)
+    grub_arch_sync_caches (current, sizeof(struct veneer));
+  else
+    grub_free (current);
+
+  return retval;
+}
+#endif
+
+/*
  * grub_arm64_reloc_xxxx26():
  *
  * JUMP26/CALL26 relocations for B and BL instructions.
@@ -54,8 +95,12 @@ grub_arm64_reloc_xxxx26 (grub_uint32_t *place, Elf64_Addr adjust)
 
   if ((offset < offset_low) || (offset > offset_high))
     {
+#ifndef GRUB_UTIL
+      return add_veneer (place, adjust);
+#else
       return grub_error (GRUB_ERR_BAD_MODULE,
 			 N_("CALL26 Relocation out of range"));
+#endif
     }
 
   grub_dprintf ("dl", "  reloc_xxxx64 %p %c= 0x%llx\n",
-- 
1.7.10.4


--CdrF4e02JqNVZeln--

