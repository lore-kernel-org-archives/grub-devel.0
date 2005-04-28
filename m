Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DRGfv-0007eH-TU
	for mharc-grub-devel@gnu.org; Thu, 28 Apr 2005 17:36:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DRGft-0007d7-Ud
	for grub-devel@gnu.org; Thu, 28 Apr 2005 17:35:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DRGfs-0007as-3l
	for grub-devel@gnu.org; Thu, 28 Apr 2005 17:35:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DRGfs-0007Nf-0B
	for grub-devel@gnu.org; Thu, 28 Apr 2005 17:35:56 -0400
Received: from [206.190.39.125] (helo=web52504.mail.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DRGh1-0006Mu-1k
	for grub-devel@gnu.org; Thu, 28 Apr 2005 17:37:07 -0400
Received: (qmail 55225 invoked by uid 60001); 28 Apr 2005 21:32:52 -0000
Comment: DomainKeys? See http://antispam.yahoo.com/domainkeys
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	b=iRalJBA5OwLgpu7WFfm1vfV7CSk8o1xBFsqllno4IrKq3zDj4y/uu9oxakNdUGpegHFttmnptzPwXAxqhIx4zel9AxIQLh/9uH62jMghtcz98/Dlzw2gW+bMqx9tLYYTZccynlneFS8IYRh7VzRlceT+On4SlJjPIRLjFRF22e0=
	; 
Message-ID: <20050428213252.55223.qmail@web52504.mail.yahoo.com>
Received: from [12.24.46.85] by web52504.mail.yahoo.com via HTTP;
	Thu, 28 Apr 2005 14:32:52 PDT
Date: Thu, 28 Apr 2005 14:32:52 -0700 (PDT)
From: Sami Mo <opensoce@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-123937972-1114723972=:53800"
Subject: Fedora Core3: builtin_table running out of space ??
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
X-List-Received-Date: Thu, 28 Apr 2005 21:35:58 -0000

--0-123937972-1114723972=:53800
Content-Type: text/plain; charset=us-ascii

Hello all,
 
In fedora core 3 using grub 0.95,  I wanted to add one menu function to builtin_table. 
 
I added a menu function to builtin_table in stage2/builtins.c.
This caused the booting process to stop at the splash image stage. I could move the arrow keys, edit the command line, but grub refused to boot. 
 
When i commented one other entry in builtin_table, the booting worked as usual. Looks to me like the builtin_table has reached its max limit and any more entries need to be substituted ??. Am i missing something ?
 
Thx
S
 
 

__________________________________________________
Do You Yahoo!?
Tired of spam?  Yahoo! Mail has the best spam protection around 
http://mail.yahoo.com 
--0-123937972-1114723972=:53800
Content-Type: text/html; charset=us-ascii

<DIV>Hello all,</DIV>
<DIV>&nbsp;</DIV>
<DIV>In fedora core 3 using grub&nbsp;0.95, &nbsp;I wanted to add one menu function to builtin_table. </DIV>
<DIV>&nbsp;</DIV>
<DIV>I&nbsp;added a menu function to builtin_table in stage2/builtins.c.</DIV>
<DIV>This caused the booting process to stop at the splash image stage. I could move the arrow keys, edit the command line, but grub refused to boot. </DIV>
<DIV>&nbsp;</DIV>
<DIV>When i commented one other entry in builtin_table, the booting worked as usual. Looks to me like the builtin_table has reached its max limit and any more entries need to be substituted ??. Am i missing something ?</DIV>
<DIV>&nbsp;</DIV>
<DIV>Thx</DIV>
<DIV>S</DIV>
<DIV>&nbsp;</DIV>
<DIV>&nbsp;</DIV><p>__________________________________________________<br>Do You Yahoo!?<br>Tired of spam?  Yahoo! Mail has the best spam protection around <br>http://mail.yahoo.com 
--0-123937972-1114723972=:53800--


