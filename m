Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMJWr-0001h5-W4
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2008 03:51:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMJWp-0001f4-UQ
	for grub-devel@gnu.org; Tue, 05 Feb 2008 03:51:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMJWo-0001dU-MI
	for grub-devel@gnu.org; Tue, 05 Feb 2008 03:51:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMJWo-0001d0-DG
	for grub-devel@gnu.org; Tue, 05 Feb 2008 03:51:42 -0500
Received: from an-out-0708.google.com ([209.85.132.249])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pkoukousoulas@gmail.com>) id 1JMJWn-0000jJ-Qb
	for grub-devel@gnu.org; Tue, 05 Feb 2008 03:51:42 -0500
Received: by an-out-0708.google.com with SMTP id c25so524510ana.84
	for <grub-devel@gnu.org>; Tue, 05 Feb 2008 00:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=vaQnrYCp/e1grwtPoUcJhfZma4Q45yJaLw4zDyMtKsc=;
	b=EKCDB+35wcndizvR9eJqiKYxH6BD7MlIkRPHBvKvjDtRzErlkKt37RlwKpLidVQuenQ2pBnjjYcl2ZhcyZY4y3j768R15VGe+DUTP2GgR7d5GPf17z7x6v/5I9qA/ILxvkq8mcYI4IexMlXtv0mg823IHa6GtZY5XpLCEExuGRs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=sQCBkrimEdWr8iE5v82AS+AEEYrldPa3cx2TgCXlM41ENGAOtbAjkV+O+VKWcg9r2KIcFLGJflE3M4vNo7WOkfr0tVSGZ/S4TkbHnuI/lsF1dSvew23G/DhlZS7BD6T8RyAGRNaJSms/hj1XAx22CEdJXabfRHZ2q2FBud2AsIQ=
Received: by 10.100.112.6 with SMTP id k6mr17267372anc.110.1202201499959;
	Tue, 05 Feb 2008 00:51:39 -0800 (PST)
Received: by 10.100.242.7 with HTTP; Tue, 5 Feb 2008 00:51:39 -0800 (PST)
Message-ID: <bc8c1be60802050051n583772e3vf5c68a6fc5ca114b@mail.gmail.com>
Date: Tue, 5 Feb 2008 10:51:39 +0200
From: "Pantelis Koukousoulas" <pkoukousoulas@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_10034_11122075.1202201499950"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Fallback/savedefault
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
X-List-Received-Date: Tue, 05 Feb 2008 08:51:44 -0000

------=_Part_10034_11122075.1202201499950
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello, everyone :-)

Grub legacy has a very nice feature called fallback(savedefault) that allows
one to
tell grub to modify the next boot entry number everytime it boots.

This is obviously very useful (in combination with some other kernel/init
measures)
when doing a remote kernel update, since you can ask grub to boot back to
the old
kernel should the new one fail to come up no matter what the failure was (as
long
as grub itself is not misconfigured of course).

It would be nice to have this in grub2 as well, if for no other reason but
to achieve
feature parity with grub-legacy and lilo so that people can migrate to grub2
from those
bootloaders without a regression.

Unfortunately, there have been quite a few problems with savedefault in
grub-legacy
(debian and ubuntu bugzillas have the relevant details), so I 'd like to
start the discussion
on how to port this feature in a way that most people are happy about it (it
may be that
just a little bit more documentation on limitations/pitfalls is enough).

The main problem is that to implement fallback, grub must be able to write
the next default
boot entry *some* location, before it brings up the kernel. This location
could be
  * the MBR (if there is room, lilo does it this way I think)
  * whatever is the replacement of the old stage2 file (fedora's grub-legacy
uses the stage2)
  * an auxilliary file in /boot (latest upstream grub-legacy uses
/boot/grub/default - a text file)

No matter which of the above is chosen, there *will* be pitfalls and
limitations. I can see
no perfect, 100% foolproof solution. On the other hand, this feature is such
a life saver
and I hope it can be implemented so that most people who really need this
feature can
at least use it and all the rest just have it out of their way and don't
have to think about it.

So, what do you think? Which write location would you prefer? Would you like
me to try
and elaborate on the pros and cons of each approach?

Thanks in advance,
Pantelis

------=_Part_10034_11122075.1202201499950
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello, everyone :-)<br><br>Grub legacy has a very nice feature called fallback(savedefault) that allows one to<br>tell grub to modify the next boot entry number everytime it boots.<br><br>This is obviously very useful (in combination with some other kernel/init measures)<br>
when doing a remote kernel update, since you can ask grub to boot back to the old<br>kernel should the new one fail to come up no matter what the failure was (as long<br>as grub itself is not misconfigured of course).<br>
<br>It would be nice to have this in grub2 as well, if for no other reason but to achieve<br>feature parity with grub-legacy and lilo so that people can migrate to grub2 from those<br>bootloaders without a regression.<br>
<br>Unfortunately, there have been quite a few problems with savedefault in grub-legacy<br>(debian and ubuntu bugzillas have the relevant details), so I &#39;d like to start the discussion<br>on how to port this feature in a way that most people are happy about it (it may be that<br>
just a little bit more documentation on limitations/pitfalls is enough).<br><br>The main problem is that to implement fallback, grub must be able to write the next default<br>boot entry *some* location, before it brings up the kernel. This location could be <br>
&nbsp; * the MBR (if there is room, lilo does it this way I think)<br>&nbsp; * whatever is the replacement of the old stage2 file (fedora&#39;s grub-legacy uses the stage2)<br>&nbsp; * an auxilliary file in /boot (latest upstream grub-legacy uses /boot/grub/default - a text file)<br>
<br>No matter which of the above is chosen, there *will* be pitfalls and limitations. I can see<br>no perfect, 100% foolproof solution. On the other hand, this feature is such a life saver<br>and I hope it can be implemented so that most people who really need this feature can <br>
at least use it and all the rest just have it out of their way and don&#39;t have to think about it.<br><br>So, what do you think? Which write location would you prefer? Would you like me to try<br>and elaborate on the pros and cons of each approach?<br>
<br>Thanks in advance,<br>Pantelis<br>

------=_Part_10034_11122075.1202201499950--


