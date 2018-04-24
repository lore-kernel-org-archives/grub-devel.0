Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fArCi-00072W-TP
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2018 02:13:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36087)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1fArCg-00072O-CR
	for grub-devel@gnu.org; Tue, 24 Apr 2018 02:13:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1fArCd-0006oX-0v
	for grub-devel@gnu.org; Tue, 24 Apr 2018 02:13:26 -0400
Received: from prv3-mh.provo.novell.com ([137.65.250.26]:48805)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mchang@suse.com>) id 1fArCc-0006oD-QS
	for grub-devel@gnu.org; Tue, 24 Apr 2018 02:13:22 -0400
Received: from mazu (prv-ext-foundry1int.gns.novell.com [137.65.251.240])
	by prv3-mh.provo.novell.com with ESMTP (TLS encrypted);
	Tue, 24 Apr 2018 00:13:08 -0600
Date: Tue, 24 Apr 2018 14:13:04 +0800
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH v2] bufio: round up block size to power of 2
Message-ID: <20180424061304.vg5zsvxkrehpa6u2@mazu>
Mail-Followup-To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170421 (1.8.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 137.65.250.26
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Apr 2018 06:13:27 -0000

Rounding up the bufio->block_size to meet power of 2 to facilitate next_buf
calcuation in grub_bufio_read.

Signed-off-by: Michael Chang <mchang@suse.com>

v2:
  - Use a more terse approach to round up size suggested by Daniel
  - Added comment to explain why to have the size rounded
---
 grub-core/io/bufio.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/grub-core/io/bufio.c b/grub-core/io/bufio.c
index 22438277d..75adaa135 100644
--- a/grub-core/io/bufio.c
+++ b/grub-core/io/bufio.c
@@ -61,6 +61,11 @@ grub_bufio_open (grub_file_t io, int size)
     size = ((io->size > GRUB_BUFIO_MAX_SIZE) ? GRUB_BUFIO_MAX_SIZE :
             io->size);
 
+  /* round up size to power of 2 to which the binary math to calculate next_buf
+     in grub_bufio_read requires. */
+  while (size & (size - 1))
+    size = (size | (size - 1)) + 1;
+
   bufio = grub_zalloc (sizeof (struct grub_bufio) + size);
   if (! bufio)
     {
-- 
2.13.6


