Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MtNPb-0005qV-IH
	for mharc-grub-devel@gnu.org; Thu, 01 Oct 2009 11:17:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MtNPa-0005py-5a
	for grub-devel@gnu.org; Thu, 01 Oct 2009 11:17:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MtNPU-0005nk-Q9
	for grub-devel@gnu.org; Thu, 01 Oct 2009 11:17:41 -0400
Received: from [199.232.76.173] (port=57617 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MtNPU-0005nh-DQ
	for grub-devel@gnu.org; Thu, 01 Oct 2009 11:17:36 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:50445)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MtNPU-00064m-1Q
	for grub-devel@gnu.org; Thu, 01 Oct 2009 11:17:36 -0400
Received: by fxm1 with SMTP id 1so162677fxm.31
	for <grub-devel@gnu.org>; Thu, 01 Oct 2009 08:17:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=qeWE4sFvmLoRjHYnrq171/17dE9XHK5cgervU/vZA+0=;
	b=I1RXIIS8hVFv4mdqF9aPj81SkBzCAGWcOjdOr1z+yxkEbvGhDnLxqm2cYWqdMNs/LB
	7CMh4jQVsSef/TrM4fRQziFdmWyXBKFoAhvS80XMqj8GHsUQA6yVHm1vPXpdVC0VRYtj
	A7KAjcTN1dR5AJMfs3wQ9e9U4wtxWZjJlcFBc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=T/W2WLpnMY3UED0UMDzr7qP5MU8SUKa+isaPBL8efc9f3b4OO4aTRELV/2uTx54Lb0
	l0F0pjueOcNy+TuEBnOat7SxCIVGSjwUPk9U4gzk6KVjsq1J3hn7nfmUxhsqFoiolEdr
	dw1oQdxMkprUQcvx7eqEc1TgtNL5wmFhI1zTI=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.184.35 with SMTP id h35mr1327435fgf.18.1254410255203; Thu, 
	01 Oct 2009 08:17:35 -0700 (PDT)
Date: Thu, 1 Oct 2009 17:17:35 +0200
X-Google-Sender-Auth: 864d1ebf9097ce04
Message-ID: <a5d587fb0910010817o1bfffb38vb9b76ee79637b7a1@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Creating an (Apple) EFI bootable media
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
X-List-Received-Date: Thu, 01 Oct 2009 15:17:42 -0000

Hello

Is there a way to reproducibly create Grub bootable media (CD, USB
stick) that can be used with Apple efi?

I tried some ways of blessing the boot loader which I found on the net
but none works.

Also the default core image probably lacks some essential parts. I
managed to load it as rEFIt shell command by placing it in the tools
directory but it complained about "prefix" not being defined and I
seemingly had no commands - the help command was not available, and
pressing tab did not show anything.

For some reason I cannot boot rEFIt from external media either but I
can bless rEIFt on the built-in HDD.

I don't know what the Apple bless commnad is supposed to do so I have
no idea if whatever it did was correct.
I suspect different arguments than those advised on the various web
pages are needed when blessing a boot loader on an external medium (as
opposed to the root volume).

Thanks

Michal


