Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LeYCi-0001v3-Pp
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2009 12:14:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LeYCg-0001qo-7t
	for grub-devel@gnu.org; Tue, 03 Mar 2009 12:14:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LeYCd-0001mQ-Eh
	for grub-devel@gnu.org; Tue, 03 Mar 2009 12:14:49 -0500
Received: from [199.232.76.173] (port=45999 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LeYCd-0001mF-2k
	for grub-devel@gnu.org; Tue, 03 Mar 2009 12:14:47 -0500
Received: from el-out-1112.google.com ([209.85.162.182]:31320)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <aleaxander@gmail.com>) id 1LeYCc-0006R6-Jq
	for grub-devel@gnu.org; Tue, 03 Mar 2009 12:14:46 -0500
Received: by el-out-1112.google.com with SMTP id b25so2010097elf.12
	for <grub-devel@gnu.org>; Tue, 03 Mar 2009 09:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=7bpIgb74z15J9twGJO2OQVZ10PvIGMdDkkbsz+Gmoso=;
	b=Kpn8KHs4rgJS36V5DK0I3c0sax6s6RwkmCbA2u922vhfa2q78r7ZufYkbgWLRfzpRU
	30J5Ar2GwkGzirRh+EwbziVcpBbSkOC07B+hP7yS/GGUQFSCYp8E7kTJKmEgnClN/5gQ
	rhLii+SXeJn62kSzHSiaX4h1OajzeMy2dVKn0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=IS3pWiZwOzRhZP5tUctCGtAcb+eRQ8w8F0uLnBlekDRhhNk8CKlu2uqrrczVxz0k2J
	1+vT1XipCU6zL0tG9oaVMCgARvXN+9cB0TULHTZ+UmEDeDASKobX5i0BG5v+7tGcpR3v
	buSMCJa/EfKncETEXxnsdFcRLa1pTImudwAZI=
MIME-Version: 1.0
Received: by 10.150.138.8 with SMTP id l8mr12798331ybd.142.1236100484150; Tue, 
	03 Mar 2009 09:14:44 -0800 (PST)
Date: Wed, 4 Mar 2009 01:14:43 +0800
Message-ID: <b741c2440903030914o54d7d3en6691d4414c4f1e61@mail.gmail.com>
From: liu Aleaxander <aleaxander@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd56b0843b67e04643a129e
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: fault on compiling grub2 of version 2010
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
X-List-Received-Date: Tue, 03 Mar 2009 17:14:50 -0000

--000e0cd56b0843b67e04643a129e
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

configured with --enable-grub-emu.

/home/Aleax/project/grub/grub2/commands/handler.c:46: undefined reference to
`grub_handler_class_list'
/home/Aleax/project/grub/grub2/commands/handler.c:62: undefined reference to
`grub_named_list_find'
/home/Aleax/project/grub/grub2/commands/handler.c:76: undefined reference to
`grub_named_list_find'
/home/Aleax/project/grub/grub2/commands/handler.c:83: undefined reference to
`grub_handler_set_current'
/home/Aleax/project/grub/grub2/commands/handler.c:69: undefined reference to
`grub_list_iterate'
/home/Aleax/project/grub/grub2/commands/handler.c:49: undefined reference to
`grub_list_iterate'
grub_emu-normal_menu_text.o: In function `notify_fallback':
/home/Aleax/project/grub/grub2/normal/menu_text.c:530: undefined reference
to `grub_millisleep'
grub_emu-util_console.o: In function `grub_term_register_output':
/home/Aleax/project/grub/grub2/./include/grub/term.h:230: undefined
reference to `grub_handler_register'
grub_emu-util_console.o: In function `grub_term_register_input':
/home/Aleax/project/grub/grub2/./include/grub/term.h:224: undefined
reference to `grub_handler_register'
grub_emu-util_console.o: In function `grub_term_set_current_output':
/home/Aleax/project/grub/grub2/./include/grub/term.h:255: undefined
reference to `grub_handler_set_current'
grub_emu-util_console.o: In function `grub_term_set_current_input':
/home/Aleax/project/grub/grub2/./include/grub/term.h:248: undefined
reference to `grub_handler_set_current'
collect2: ld return 1

--000e0cd56b0843b67e04643a129e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

configured with --enable-grub-emu.<br><br>/home/Aleax/project/grub/grub2/co=
mmands/handler.c:46: undefined reference to `grub_handler_class_list&#39;<b=
r>/home/Aleax/project/grub/grub2/commands/handler.c:62: undefined reference=
 to `grub_named_list_find&#39;<br>
/home/Aleax/project/grub/grub2/commands/handler.c:76: undefined reference t=
o `grub_named_list_find&#39;<br>/home/Aleax/project/grub/grub2/commands/han=
dler.c:83: undefined reference to `grub_handler_set_current&#39;<br>/home/A=
leax/project/grub/grub2/commands/handler.c:69: undefined reference to `grub=
_list_iterate&#39;<br>
/home/Aleax/project/grub/grub2/commands/handler.c:49: undefined reference t=
o `grub_list_iterate&#39;<br>grub_emu-normal_menu_text.o: In function `noti=
fy_fallback&#39;:<br>/home/Aleax/project/grub/grub2/normal/menu_text.c:530:=
 undefined reference to `grub_millisleep&#39;<br>
grub_emu-util_console.o: In function `grub_term_register_output&#39;:<br>/h=
ome/Aleax/project/grub/grub2/./include/grub/term.h:230: undefined reference=
 to `grub_handler_register&#39;<br>grub_emu-util_console.o: In function `gr=
ub_term_register_input&#39;:<br>
/home/Aleax/project/grub/grub2/./include/grub/term.h:224: undefined referen=
ce to `grub_handler_register&#39;<br>grub_emu-util_console.o: In function `=
grub_term_set_current_output&#39;:<br>/home/Aleax/project/grub/grub2/./incl=
ude/grub/term.h:255: undefined reference to `grub_handler_set_current&#39;<=
br>
grub_emu-util_console.o: In function `grub_term_set_current_input&#39;:<br>=
/home/Aleax/project/grub/grub2/./include/grub/term.h:248: undefined referen=
ce to `grub_handler_set_current&#39;<br>collect2: ld return 1<br><br>

--000e0cd56b0843b67e04643a129e--


