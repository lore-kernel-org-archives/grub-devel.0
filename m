Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lASXy-0003nq-RH
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2021 02:07:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56992)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1lASXx-0003nQ-2i
 for grub-devel@gnu.org; Fri, 12 Feb 2021 02:07:21 -0500
Received: from mx2.suse.de ([195.135.220.15]:39410)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1lASXv-0004WJ-Jk
 for grub-devel@gnu.org; Fri, 12 Feb 2021 02:07:20 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.221.27])
 by mx2.suse.de (Postfix) with ESMTP id C2FD9B07D;
 Fri, 12 Feb 2021 07:07:15 +0000 (UTC)
From: Petr Vorel <pvorel@suse.cz>
To: grub-devel@gnu.org
Cc: Petr Vorel <pvorel@suse.cz>, Patrick Steinhardt <ps@pks.im>,
 Daniel Kiper <daniel.kiper@oracle.com>, Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [PATCH v3 1/1] docs: luks2: Mention key derivation function support
Date: Fri, 12 Feb 2021 08:07:00 +0100
Message-Id: <20210212070700.19177-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.30.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=195.135.220.15; envelope-from=pvorel@suse.cz;
 helo=mx2.suse.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 12 Feb 2021 07:07:21 -0000

To give users hint why Argon2 (the default in cryptsetup for LUKS2)
does not work.

Reviewed-by: Patrick Steinhardt <ps@pks.im>
Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>
Signed-off-by: Petr Vorel <pvorel@suse.cz>
---
Changes v2->v3
* Use proper term (pointed out by Milan Broz)
s/derival/derivation/

Kind regards,
Petr

 docs/grub.texi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index eeac9b2ce..bb3608891 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4291,7 +4291,8 @@ devices; option @option{-b} configures all geli containers that have boot flag s
 
 GRUB suports devices encrypted using LUKS, LUKS2 and geli. Note that necessary
 modules (@var{luks}, @var{luks2} and @var{geli}) have to be loaded manually
-before this command can be used.
+before this command can be used. For LUKS2 only the PBKDF2 key derivation
+function is supported, as Argon2 is not yet supported.
 @end deffn
 
 
-- 
2.30.0


