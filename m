Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPEMC-0005Te-7V
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2013 11:51:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35533)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UPEM8-0005TQ-Tu
	for grub-devel@gnu.org; Mon, 08 Apr 2013 11:51:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UPEM0-00045B-78
	for grub-devel@gnu.org; Mon, 08 Apr 2013 11:51:40 -0400
Received: from mail-lb0-f180.google.com ([209.85.217.180]:58656)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UPELz-000451-V9
	for grub-devel@gnu.org; Mon, 08 Apr 2013 11:51:32 -0400
Received: by mail-lb0-f180.google.com with SMTP id t11so5792810lbi.25
	for <grub-devel@gnu.org>; Mon, 08 Apr 2013 08:51:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=TP5EIHq28bjH4QVlV7mOoQt8nv7+19bSbV4snYgM2f8=;
	b=gyd/NAswOibw2E8Cy3w2rsIXewYCKdvsZt+lXxvxD0zptfWnnhlu/IuNDpsVc4oBwm
	cP50wiTe8BaS9Vzjz9opOvE/jt1ZtKbPPCPoyNAS0EmBOlhPHZ5Rc9NLtwNjYzTarWU7
	ogfm9DSelydWYTgcVjTiMx+MqQO31aVUQze3aH2871/4wj4upyqrPnz+CNfHUq27Xttf
	bbWWQMsHyhRzAw485h0F+GzD0UEPVcw1kA+FVIG/Y0DDLDxHjsU3KycElgfq7FsUMsXq
	a0AFv5EiqQ3gc9u4vtpTrva7OYBYVPhzQSyE79Iz1LktFhcRKgpJi6YMvCGfaWp2D39X
	ffpw==
X-Received: by 10.112.146.98 with SMTP id tb2mr2552846lbb.77.1365436290778;
	Mon, 08 Apr 2013 08:51:30 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id fm8sm10862132lbb.17.2013.04.08.08.51.29
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Mon, 08 Apr 2013 08:51:30 -0700 (PDT)
Date: Mon, 8 Apr 2013 19:51:28 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Linux console corruption when booted with terminal_output=console
	after rev 4789 (Decrease reported width by one to compensate for cursor
	algorithm problem.)
Message-ID: <20130408195128.0e6ad1fe@opensuse.site>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.180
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
X-List-Received-Date: Mon, 08 Apr 2013 15:51:42 -0000

See http://susepaste.org/75296605

Notice that screen width is reported as 79. 

This is absolutely reproducible with and without plymouth.

