Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U5Huj-0002Aw-MK
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2013 10:36:57 -0500
Received: from eggs.gnu.org ([208.118.235.92]:42887)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <forega17@gmail.com>) id 1U5Hud-00028u-5M
	for grub-devel@gnu.org; Tue, 12 Feb 2013 10:36:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <forega17@gmail.com>) id 1U5HuZ-0005Hx-5E
	for grub-devel@gnu.org; Tue, 12 Feb 2013 10:36:51 -0500
Received: from mail-qc0-f195.google.com ([209.85.216.195]:33650)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <forega17@gmail.com>) id 1U5HuZ-0005Hk-11
	for grub-devel@gnu.org; Tue, 12 Feb 2013 10:36:47 -0500
Received: by mail-qc0-f195.google.com with SMTP id x40so17329qcp.10
	for <grub-devel@gnu.org>; Tue, 12 Feb 2013 07:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:date:message-id:subject:from:to
	:content-type; bh=oxu0cK4F+6XmJF3trpDumQgfEBnHZ8zJn4wB3LWBuL0=;
	b=r6uXO0W5TM1LasHdhm0/k3w+BfiNpek6p/nR9uVxXGdwuc+A8yD5+Yw05TMcVEvZpf
	D73NIgeO7FXp8Tho6sD1h3oBZyqYAfeL6RsjaROsbkIdO2F3x96nlVAH9ZBYV8g6IUWd
	vpG0TWMyE5uXt2M4Y4wr3imzmrhve5usO7tRiHPgIfg5M3/WnrL9OPF5KmfFotWHVWGT
	3SrBmft+8IkvLjlcVWbH5j6CS/j4cegzPdCht6wMOwhK0KkCj6XbV/S9Nzlm5mV9SEpL
	rTTz+UGRgmGVVcDMJjJFL23Lihhs63kZb85uYVjmRKJGYlGLnxX5mt4QYOnc3thIYuLl
	bagg==
MIME-Version: 1.0
X-Received: by 10.224.199.70 with SMTP id er6mr7111574qab.19.1360683405997;
	Tue, 12 Feb 2013 07:36:45 -0800 (PST)
Received: by 10.49.16.161 with HTTP; Tue, 12 Feb 2013 07:36:45 -0800 (PST)
Date: Tue, 12 Feb 2013 18:36:45 +0300
Message-ID: <CAN+r_45iPQV6yKAopDX4L5i3-E3AOttVtsYSzWz9dRZ0nsYQoQ@mail.gmail.com>
Subject: USB3 3TB HDD boot
From: Bob Lemar <forega17@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.216.195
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
X-List-Received-Date: Tue, 12 Feb 2013 15:36:56 -0000

Hi, guys

I got new SEAGATE Expansion USB 3.0 and want to boot linux from it.

I have successfully booted various linuxes before with different
loaders from USB thumb flashes. But I cannot do it with this external
drive.

There are three problems: USB3, 4K sectors and >2TB.

I try grub2 (fedora 17). Grub2 doesn't power on external USB drive.
The drive is spinning up only after some OS is starting to load after
grub2. So grub2 and BIOS don't see external HDD.


Can someone point me out:

1. either how to turn on external USB3 driver while computer is in grub2?

2. or how to load OS with kexec from external USB3 4K sector drive
(from OS which is located at internal HDD)?

--
Best regards, Bob

