Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RLA9A-0005Du-Pd
	for mharc-grub-devel@gnu.org; Tue, 01 Nov 2011 04:56:40 -0400
Received: from eggs.gnu.org ([140.186.70.92]:38165)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1RLA95-0005Dd-3M
	for grub-devel@gnu.org; Tue, 01 Nov 2011 04:56:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1RLA94-0007e8-6T
	for grub-devel@gnu.org; Tue, 01 Nov 2011 04:56:35 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:47527)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1RLA94-0007dr-3F
	for grub-devel@gnu.org; Tue, 01 Nov 2011 04:56:34 -0400
Received: by gyg8 with SMTP id 8so2303072gyg.0
	for <grub-devel@gnu.org>; Tue, 01 Nov 2011 01:56:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=ovTeB+P8gUIls8qERa/KjQbUguLiwzf3EK3qDiymIag=;
	b=Uo7V0edkgB/MjnFbVdAA4Y9hKfFZw3wAyDbdXIlEObY06l779GP1KjLuNOAUDh+jZn
	ZPEskyK2J2ISR7r2d6Xg2TPw20JeXQQbURbL/ccSvMAkPMEtB1u+m8J0KzjyG9Xg1JgL
	hqJEs3s59BrdDQxM7e7JU3EzTFC/+zvsaccyY=
Received: by 10.68.0.42 with SMTP id 10mr11828994pbb.29.1320137792587;
	Tue, 01 Nov 2011 01:56:32 -0700 (PDT)
Received: from shiva.selfip.org ([122.176.30.116])
	by mx.google.com with ESMTPS id d8sm57744061pbb.6.2011.11.01.01.56.28
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 01 Nov 2011 01:56:31 -0700 (PDT)
Date: Tue, 1 Nov 2011 14:26:45 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Is it possible to chainload syslinux ?
Message-ID: <20111101142645.6cd73850@shiva.selfip.org>
X-Mailer: Claws Mail 3.7.10 (GTK+ 2.24.6; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.160.169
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
X-List-Received-Date: Tue, 01 Nov 2011 08:56:39 -0000

Dear list,

Is it possible now to chainload syslinux within GRUB-2 ?
can memdisk help ?

kindly informed.

thanks

