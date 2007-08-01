Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IG9X2-0006vI-0U
	for mharc-grub-devel@gnu.org; Wed, 01 Aug 2007 04:26:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IG9Wz-0006s3-6G
	for grub-devel@gnu.org; Wed, 01 Aug 2007 04:26:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IG9Wy-0006r7-BY
	for grub-devel@gnu.org; Wed, 01 Aug 2007 04:26:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IG9Wy-0006qT-2u
	for grub-devel@gnu.org; Wed, 01 Aug 2007 04:26:08 -0400
Received: from py-out-1112.google.com ([64.233.166.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <julien.ranc@gmail.com>) id 1IG9Wx-0001Jn-PY
	for grub-devel@gnu.org; Wed, 01 Aug 2007 04:26:07 -0400
Received: by py-out-1112.google.com with SMTP id f31so295069pyh
	for <grub-devel@gnu.org>; Wed, 01 Aug 2007 01:26:06 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	b=hevqtZKUiUplINw2bYl8Qxyuj4NLHh9nfI7phw+zqyy5GNEYFo2PRxq7d3YYa0NOxoFLO4j+qjvdkUF/9QcrjlCoitAoAlRSiTXP3qQXPQP1VqFf0vfT2AyWMWLmn8ewZxHVDjzwuaaSN3x7Ww47zdThgpgJyE07HiRLvraNhS0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=Hw6ADu6jE3fEQshj4HoTTgKQzVzwU3RZCxuDegYFyflw+1xKVhUK+ZcyEaIGSdt+2LrzXaMJP0eCCJ3BLHdLSIewNkjo5UdPCcarWzreW8pxZLHkcftLyui3F02cfOGqNnu1aHVgVaA+3L7lSm3sm85JERDjyAsniGHI7FyZIyk=
Received: by 10.142.225.11 with SMTP id x11mr19898wfg.1185956765905;
	Wed, 01 Aug 2007 01:26:05 -0700 (PDT)
Received: by 10.143.39.15 with HTTP; Wed, 1 Aug 2007 01:26:05 -0700 (PDT)
Message-ID: <ed88bdf20708010126gadda3f5u1b590442dae503f7@mail.gmail.com>
Date: Wed, 1 Aug 2007 10:26:05 +0200
From: "Julien Ranc" <julien.ranc@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_66779_15591078.1185956765859"
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: [RFC] Porting of "password" and "lock" commands to Grub2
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
X-List-Received-Date: Wed, 01 Aug 2007 08:26:09 -0000

------=_Part_66779_15591078.1185956765859
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi all,

I am currently working to implement the "password" and "lock" functionality
from Grub Legacy into Grub2.

This mail is to propose a different syntax for the "password" and "lock"
Grub2 commands, with respect to what exists in Grub. The main reason is
that, in Grub Legacy, the password command has different behavior based on
where in the menu.lst the command is placed.

In Grub legacy:
 - the password command, in the first part of the script, sets a password,
and locks edition and command line, but does not prompt the user anything.
 - the password command, in a menu entry, prompts the user for a password
before continuing. This allows to have a different password for any menu
entry.
 - the lock command prevents the script execution if the user has not
authenticated.

What I propose for Grub2 is:
1. password command:
It would keep the same syntax than in Grub Legacy. It would only be used to
set the global password for Grub, and prevent edition of menu entries, and
access to command line until the user has authenticated.
It would not be used in menu entries, and would appear at most once in the
grub.cfg

2. lock command:
It would be used to pause script execution until the user had authenticated.
In order to keep same level of functionality than in Grub Legacy, the syntax
would be changed so that the lock command supports(almost) the same syntax
than the password command:
lock [ [--md5] PASSWORD ]
--> the command "lock" with no argument would block until the user enters
the global password set with the "password" command.
--> the command "lock" with password argument would block until the user
enters the password given in argument.

In my point of view, this is more consistent than the current Grub Legacy
implementation ('password sets a password, and "lock" locks until
authentification is OK) . It would also be easier to implement because when
executing a command, we currently have no way to know if we are in a menu
entry or not. It also seems to offer the same level of functionality than
what Grub Legacy offers.

All comments are indeed welcome.

-- 
Julien RANC
julien.ranc@gmail.com

------=_Part_66779_15591078.1185956765859
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi all,<br><br>I am currently working to implement the &quot;password&quot; and &quot;lock&quot; functionality from Grub Legacy into Grub2.<br><br>This mail is to propose a different syntax for the &quot;password&quot; and &quot;lock&quot; Grub2 commands, with respect to what exists in Grub. The main reason is that, in Grub Legacy, the password command has different behavior based on where in the 
menu.lst the command is placed.<br><br>In Grub legacy:<br>&nbsp;- the password command, in the first part of the script, sets a password, and locks edition and command line, but does not prompt the user anything.<br>&nbsp;- the password command, in a menu entry, prompts the user for a password before continuing. This allows to have a different password for any menu entry.
<br>&nbsp;- the lock command prevents the script execution if the user has not authenticated.<br><br>What I propose for Grub2 is:<br>1. password command:<br>It would keep the same syntax than in Grub Legacy. It would only be used to set the global password for Grub, and prevent edition of menu entries, and access to command line until the user has authenticated.
<br>It would not be used in menu entries, and would appear at most once in the grub.cfg<br><br>2. lock command:<br>It would be used to pause script execution until the user had authenticated.<br>In order to keep same level of functionality than in Grub Legacy, the syntax would be changed so that the lock command supports(almost) the same syntax than the password command:
<br>lock [ [--md5] PASSWORD ]<br>--&gt; the command &quot;lock&quot; with no argument would block until the user enters the global password set with the &quot;password&quot; command.<br>--&gt; the command &quot;lock&quot; with password argument would block until the user enters the password given in argument.
<br><br>In my point of view, this is more consistent than the current Grub Legacy implementation (&#39;password sets a password, and &quot;lock&quot; locks until authentification is OK) . It would also be easier to implement because when executing a command, we currently have no way to know if we are in a menu entry or not. It also seems to offer the same level of functionality than what Grub Legacy offers.
<br><br>All comments are indeed welcome.<br><br>-- <br>Julien RANC<br><a href="mailto:julien.ranc@gmail.com">julien.ranc@gmail.com</a>

------=_Part_66779_15591078.1185956765859--


