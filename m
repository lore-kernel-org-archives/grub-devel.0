Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtTPK-0003YV-Tm
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 18:46:23 -0400
Received: from [140.186.70.92] (port=50551 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtTPF-0003Vg-Dr
	for grub-devel@gnu.org; Wed, 08 Sep 2010 18:46:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <teresaejunior@gmail.com>) id 1OtTPD-00013E-HN
	for grub-devel@gnu.org; Wed, 08 Sep 2010 18:46:17 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:59138)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <teresaejunior@gmail.com>) id 1OtTPD-000133-EF
	for grub-devel@gnu.org; Wed, 08 Sep 2010 18:46:15 -0400
Received: by gyf3 with SMTP id 3so471168gyf.0
	for <grub-devel@gnu.org>; Wed, 08 Sep 2010 15:46:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=OA3gWdXrfr+QMn9iLegRUdjGpVVzQVPSK8XiSKjXb8g=;
	b=M1U24t1A1oI5Sm+3NcnooqUBLJwjJTzK3ELOsJ6YZZOTWnDA/H9THRrSCYeytyEP3/
	TS98ACZcnbi+IHEKFWlrMdhub+bIF5VuHt/da07fuzn9A47vLioqXf13lnHeIsxZGR3k
	ApU7LatrJ3zSlayNvcVYKpJqRacwRFujmnv1I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=V4WlPVrXxIjqayTugbG3h2FL/jYOfWc3kTvnY+6oZJAlNuvdbZE/iINVqsQIY7fma5
	V57eqhBrHnI5C57+oT+ST10vqcq8zhnDQp3ZB1bdJEvmMX56QqQ6IIw8If6v8bSvzFMM
	B9etqq1152R6W8I03cPOFPhat25Fq2oDG6cMo=
Received: by 10.151.135.12 with SMTP id m12mr82487ybn.174.1283985974568;
	Wed, 08 Sep 2010 15:46:14 -0700 (PDT)
Received: from localhost ([187.47.157.20])
	by mx.google.com with ESMTPS id 36sm6780858ybr.8.2010.09.08.15.46.11
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 08 Sep 2010 15:46:14 -0700 (PDT)
Date: Wed, 8 Sep 2010 19:46:31 -0300
From: Teresa e Junior <teresaejunior@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20100908194631.2a34ef7d@gmail.com>
In-Reply-To: <AANLkTikm-UK0hY6EwFbqqc254P4vZgQTLKzch1inJegB@mail.gmail.com>
References: <20100907234220.54cf8040@gmail.com>
	<AANLkTikm-UK0hY6EwFbqqc254P4vZgQTLKzch1inJegB@mail.gmail.com>
X-Mailer: Claws Mail 3.7.6 (GTK+ 2.20.1; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: LiveCD bootloader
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
X-List-Received-Date: Wed, 08 Sep 2010 22:46:20 -0000

On Wed, 8 Sep 2010 10:36:35 +0200
Robert Millan <rmh@gnu.org> wrote:

> 2010/9/8, Teresa e Junior <teresaejunior@gmail.com>:
> > But due to some features I need (not the eyecandy), I noticed the CD
> > only boots without gfx support (which is the most important for me).
> 
> You need to write a grub.cfg for that.  Check this one as an example
> and adjust to your liking:
> 
> http://svn.debian.org/viewsvn/d-i/trunk/installer/build/boot/kfreebsd/grub-kfreebsd-cdrom.cfg?revision=64460&view=markup
> 

Thanks, from it I can see some mistakes I committed!

