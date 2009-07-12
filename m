Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQ008-0000GE-DU
	for mharc-grub-devel@gnu.org; Sun, 12 Jul 2009 10:26:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQ006-0000CA-9i
	for grub-devel@gnu.org; Sun, 12 Jul 2009 10:25:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQ001-00005B-Pc
	for grub-devel@gnu.org; Sun, 12 Jul 2009 10:25:57 -0400
Received: from [199.232.76.173] (port=41839 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQ001-000057-Jl
	for grub-devel@gnu.org; Sun, 12 Jul 2009 10:25:53 -0400
Received: from mail-bw0-f213.google.com ([209.85.218.213]:63045)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <patrik.hornik@gmail.com>) id 1MQ001-0005Wm-A4
	for grub-devel@gnu.org; Sun, 12 Jul 2009 10:25:53 -0400
Received: by bwz9 with SMTP id 9so1962935bwz.42
	for <grub-devel@gnu.org>; Sun, 12 Jul 2009 07:25:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:reply-to:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=/pZnnCZfLezxsfklKOac6J7k6Pyo8FBPQanP3bI1+bY=;
	b=oFG/8sbbb1a/bVPrHpI/115XZCNWc/FDhJ6w5BjMTUTrrrlfpIG/Fe0bXfpWKSiOn4
	0dghWkkUx2aCsPIBIc+DTjMFvgiCfsZpfJUExFyQjbShpbfx/3OlKw0RMXkt11zVYL0Y
	bGwfGwzoTERGMewUhe6a92Pn/k9ewUxXri3w4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:reply-to:date:x-google-sender-auth:message-id
	:subject:from:to:content-type:content-transfer-encoding;
	b=mV+nuTwRg43AZKpOHNNvgDuCZmJVUJ8rSoxkmiwj447aWxaER/17P645rT4i/jpY7R
	P3PX5N34V7mzhuD16hZy77BYTLkQRjo65U8Ympan+OXMRk1JB6ibp9d7Ut7KQcaplH9/
	PtmoNTnZXtkJNMUaF6wviZpekG3Weo4PfOeLQ=
MIME-Version: 1.0
Sender: patrik.hornik@gmail.com
Received: by 10.223.108.74 with SMTP id e10mr1721365fap.35.1247408750867; Sun, 
	12 Jul 2009 07:25:50 -0700 (PDT)
Date: Sun, 12 Jul 2009 16:25:50 +0200
X-Google-Sender-Auth: 0a1455a9537ff351
Message-ID: <1340f8530907120725i419f6077s8c6663f667372795@mail.gmail.com>
From: =?ISO-8859-1?Q?Patrik_Horn=EDk?= <patrik@dsl.sk>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Grub2, ext3 boot/root on LVM on RAID 5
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
X-List-Received-Date: Sun, 12 Jul 2009 14:25:58 -0000

Hello,

should booting from ext3 boot/root filesystem installed on LVM volume
work with Grub2? LVM is created on top of couple of RAID 5 arrays.

I've tested today's version of Grub2 from Debian testing and also
revision 2404 from SVN and it did not work. Both grub-probe and grub
on boot stop with error "unknown filesystem". Module ext2 is included
in core.img and ls command in grub rescue lists also LVM volume on
which the boot files and root filesystem resides. grub-probe detects
ext2 on native partitions, so I guess problem is in combination ext2 +
LVM + RAID 5...

Thanks.

Best regards,

Patrik Horn=EDk


