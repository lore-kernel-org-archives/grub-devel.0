Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LvmYD-0004EN-J0
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 02:00:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvmYA-0004Az-GG
	for grub-devel@gnu.org; Mon, 20 Apr 2009 02:00:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvmY4-0004Ae-Tf
	for grub-devel@gnu.org; Mon, 20 Apr 2009 02:00:14 -0400
Received: from [199.232.76.173] (port=41384 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvmY4-0004Ab-M3
	for grub-devel@gnu.org; Mon, 20 Apr 2009 02:00:08 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:54221)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LvmY3-0007Oy-Fk
	for grub-devel@gnu.org; Mon, 20 Apr 2009 02:00:08 -0400
Received: by ti-out-0910.google.com with SMTP id b6so1131128tic.10
	for <grub-devel@gnu.org>; Sun, 19 Apr 2009 23:00:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=zK/dMmRPMULbssud4OsQvWlsGEchndnEnDPn0GBeOZ0=;
	b=XzqYO4B93Ue7CjDUhFtzyCXUEFzFJP1T32Z/WRAQ+DYUorEEcRmKnm/VUh24YAyp6p
	crymOAnqUdGS0jisgaOuPMkM5X7HQ61t1w/eYFHa8io43IxZ1p8usRsHxzbrR+C+1i1x
	bsFRgtcoNwkGwgRgEp5MoEqOfE3zoW08zFCtg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=wfQcQ3d4GIGgESmqxWrtERjJW1vhh/znsmg2kbD46VkiDEVv3lmZStJSmaZi4hwXY5
	yUNFdNgsG9nzazsynSazhNOXiTyIDYwAJ0E0J0vPmjBsj57ONODeaiQWjb9K569ud0Fb
	vtTOWaN38ZvPl0S/MDiRLpWOCK2Ihc6/1p+Nk=
MIME-Version: 1.0
Received: by 10.110.16.15 with SMTP id 15mr5911520tip.26.1240207201608; Sun, 
	19 Apr 2009 23:00:01 -0700 (PDT)
Date: Mon, 20 Apr 2009 14:00:01 +0800
Message-ID: <ca0f59980904192300x406a23b1pa41a6141556aacc1@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: idea: use symbol database to keep track of module dependence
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
X-List-Received-Date: Mon, 20 Apr 2009 06:00:15 -0000

Hi,

Currently, the module dependence is determined in the build process
and inserted into the module file, there is several disadvantage about
this approach:

1, The build system is quite complicated, here are the steps required
to build module hello.mod.

a. Compile all pre modules (pre-*.o)
b. Extract defined and undefined symbols of pre-*.o and placed them in
def-*.lst and und-*.lst.
c. From pre-*.lst and und-*.lst, generate module dependence file moddep.lst.
d. From moddep.lst, get the module depended by hello, and generate mod-hello.c
e. Compile mod-hello.c to mod-hello.o.
f. link pre-hello.o and mod-hello.o together to form hello.mod

2, No increment building.
From the above build process, we can see that even to build a single
module, we need to compile all other modules, increment building is
impossible.

3. Can't implement external modules.
All source code must remain in the main tree, external modules can't
be implemented, as the build process requires that all modules be
built at the same time in order to generate moddep.lst.

I suggest using a separate tool to manage the symbol database and
module dependence, now the build process can be simplified as:

a. Building pre-hello.o, generated mod-hello.c which contains only the
module name, and linked as hello.mod
b. Use tool grub-symdb to update the symbol database, and modified
hello.mod to include module dependence information, it could also
change other module file depended on hello.mod. It then generate
moddep.lst to be used by grub-mkimage. For example, the command may
look like this:

grub-symdb -d . add hello.mod

The symbol database file modsym.lst is basically the catenation of
def-*.lst and und-*.lst, we include it in the target system for
external module support. For example, to install external modules:

Copy mod file to system grub directory
Use grub-symdb to add the new modules to the symbol database and
update module dependence.

To remove them:
Use grub-symdb to remove the modules from symbol database and update
module dependence.
Remove the mod files.

-- 
Bean


