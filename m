Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bXYKJ-0002eE-Tu
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2016 14:34:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55740)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1bXYKF-0002c6-QA
	for grub-devel@gnu.org; Wed, 10 Aug 2016 14:34:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1bXYKE-0006eX-4y
	for grub-devel@gnu.org; Wed, 10 Aug 2016 14:33:59 -0400
Received: from smtp2.dds.nl ([83.96.147.103]:59244)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1bXYKD-0006dd-Q2
	for grub-devel@gnu.org; Wed, 10 Aug 2016 14:33:57 -0400
Received: from webmail.dds.nl (app1.dds.nl [81.21.136.61])
	by smtp2.dds.nl (Postfix) with ESMTP id 7E92540B315D
	for <grub-devel@gnu.org>; Wed, 10 Aug 2016 20:33:56 +0200 (CEST)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Wed, 10 Aug 2016 20:33:57 +0200
From: Xen <list@xenhideout.nl>
To: grub-devel@gnu.org
Subject: Re: A black window pop out after I select a boot entry in grub2
In-Reply-To: <CAEaD8JMHhuPuY2L=OpGeYACyFF3RF9fZUiQNgoUrUs_k7zHzgQ@mail.gmail.com>
References: <9689f631-a099-9284-1929-e64dae08c5d8@oracle.com>
	<CAA91j0U37BhuJ0p2684WoDn=pTTQt5E5eY7HR1cBqVfmnijQfg@mail.gmail.com>
	<0b4dde86a81cda9262c62c6e178ea520@dds.nl>
	<CAEaD8JMHhuPuY2L=OpGeYACyFF3RF9fZUiQNgoUrUs_k7zHzgQ@mail.gmail.com>
Message-ID: <d750fe58f3a54f7a071418a6bcab1360@dds.nl>
X-Sender: list@xenhideout.nl
User-Agent: Roundcube Webmail/1.2.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 83.96.147.103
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
X-List-Received-Date: Wed, 10 Aug 2016 18:34:02 -0000

Vladimir 'phcoder' Serbinenko schreef op 10-08-2016 20:02:

> It's not about kernel but GRUB messages

Right. Apologies then ;-).

Maybe if someone is not booting from a prompt or edited menu entry those 
messages should not be displayed.

"Booting command list" after all seems to be quite incomprehensible.

Well unless you are a Grub developer perhaps.

