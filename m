Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mm9yE-00079a-VH
	for mharc-grub-devel@gnu.org; Fri, 11 Sep 2009 13:31:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mm9yC-00077X-Kw
	for grub-devel@gnu.org; Fri, 11 Sep 2009 13:31:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mm9y7-00071u-VT
	for grub-devel@gnu.org; Fri, 11 Sep 2009 13:31:36 -0400
Received: from [199.232.76.173] (port=42773 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mm9y7-00071X-FV
	for grub-devel@gnu.org; Fri, 11 Sep 2009 13:31:31 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:42559)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1Mm9y6-0005oc-PV
	for grub-devel@gnu.org; Fri, 11 Sep 2009 13:31:31 -0400
Received: by bwz20 with SMTP id 20so979094bwz.42
	for <grub-devel@gnu.org>; Fri, 11 Sep 2009 10:31:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:cc:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=0gYPVBIFNjODXUAZZJNrGD2v1z167r+d8RozyTe9IGc=;
	b=sBjxInyjdNWpRKrFTiuezSbR9RBl27RTXKIv+BP/VGkDkXeWjI02fSyO0FfZpK5oyW
	o/bVRVN+348Rhrhin3G7ivAAF7DL4H3BrLWeL6jCeAzopk3y3AHitnMMb9/CYRqrVYMk
	OI2pMME0VG3jCKESi3j3ZsDZu02rHS4vfM5mY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:cc:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=TpNMEYKSvL1+/eA3abFIcmGDWU+VKMWMjMddXn3ljnCjJHE4X8Ix5UBb3Cjpzu/atE
	1VJjMIFc82ZvyRAArq691jZETCEVWqEpUdsh7RZCTt6PWuzPG0TAWUX5BM7Yci+DJmIU
	9fprMgtww/UmquZZE/eAOVDJ5CpTtTPkJIrfo=
Received: by 10.86.226.32 with SMTP id y32mr2500344fgg.77.1252690289577;
	Fri, 11 Sep 2009 10:31:29 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.40.207])
	by mx.google.com with ESMTPS id d4sm176659fga.10.2009.09.11.10.31.26
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 11 Sep 2009 10:31:28 -0700 (PDT)
Date: Fri, 11 Sep 2009 22:55:27 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090911225529.3f63dbb5@shiva.selfip.org>
In-Reply-To: <1252689785.2881.12.camel@fz.local>
References: <20090911223030.117bc32c@shiva.selfip.org>
	<1252689785.2881.12.camel@fz.local>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.16.6; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: fzielcke@z-51.de
Subject: Re: grub 1.97 in debian ?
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
X-List-Received-Date: Fri, 11 Sep 2009 17:31:37 -0000

On Fri, 11 Sep 2009 19:23:05 +0200
Felix Zielcke <fzielcke@z-51.de> wrote:

> Am Freitag, den 11.09.2009, 22:30 +0530 schrieb J. Bakshi:
> > Hello list,
> > 
> > When gurub 1.97 likely be appeared in debian testing ( squeeze)
> > branch ?
> > 
> > thanks
> > 
> 
> Totally wrong list to ask this.
> But to answer your question:
> http://packages.qa.debian.org/g/grub2.html
> There you can always look up what the status is of the testing
> migration.
> Currently it's blocked due to a serious regression, which is already
> in squeeze version but did only came up now.
> 

Thanks for your answer.


