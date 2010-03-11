Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Npjhc-0001dm-5G
	for mharc-grub-devel@gnu.org; Thu, 11 Mar 2010 09:49:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Npjha-0001bw-Fy
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:49:30 -0500
Received: from [140.186.70.92] (port=53483 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NpjhZ-0001ap-HZ
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:49:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1NpjhY-00043G-JA
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:49:29 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:61112)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1NpjhY-00043C-ER
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:49:28 -0500
Received: by bwz19 with SMTP id 19so97568bwz.26
	for <grub-devel@gnu.org>; Thu, 11 Mar 2010 06:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=uOLwquBC/bWGlCbhfxB1CAjLve0LIlUNqxEczSs9rrg=;
	b=qoaLFNLbPpHtE/lG+kPV4se/Y+/aXyIvB1SOOe+tjok7e8BtLqPHL8Qh/iFLa+msnZ
	soHOrgTDg09ICfmENSEL2IZaU0RlmoJl7I+5E7bfhxiMhV+x+doaB8XOXfVrD92FVKvS
	EavkOnxuctxIHjRwwk5QjK9vOOkMlreKRqTgY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=jqPEek4sSl0GkLJstoeo9CQEd9O1AZJGFNxfAX1a/Wk1aiHo2jN9o29+JR71yIwidz
	FyBBBQgu/yTWcr0KoUa+IgudGftAZdFKxzCjzXjN3sdjj4nxpB/lBJ1+stbk9lnZyipR
	IjmMzbRY+9u1KwNJTReU+yg2QObcCIRf4Wn60=
MIME-Version: 1.0
Received: by 10.204.0.77 with SMTP id 13mr417645bka.5.1268318967081; Thu, 11 
	Mar 2010 06:49:27 -0800 (PST)
Date: Thu, 11 Mar 2010 20:19:26 +0530
Message-ID: <3c6a49541003110649r3abf42bu772d6b50537cc0fc@mail.gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Scripts to compile grub2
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
X-List-Received-Date: Thu, 11 Mar 2010 14:49:30 -0000

I have written a few linux shell scripts which can help in compiling
grub2 in BIOS mode and EFI mode (the only booting methods I use).
Suggestions for these scripts are welcome. This is my smallest
contribution to the grub2 community (I am not a programmer). Thank you
all for a wonderful boot-loader.

grub2-linux-scripts-sk.4shared.com

For those who use GPT Partitioning like me, this is a wonderful
program, you can actually play with GPT : http://rodsbooks.com/gdisk/


