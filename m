Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HvGSL-0008VN-Ut
	for mharc-grub-devel@gnu.org; Mon, 04 Jun 2007 13:35:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HvGSK-0008US-GE
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:35:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HvGSJ-0008Ts-No
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:35:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HvGSJ-0008Te-HT
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:34:59 -0400
Received: from 245.red-80-24-127.staticip.rima-tde.net ([80.24.127.245]
	helo=manazas.ensanjose.net) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <adrian15@raulete.net>) id 1HvGSI-0006fs-Ky
	for grub-devel@gnu.org; Mon, 04 Jun 2007 13:34:59 -0400
Received: from localhost (manazas.ensanjose.net [127.0.0.1])
	by manazas.ensanjose.net (Postfix) with ESMTP id DCE51D444D
	for <grub-devel@gnu.org>; Mon,  4 Jun 2007 19:34:56 +0200 (CEST)
Received: from manazas.ensanjose.net ([127.0.0.1])
	by localhost (manazas.ensanjose.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 12865-10 for <grub-devel@gnu.org>;
	Mon, 4 Jun 2007 19:34:56 +0200 (CEST)
Received: from [192.168.1.5] (47.Red-83-34-17.dynamicIP.rima-tde.net
	[83.34.17.47])
	by manazas.ensanjose.net (Postfix) with ESMTP id 227BDD32AE
	for <grub-devel@gnu.org>; Mon,  4 Jun 2007 19:34:56 +0200 (CEST)
Message-ID: <466A581F.4060504@raulete.net>
Date: Sat, 09 Jun 2007 09:34:55 +0200
From: adrian15 <adrian15@raulete.net>
User-Agent: Mozilla Thunderbird 1.0.7 (Windows/20050923)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.4-2.6
Subject: grub2 miscelanea questions (1/2)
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
X-List-Received-Date: Mon, 04 Jun 2007 17:35:00 -0000

	
	Dear grub2 developers, here there are some questions about grub2 that I
have that would have generated too many little emails.

1)lst files on a grub2 floppy
==============================

	As I told you in another email, in order to build my grub2 floppy I did
a soft link from /usr/local/lib/grub/i386-pc to
/home/adrian/Desktop/gnu/grub2/grub2_2007_05_31 (compiled sources dir)
and my floppy is full of lst files.

	Usually in a grub2 floppy there are not any lst file, isn't it?

2) What are these lst files for, are they useful or are they like the C
.o files, only needed for compilation purposes?

3) Why any grub2.cfg file (I suppose it's the substitute for menu.lst)
is inside the grub2 source code?

4) Why any doc folder is inside the grub2 source code?
	
5) grub2 lacks
==================
5.1) pager
-------------

When I want to do a big ls the output does not stop screen by screen...
Is there any hidden pager that I do not know?
Maybe is not implemented yet?

5.2) Chainload DEVICES
------------------------

How the hell do you boot windows?
Maybe from a file that has inside it the first 512 bytes from the
Windows partition?

6) Compulsory Argument dilemma
================================	
If I run help I can seen things like this:
	
ls [-f|-l|-s] NAME

and

[ EXPRESSION ]


If [ ] means optional it should also mean optional in the case of the
test alias [ .!!!


7) set help incomplete
========================
Set help should say that if no argument is set then it shows all the
environment variables.

8) exported and no exported variables
=======================================
Why the set does not show any difference (like a * in the beginning)
about the exported and no exported variables (with the export command)

9) help does not complain when no command help is available
=============================================================

The commands:
	help marco_g
	help okuji
	help dachaac


do not complain at all, and it is not a "hidden pascua egg" from these
people,... any non-command has the same answer: NONE.

I think there should be something like:

Error: This command does not exist.

Or better even: It should prompt all the commands.

10) help --all
=================
In grub-legacy when typing help some commands were some sort of hidden.
However if you typed help --all these commands were also shown.

Do we need this functionality in grub2?

11) help help
===============
Running help help says:
Usage: help [PATTERN ...]
Show a help message.

It should say that if no argument is entered then all the commands are
shown.
And it should say: Show a command help described in PATTERN. (Or
something like this).

12) ls and -h argument
========================

This is not an error but it curious. You can ask for the help of command
with this:
command -h
however
ls -h
works in a different way.

I suppose we may have the same problem with '-u' in the future.

13) videotest
================
This is a test command and it will not be available when grub2 is out
there. Isn't it ? :)



Continues on grub2 miscelanea questions (2/2)



adrian15



