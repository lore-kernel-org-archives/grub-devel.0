Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ys61o-0006na-CW
	for mharc-grub-devel@gnu.org; Tue, 12 May 2015 04:59:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60609)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Ys61m-0006lD-9Q
	for grub-devel@gnu.org; Tue, 12 May 2015 04:59:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Ys61l-00079W-CR
	for grub-devel@gnu.org; Tue, 12 May 2015 04:59:02 -0400
Received: from mail-ob0-x235.google.com ([2607:f8b0:4003:c01::235]:36558)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Ys61l-00079I-89
	for grub-devel@gnu.org; Tue, 12 May 2015 04:59:01 -0400
Received: by obbkp3 with SMTP id kp3so404151obb.3
	for <grub-devel@gnu.org>; Tue, 12 May 2015 01:59:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:from:to:subject:date:message-id:in-reply-to:references;
	bh=x4iotEDb8fUF7ctPm20OOgp63xJ+o4mmDxX65JViSbc=;
	b=pzVO+K3E6hvRhvgiiLWqgf9dgCo19NIKddZ1foAK7H1ldpktro0yZgwrlmS/WXa+C5
	Voj6hnVpY5QXk+t+KLrg8a6g7P8wP21+rpbrJwIAmOxzhPAZyJ94mCcul+LUcrH03l1c
	dnz1U6ppNciSuiA3F9JpWwQ2tP7IgWdJVTvoVyok98P5ZLbbf1wPFJVijjbmE6X+tYwC
	olMN3e2YvmGPe6H9WJvCLXzrssLwPLfyD+2PNWQwywEHAHiAkC0pGnaINlsVjQfQLqy4
	idHm4x95T7SknrkhzSnFI7ADXzTeKhr5lXSgCNTcYgaRzPyFiBb775EV7l3Gugh/k2Dx
	nLwQ==
X-Received: by 10.60.55.36 with SMTP id o4mr11292091oep.0.1431421140746;
	Tue, 12 May 2015 01:59:00 -0700 (PDT)
Received: from localhost.localdomain (nat.nue.novell.com. [195.135.221.2])
	by mx.google.com with ESMTPSA id
	z133sm10632273oif.14.2015.05.12.01.58.59 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 12 May 2015 01:59:00 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: [PATCH 3/3] Update document for net_bootp6 command
Date: Tue, 12 May 2015 16:49:50 +0800
Message-Id: <1431420590-7245-4-git-send-email-mchang@suse.com>
X-Mailer: git-send-email 1.7.3.4
In-Reply-To: <1431420590-7245-1-git-send-email-mchang@suse.com>
References: <1431420590-7245-1-git-send-email-mchang@suse.com>
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::235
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
X-List-Received-Date: Tue, 12 May 2015 08:59:03 -0000

Update document for net_bootp6 command
---
 docs/grub.texi |   17 +++++++++++++++++
 1 files changed, 17 insertions(+), 0 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 4af22af..72780e3 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -5110,6 +5110,7 @@ List available video modes. If resolution is given, show only matching modes.
 * net_add_dns::                 Add a DNS server
 * net_add_route::               Add routing entry
 * net_bootp::                   Perform a bootp autoconfiguration
+* net_bootp6::                  Perform a DHCPv6 autoconfiguration
 * net_del_addr::                Remove IP address from interface
 * net_del_dns::                 Remove a DNS server
 * net_del_route::               Remove a route entry
@@ -5189,6 +5190,22 @@ Sets environment variable @samp{net_}@var{<card>}@samp{_dhcp_extensionspath}
 
 @end deffn
 
+@node net_bootp6
+@subsection net_bootp6
+
+@deffn Command net_bootp6 [@var{card}]
+Perform configuration of @var{card} using DHCPv6 protocol. If no card name is
+specified, try to configure all existing cards. If configuration was
+successful, interface with name @var{card}@samp{:dhcp6} and configured address
+is added to @var{card}.
+
+@table @samp
+@item 1 (Domain Name Server)
+Adds all servers from option value to the list of servers used during name
+resolution.
+@end table
+
+@end deffn
 
 @node net_del_addr
 @subsection net_del_addr
-- 
1.7.3.4


