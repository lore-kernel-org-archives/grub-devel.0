Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WrKhT-0005tb-TE
	for mharc-grub-devel@gnu.org; Mon, 02 Jun 2014 01:22:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51220)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrKhN-0005tT-5v
	for grub-devel@gnu.org; Mon, 02 Jun 2014 01:22:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrKhI-00068x-4w
	for grub-devel@gnu.org; Mon, 02 Jun 2014 01:22:17 -0400
Received: from mail-la0-x230.google.com ([2a00:1450:4010:c03::230]:39738)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WrKhH-00068n-TV
	for grub-devel@gnu.org; Mon, 02 Jun 2014 01:22:12 -0400
Received: by mail-la0-f48.google.com with SMTP id mc6so2264806lab.35
	for <grub-devel@gnu.org>; Sun, 01 Jun 2014 22:22:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=h5DnC84HqEGxsObe1vJziOJrprmx/stGCVBotx8vdU4=;
	b=mx/xS8E31aCwVLIX26y7F/sNd6sKnEa1lHcrE/3HeujmKJC5aV/0K4zC9EXr1G5lBG
	nkDlhC1+hACupkwpoo+aYh+5YtBFAPONLVaMk/j89TtgTAFovLZl+nnbGp6tIHf/XlXG
	lxgStGLPhVgZyqoki4C9HpuQC6Tl6mxN9dFz6bPy4tDb4Y7QBoM/n6edi1S3CoWHJU/u
	pTE4Ew4OJclxFMPqiJm58YMb291oRfyArOA6v59UG6sOkMfg1+wewMdt8x44u+nLOncp
	p9mZJA4v9O4uTT+TEkD6w35atvgpk6HRChS3ga56HoRFYJ489Xbkz6WKw/0bX01wrmED
	8ABQ==
X-Received: by 10.112.146.234 with SMTP id tf10mr24638072lbb.1.1401686530714; 
	Sun, 01 Jun 2014 22:22:10 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id
	mv10sm11810753lbb.0.2014.06.01.22.22.09 for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 01 Jun 2014 22:22:10 -0700 (PDT)
Date: Mon, 2 Jun 2014 09:22:09 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Improper handling of --disk-module argument in grub-install
Message-ID: <20140602092209.74fa73a5@opensuse.site>
In-Reply-To: <20140518081856.412611ed@crass-Ideapad-Z570>
References: <20140518081856.412611ed@crass-Ideapad-Z570>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::230
Cc: development@efficientek.com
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
X-List-Received-Date: Mon, 02 Jun 2014 05:22:22 -0000

В Sun, 18 May 2014 08:18:56 -0500
Glenn Washburn <development@efficientek.com> пишет:

> Currently when using --disk-module=xxx, grub-install will fail with a
> message about disk-module not being a valid option.
> 
> To fix this, OPTION_MODULE should be removed from the option enum and
> the remaining references to OPTION_MODULE (only one) should be renamed
> to OPTION_DISK_MODULE.
> 

Please send a patch against current GIT master.

