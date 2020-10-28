Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kXrU1-0005oT-Uv
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2020 15:51:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44938)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@monkeyircd.org>)
 id 1kXrTy-0005lp-F8
 for Grub-devel@gnu.org; Wed, 28 Oct 2020 15:51:42 -0400
Received: from shcp25.hosting.zen.net.uk ([82.71.204.30]:32860)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@monkeyircd.org>)
 id 1kXrTw-000439-Ol
 for Grub-devel@gnu.org; Wed, 28 Oct 2020 15:51:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=monkeyircd.org; s=default; h=Content-Transfer-Encoding:MIME-Version:
 Content-Type:References:In-Reply-To:Date:Cc:To:Reply-To:From:Subject:
 Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V791f0dEg0xliufJqPiM3Vw+IcnrlvhBfabLLznuLCs=; b=viWCXFCLJNGjBSUkW/uJHGlheR
 XucSgfT/TtA0ow2DeyVW8oEa4zxYNvgjPdbNJ/VSQgqAmj3AqmqOyFrIbfnE/XCYrugv5CnIB9nzd
 sv9+qGLkcJCj6kQtSwL1bnY8lmIfg7YQowgzL6kDaVXvxEejUbJOCk16wZQCWmWM0o6/s5g0Ho4I+
 1/c+TzcshhUag0IARAhMazilwbwarAxfwuPQoZpml+7A/HncySmSfe1HTiBR6o6djYsnmmejIvP7c
 DztTMWNakcw0tN+y+xvK5T8TCkgSJBDcjuT02hKXQvrm8pGKVSmlW65M4kWfmI0cSXNLLu6eQn6/I
 P7yaRhXQ==;
Received: from [82.69.123.44] (port=45072 helo=zoidberg.local.monkeyircd.org)
 by shcp25.hosting.zen.net.uk with esmtpsa (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.93)
 (envelope-from <chris@monkeyircd.org>)
 id 1kXrTt-002igH-SP; Wed, 28 Oct 2020 19:51:38 +0000
Message-ID: <6418989e94badd0cc8e2dce3072483956fe676b1.camel@monkeyircd.org>
Subject: [PATCH 05/05] Enable multiboot2 support on arm64-efi target
From: Chris Plant <chris@monkeyircd.org>
Reply-To: chris@monkeyircd.org
To: Grub-devel@gnu.org
Cc: chris@monkeyircd.org
Date: Wed, 28 Oct 2020 19:51:37 +0000
In-Reply-To: <4b23bf36d0a833ff038709ae7c443647976dcd8c.camel@monkeyircd.org>
References: <4b23bf36d0a833ff038709ae7c443647976dcd8c.camel@monkeyircd.org>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.36.4-2 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-OutGoing-Spam-Status: No, score=-1.0
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - shcp25.hosting.zen.net.uk
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - monkeyircd.org
X-Get-Message-Sender-Via: shcp25.hosting.zen.net.uk: authenticated_id:
 chris@monkeyircd.org
X-Authenticated-Sender: shcp25.hosting.zen.net.uk: chris@monkeyircd.org
Received-SPF: pass client-ip=82.71.204.30; envelope-from=chris@monkeyircd.org;
 helo=shcp25.hosting.zen.net.uk
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/28 15:45:20
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Oct 2020 19:51:42 -0000

Enable multiboot2 support for arm64-efi target

Signed-off-by: Chris Plant <chris@monkeyircd.org>

---
 grub-core/Makefile.core.def | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index b5f47fc41..2c0bec83d 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1674,6 +1674,8 @@ module = {
   x86_64_xen = lib/x86_64/xen/relocator.S;
   xen = lib/i386/relocator_common_c.c;
   x86_64_efi = lib/x86_64/efi/relocator.c;
+  arm64_efi = lib/arm64/relocator.c;
+  arm64_efi = lib/arm64/relocator_asm.S;
 
   extra_dist = lib/i386/relocator_common.S;
   extra_dist = kern/powerpc/cache_flush.S;
@@ -1683,6 +1685,7 @@ module = {
   enable = x86;
   enable = i386_xen_pvh;
   enable = xen;
+  enable = arm64_efi;
 };
 
 module = {
@@ -1783,6 +1786,7 @@ module = {
   enable = x86;
   enable = i386_xen_pvh;
   enable = mips;
+  enable = arm64_efi;
 };
 
 module = {
@@ -1907,6 +1911,8 @@ module = {
 
   mips = mmap/mips/uppermem.c;
 
+  arm64_efi = mmap/arm64/uppermem.c;
+
   enable = x86;
   enable = i386_xen_pvh;
   enable = ia64_efi;
-- 
2.28.0


