Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KqoPQ-00021z-Ia
	for mharc-grub-devel@gnu.org; Fri, 17 Oct 2008 08:26:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KqoPP-00021n-EO
	for grub-devel@gnu.org; Fri, 17 Oct 2008 08:26:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KqoPO-00021O-AA
	for grub-devel@gnu.org; Fri, 17 Oct 2008 08:26:22 -0400
Received: from [199.232.76.173] (port=54332 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KqoPO-00021L-4l
	for grub-devel@gnu.org; Fri, 17 Oct 2008 08:26:22 -0400
Received: from mail-gx0-f10.google.com ([209.85.217.10]:57750)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jdshewey@gmail.com>) id 1KqoPN-0003tQ-Ht
	for grub-devel@gnu.org; Fri, 17 Oct 2008 08:26:22 -0400
Received: by gxk3 with SMTP id 3so968378gxk.18
	for <grub-devel@gnu.org>; Fri, 17 Oct 2008 05:26:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:mime-version:content-class
	:from:subject:date:importance:x-priority:to
	:content-transfer-encoding:content-type:message-id;
	bh=TzFrd6BOZZ5iVHewxncFBFLrPeJM2hnnwETxtzzdyDs=;
	b=MSCvOpR9bDhz3/vOPAp3kWhJLgS2uEQQkmeHyNQwWBNCJUDc12MjlJ6dsk2QawtfDV
	wJAs0SyO2w4OXyp5ZXXAgxfvQKpXuCMEwmgfDBaTjA1Ir+wlmryNH8pLK/nPVUN6H+5h
	L6fKRNRFcUkxD0/z9ZxbQs6mg4BDYA9mS39ns=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:content-class:from:subject:date:importance:x-priority
	:to:content-transfer-encoding:content-type:message-id;
	b=ON1yaJDBPIQ6nhIBN/jQhWRbg16qg6YZEWqV+MPXQxOyaRP57TQyASugZRLJ0rvSRw
	jOBevI7r1v578ZNmGCH2Fwwf8irbQh5UdvcUz7oeHFkQ0HF2vz/FSE1ZnSX7Uig4hJ26
	5RFEo1yAWGzXn/x1njC7eyg80m0nXeLEwVsbA=
Received: by 10.100.164.12 with SMTP id m12mr5047611ane.144.1224246379468;
	Fri, 17 Oct 2008 05:26:19 -0700 (PDT)
Received: from Inbox (174-146-80-11.area3.spcsdns.net [174.146.80.11])
	by mx.google.com with ESMTPS id 4sm6087600yxj.7.2008.10.17.05.26.15
	(version=SSLv3 cipher=RC4-MD5); Fri, 17 Oct 2008 05:26:17 -0700 (PDT)
MIME-Version: 1.0
content-class: 
From: James Shewey <jdshewey@gmail.com>
Date: Fri, 17 Oct 2008 08:26:27 -0400
Importance: normal
X-Priority: 3
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="iso-8859-1"
Message-ID: <48f88469.4403be0a.4f8a.ffffe15a@mx.google.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: RE: forgot passwd, cannot login, [rd]init=/bin/sh don't work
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
X-List-Received-Date: Fri, 17 Oct 2008 12:26:23 -0000

Grub does not manage ubuntu or debian's (or any other distribution's) repos=
itories and has no control  over how often these distros recompile and upda=
te these packages. Only their own codebase which is stored in their svn cod=
ebase. Debian'snewest package is a little out of date, and ubuntu's newest =
 package is _really_ out of date. This means that your patch may have alrea=
dy installed your patch in the grub2 codebase and by installing fro your di=
stributon's repository, you wouldn't even know. This means that you can  ei=
ther  a) file a bug report with your distrbution and wait for the package t=
o propigate (which cold take up to 6 mos for ubuntu for the jaunty jackalop=
e 9.04 release and even longer for debian, depending. You could speed this =
up by running the alpha version of your distro, but this is not recommended=
.) or b) break down and install from grub2 svn. Installing from svn is not =
very hard. The commands are:

svn co http://url
Cd grub2
./configure
make
sudo make install

You would need to look up the url for the grub svn though. Also be aware th=
at grub2 will not compile on a 64 bit system yet.

James

-----Original Message-----
From: jidanni@jidanni.org
Sent: Wednesday, October 15, 2008 2:41 PM
To: grub-devel@gnu.org
Subject: Re: forgot passwd, cannot login, [rd]init=3D/bin/sh don't work

Can somebody please integrate my patches? For the parent article and
the "grub-install message should mention --recheck" article.

I am a mere "apt-get install" user. I fear if I learn your whole
source code system, and finally make an official patch, it too will
fall on deaf ears.

As I expect I will only have one patch per three years, please
integrate it for me. Thanks.


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel



