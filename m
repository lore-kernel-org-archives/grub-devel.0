Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vtkej-00024w-6s
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 15:57:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49938)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vtkec-0001xh-Es
	for grub-devel@gnu.org; Thu, 19 Dec 2013 15:57:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VtkeW-0000rI-7W
	for grub-devel@gnu.org; Thu, 19 Dec 2013 15:57:10 -0500
Received: from mail-qc0-f173.google.com ([209.85.216.173]:65217)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VtkeW-0000rE-4N
	for grub-devel@gnu.org; Thu, 19 Dec 2013 15:57:04 -0500
Received: by mail-qc0-f173.google.com with SMTP id m20so1477945qcx.32
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 12:57:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=xb7UDJ/OWWZWKgWXljyF5PH4e7WktgRTyU8zFH+0SwI=;
	b=C7Czd9h6d7BDlZhJ0GCq9fA3BoalFANWyjhDmetrnEujk36s2YkLdu1e+3V4V5mDg3
	fz0rziGHD+6UuJgyqOj+ECpwar7BWrSLHXqzTi2ETKrO5KMBCsO/KGJL35HOJcyk+xbu
	X5RfJMAflUFEsBO2UukwcveBuLh25hKUBOyBR1zz/lC5SkZfE81goMdZNBb0cIh2hhQn
	aZqNB9jLPNcc5hHdNIu32JY91UdEJr/oz3rQjpx7evbFZnwx7Z4AkzP1ae7vLTeJhjUc
	F8ajZMQpAziD9LiCxTGJEWLwqlC8IjthQbCsMXTuA3xShpPmaG5oWuFEEGmF2o2iBfW6
	jpvA==
X-Gm-Message-State: ALoCoQm5bKSLN+TAOh937FZyRob1F6EFnfGC/JZ7NMOLUgvs09Du8ViP7GDWoplbAKmu7HveeXSt
X-Received: by 10.224.32.133 with SMTP id c5mr7101537qad.54.1387486623568;
	Thu, 19 Dec 2013 12:57:03 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id z16sm11762227qab.3.2013.12.19.12.57.02
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Thu, 19 Dec 2013 12:57:02 -0800 (PST)
Date: Thu, 19 Dec 2013 21:57:21 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add arm64 UEFI Linux loader
Message-ID: <20131219205721.GF22356@rocoto.smurfnet.nu>
References: <20131216135551.GV22356@rocoto.smurfnet.nu>
	<20131216201301.24356028@opensuse.site>
	<20131216162403.GW22356@rocoto.smurfnet.nu>
	<52AF71FB.1080700@gmail.com>
	<20131218165439.GD22356@rocoto.smurfnet.nu>
	<52B1D9FA.209@gmail.com>
	<20131219185710.GE22356@rocoto.smurfnet.nu>
	<52B3439B.3000809@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52B3439B.3000809@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.216.173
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
X-List-Received-Date: Thu, 19 Dec 2013 20:57:16 -0000

On Thu, Dec 19, 2013 at 08:06:03PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> >> if grub_errno is set you shouldn't override it. And please use the same
> >> message verbatim (unexpected end of file): it decreases work for translators
> > 
> > Well, since I have already checked the file size before this, any
> > failure will be an i/o error - so I'll just goto fail instead.
> > 
> If the file is read from network it may change size between when you
> check it and when you read it.

Ah, ok.
Fixed and resubmitting now.

/
    Leif

