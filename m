Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KExnh-0002Dl-NB
	for mharc-grub-devel@gnu.org; Fri, 04 Jul 2008 22:47:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KExng-0002DK-OC
	for grub-devel@gnu.org; Fri, 04 Jul 2008 22:47:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KExnf-0002Ag-07
	for grub-devel@gnu.org; Fri, 04 Jul 2008 22:47:00 -0400
Received: from [199.232.76.173] (port=38809 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KExne-0002AY-SQ
	for grub-devel@gnu.org; Fri, 04 Jul 2008 22:46:58 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:1305)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KExne-0007Zc-8w
	for grub-devel@gnu.org; Fri, 04 Jul 2008 22:46:58 -0400
Received: by ti-out-0910.google.com with SMTP id u5so141923tia.10
	for <grub-devel@gnu.org>; Fri, 04 Jul 2008 19:46:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=SlOHVf8MR8ngVECR3Qz1WkQqRcBPpnyh0m7GyiYOVz0=;
	b=d2EoCmGkQVqk0l2cl2iqkJweC9duuAqUEwM4+nwywAQhvudp5nPbgp7QyZ0hPR5Klk
	dwewsmF4YI7/P77bXxOW3b/F9/pleDG/utk3W5qx4bP0YwJTGpT+Cogt+rzzjI6AzGsI
	CbHRFX9Uy4UwTkNZaJ5H1Rpqr41ndblPQziGM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=NRRFjyg1UcXuC2S/1p8yqgfn5vfVHgtO5LTSfEr7+0/4oEhNHnch1vfC6TRL8H0k/j
	fRRc0jKQLwn65WloDVS04Ad3EvHQB16Eb93/gtelAOL/XodkGn2rMQQmQftKKpJ3rw+2
	uhFGIEAANKPoMJgqK7b/toH6IwOWuOSTJjbvU=
Received: by 10.110.50.19 with SMTP id x19mr634358tix.36.1215226016246;
	Fri, 04 Jul 2008 19:46:56 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 4 Jul 2008 19:46:56 -0700 (PDT)
Message-ID: <ca0f59980807041946u5c7c174eqd1314ae05e475e43@mail.gmail.com>
Date: Sat, 5 Jul 2008 10:46:56 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Idea: elimination of the normal mode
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
X-List-Received-Date: Sat, 05 Jul 2008 02:47:01 -0000

Hi,

First of all, one of the annoying thing about normal mode is that we
have two sets of command, one for rescue mode, one for normal mode.
Take a closer look at them, they're very similar, expect for the
argument options. If we move the option analyzer from normal.mod to
kernel, then we can have one unified set of commands.

About the duplicated commands, we can create a module minicmd to
include the most basic command, and allow for overwrite. So, there is
a minimal ls command in minicmd which would be embedded in the kernel,
but if we need the extra feature, we can load the external ls module.

After resolving the problem of two command sets, I start to wonder if
normal mode is necessary at all. In fact, its function can be
separated into the following parts:

Interface:
We can support multiple interface. The kernel's interface is a console
mode tty interface. Normal mode is the menu interface. But this is not
the only option. For example, we can have a simple chooser. The
different boot option is output line by line, and we can enter the
number to choose them. This interface is very useful in terminal that
doesn't support absulote cursor or graphic character. We can also have
graphic interface, where the layout is completely decided by the
module, not limited by interface of text mode.

Script engine:
We can also support multiple script engines. In kernel, there is just
the basic line scanner. The current normal mode engine is bash-like
parser. We can add other engines in the future, csh-like or so.

Each engine would have a separate configuration file. The default is a
line by line command list used by the kernel scanner. This look some
like preset menu of grub legacy. From this file, we load modules that
would bring us to normal environment. For example, it may look
something like this:

set rdir=/boot/grub
search -s ${rdir}/grub.cfg
insmod bash
insmod text-menu

This file would be embedded in the kernel, as root is yet to be
defined. From this file, we set the root environment and load extra
module. This would eliminate the need for static grub_prefix.

-- 
Bean


