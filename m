Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfOwi-0000RX-Rn
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 01:56:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51049)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1VfOwZ-0000RF-LH
	for grub-devel@gnu.org; Sun, 10 Nov 2013 01:56:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1VfOwQ-0001SI-C0
	for grub-devel@gnu.org; Sun, 10 Nov 2013 01:56:23 -0500
Received: from mail-bk0-f46.google.com ([209.85.214.46]:43377)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1VfOwQ-0001SD-61
	for grub-devel@gnu.org; Sun, 10 Nov 2013 01:56:14 -0500
Received: by mail-bk0-f46.google.com with SMTP id e11so1263118bkh.19
	for <grub-devel@gnu.org>; Sat, 09 Nov 2013 22:56:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-transfer-encoding;
	bh=0Qxk9n9SUFeMNbsgLT9BQ7CnLHGrwIdrI+FOWMxjW1g=;
	b=c/Sw9Amm7hh8NXBWLMll7AuuAYvgmgbwpa0if/2GpbCA+w5EQ549Iv7rsOJ+6PMCSv
	qNIg/LDNWot9RNCOrs3d4avDcHA2UgCegbgH/JxEwF5QUf4FJXPgoIA4uq61PrAhhkku
	u9cFcq90n3dLENKP2TmF1eVcqNDp7JHj8u3FlREevQBRMzxkhgd8Yt+lgZgoxKEJ0WJx
	sP8X632tIrkcf7ZKkha/1pY7wHQO2jK4hPaGARuyabLXaavk/NBkaV0Kuvt7gqXsP/WI
	xJZ498M6iztz7X0OeRgiH7udXHV89lS6AMzMOtqvZClbs9pH1QbO2bceeQ0ZfK1bOpa0
	XQMg==
X-Gm-Message-State: ALoCoQkQythzXzjfqGmZ06nLmyr7XoHys7cYJpw0mPa7Dmt+DFz/8INrUOFIYvLK+hTpeOF8F0bD
X-Received: by 10.204.173.6 with SMTP id n6mr16707832bkz.5.1384066572621;
	Sat, 09 Nov 2013 22:56:12 -0800 (PST)
Received: from crass-Ideapad-Z570 (pool-108-1-192-16.herntx.dsl-w.verizon.net.
	[108.1.192.16]) by mx.google.com with ESMTPSA id
	on10sm10466871bkb.13.2013.11.09.22.56.11 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Sat, 09 Nov 2013 22:56:12 -0800 (PST)
Date: Sun, 10 Nov 2013 00:56:08 -0600
From: Glenn Washburn <development@efficientek.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: grub_machine_fini definition inconsistencies
Message-ID: <20131110005608.000a28da@crass-Ideapad-Z570>
X-Mailer: Claws Mail 3.9.1 (GTK+ 2.24.17; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.214.46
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
X-List-Received-Date: Sun, 10 Nov 2013 06:56:31 -0000

I'm now getting compilation errors for platform efi.

/home/crass/development/bootloader/grub2-src/grub.git/grub-core/lib/efi/hal=
t.c:
In function
=E2=80=98grub_halt=E2=80=99: /home/crass/development/bootloader/grub2-src/g=
rub.git/grub-core/lib/efi/halt.c:30:3:
error: too few arguments to function =E2=80=98grub_machine_fini=E2=80=99 In=
 file
included
from /home/crass/development/bootloader/grub2-src/grub.git/grub-core/lib/ef=
i/halt.c:24:0: /home/crass/development/bootloader/grub2-src/grub.git/includ=
e/grub/kernel.h:117:6:
note: declared here

grub_machine_fini is defined to take one int argument in
include/grub/kernel.h, however grub-core/lib/efi/halt.c is calling
grub_machine_fini with no arguments.  Grep has shown several such
invocations.

