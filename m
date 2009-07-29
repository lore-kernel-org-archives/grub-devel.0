Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MW2Bx-0006Y9-Vu
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2009 01:59:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MW2Bv-0006Xh-Nk
	for grub-devel@gnu.org; Wed, 29 Jul 2009 01:59:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MW2Bs-0006Vv-1L
	for grub-devel@gnu.org; Wed, 29 Jul 2009 01:59:07 -0400
Received: from [199.232.76.173] (port=35565 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MW2Br-0006Vs-M1
	for grub-devel@gnu.org; Wed, 29 Jul 2009 01:59:03 -0400
Received: from mail-gx0-f219.google.com ([209.85.217.219]:63784)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <j.auricchio@gmail.com>) id 1MW2Br-0001x7-7q
	for grub-devel@gnu.org; Wed, 29 Jul 2009 01:59:03 -0400
Received: by gxk19 with SMTP id 19so1129330gxk.18
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 22:59:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:sender:received:message-id
	:from:to:in-reply-to:content-type:mime-version:subject:date
	:references:x-mailer;
	bh=9s906JIRXNoZMcv0/gSuqIZD+WV/gpX4QQAcUM5EnGA=;
	b=VKx8JQKZjBILdRzYchpIFuPE5Wo+/1MXYgzxVv/v4WR0TBOyoz7nC1aeEGtR4t/cAN
	fk5MSy5ieEEylcuJUqe4OkliU8+DxxpYuPXkj7ZAUHhcbKWPqiER2uxcjDd8xM0FS3D3
	ItfoMZt2DZuAywphh5ZgrfelCeUzOIVSQBQGA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=sender:message-id:from:to:in-reply-to:content-type:mime-version
	:subject:date:references:x-mailer;
	b=QG48/Ej0ECw31tYw7CwZSoQm+hsDwW0/kaBlIQA9dfh8pjcIVrxWy/9ZPEGk6DO+Rt
	Kbp4GBSN4AODZvjI9kbjoQG9YHQd8nw2dk9O+bAzWXv29cr1xWd+Rux9MyW/GW0zgs/b
	cLBBX9NQVu9ebCNRFusnAtYNIfq/+S2z3i4uw=
Received: by 10.90.116.15 with SMTP id o15mr7759569agc.75.1248847142768;
	Tue, 28 Jul 2009 22:59:02 -0700 (PDT)
Received: from mail.definitelynotsafe.com (cpe-66-75-249-204.san.res.rr.com
	[66.75.249.204])
	by mx.google.com with ESMTPS id 5sm2871994agc.15.2009.07.28.22.59.01
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 28 Jul 2009 22:59:01 -0700 (PDT)
Sender: Joe Auricchio <j.auricchio@gmail.com>
Received: from [10.24.0.125] (unknown [10.24.0.1])
	(Authenticated sender: jauricch)
	by mail.definitelynotsafe.com (Postfix) with ESMTPSA id B585B1742E
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 08:46:14 -0700 (PDT)
Message-Id: <46548255-1D8F-48F0-BD33-B0C1A0D54CF4@gmail.com>
From: Joe Auricchio <jauricchio@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090725162115.GG12326@thorin>
Content-Type: multipart/mixed; boundary=Apple-Mail-11--43003589
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Tue, 28 Jul 2009 22:58:55 -0700
References: <4F38CAFF-C240-46FC-84BA-D3B96872B3E3@gmail.com>
	<1248388931.2661.155.camel@mj>
	<C7A50D1B-F2D2-4459-AC43-F892EA7A0BE3@gmail.com>
	<20090725162115.GG12326@thorin>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 2/2] Alias cls as clear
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
X-List-Received-Date: Wed, 29 Jul 2009 05:59:08 -0000


--Apple-Mail-11--43003589
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed
Content-Transfer-Encoding: 7bit


On 25 Jul, 2009, at 09:21 , Robert Millan wrote:
> On Thu, Jul 23, 2009 at 04:05:00PM -0700, Joe Auricchio wrote:
>>
>>
>> How's this?
>
> The ChangeLog entry is incomplete.  It should be e.g.:
>
> 	* commands/minicmd.c (grub_mini_cmd_clear): New function.
>
> etc.  See other entries as an example.

Updated patch attached.


--Apple-Mail-11--43003589
Content-Disposition: attachment;
	filename=add_clear_command.patch
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="add_clear_command.patch"
Content-Transfer-Encoding: 7bit

Index: grub2/commands/minicmd.c
===================================================================
--- grub2.orig/commands/minicmd.c	2009-07-23 16:02:58.000000000 -0700
+++ grub2/commands/minicmd.c	2009-07-23 16:03:28.000000000 -0700
@@ -336,8 +336,19 @@
   return 0;
 }
 
+/* clear */
+static grub_err_t
+grub_mini_cmd_clear (struct grub_command *cmd __attribute__ ((unused)),
+		   int argc __attribute__ ((unused)),
+		   char *argv[] __attribute__ ((unused)))
+{
+  grub_cls ();
+  return 0;
+}
+
 static grub_command_t cmd_cat, cmd_help, cmd_root;
 static grub_command_t cmd_dump, cmd_rmmod, cmd_lsmod, cmd_exit;
+static grub_command_t cmd_clear;
 
 GRUB_MOD_INIT(minicmd)
 {
@@ -362,6 +373,9 @@
   cmd_exit =
     grub_register_command ("exit", grub_mini_cmd_exit,
 			   0, "exit from GRUB");
+  cmd_clear =
+    grub_register_command ("clear", grub_mini_cmd_clear,
+			   0, "clear the screen");
 }
 
 GRUB_MOD_FINI(minicmd)
@@ -373,4 +387,5 @@
   grub_unregister_command (cmd_rmmod);
   grub_unregister_command (cmd_lsmod);
   grub_unregister_command (cmd_exit);
+  grub_unregister_command (cmd_clear);
 }
Index: grub2/ChangeLog
===================================================================
--- grub2.orig/ChangeLog	2009-07-23 16:02:58.000000000 -0700
+++ grub2/ChangeLog	2009-07-23 16:03:17.000000000 -0700
@@ -1,3 +1,7 @@
+2009-07-23  Joe Auricchio <jauricchio@gmail.com>
+
+	* commands/minicmd.c (grub_mini_cmd_clear): New function.
+
 2009-07-23  Pavel Roskin  <proski@gnu.org>
 
 	* include/grub/misc.h (ALIGN_UP): Cast align to the type of addr

--Apple-Mail-11--43003589
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed
Content-Transfer-Encoding: 7bit



--Apple-Mail-11--43003589--



