Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YzPjA-0005wX-Jp
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2015 09:26:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54861)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YzPj7-0005uk-Da
	for grub-devel@gnu.org; Mon, 01 Jun 2015 09:26:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YzPj2-0008Sq-AT
	for grub-devel@gnu.org; Mon, 01 Jun 2015 09:26:00 -0400
Received: from mail-wi0-f176.google.com ([209.85.212.176]:38694)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YzPj2-0008SP-43
	for grub-devel@gnu.org; Mon, 01 Jun 2015 09:25:56 -0400
Received: by wizo1 with SMTP id o1so104985393wiz.1
	for <grub-devel@gnu.org>; Mon, 01 Jun 2015 06:25:54 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=9BovKfK1by9uQCzSAQY64j/pxpWbnVBUuZB4Xc5qi+g=;
	b=eCOgSiQdVJAvZ+NSuehMcBkvszDWoP678ktiW7rbTjq3cqqlNjBfVc0TsajbRLL8yh
	8l3LLi0/s2anVq0iKOi4pgmUZKylTNg7z8v9f10kTJ9UpSlzKJYqzEjRShHWCMkqUxAY
	R3dTRCe0TXPOCu0JnXpN3GeXt9VKgPCkI4KkrfjhLgTE/6Y4YLjYc+gYznvwPHk04cVI
	3Q0yd8CfFPHQvCkBTuUmdlTG03JOevXj64lyudy9E6KPMA8oPYj/W6ZxMLabNZf5FdiF
	NQ3b11CPq5zNJPDN4LtnXrLVUuTji9J7r7GXTwD7GOxgpBzjr9lDYPHNrYOkmigr0FpL
	nzrg==
X-Gm-Message-State: ALoCoQmopjhqmP3VaHc+gqSqAz3hw3gFdcTM+GCQbAJYOqhrtv0HgVgN8Q2So3LU3LYkMjeQXBcg
X-Received: by 10.194.22.131 with SMTP id d3mr30545700wjf.111.1433165154887;
	Mon, 01 Jun 2015 06:25:54 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by mx.google.com with ESMTPSA id
	vy5sm21921510wjc.33.2015.06.01.06.25.53
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 01 Jun 2015 06:25:54 -0700 (PDT)
Date: Mon, 1 Jun 2015 14:25:50 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] arm64/setjmp: Add missing license macro
Message-ID: <20150601132550.GG8790@bivouac.eciton.net>
References: <1432225728-14020-1-git-send-email-dann.frazier@canonical.com>
	<20150530090000.458bb546@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20150530090000.458bb546@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.176
Cc: dann frazier <dann.frazier@canonical.com>, grub-devel@gnu.org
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
X-List-Received-Date: Mon, 01 Jun 2015 13:26:02 -0000

On Sat, May 30, 2015 at 09:00:00AM +0300, Andrei Borzenkov wrote:
> Leif, any comments? You are the author of it, was GRUB_MOD_LICENSE
> omission intentional or by accident?

Apologies - entirely accidental.

Can I push Dann's fix?

> В Thu, 21 May 2015 10:28:48 -0600
> dann frazier <dann.frazier@canonical.com> пишет:
> 
> > Including the setjmp module in an arm64-efi image will cause it to
> > immediately exit with an "incompatible license" error.
> > 
> > The source file includes a GPLv3+ boilerplate, so fix this by declaring a
> > GPLv3+ license using the GRUB_MOD_LICENSE macro.
> > 
> > Signed-off-by: dann frazier <dann.frazier@canonical.com>
> > ---
> >  grub-core/lib/arm64/setjmp.S | 2 ++
> >  1 file changed, 2 insertions(+)
> > 
> > diff --git a/grub-core/lib/arm64/setjmp.S b/grub-core/lib/arm64/setjmp.S
> > index adaafe4..eabfd99 100644
> > --- a/grub-core/lib/arm64/setjmp.S
> > +++ b/grub-core/lib/arm64/setjmp.S
> > @@ -17,8 +17,10 @@
> >   */
> >  
> >  #include <grub/symbol.h>
> > +#include <grub/dl.h>
> >  
> >  	.file	"setjmp.S"
> > +GRUB_MOD_LICENSE "GPLv3+"
> >  	.text
> >  
> >  /*
> 

