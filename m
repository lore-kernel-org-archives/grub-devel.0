Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LSeMK-0007Uz-Ti
	for mharc-grub-devel@gnu.org; Thu, 29 Jan 2009 16:23:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LSeMJ-0007Uf-9z
	for grub-devel@gnu.org; Thu, 29 Jan 2009 16:23:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LSeMF-0007Sd-D2
	for grub-devel@gnu.org; Thu, 29 Jan 2009 16:23:34 -0500
Received: from [199.232.76.173] (port=39401 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LSeMF-0007SY-9r
	for grub-devel@gnu.org; Thu, 29 Jan 2009 16:23:31 -0500
Received: from rv-out-0708.google.com ([209.85.198.244]:39937)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <notfed@gmail.com>) id 1LSeME-00081d-Mi
	for grub-devel@gnu.org; Thu, 29 Jan 2009 16:23:31 -0500
Received: by rv-out-0708.google.com with SMTP id k29so128797rvb.6
	for <grub-devel@gnu.org>; Thu, 29 Jan 2009 13:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=kKge0Rf0dm9dXAhgi3JP9IkGnEfqEcqg/mBxtNtGKDI=;
	b=VjJRbRgXRoIkXKWPcnZBkNSzI5CO7cGcRNqU+EC7hj+3hj4jFWrEvv7VoJbScIeApy
	K4/P60g3i1mcHw8GBaTzHFP7oT19ZYpZwiicgSJVav9Jq+Glzhohn7QwwQYRGCcfRszS
	vDbbvHAt0jCqWVXno1mfXOZ4LWbF5lav641QA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=Eq8LC7SQNqPHDgOWjy2Wijsgk3vIsI8pJZs+e3BvQErdnYV2RhAx0VTaZAYFXwIkRi
	EcNCOgy9zb36H0RCwxWEcchKosaSp9LVg7Ao6TatbQP4oCazd3vrlCm4HvoyIILi6EUB
	QLbQPeUK8L8d5pIWwK97JMIHv3+40qam2RN+Q=
MIME-Version: 1.0
Received: by 10.140.132.4 with SMTP id f4mr189893rvd.291.1233264209110; Thu, 
	29 Jan 2009 13:23:29 -0800 (PST)
Date: Thu, 29 Jan 2009 16:23:29 -0500
Message-ID: <2f271b430901291323r75371ec9u59a2dbf4884e6e8d@mail.gmail.com>
From: Jay Sullivan <notfed@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=000e0cd2903a19261f0461a5b328
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: The ponderings of a newbie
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
X-List-Received-Date: Thu, 29 Jan 2009 21:23:35 -0000

--000e0cd2903a19261f0461a5b328
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi everyone I have a few questions about different things.

Just so everyone can understand me better, allow me to describe my relation
to this project.  I am an C and x86 ASM programmer.  I'm very interested in
contributing to GRUB2, and I've been trying to understand it for a while,
but there are certain things preventing me from it.  I'm not very
experienced with patches and multi-user projects, however, which is why I'm
having trouble contributing.

1) Mailing lists:

I'm wanting to avoid asking questions that have already been answered, and
I'd like to keep up on current issues with grub2, so I'd like to try to keep
the grub-devel mailing list sorted...but I'm clueless.
First of all, is it strange of me to ask, What email managers are everyone
using?  I'm more of a forum guy, so I find mailing lists hard to work with,
and I'm hoping someone can clue me in on an email application that handles
mailing lists properly.  For example, on a forum, you can clearly see which
messages were responses to which questions.  But I can see the benefit of a
mailing list, as everyone can use their own mail handlers... but I've tried
to research things like sendmail, and my my brain nearly exploded.  Is there
a simple solution?

2) Documentation:

I've noticed that from inside the grub2 shell, for almost all standard
commands, the help "*-h*" and usage "*-u*" switches are not verbose at all.
I'm wondering, is this because (A) there is a general consensus that we
should avoid verbose documentation until grub2 is past beta stages? Or is it
(B) no one has yet offered to write the documentation? Or perhaps it might
be (C) everyone except for me finds the usage of commands so obvious that no
one but me has needed to type "help" yet? (kidding...but seriously I'm lost
here).

