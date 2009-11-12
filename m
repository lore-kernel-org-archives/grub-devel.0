Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8cAT-0005ZK-4j
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2009 11:05:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8cAQ-0005We-JW
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:05:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8cAL-0005Oq-Ok
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:05:02 -0500
Received: from [199.232.76.173] (port=36552 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8cAL-0005OV-Ci
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:04:57 -0500
Received: from mail-gx0-f224.google.com ([209.85.217.224]:35936)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <yannick.battail@gmail.com>) id 1N8cAK-0002pD-UF
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:04:57 -0500
Received: by gxk24 with SMTP id 24so4876741gxk.6
	for <grub-devel@gnu.org>; Thu, 12 Nov 2009 08:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type;
	bh=VjSIRC6HMbcyPvF/gFIdygb/+PmqhyULhpSYGXEgW9w=;
	b=LmQwslfmlUMyAasc2SmcSiCysbp6bQ5W4sH9B6DC8kyl+2tEpeK/pB3M/diIshoZq1
	6zhJTJEQbH2QveOjPilOt7sh1Nn4cxtogCyql1QpuNrq8Z77duOoR6J5LGYkVzAe6e5b
	8B8tcv4KFSXQeGolkAkjRC8GZTyAL5jeI8CF8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=bp4M5w1N6YT8zrZmc5gY1LXNuYHQ4xJZaOOMJaRhCMLNmWbMsqrU0y59qBUglO5r6E
	QU/k4K6RI7IC0T1D0ADpGBWvrpBOtIG8XfVRWYeJUk80pcmDdv4HCDQ/0sWvuarBF/18
	/LtqQnHegr/+bwythIYOV+kfF+f7+iM1ejHdQ=
MIME-Version: 1.0
Received: by 10.216.90.76 with SMTP id d54mr955788wef.55.1258041895155; Thu, 
	12 Nov 2009 08:04:55 -0800 (PST)
In-Reply-To: <4afb3221.9b53f10a.1271.ffffa3c5SMTPIN_ADDED@mx.google.com>
References: <4afb3221.9b53f10a.1271.ffffa3c5SMTPIN_ADDED@mx.google.com>
From: Battail Yannick <yannick.battail@gmail.com>
Date: Thu, 12 Nov 2009 17:04:35 +0100
Message-ID: <275d99b10911120804j82b12b2t22ee62bae4234eec@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub-devel Digest, Vol 69, Issue 28
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 12 Nov 2009 16:05:02 -0000

> Hi,
>
> I just upload a ppa package for my experimental branch. The address is
> as follows:
>
> deb http://ppa.launchpad.net/bean123ch/burg/ubuntu karmic main
> deb-src http://ppa.launchpad.net/bean123ch/burg/ubuntu karmic main
>
> BTW, I also create a theme package contain three themes, proto, ubuntu
> and winter. The resource file are based on Colin's menu demo:
>
> http://grub4dos.sourceforge.net/themes.tar.bz2
>
> Detail information can be found at the documentation page:
>
> https://help.ubuntu.com/community/Burg
>
Good job !

Does burg has lua?

> --
> Bean
>
> My repository: https://launchpad.net/burg
> Document: https://help.ubuntu.com/community/Burg
>


