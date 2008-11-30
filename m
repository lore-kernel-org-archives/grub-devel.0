Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L6bQ9-0002Nl-4b
	for mharc-grub-devel@gnu.org; Sat, 29 Nov 2008 20:48:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L6bQ6-0002MH-U8
	for grub-devel@gnu.org; Sat, 29 Nov 2008 20:48:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L6bQ5-0002LQ-W9
	for grub-devel@gnu.org; Sat, 29 Nov 2008 20:48:22 -0500
Received: from [199.232.76.173] (port=60484 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L6bQ5-0002LF-Lt
	for grub-devel@gnu.org; Sat, 29 Nov 2008 20:48:21 -0500
Received: from rv-out-0506.google.com ([209.85.198.232]:27551)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <notfed@gmail.com>) id 1L6bQ5-0006dB-3P
	for grub-devel@gnu.org; Sat, 29 Nov 2008 20:48:21 -0500
Received: by rv-out-0506.google.com with SMTP id f9so2513162rvb.2
	for <grub-devel@gnu.org>; Sat, 29 Nov 2008 17:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=w9qpnTxs7isGbXQ2gWNInMwEv7JDBhblB/iD3WekhnM=;
	b=jPzEZifD5t5etyJvfsgEZKMtnB0OZ1nREfju3nJfyMa5Kt0LUVThTe/+xA8n6nH2V3
	uc9VqrCwpnpScyp+aYOGymWx4nkz4s3yJbi0P8WL+dPOKXKRAOYI8nVuZ5u7qY0LAfUL
	ezH9sdTT2VRcA4UehNvDScfU15+kC5MxO2vME=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=JBvvmB/HmTC6mD6jNqC0IfOCM19Ez4M8+YlNRkaraD1Uag76n1Zyrilv0RVfxg1uaE
	5UFWYSQLFdh/3mvWkkBsOVKX25/Tdt2rPDxxZ1y0RdpKgG3FF/4xGOhUgAwlE5xWXgaF
	jRUTMinJ5sG4uqHFhUZEltyYAWraEojQvFkiU=
Received: by 10.141.151.18 with SMTP id d18mr4473561rvo.134.1228009699249;
	Sat, 29 Nov 2008 17:48:19 -0800 (PST)
Received: by 10.141.176.7 with HTTP; Sat, 29 Nov 2008 17:48:19 -0800 (PST)
Message-ID: <2f271b430811291748r4298417ct5d430551ad41dcd0@mail.gmail.com>
Date: Sat, 29 Nov 2008 20:48:19 -0500
From: "Jay Sullivan" <notfed@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_62962_31388136.1228009699234"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: I'm a newb, looking for guidance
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
X-List-Received-Date: Sun, 30 Nov 2008 01:48:23 -0000

------=_Part_62962_31388136.1228009699234
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi, I'm very interested in helping out with the grub project, but I don't
know where to begin!  I've been interested in the project for a long time,
but I try to respect people's time and I don't like to ask stupid questions
until I've searched hard for the answers by myself.  I've tried very hard to
find good documentation for GRUB, but, erm......all of the decent tutorials
out there are incomplete at best, and many of them make too many assumptions
to be very helpful.  I've read many tutorials but it seems like each one
conflicts with the others.

First of all, I'm having trouble even understanding the grub architecture,
and most of that is because I am constantly seeing conflicting information
all over the internet due to the common fact that many people are ambiguous
with which branch of grub they are referring to. Also, there seems to be a
plague of broken and outdated links.

In general, though, I've found that grub is extremely underdocumented; but
of the reading material which I have found to be at all helpful, there is a
MAJOR tendency to overcomplicate things.  I have a background in C and x86
assembly programming, and have had my fair share of device driving
programming.  I enjoy helping others track down bugs in their code, and I
love writing idiot-proof tutorials (being the idiot that I am).

I'm not afraid to sit down and read thousands of lines of code if that's
what it takes to be up to date with the project. I just want to make sure
I'm not headed in the wrong direction or anything.

I remember reading a LONG time ago that the ETA for GRUB-2.0 was "November
2008," and so I expected to start seeing a lot more tutorials devoted to
helping people prepare for it, but this hasn't happened as quickly as I'd
hoped.  So I figured I would try to delve into the project and see what's
REALLY going on.

I've only been using linux for a little over a year, and before that was a
windows programmer (yes, I'm ashamed of my past), so I know I won't be much
help as far as programming anything useful anytime soon.  I can, however,
offer to seek and hunt down typos or inconsistencies in the code comments,
that is unless the grub team is against that idea.  I think proper
documentation is the key to any project's long term survival, and I take
comments seriously and expect them to be unambiguous and at the same time
not superfluous.

So then, there's a grub forest of source code files, and I'm ready to walk
in.  I'll probably get lost in the woods sometime, so I'd appreciate it if
anyone know of a trail I could follow. Thanks!

  -- Jay Sullivan (notfed@gmail.com)

------=_Part_62962_31388136.1228009699234
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi, I&#39;m very interested in helping out with the grub project, but I don&#39;t know where to begin!&nbsp; I&#39;ve been interested in the project for a long time, but I try to respect people&#39;s time and I don&#39;t like to ask stupid questions until I&#39;ve searched hard for the answers by myself.&nbsp; I&#39;ve tried very hard to find good documentation for GRUB, but, erm......all of the decent tutorials out there are incomplete at best, and many of them make too many assumptions to be very helpful.&nbsp; I&#39;ve read many tutorials but it seems like each one conflicts with the others.<br>
<br>First of all, I&#39;m having trouble even understanding the grub architecture, and most of that is because I am constantly seeing conflicting information all over the internet due to the common fact that many people are ambiguous with which branch of grub they are referring to. Also, there seems to be a plague of broken and outdated links.&nbsp; <br>
<br>In general, though, I&#39;ve found that grub is extremely underdocumented; but of the reading material which I have found to be at all helpful, there is a MAJOR tendency to overcomplicate things.&nbsp; I have a background in C and x86 assembly programming, and have had my fair share of device driving programming.&nbsp; I enjoy helping others track down bugs in their code, and I love writing idiot-proof tutorials (being the idiot that I am).<br>
<br>I&#39;m not afraid to sit down and read thousands of lines of code if that&#39;s what it takes to be up to date with the project. I just want to make sure I&#39;m not headed in the wrong direction or anything.<br>&nbsp; <br>
I remember reading a LONG time ago that the ETA for GRUB-2.0 was &quot;November 2008,&quot; and so I expected to start seeing a lot more tutorials devoted to helping people prepare for it, but this hasn&#39;t happened as quickly as I&#39;d hoped.&nbsp; So I figured I would try to delve into the project and see what&#39;s REALLY going on.&nbsp; <br>
<br>I&#39;ve only been using linux for a little over a year, and before that was a windows programmer (yes, I&#39;m ashamed of my past), so I know I won&#39;t be much help as far as programming anything useful anytime soon.&nbsp; I can, however, offer to seek and hunt down typos or inconsistencies in the code comments, that is unless the grub team is against that idea.&nbsp; I think proper documentation is the key to any project&#39;s long term survival, and I take comments seriously and expect them to be unambiguous and at the same time not superfluous.<br>
<br>So then, there&#39;s a grub forest of source code files, and I&#39;m ready to walk in.&nbsp; I&#39;ll probably get lost in the woods sometime, so I&#39;d appreciate it if anyone know of a trail I could follow. Thanks!<br><br>
&nbsp; -- Jay Sullivan (<a href="mailto:notfed@gmail.com">notfed@gmail.com</a>)<br>

------=_Part_62962_31388136.1228009699234--