3)  Bug? Not a bug?

I consider myself a very detail-oriented person, both with human languages
and programming languages, and I have noticed several small "glitches" that
some might not consider bugs, but nonetheless they are undocumented and I'm
sure other people are having the same issue I am. I have a
*strong*suspicion that some of these bugs have already been well
reviewed by the
rest of you guys, and I've missed the conversation.  Something I'd like to
dicuss in depth with someone who is knowledgeable on grub2 source code is
that of the grub2 shell input, and whitespace handling, and tab-completion.
I don't know where to look in the source for this stuff and I'm not sure
what has been tried and what has been agreed upon.  Regardless, I really
think there are a few simple issues, and perhaps they are not really as
simple as they seem.

--000e0cd2903a19261f0461a5b328
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi everyone I have a few questions about different things.&nbsp; <br><br>Ju=
st so everyone can understand me better, allow me to describe my relation t=
o this project.&nbsp; I am an C and x86 ASM programmer.&nbsp; I&#39;m very =
interested in contributing to GRUB2, and I&#39;ve been trying to understand=
 it for a while, but there are certain things preventing me from it.&nbsp; =
I&#39;m not very experienced with patches and multi-user projects, however,=
 which is why I&#39;m having trouble contributing.<br>
<br>1) Mailing lists:<br><br>I&#39;m wanting to avoid asking questions that=
 have already been answered, and I&#39;d like to keep up on current issues =
with grub2, so I&#39;d like to try to keep the grub-devel mailing list sort=
ed...but I&#39;m clueless.<br>
First of all, is it strange of me to ask, What email managers are everyone =
using?&nbsp; I&#39;m more of a forum guy, so I find mailing lists hard to w=
ork with, and I&#39;m hoping someone can clue me in on an email application=
 that handles mailing lists properly.&nbsp; For example, on a forum, you ca=
n clearly see which messages were responses to which questions.&nbsp; But I=
 can see the benefit of a mailing list, as everyone can use their own mail =
handlers... but I&#39;ve tried to research things like sendmail, and my my =
brain nearly exploded.&nbsp; Is there a simple solution?<br>
<br>2) Documentation:<br><br>I&#39;ve noticed that from inside the grub2 sh=
ell, for almost all standard commands, the help &quot;<b>-h</b>&quot; and u=
sage &quot;<b>-u</b>&quot; switches are not verbose at all.&nbsp; I&#39;m w=
ondering, is this because (A) there is a general consensus that we should a=
void verbose documentation until grub2 is past beta stages? Or is it (B) no=
 one has yet offered to write the documentation? Or perhaps it might be (C)=
 everyone except for me finds the usage of commands so obvious that no one =
but me has needed to type &quot;help&quot; yet? (kidding...but seriously I&=
#39;m lost here).<br>
<br>3)&nbsp; Bug? Not a bug? <br><br>I consider myself a very detail-orient=
ed person, both with human languages and programming languages, and I have =
noticed several small &quot;glitches&quot; that some might not consider bug=
s, but nonetheless they are undocumented and I&#39;m sure other people are =
having the same issue I am. I have a <i>strong</i> suspicion that some of t=
hese bugs have already been well reviewed by the rest of you guys, and I&#3=
9;ve missed the conversation.&nbsp; Something I&#39;d like to dicuss in dep=
th with someone who is knowledgeable on grub2 source code is that of the gr=
ub2 shell input, and whitespace handling, and tab-completion.&nbsp; I don&#=
39;t know where to look in the source for this stuff and I&#39;m not sure w=
hat has been tried and what has been agreed upon.&nbsp; Regardless, I reall=
y think there are a few simple issues, and perhaps they are not really as s=
imple as they seem.<br>
<br><br><br>

--000e0cd2903a19261f0461a5b328--


