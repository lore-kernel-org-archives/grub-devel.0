Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NbI24-0000W2-Co
	for mharc-grub-devel@gnu.org; Sat, 30 Jan 2010 13:26:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NbI21-0000Vu-Vy
	for grub-devel@gnu.org; Sat, 30 Jan 2010 13:26:54 -0500
Received: from [199.232.76.173] (port=51725 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NbI20-0000Vm-I2
	for grub-devel@gnu.org; Sat, 30 Jan 2010 13:26:52 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <swapnil.pict@gmail.com>) id 1NbI20-0003zD-1d
	for grub-devel@gnu.org; Sat, 30 Jan 2010 13:26:52 -0500
Received: from mail-pz0-f188.google.com ([209.85.222.188]:43144)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <swapnil.pict@gmail.com>) id 1NbI1z-0003yp-Og
	for grub-devel@gnu.org; Sat, 30 Jan 2010 13:26:51 -0500
Received: by pzk26 with SMTP id 26so831687pzk.26
	for <grub-devel@gnu.org>; Sat, 30 Jan 2010 10:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=O9Ghz4OBSp5SlSc7l/Mbj/jG8RN2YndTroyPcsv+VZc=;
	b=WY0PUvTuSrNeR4grA8Hgf6zRptnMuK1YYfR+PhY5qkrYt82xmGxMYM8C9tnDwoL3FO
	reQGrPILwj/0epKQoPfYyVRbu6dztiZ8jEgz0YOoH/9if7W3C/NQ8z9VrKYFcZU9JAMp
	0u0dsaJPvuoKLXrqwgGHyIcjI4CdA5xR0Ut/o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=sTN3X7C4BUkclVWkImAhpDAlwNfD7glA91ENw98dLWjoJrIjzK60YGVrCfNexGnO7l
	TJSgAyUSEp6QmvZbcjHq4pTiC36nVtj03B0abISVcYm+EPgQcOrxTwLI+1+ujqXioVJO
	wTJP3gVif/YBqHq4n7TquyDeu7Gv2L/baQ+Vo=
MIME-Version: 1.0
Received: by 10.142.6.32 with SMTP id 32mr1647025wff.6.1264876010373; Sat, 30 
	Jan 2010 10:26:50 -0800 (PST)
Date: Sat, 30 Jan 2010 23:56:50 +0530
Message-ID: <b2ac5deb1001301026g7648d4cbp3b2319796f18d217@mail.gmail.com>
From: Swapnil Pimpale <swapnil.pict@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Setting of PE bit reboots the system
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
X-List-Received-Date: Sat, 30 Jan 2010 18:26:54 -0000

Hi all,

I am working on GRUB 2 on Intel Core 2 Duo architecture. As a part of
my academic project, I need to bring up the second core.
When the second core comes up, I need to switch from real mode to
protected mode.
For this, I am trying to set the PE bit of cr0 register. But, whenever
I set the PE bit the system reboots.

Is there any solution on this problem?

Thanks,
Swapnil Pimpale.


