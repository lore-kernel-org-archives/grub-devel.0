Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LpMPC-0005Fs-Jv
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2009 08:52:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LpMPA-0005FR-2X
	for grub-devel@gnu.org; Thu, 02 Apr 2009 08:52:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LpMP4-0005F6-Ii
	for grub-devel@gnu.org; Thu, 02 Apr 2009 08:52:22 -0400
Received: from [199.232.76.173] (port=45576 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LpMP4-0005F3-Gl
	for grub-devel@gnu.org; Thu, 02 Apr 2009 08:52:18 -0400
Received: from mail-bw0-f167.google.com ([209.85.218.167]:35866)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LpMP3-000429-VY
	for grub-devel@gnu.org; Thu, 02 Apr 2009 08:52:18 -0400
Received: by bwz11 with SMTP id 11so480059bwz.42
	for <grub-devel@gnu.org>; Thu, 02 Apr 2009 05:52:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type;
	bh=fqnB5yHyxj7r3qjwSmZFmYPuZXRysKajnEUCc0S3q+M=;
	b=H5NPWLlfPcws3E80vPDM71af/+JSLWJDotLeGwjlFK3eyR1LdwJWSLXNIIwRWVgOLa
	LTCwCfhaJnWqMS+Od/NnYUhSNThcA7/MQogmXvCqJvCiX8xQL0s526AeSgRQEvCOLooz
	9CrxUbaMU7zU6ksAuFckdAEqsD992QgE3hTXA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type;
	b=AlsXp103LJGzDoJy4NyDYztJfDdZhT26ZqJZ9RCcSVoLJohKzFH/z+IpGWqIs0WoW9
	1fUvuvFvAb8qjeu/uJVosKW2gUZk1nXJR3EdUrQhWitjSgLqivLy28PV88ni6GDcpKoM
	1LArYC3zKXh862LMItCQMGLbnryZm+gXwWxS4=
Received: by 10.223.127.8 with SMTP id e8mr7202604fas.95.1238676735826;
	Thu, 02 Apr 2009 05:52:15 -0700 (PDT)
Received: from ?82.130.80.69? (hg-public-dock-69-dhcp.ethz.ch [82.130.80.69])
	by mx.google.com with ESMTPS id y15sm442253fkd.12.2009.04.02.05.52.14
	(version=SSLv3 cipher=RC4-MD5); Thu, 02 Apr 2009 05:52:15 -0700 (PDT)
Message-ID: <49D4B4FE.2020806@gmail.com>
Date: Thu, 02 Apr 2009 14:52:14 +0200
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.21 (X11/20090318)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="------------000008020706000008090603"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [BUGFIX]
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
X-List-Received-Date: Thu, 02 Apr 2009 12:52:24 -0000

This is a multi-part message in MIME format.
--------------000008020706000008090603
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hello symbols from command.h aren't exported correctly. Here's a bugfix. 
It compiles with it but I haven't checked yet if compiled binary works. 
Can someone familiar with build system have a look at this?
-- 

Regards
Vladimir 'phcoder' Serbinenko

--------------000008020706000008090603
Content-Type: text/x-diff;
 name="ppcfix.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="ppcfix.diff"

diff --git a/conf/powerpc-ieee1275.rmk b/conf/powerpc-ieee1275.rmk
index 437bf83..9ce1c9a 100644
--- a/conf/powerpc-ieee1275.rmk
+++ b/conf/powerpc-ieee1275.rmk
@@ -16,7 +16,8 @@ DEFSYMFILES += kernel_syms.lst
 kernel_elf_HEADERS = boot.h cache.h device.h disk.h dl.h elf.h elfload.h \
 	env.h err.h file.h fs.h kernel.h misc.h mm.h net.h parser.h rescue.h \
 	symbol.h term.h time.h types.h powerpc/libgcc.h loader.h partition.h \
-	pc_partition.h ieee1275/ieee1275.h machine/kernel.h handler.h
+	pc_partition.h ieee1275/ieee1275.h machine/kernel.h handler.h \
+	command.h list.h
 
 symlist.c: $(addprefix include/grub/,$(kernel_elf_HEADERS)) config.h gensymlist.sh
 	/bin/sh gensymlist.sh $(filter %.h,$^) > $@ || (rm -f $@; exit 1)
@@ -88,8 +89,7 @@ kernel_elf_SOURCES = kern/powerpc/ieee1275/startup.S kern/ieee1275/cmain.c \
 	kern/parser.c kern/partition.c kern/env.c kern/powerpc/dl.c 	\
 	kern/generic/millisleep.c kern/time.c                            \
 	symlist.c kern/powerpc/cache.S
-kernel_elf_HEADERS = grub/powerpc/ieee1275/ieee1275.h list.h handler.h \
-	command.h
+kernel_elf_HEADERS += grub/powerpc/ieee1275/ieee1275.h
 kernel_elf_CFLAGS = $(COMMON_CFLAGS)
 kernel_elf_ASFLAGS = $(COMMON_ASFLAGS)
 kernel_elf_LDFLAGS = $(COMMON_LDFLAGS) -static-libgcc -lgcc \

--------------000008020706000008090603--


