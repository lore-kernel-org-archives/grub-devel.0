Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrlFz-0008Os-TY
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 06:48:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59755)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlFx-0008Om-HM
	for grub-devel@gnu.org; Mon, 11 May 2015 06:48:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlFw-00040U-9k
	for grub-devel@gnu.org; Mon, 11 May 2015 06:48:17 -0400
Received: from mail-wi0-x22d.google.com ([2a00:1450:400c:c05::22d]:36947)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlFw-00040N-2m
	for grub-devel@gnu.org; Mon, 11 May 2015 06:48:16 -0400
Received: by widdi4 with SMTP id di4so91326023wid.0
	for <grub-devel@gnu.org>; Mon, 11 May 2015 03:48:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=k+40eT/kX3aeIhNseo0p829+u6oWFTNQaPAEqJa3hEc=;
	b=CajLxh3dNTLScMT37nw1nNqjckiIP13hcmLbxc1bAvJ/X4tU6Yig51YdG2Syvjkx4z
	l2D91Pofng7/ubrjSkQXnuPkpGEt5enR1PscAIe8lAV1c50fXCHfCaxbHTMTOvCeYdTf
	uUakUvf6FQzFzGkJhka9kjFmtMl6nYkfpXIdgfs2OMO9eJtR+n2M2Xiks5SpeCpSb4P2
	117nS/TjR3QG4YSw5rrnokJ6oDshT8OPCVNqX028M5QRF0sXchE0MoX03NzU4BpSEL3n
	bMKJnYD9xwhbO83e7RckdZ9Uqy+DJVzJNOA/Tlr9vyvfRSZwrAT7vlZ3OI/rbBYpaJ9G
	fN5w==
MIME-Version: 1.0
X-Received: by 10.194.59.79 with SMTP id x15mr18617161wjq.81.1431341294435;
	Mon, 11 May 2015 03:48:14 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 03:48:14 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 03:48:14 -0700 (PDT)
In-Reply-To: <20150511104130.GA29233@aepfle.de>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
Date: Mon, 11 May 2015 12:48:14 +0200
Message-ID: <CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b8737ae68422d0515cc1d97
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22d
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 May 2015 10:48:18 -0000

--047d7b8737ae68422d0515cc1d97
Content-Type: text/plain; charset=UTF-8

On May 11, 2015 12:41 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Mon, May 11, Andrei Borzenkov wrote:
>
> > On Mon, May 11, 2015 at 12:43 PM, Olaf Hering <olaf@aepfle.de> wrote:
> > > Futhermore what freedom would you like to hand out to those who
> > > implement the scripts? In my testing some variables such as root= and
> > > prefix= are overriden anyway.
> > You do not know what variables will be used by modules/configuration
files.
>
> Of course. But since kernel= and extra= is one unit it does not matter.
> Who ever is in charge for both decides: the host admin.
>
Do you really own all those installs to be able to speak on behalf of all
of them?
Also it might be even inadvertent. Think of separating namespaces as
hygiene. Bad hygiene might not kill you straight away but is still a bad
idea
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7b8737ae68422d0515cc1d97
Content-Type: text/html; charset=UTF-8

<p dir="ltr"><br>
On May 11, 2015 12:41 PM, &quot;Olaf Hering&quot; &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Mon, May 11, Andrei Borzenkov wrote:<br>
&gt;<br>
&gt; &gt; On Mon, May 11, 2015 at 12:43 PM, Olaf Hering &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt; &gt; &gt; Futhermore what freedom would you like to hand out to those who<br>
&gt; &gt; &gt; implement the scripts? In my testing some variables such as root= and<br>
&gt; &gt; &gt; prefix= are overriden anyway.<br>
&gt; &gt; You do not know what variables will be used by modules/configuration files.<br>
&gt;<br>
&gt; Of course. But since kernel= and extra= is one unit it does not matter.<br>
&gt; Who ever is in charge for both decides: the host admin.<br>
&gt;<br>
Do you really own all those installs to be able to speak on behalf of all of them?<br>
Also it might be even inadvertent. Think of separating namespaces as hygiene. Bad hygiene might not kill you straight away but is still a bad idea<br>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7b8737ae68422d0515cc1d97--

