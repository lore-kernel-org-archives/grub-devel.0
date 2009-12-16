Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NKoox-0004z0-N6
	for mharc-grub-devel@gnu.org; Wed, 16 Dec 2009 03:01:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NKoov-0004xm-3T
	for grub-devel@gnu.org; Wed, 16 Dec 2009 03:01:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NKooo-0004su-S9
	for grub-devel@gnu.org; Wed, 16 Dec 2009 03:01:15 -0500
Received: from [199.232.76.173] (port=55407 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NKooo-0004sq-LV
	for grub-devel@gnu.org; Wed, 16 Dec 2009 03:01:10 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191]:50148)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nancydreaming@gmail.com>) id 1NKooo-0001Li-7L
	for grub-devel@gnu.org; Wed, 16 Dec 2009 03:01:10 -0500
Received: by yxe29 with SMTP id 29so2083063yxe.14
	for <grub-devel@gnu.org>; Wed, 16 Dec 2009 00:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=9vtvvbPjGGLbQbVeJVp9sZdiPU4sOlitCtwgiyZtgbI=;
	b=fa9wfUExLDVvUfVdgM0V1nVT2b3bXiiewzijdcg3ltkZnPXMyYGmxvzlWlUdcBtikf
	w/29Jbl3YFKa1+MdN7yal+ZyNl4qDNRR4egzJyRHqu3uUeJafyVPzxU+d9HF1LlLZHJb
	bFjKJ7nxKeDqCf3+L6empsCLq6NqDjDSQML0w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=rtjcffS3hHRbw0RHkiRJDokDvx7/tszWHfr9dcfOIZogmYzxwhAYxVUvYq2wA+TPos
	UG/m0hoRW9aDXJgLenxhZu/89iRC9o7mDYymiWbbwuG7DG4Qi9k9eUWe+3DnqUQqQH6V
	SHDATl6Z2Xsds+DIa4idlXZH9SwJQrGAk6IU8=
MIME-Version: 1.0
Received: by 10.91.115.7 with SMTP id s7mr716740agm.107.1260950466611; Wed, 16 
	Dec 2009 00:01:06 -0800 (PST)
Date: Wed, 16 Dec 2009 16:01:06 +0800
Message-ID: <bae050c10912160001r5236078cw72c5787143db51d3@mail.gmail.com>
From: Nancy <nancydreaming@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Does grub support "nfsroot" linux kernel command line?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 16 Dec 2009 08:01:17 -0000

Hi,
Does grub support "nfsroot" linux kernel command line?
grub> kernel (hd0,0)/boot/vmlinuz-2.6.32 nfsroot=10.2.0.15:/nfsroot/rootfs rw
grub> boot
.......
kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(104,1)
.......................

-- 
Best regards,
Yu Rong Tan


