Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xxfjs-0000V2-RV
	for mharc-grub-devel@gnu.org; Sun, 07 Dec 2014 12:35:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57747)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xxfjh-0000TQ-H1
	for grub-devel@gnu.org; Sun, 07 Dec 2014 12:35:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XxfjY-0007sf-Gs
	for grub-devel@gnu.org; Sun, 07 Dec 2014 12:35:09 -0500
Received: from mail-lb0-x235.google.com ([2a00:1450:4010:c04::235]:42935)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XxfjY-0007sb-9E
	for grub-devel@gnu.org; Sun, 07 Dec 2014 12:35:00 -0500
Received: by mail-lb0-f181.google.com with SMTP id l4so2794344lbv.12
	for <grub-devel@gnu.org>; Sun, 07 Dec 2014 09:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:mime-version:content-type
	:content-transfer-encoding;
	bh=BDw9BFYy6nbZX46X58r0vpK+rdlm4sYsR5mpmZVb6M4=;
	b=CduqOUPhs8BdhJNc/NrtOWMy5RhlaFfAJUFWrueMiPPBPYMDn8JgjZ/Y9ggUq1fS3a
	qWUj/zYMk5JZ0KA2qsTHZ8NEQBnlkr3ge4MZGwB9djvmqQvvFgKXCKyLt3QfkPHxPrJ9
	MjzqAniGeAxMcAmQ09nx7VopbxtQu5tqpUvKC1jk7pJ5nJcFhqWGXt0dbs3y8l0rWEUX
	TomwHQ0qk8O7T/qnT+DdEL9o3Yx7ukHgiiE1nmuDvcIZFXAjOHg046MZqtDNOZoqhlHO
	gHKb2R+xFPQjFPKrsUWfPFNLKKa7XzdoqNXihf0we7V6APmbQHUspDJ9AK7vs63ycwdu
	TrEw==
X-Received: by 10.152.228.164 with SMTP id sj4mr12137314lac.98.1417973699418; 
	Sun, 07 Dec 2014 09:34:59 -0800 (PST)
Received: from opensuse.site (ppp91-76-15-25.pppoe.mtu-net.ru. [91.76.15.25])
	by mx.google.com with ESMTPSA id
	be9sm5813785lbc.30.2014.12.07.09.34.58 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 07 Dec 2014 09:34:58 -0800 (PST)
Date: Sun, 7 Dec 2014 20:34:57 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: gnulib update policy
Message-ID: <20141207203457.04a30cc0@opensuse.site>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.25; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::235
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
X-List-Received-Date: Sun, 07 Dec 2014 17:35:18 -0000

I have two pending patches for gnulib; each one is included upstream.
What is the policy in this case - update individual files, add patches
to be applied at autogen step or update from upstream (latter I'd
rather avoid at this stage)?

