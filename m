Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiVYF-0007dY-7a
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 11:45:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiVYD-0007dT-8O
	for grub-devel@gnu.org; Tue, 01 Sep 2009 11:45:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiVY8-0007dH-3Z
	for grub-devel@gnu.org; Tue, 01 Sep 2009 11:45:40 -0400
Received: from [199.232.76.173] (port=41462 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiVY8-0007dE-0V
	for grub-devel@gnu.org; Tue, 01 Sep 2009 11:45:36 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:47514)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MiVY7-00068A-KU
	for grub-devel@gnu.org; Tue, 01 Sep 2009 11:45:35 -0400
Received: by bwz22 with SMTP id 22so72717bwz.42
	for <grub-devel@gnu.org>; Tue, 01 Sep 2009 08:45:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=cxVHQOBMbvHbnywgs2y9ueLVZRdsH2zvRMK6jU9sgWE=;
	b=sDg+TrkyZgMHOphEwj6ycfnHtCO+yiv0RqVVZdVLOQlMdpVEneWcYxPVlmGEKQImDG
	JzC55Y1G7Gt7I4qiOzbbZH47TWvk2i6Ve7q8N7MjTtoEwZ4zMHwpZoBG5owhpIzQiLYb
	ZNAdxR+9OINRvUyXyL3WQ2swQCLEyl3FUtR2I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=rZWv20SYpqgOEbhuGoh5Lbi5BVhAABK1bB9w7A8q4vfCyjKJr1n4SGAQUHyGLv4z54
	AXg18TRC+ardHMaQDYlPOuqTQ+2MT3Nu6m8MZ4cjHfsB0cZoGrOhXYLEINgoP4w9UX9V
	YxZ1qlNWPHPaOU6pbvIaZvr1XGgeaFLmYAfNI=
MIME-Version: 1.0
Received: by 10.204.9.1 with SMTP id j1mr5642182bkj.185.1251819934590; Tue, 01 
	Sep 2009 08:45:34 -0700 (PDT)
Date: Tue, 1 Sep 2009 17:45:34 +0200
Message-ID: <d7ead6de0909010845s71e94333t97d486c8ab882ccd@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [RFC] multiboot ammendment firmware info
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
X-List-Received-Date: Tue, 01 Sep 2009 15:45:41 -0000

Hello I propose to define following additional structures for multiboot:
If flags[11] is set the field in addresses 88-95 contains an address
of RSDT as defined in ACPI specification
If flags[12] is set the field in addresses 96-103 contains an address
of SMBIOS anchor as defined in DMI specification
If flags[13] is set 2 fields are defined on addresses 104-107 resp 108-116
First field is firmware type
0 - Unknown firmware or firmware unavailable. In this case only
possible communication with firmware if any is possible only through
multiboot information (e.g. vbe control pointer). Second field is in
this case invalid
1 - Coreboot. Does coreboot provides any services other than vbe to
make distinguishing between Coreboot and no firmware wothy?
2 - 32-bit OFW. Second field contains OFW call handle
3 - 64-bit OFW. Second field contains OFW call handle
4 - 32-bit EFI. Second field contains pointer to EFI system table.
5 - 64-bit EFI. Second field contains pointer to EFI system table.
All other values are reserved for future expansion
-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


