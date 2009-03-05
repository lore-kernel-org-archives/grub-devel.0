Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LfHIv-0001SU-Eu
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2009 12:24:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LfHIt-0001R9-IF
	for grub-devel@gnu.org; Thu, 05 Mar 2009 12:24:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LfHIr-0001QL-Ln
	for grub-devel@gnu.org; Thu, 05 Mar 2009 12:24:15 -0500
Received: from [199.232.76.173] (port=60045 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LfHIr-0001QD-CZ
	for grub-devel@gnu.org; Thu, 05 Mar 2009 12:24:13 -0500
Received: from mail-gx0-f160.google.com ([209.85.217.160]:50206)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <aleaxander@gmail.com>) id 1LfHIr-0008Jn-03
	for grub-devel@gnu.org; Thu, 05 Mar 2009 12:24:13 -0500
Received: by gxk4 with SMTP id 4so76817gxk.18
	for <grub-devel@gnu.org>; Thu, 05 Mar 2009 09:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=mMGZ50phQdCEtCuuLQ6TZhPkVikghyY5lySRZ8h2blU=;
	b=m9ysP8R7YfjESGiggsV4aMkn9PBS5FLfxNqYHFGIe3v33fdhV7ax/QbmGLXN4AV8jZ
	BoIewyEp5Dxe2mfjHp/xVEPvLvchpzPff7eSKqWUcFBTMkYqqoIb4ueLA9tkK0tJmhmi
	FZr+ZaffED1ETCuzyw1FbN0YN30wcja4hWgis=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=kselY2S9ZAoadNPXnm5sq7+FqOe0QaOOBdqLQIDt6ItYplvyXcx87s0mrZ7gUwtAFi
	POz/JYrfaKj0lqJFwhIeyqnkoGyYL53OgwErsADpgYoMjIgQcOZwlQJUejYzw8OCxLJL
	A5to498wCgGVUzS54Vx7uGrMi3YeRuJ70mNgI=
MIME-Version: 1.0
Received: by 10.150.200.8 with SMTP id x8mr1468100ybf.188.1236273852010; Thu, 
	05 Mar 2009 09:24:12 -0800 (PST)
Date: Fri, 6 Mar 2009 01:24:11 +0800
Message-ID: <b741c2440903050924s432d5f72ge9bf4982c0d1ffff@mail.gmail.com>
From: liu Aleaxander <aleaxander@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd3070acb53910464626ff1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: How to add command's summary to command.lst?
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
X-List-Received-Date: Thu, 05 Mar 2009 17:24:16 -0000

--000e0cd3070acb53910464626ff1
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi, all.
I'm sorry to bother you again.

I want add something like the command's summary to the command.lst, so i
found how the command.lst file generated, then found the file gencmdlist.sh.
but unfortunatel**y, i learnd nothing about sed before, but with night's
internet searching, i finally knows how it works mostly, but failed to add
the command's summary to the the command list file.

here is the reason why i wanna add it to the command list file.

I found that the command "help" will get all the possible command mod
loaded, which is a waste of time, because there are many commands we don't
even use, so there is no need to load it. But we need know it's some
information like it's summay without loading it for humman's typing "help"
(human type help doesn't mean will execute all the command displayed by help
, but just to know what command's grub have or even forgoted it.)

so, i want add the command's summary to command.lst, with ther first command
register. then humman can "type" help for getting all the command and the
GRUB have but without loading it.  Loaded only when we executed it.

That make "help" behavie much faster.

Thanks.

--000e0cd3070acb53910464626ff1
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi, all. <br>I&#39;m sorry to bother you again.<br><br><div style=3D"text-a=
lign: left;"><div style=3D"text-align: left;">I want add something like the=
 command&#39;s summary to the command.lst, so i found how the command.lst f=
ile generated, then found the file gencmdlist.sh. but unfortunatel<strong><=
span id=3D"en_1cc399"></span></strong>y, i learnd nothing about sed before,=
 but with night&#39;s internet searching, i finally knows how it works most=
ly, but failed to add the command&#39;s summary to the the command list fil=
e.<br>
<br>here is the reason why i wanna add it to the command list file.<br><br>=
I found that the command &quot;help&quot; will get all the possible command=
 mod loaded, which is a waste of time, because there are many commands we d=
on&#39;t even use, so there is no need to load it. But we need know it&#39;=
s some information like it&#39;s summay without loading it for humman&#39;s=
 typing &quot;help&quot; (human type help doesn&#39;t mean will execute all=
 the command displayed by help , but just to know what command&#39;s grub h=
ave or even forgoted it.)<br>
<br>so, i want add the command&#39;s summary to command.lst, with ther firs=
t command register. then humman can &quot;type&quot; help for getting all t=
he command and the GRUB have but without loading it.=A0 Loaded only when we=
 executed it.<br>
<br>That make &quot;help&quot; behavie much faster.<br><br>Thanks.<br></div=
></div>

--000e0cd3070acb53910464626ff1--


