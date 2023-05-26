Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q2VkS-00036t-V6
	for mharc-grub-devel@gnu.org; Fri, 26 May 2023 07:36:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1q2VkP-00035E-8R
 for grub-devel@gnu.org; Fri, 26 May 2023 07:36:41 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1q2VkN-0005LP-Kc
 for grub-devel@gnu.org; Fri, 26 May 2023 07:36:41 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1685100999;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iP+DxQSAc7r+eEgxeG9dvsyazCH1/FHSEnVED1j5td0=;
 b=Dzd5RL2DTukjQ7KMXlweaZrLoigXNU+ybTr5UH/ctgPJYRXyKNsBUzoLHii4oNSauKjGSq
 QKlmF4SxjBoyIkzpFhZfoQ1X+Ev4xHuUaKKx8veOUOX7PcOWZLTFuOTlr1ntHM4TcRubTE
 8U79JjuhcggVp5eAkx9StxJQyr1iRD0=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-326-djf2tJlWMKGDoDx1dQaDZA-1; Fri, 26 May 2023 07:36:36 -0400
X-MC-Unique: djf2tJlWMKGDoDx1dQaDZA-1
Received: from smtp.corp.redhat.com (int-mx01.intmail.prod.int.rdu2.redhat.com
 [10.11.54.1])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 98354185A78B;
 Fri, 26 May 2023 11:36:35 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.193.184])
 by smtp.corp.redhat.com (Postfix) with ESMTP id BF2F040CFD46;
 Fri, 26 May 2023 11:36:34 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Gerd Hoffmann <kraxel@redhat.com>,
 Oliver Steffen <osteffen@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v9 08/11] docs: Reword section headings
Date: Fri, 26 May 2023 13:35:49 +0200
Message-Id: <20230526113552.555635-9-osteffen@redhat.com>
In-Reply-To: <20230526113552.555635-1-osteffen@redhat.com>
References: <20230526113552.555635-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.1
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 May 2023 11:36:41 -0000

Reword some section headings, remove "The List of" from titles.  While
grammatically correct, this phrase can be omitted to increase
readability, especially in the table of contents.

Signed-off-by: Oliver Steffen <osteffen@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 docs/grub.texi | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 41167519d..8c43693d9 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -96,12 +96,12 @@ This edition documents version @value{VERSION}.
 * Filesystem::                  Filesystem syntax and semantics
 * Interface::                   The menu and the command-line
 * Environment::                 GRUB environment variables
-* Commands::                    The list of available builtin commands
+* Commands::                    Available builtin commands
 * Internationalisation::        Topics relating to language support
 * Security::                    Authentication, authorisation, and signatures
-* Platform limitations::        The list of platform-specific limitations
+* Platform limitations::        Platform-specific limitations
 * Platform-specific operations:: Platform-specific operations
-* Supported kernels::           The list of supported kernels
+* Supported kernels::           Supported kernels
 * Troubleshooting::             Error messages produced by GRUB
 * Invoking grub-install::       How to use the GRUB installer
 * Invoking grub-mkconfig::      Generate a GRUB configuration file
@@ -3869,7 +3869,7 @@ using BIOS or EFI functions (no ATA, USB or IEEE1275).
 
 
 @node Commands
-@chapter The list of available commands
+@chapter Available commands
 
 In this chapter, we list all commands that are available in GRUB.
 
@@ -3895,7 +3895,7 @@ shell}.
 
 
 @node Menu-specific commands
-@section The list of commands for the menu only
+@section Commands for the menu only
 
 The semantics used in parsing the configuration file are the following:
 
@@ -3976,7 +3976,7 @@ All options are the same as in the @command{menuentry} command
 
 
 @node Loader commands
-@section The list of various loader commands
+@section Various loader commands
 
 These commands are used to load necessary components to boot desired OS.
 Many of the loader commands are not sufficiently documented. The following is
@@ -4127,7 +4127,7 @@ This command is only available on AArch64 systems.
 
 
 @node General commands
-@section The list of general commands
+@section General commands
 
 Commands usable anywhere in the menu and in the command-line.
 
@@ -4262,7 +4262,7 @@ printed.
 
 
 @node Command-line commands
-@section The list of command-line commands
+@section Command-line commands
 
 These commands are usable in the command-line and in menu entries.  If
 you forget a command, you can run the command @command{help}
@@ -5843,7 +5843,7 @@ Note: The command is not allowed when lockdown is enforced (@pxref{Lockdown}).
 @end deffn
 
 @node Networking commands
-@section The list of networking commands
+@section Networking commands
 
 @menu
 * net_add_addr::                Add a network address
@@ -6058,7 +6058,7 @@ net_set_vlan efinet1 0
 
 
 @node Undocumented commands
-@section The list of commands currently undocumented
+@section Commands currently undocumented
 Unfortunately, not all GRUB commands are documented at this time due to
 developer resource constraints. One way to contribute back to the GRUB
 project would be to help document these commands, and submit patches or
-- 
2.40.1


