Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYZwn-0002HO-Hq
	for mharc-grub-devel@gnu.org; Wed, 24 Feb 2016 08:57:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57038)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aYZwl-0002Gi-He
	for grub-devel@gnu.org; Wed, 24 Feb 2016 08:57:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aYZwk-0007te-Jj
	for grub-devel@gnu.org; Wed, 24 Feb 2016 08:57:43 -0500
Received: from mail-wm0-x230.google.com ([2a00:1450:400c:c09::230]:38705)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aYZwk-0007tE-BX
	for grub-devel@gnu.org; Wed, 24 Feb 2016 08:57:42 -0500
Received: by mail-wm0-x230.google.com with SMTP id a4so30937005wme.1
	for <grub-devel@gnu.org>; Wed, 24 Feb 2016 05:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=zgbtfIdITEXe+IXKY+gM3tqbYH6p9EnI/dJNNy5vHg4=;
	b=Pss+DzAz8MXg7U5DT0LRJ5PwtJe4d6wA5DqBmwmIGQVTNRbTor811lXGYisSbAxxFG
	ToPRoX2dujb2OVnofErnUrzZQjz/tu99DWn5x1X0BQWHZPwabYdH+q59NFDkn1kyiw/u
	3Lg4sKx0lGMjkDCUkl2ryQTgdhWJdfOky7FNA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=zgbtfIdITEXe+IXKY+gM3tqbYH6p9EnI/dJNNy5vHg4=;
	b=nEGTC22qQVDxDiiZ1+9WhLLvU3nqVPbBHLE5U3be46RFPZU+yrdWo1F8j5M+U64XUs
	11/GJltGskRkf9mx5LidLkZ5FzX8u/9nszrJLtOJz8uR7sMT9z21t3gwzw+k6ndMgR8p
	UHTYZS37fT+2xKLLgSspaFriVPCcHUz/xTuA+mSzwCbB8AmNk3PVqVpEKh+e/xOaRVez
	tgDhWkNKbnLCtvu1v8gTFZcHgvMyoTah9kZHLpd/qsm5kE7CfD1fX+iIddr22uNeluTK
	F6YrG9X1gD3YCiza+b+uwjCAswmMclgfTd0uIMkVU39lqVAIaLO0OgbsYiRFe+4qN9DI
	oqcg==
X-Gm-Message-State: AG10YORueKEvgPRJcDf7gLaUVd6JJFWnMaCsL+2b7fTCXw+pUqrJqrTibVOQ8KUThSMmK9+m
X-Received: by 10.28.97.135 with SMTP id v129mr24810508wmb.90.1456322261534;
	Wed, 24 Feb 2016 05:57:41 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	k4sm31572016wmc.12.2016.02.24.05.57.40 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 24 Feb 2016 05:57:40 -0800 (PST)
Date: Wed, 24 Feb 2016 13:57:38 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/2] disk: Add support for device-specific malloc function
Message-ID: <20160224135738.GV1159@bivouac.eciton.net>
References: <1455898714-25127-1-git-send-email-leif.lindholm@linaro.org>
	<1455898714-25127-2-git-send-email-leif.lindholm@linaro.org>
	<56CABF64.7020003@gmail.com>
	<20160222140255.GO1159@bivouac.eciton.net>
	<56CB3DB9.4050102@gmail.com>
	<20160224115921.GU1159@bivouac.eciton.net>
	<CAA91j0XqTGQ1jGB7AhJ7GKyn2EumdzYR+-SBty+uF3wz+oCj8Q@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAA91j0XqTGQ1jGB7AhJ7GKyn2EumdzYR+-SBty+uF3wz+oCj8Q@mail.gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::230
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
X-List-Received-Date: Wed, 24 Feb 2016 13:57:44 -0000

On Wed, Feb 24, 2016 at 03:09:13PM +0300, Andrei Borzenkov wrote:
> >> Could you test attached patch with your alignment fixes on top. This
> >> implements my idea of using shared buffers. Seems to work in naive testing.
> >
> > Testing this with a grub-mkstandalone image, I get:
> >
> > kern/dl.c:556: flushing 0x10f1 bytes at 0x9ffb5ac20
> > kern/dl.c:649: module name: tar
> > kern/dl.c:650: init function: 0x9ffb5b220
> > kern/disk.c:217: Opening `memdisk'...
> > kern/fs.c:56: Detecting tarfs...
> >
> > And then spectacular crash in UEFI due to an EL2 translation fault.
> 
> To be sure - is it with my patch alone or with your patches? If some
> more patches are used - could you send exact diff to trunk to avoid
> misunderstanding?

Double checked with only your patch on top of
1b782e902e69516f82158203674d4951a40c82d4 (previously running with
_only_ my alignment fixup in efidisk.c). Same behaviour.

/
    Leif

