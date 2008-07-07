Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFuWm-0005xs-LJ
	for mharc-grub-devel@gnu.org; Mon, 07 Jul 2008 13:29:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFuWl-0005uf-6j
	for grub-devel@gnu.org; Mon, 07 Jul 2008 13:29:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFuWj-0005r6-Kg
	for grub-devel@gnu.org; Mon, 07 Jul 2008 13:29:26 -0400
Received: from [199.232.76.173] (port=49543 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFuWj-0005qj-DG
	for grub-devel@gnu.org; Mon, 07 Jul 2008 13:29:25 -0400
Received: from mx1.apinc.org ([88.191.250.15]:37387 helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1KFuWi-00066k-QZ
	for grub-devel@gnu.org; Mon, 07 Jul 2008 13:29:25 -0400
Received: from perceuz.hq.apinc.org ([192.168.3.5] helo=roundcube.apinc.org)
	by smtp.apinc.org with esmtpa (Exim 4.63)
	(envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1KFuU4-0005h0-6H
	for grub-devel@gnu.org; Mon, 07 Jul 2008 19:26:40 +0200
MIME-Version: 1.0
Date: Mon, 7 Jul 2008 19:26:40 +0200
From: <jean-christophe.haessig@dianosis.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807070805y4230b97eiba833ee330c2cb7@mail.gmail.com>
References: <ca0f59980807070805y4230b97eiba833ee330c2cb7@mail.gmail.com>
Message-ID: <ff9e3a9f234163f2d388c03bf7108457@192.168.3.3>
X-Sender: jean-christophe.haessig@dianosis.org
User-Agent: RoundCube Webmail/Apinc-Edition
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-Scan-Signature: bea74afa5f869f6661cd28ed8c1be0c3
X-auth-smtp-user: jean-christophe.haessig@dianosis.org 
X-abuse-contact: apinc-admins@apinc.org
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Still unable to install grub 2 on my lvm setup
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Jul 2008 17:29:27 -0000

On Mon, 7 Jul 2008 23:05:33 +0800, Bean <bean123ch@gmail.com> wrote:

> You need to use the lzma patch, which reduces the size of core.img.

Thanks for the suggestion, I'll give it a try... But I'd still like
to have an answer to the following question : where the hell does
grub want to store that image ? Looking at the lvm specs, there's
barely 1 or 2KiB of free space just after the boot sector. The lzma
algorithm might be very good at compression but I doubt it will be
enough...

Thanks,
JC




