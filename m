Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LYMAm-0002Bd-6E
	for mharc-grub-devel@gnu.org; Sat, 14 Feb 2009 10:11:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LYMAk-0002BQ-K0
	for grub-devel@gnu.org; Sat, 14 Feb 2009 10:11:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LYMAj-0002Ae-7s
	for grub-devel@gnu.org; Sat, 14 Feb 2009 10:11:14 -0500
Received: from [199.232.76.173] (port=59406 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LYMAj-0002Ab-32
	for grub-devel@gnu.org; Sat, 14 Feb 2009 10:11:13 -0500
Received: from moutng.kundenserver.de ([212.227.126.187]:62906)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LYMAi-0007C1-Fk
	for grub-devel@gnu.org; Sat, 14 Feb 2009 10:11:12 -0500
Received: from [85.180.4.109] (e180004109.adsl.alicedsl.de [85.180.4.109])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1LYMAX0J61-0006Ah; Sat, 14 Feb 2009 16:11:01 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980902140646n416175cbi3e1c6355948463d7@mail.gmail.com>
References: <ca0f59980902120401y1c4f0bd3ga60c9e0962c56d40@mail.gmail.com>
	<ca0f59980902140646n416175cbi3e1c6355948463d7@mail.gmail.com>
Content-Type: text/plain
Date: Sat, 14 Feb 2009 16:11:11 +0100
Message-Id: <1234624271.3443.2.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/FaPMJrjmJRiGHrH0lZqoTYgcb+tL2t6NbPwt
	nVi0TiGQERV6UkZZYsSWIp9y7yUP1rsJtgTdHGLiBBPuTDghQ1
	1e63X4CtCBCfpqD3xx7VBoZRAjAxM77
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Handler support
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
X-List-Received-Date: Sat, 14 Feb 2009 15:11:14 -0000

     A. Am Samstag, den 14.02.2009, 22:46 +0800 schrieb Bean:

> If there is no objection, I'd commit this patch in a few days.

Hello Bean,

if you want to drop termin_input and terminal_output command then please
don't forget to update util/grub.d/00_header.in 

+GRUB_MOD_INIT(handler)
+{
+  (void)mod;                   /* To stop warning. */
+  grub_register_command ("handler", grub_cmd_handler,
GRUB_COMMAND_FLAG_BOTH,
+                        "handler [class [handler]]",
+                        "List or select a handler", 0);
+}
+
+GRUB_MOD_FINI(handler)
+{
+  grub_unregister_command ("hello");
+}

This should probable be grub_unregister_command ("handler").

-- 
Felix Zielcke



