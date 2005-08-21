Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E6ytE-0004ic-6Q
	for mharc-grub-devel@gnu.org; Sun, 21 Aug 2005 19:06:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E6yt7-0004fW-JU
	for grub-devel@gnu.org; Sun, 21 Aug 2005 19:06:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E6yt3-0004cq-U4
	for grub-devel@gnu.org; Sun, 21 Aug 2005 19:05:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E6yt2-0004Ln-FX
	for grub-devel@gnu.org; Sun, 21 Aug 2005 19:05:57 -0400
Received: from [66.163.179.106] (helo=web35312.mail.mud.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E6ydB-0005Cu-Ch
	for grub-devel@gnu.org; Sun, 21 Aug 2005 18:49:33 -0400
Received: (qmail 23751 invoked by uid 60001); 21 Aug 2005 22:49:04 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:Received:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=42yCn4LtcXmmOUiOVUD/FqLvGQVJ3jzy5mmOvB5rHqXcbF6R57AnLj6xzbQUyL9CFl2UIxNhjXUggrlrmEt+0QmIVfqnNl5GZEHvnv8xmPIN/8orXRqz500u5xr+bZsquXVBcYDSFJRyYUk/Q4WVfNvHYi6l5xutPMDesMrdPF4=
	; 
Message-ID: <20050821224904.23749.qmail@web35312.mail.mud.yahoo.com>
Received: from [84.53.202.16] by web35312.mail.mud.yahoo.com via HTTP;
	Sun, 21 Aug 2005 15:49:03 PDT
Date: Sun, 21 Aug 2005 15:49:03 -0700 (PDT)
From: Ruslan Nikolaev <nruslan_devel@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200508210842.30398.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1503432480-1124664543=:19739"
Content-Transfer-Encoding: 8bit
Subject: thank you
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
X-List-Received-Date: Sun, 21 Aug 2005 23:06:03 -0000

--0-1503432480-1124664543=:19739
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

Hi!
 
Thank you. Yes I know that LMA and VMA can be specified differently. The main reason I asked about it is using "-mcmodel=kernel" memory model. But it seems to be not a problem. I'll try to do with different LMA and VMA.
 
Thank you for your answers.


"Yoshinori K. Okuji" <okuji@enbug.org> wrote:On Sunday 21 August 2005 01:25, Ruslan Nikolaev wrote:
> I think it's just because we need to use special memory model
> "-mcmodel=kernel" that's designed especially for kernel. Does we have
> problems when LMA != VMA and using this memory model? I can't find such
> information...

You have already gotten the answer by yourself. You should specify a different 
address for LMA. This is called "physical address" in ELF.

Okuji


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel


		
---------------------------------
 Start your day with Yahoo! - make it your home page 
--0-1503432480-1124664543=:19739
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

<DIV>Hi!</DIV>
<DIV>&nbsp;</DIV>
<DIV>Thank you. Yes I know that LMA and VMA can be specified differently. The main reason I asked about it is using "-mcmodel=kernel" memory model. But it seems to be not a problem.&nbsp;I'll try to do with different LMA and VMA.</DIV>
<DIV>&nbsp;</DIV>
<DIV>Thank you for your answers.</DIV>
<DIV><BR><BR><B><I>"Yoshinori K. Okuji" &lt;okuji@enbug.org&gt;</I></B> wrote:
<BLOCKQUOTE class=replbq style="PADDING-LEFT: 5px; MARGIN-LEFT: 5px; BORDER-LEFT: #1010ff 2px solid">On Sunday 21 August 2005 01:25, Ruslan Nikolaev wrote:<BR>&gt; I think it's just because we need to use special memory model<BR>&gt; "-mcmodel=kernel" that's designed especially for kernel. Does we have<BR>&gt; problems when LMA != VMA and using this memory model? I can't find such<BR>&gt; information...<BR><BR>You have already gotten the answer by yourself. You should specify a different <BR>address for LMA. This is called "physical address" in ELF.<BR><BR>Okuji<BR><BR><BR>_______________________________________________<BR>Grub-devel mailing list<BR>Grub-devel@gnu.org<BR>http://lists.gnu.org/mailman/listinfo/grub-devel<BR></BLOCKQUOTE></DIV><p>
		<hr size=1> <a href="http://us.rd.yahoo.com/evt=34442/*http://www.yahoo.com/r/hs">Start your day with Yahoo! - make it your home page </a>
--0-1503432480-1124664543=:19739--


