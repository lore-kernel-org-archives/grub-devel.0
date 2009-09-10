Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MlieV-0004iS-Hi
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2009 08:21:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MlieT-0004fQ-CC
	for grub-devel@gnu.org; Thu, 10 Sep 2009 08:21:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MlieO-0004Yo-2S
	for grub-devel@gnu.org; Thu, 10 Sep 2009 08:21:24 -0400
Received: from [199.232.76.173] (port=33622 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MlieM-0004Yd-SA
	for grub-devel@gnu.org; Thu, 10 Sep 2009 08:21:19 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:35457)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <xosemp@gmail.com>) id 1MlieM-0004vS-HD
	for grub-devel@gnu.org; Thu, 10 Sep 2009 08:21:18 -0400
Received: by bwz18 with SMTP id 18so48573bwz.31
	for <grub-devel@gnu.org>; Thu, 10 Sep 2009 05:21:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=otvCPvRttKajuDx6kuAAmpGzzoRibWQlHFHGFcnAWyI=;
	b=x4T1+rWfZMJiI7EXzCsfqcbvPdM/l7nPCgyCmkWD0SHU8sN4FVTuVaUM8G2a1B8cwL
	ZSMqvwOdDuIwi9C9JAvEBpZI/XGPJ7qr4+KZojUnNjfyWi8gkA0noXCSgTQzyJv3cIdE
	sCagOjvsSAuZsoAtxn4Deud7Zq+n2qUkfUnQ8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=qiIN83hYLfu+QxOzx2SHasHwE0yN31jGVuOQJovvCBEVdy/Vw8k3vYMVbYTKLrMX0j
	CBe3xEqhQRg5mPkotr3eO8rentZmi9Kw4v2+hNRljcfks2neR8kBhBjgUmM4mmdMnQ6o
	4tcuhy/XGQOWhG64X9fbcJsD4tu0uRSLqIDGE=
MIME-Version: 1.0
Received: by 10.204.154.209 with SMTP id p17mr887247bkw.104.1252585275029; 
	Thu, 10 Sep 2009 05:21:15 -0700 (PDT)
Date: Thu, 10 Sep 2009 14:21:14 +0200
Message-ID: <66be81dd0909100521p4b9c113ctd3b7e8827dc3fde7@mail.gmail.com>
From: xose <xosemp@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Fix 'acpi' command loading tables from disk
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
X-List-Received-Date: Thu, 10 Sep 2009 12:21:25 -0000

The 'acpi' command currently fails to add ACPI tables loaded from
disk. The files are read and parsed correctly, but the tables are
never actually added to the tables list.

The following patch fixes this bug:


diff --git a/commands/acpi.c b/commands/acpi.c
index d903d44..e7cb9e6 100644
--- a/commands/acpi.c
+++ b/commands/acpi.c
@@ -681,6 +681,9 @@ grub_cmd_acpi (struct grub_extcmd *cmd,
 	  table->size = size;
 	  table->addr = buf;
 	  playground_size += table->size;
+
+	  table->next = acpi_tables;
+	  acpi_tables = table;
 	}
     }


-xose


