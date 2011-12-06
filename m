Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RXrXk-00036o-57
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2011 04:42:32 -0500
Received: from eggs.gnu.org ([140.186.70.92]:58607)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jk@ozlabs.org>) id 1RXrXh-00035h-2z
	for grub-devel@gnu.org; Tue, 06 Dec 2011 04:42:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jk@ozlabs.org>) id 1RXrXf-0007Is-Lp
	for grub-devel@gnu.org; Tue, 06 Dec 2011 04:42:29 -0500
Received: from ozlabs.org ([203.10.76.45]:41447)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jk@ozlabs.org>) id 1RXrXe-0007I0-Vc
	for grub-devel@gnu.org; Tue, 06 Dec 2011 04:42:27 -0500
Received: by ozlabs.org (Postfix, from userid 1023)
	id 9D6E61007D7; Tue,  6 Dec 2011 20:42:19 +1100 (EST)
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: [PATCH] net/route: Fix NULL pointer dereference when deleting last
	route
Message-Id: <1323164525.576940.462296647323.1.gpush@pororo>
To: <grub-devel@gnu.org>
From: Jeremy Kerr <jeremy.kerr@canonical.com>
Date: Tue, 06 Dec 2011 17:42:05 +0800
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 203.10.76.45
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
X-List-Received-Date: Tue, 06 Dec 2011 09:42:30 -0000

Currently, grub_cmd_delroute will crash when deleting the last route.
In the deletion code, we remove the matching route from the route list:
      
  *prev = route->next
      
- route->next being NULL to mark the end of the list. We then process
the for loop's iterator, which contains:

  prev = &((*prev)->next)

ie,

  prev = NULL->next;

Instead, break out of the for-loop when we've deleted the route.

	* grub-core/net/net.c (grub_cmd_delroute): fix NULL deref when deleting
	last route

---
 grub-core/net/net.c |    1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/net/net.c b/grub-core/net/net.c
index 09acea9..cafec41 100644
--- a/grub-core/net/net.c
+++ b/grub-core/net/net.c
@@ -430,6 +430,7 @@ grub_cmd_delroute (struct grub_command *cmd __attribute__ ((unused)),
 	*prev = route->next;
 	grub_free (route->name);
 	grub_free (route);
+	break;
       }
 
   return GRUB_ERR_NONE;

