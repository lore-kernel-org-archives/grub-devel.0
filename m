Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LRuc3-0002jY-Vx
	for mharc-grub-devel@gnu.org; Tue, 27 Jan 2009 15:32:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LRuc2-0002ix-9z
	for grub-devel@gnu.org; Tue, 27 Jan 2009 15:32:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LRubz-0002il-Ko
	for grub-devel@gnu.org; Tue, 27 Jan 2009 15:32:45 -0500
Received: from [199.232.76.173] (port=37670 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LRubz-0002ii-H8
	for grub-devel@gnu.org; Tue, 27 Jan 2009 15:32:43 -0500
Received: from rn-out-0910.google.com ([64.233.170.189]:60138)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mattst88@gmail.com>) id 1LRubz-0006ik-8o
	for grub-devel@gnu.org; Tue, 27 Jan 2009 15:32:43 -0500
Received: by rn-out-0910.google.com with SMTP id k50so2364668rnd.7
	for <grub-devel@gnu.org>; Tue, 27 Jan 2009 12:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:cc:content-type:content-transfer-encoding;
	bh=9uBWA3FMDmHGjXCc1aZd+NLIKnW4xt/rXqBfS2iYGHs=;
	b=GrYeHMvk0HQ4/J9F4Sl0bdVXPLOtM1qeujXViEPvrnidALVKsmf+9AjxxVPHx34isa
	XNQ9lKMy/uZdYa2ra3h2NeG9RIBOFUT9YZvM5uBSGSBFPGzho+D4tczfVUhfSOyij7RJ
	ukO4QLZZHHcBv/Dtpk/lss/zVK5a1dsmkKa60=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	b=ccZgPXsCvLlb7VkVn3NR2GbCpf9VgHV7r2c7mgp8uGHcX+6pPVg+q6dmfiA8hWz/HQ
	yAae1VJbQggtFzoKc3abSqH94yXe2BSBrzXqQEO1n4JJFWT0h+LrjFh86MyryB84zXVv
	XMGzr0XZoiyBirnaYGBx66NfaZZRndHrlAQxY=
MIME-Version: 1.0
Received: by 10.151.78.15 with SMTP id f15mr1131313ybl.58.1233088361408; Tue, 
	27 Jan 2009 12:32:41 -0800 (PST)
Date: Tue, 27 Jan 2009 15:32:41 -0500
Message-ID: <b4198de60901271232q76ebb2c6pba3adb4fcd2ffa47@mail.gmail.com>
From: Matt Turner <mattst88@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Comphuter@ICB.at, Linux on Alpha processors <axp-list@redhat.com>
Subject: GRUB 2 for DEC Alpha?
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
X-List-Received-Date: Tue, 27 Jan 2009 20:32:46 -0000

Hi,

I learned today that GRUB 2 aims to be cross platform and already
supports in some form PPC.

Is there any interest in supporting the DEC Alpha (SRM) platform?

According to the Current Status [*] page, BSD partition maps are
already supported, so maybe the only thing to be done is the
SRM-specific code?

Alpha users currently use the long unmaintained aboot bootloader.
Possibly code could be reused from aboot.

Thanks,

Matt Turner

[*] http://grub.enbug.org/CurrentStatus


