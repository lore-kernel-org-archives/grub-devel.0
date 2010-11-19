Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PJYHZ-00038R-4U
	for mharc-grub-devel@gnu.org; Fri, 19 Nov 2010 16:14:09 -0500
Received: from [140.186.70.92] (port=39937 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PJYHV-000380-Sy
	for grub-devel@gnu.org; Fri, 19 Nov 2010 16:14:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <metatechbe@gmail.com>) id 1PJYHR-0003eg-7s
	for grub-devel@gnu.org; Fri, 19 Nov 2010 16:14:05 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:57993)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <metatechbe@gmail.com>) id 1PJYHR-0003eU-4m
	for grub-devel@gnu.org; Fri, 19 Nov 2010 16:14:01 -0500
Received: by iwn33 with SMTP id 33so353113iwn.0
	for <grub-devel@gnu.org>; Fri, 19 Nov 2010 13:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=fxr8r9Svxk4AajPT3YZwrSKlNjZAIc7XBrPaC8LvEsY=;
	b=enZD7kaNvfJIjqGH1fR/R9oZxeHnpZA8Hq6fgyR+txhiMHZDPY0mFOaRvy0WDZOyaI
	KyhTFDkFExztfh7MupdqaFrO8QCSjc69BDecwlZZA5LKSjD6HhiLK1XqHIpR0EtPjQYq
	oH74KO/nemehKBICLmxVrIFvMZIuAYtWh4bY4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=JAZth6olXqWK442hPvWzCepF3Kc8RELV0z97OT5qgwFE7aEhbPgrfFXRvg0L9OPKUT
	CkGlFXbMrIuu6fSm/lV8HInkxnCVQ4AJt49ow1kI8I8u6nWdXflicW//PuWKLWfKoSb9
	rW1vm2h8/xtXpY2OO7gE6mMkZ+kzDJ2/weYaA=
Received: by 10.231.173.138 with SMTP id p10mr2535094ibz.143.1290201239390;
	Fri, 19 Nov 2010 13:13:59 -0800 (PST)
MIME-Version: 1.0
Received: by 10.231.15.70 with HTTP; Fri, 19 Nov 2010 13:13:29 -0800 (PST)
From: Metatech <metatechbe@gmail.com>
Date: Fri, 19 Nov 2010 22:13:29 +0100
Message-ID: <AANLkTingGQGZcjzXf3qZVUwzB=iCUE8q5P87d+2mdcDW@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Key remapping changed between 1.98 and trunk ?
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
X-List-Received-Date: Fri, 19 Nov 2010 21:14:06 -0000

On Fri, 12 Nov 2010 18:26:15, metatech wrote :

> set F1=ctrl-x
> With grub 1.98, this works fine, but with grub trunk, this does not work.

I narrowed down the revision where the problem was introduced :
revision 2784 works fine, but revision 2794 does not work (revisions
in between have compilation errors).
I computed the diff between both revisions but it's so big that I
could not figure out why it changed.

Hope this helps.

metatech

