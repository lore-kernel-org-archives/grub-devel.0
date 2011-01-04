Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pa66m-0004MF-CA
	for mharc-grub-devel@gnu.org; Tue, 04 Jan 2011 07:35:24 -0500
Received: from [140.186.70.92] (port=34943 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pa66h-0004IZ-MR
	for grub-devel@gnu.org; Tue, 04 Jan 2011 07:35:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <futur.andy@googlemail.com>) id 1Pa66e-0006Q1-Lo
	for grub-devel@gnu.org; Tue, 04 Jan 2011 07:35:18 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:62371)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <futur.andy@googlemail.com>) id 1Pa66e-0006PY-GB
	for grub-devel@gnu.org; Tue, 04 Jan 2011 07:35:16 -0500
Received: by fxm12 with SMTP id 12so7440930fxm.0
	for <grub-devel@gnu.org>; Tue, 04 Jan 2011 04:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:received:received:from:reply-to:to:subject
	:x-mailer:references:in-reply-to:content-type:content-id:date
	:message-id:mime-version:content-transfer-encoding;
	bh=tlbuwxw0KEqXe22Ck7pYczw5xvj32Y0cdmGB5B7dx6s=;
	b=oY2chz93jvB8ZwAkRVWDfoUkqeZTObEEgKyWFNIsybDn0zb//N3sgaYaNeJ9oQ/WeG
	XkafrMdFsHTWCq+pShVAvr2gGzG+dVHTzJ2hdHjHsjY+wkZuoWL2z3MlYR2jhiegG3U8
	37AcSWCdP8Sf0Iq6bMmwvipdgbPXvOLop0VXQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=from:reply-to:to:subject:x-mailer:references:in-reply-to
	:content-type:content-id:date:message-id:mime-version
	:content-transfer-encoding;
	b=ljQ5nbVRGS72OVhMPdY5TUCzdb17BRGFqe6lKaRNO40VXJAOdDnIVOD58zjF6nYp2n
	R8rH6bosEks3WnlO85v4EULdXf/XPtqeGvs6sln/8pgwzSxXMgUCknQ2z0S86Mju+JYG
	0pfot7/lHqtzGujkhMpzx8WnxoUVQHNvdATmc=
Received: by 10.223.103.8 with SMTP id i8mr1782669fao.47.1294144515165;
	Tue, 04 Jan 2011 04:35:15 -0800 (PST)
Received: from [192.168.178.69] (p5B0CCFCD.dip.t-dialin.net [91.12.207.205])
	by mx.google.com with ESMTPS id n3sm5069711faa.29.2011.01.04.04.35.12
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 04 Jan 2011 04:35:14 -0800 (PST)
From: Andreas Born <futur.andy@googlemail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Modest 3.2
References: <AANLkTikkfMzdQ+dwo1cAWDV8ApGXv+=1O0y5ZVeNVsDC@mail.gmail.com>
	<20110104104626.GA15515@riva.ucam.org>
In-Reply-To: <20110104104626.GA15515@riva.ucam.org>
Content-Type: text/plain; charset=utf-8
Content-ID: <1294144561.7685.5.camel@Nokia-N900-51-1>
Date: Tue, 04 Jan 2011 13:36:02 +0100
Message-Id: <1294144562.7685.6.camel@Nokia-N900-51-1>
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Regarding ENV variable
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 04 Jan 2011 12:35:22 -0000

I just quickly tested this behaviour with bash (and busybox). With neither of them I needed to use eval. Although eval could be a nice feature, it may be better to consider adapting to this seemingly common behaviour.

Here's the output from bash:
$ blub="blub1 blub2"
$ touch $blub
$ ls $blub
blub1  blub2
$ 

Regards,
Andreas

----- Ursprüngliche Mitteilung -----
> On Mon, Jan 03, 2011 at 07:08:51PM +0530, Gnanasekar Loganathan wrote:
> > i'm setting environment variable by set mycmd="knetbsd netbsd.g"
> > 
> > if call my own command, end up with no argument error.
> > grub> myboot $mycmd
> > myboot: usage knetbsd <filename>
> > 
> > if do echo $mycmd, getting the correct string
> > grub> echo $mycmd
> > knetbsd netbsd.g
> > 
> > if i directly run, throw unknown command
> > grub>$mycmd
> > error: unknown command `knetbsd netbsd.g'.
> > 
> > How do i pass 2 arguments from single env variable or how to run the
> > env as command?
> 
> I don't think this is possible right now.   We would need to have some
> equivalent of the shell 'eval' builtin.   The underlying pieces are
> present (e.g. grub_script_execute_sourcecode) but aren't exposed in the
> GRUB scripting interface.
> 
> If you aren't able to add this extension to GRUB script yourself and
> propose a patch, I suggest reworking your code in some other form.
> 
> -- 
> Colin Watson                                                                             [cjwatson@ubuntu.com]
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


