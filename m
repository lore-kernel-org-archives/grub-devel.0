Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPVs2-00085o-Gp
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2013 06:33:46 -0400
Received: from eggs.gnu.org ([208.118.235.92]:49838)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPVrx-00084q-Fe
	for grub-devel@gnu.org; Tue, 09 Apr 2013 06:33:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPVru-0001YK-TO
	for grub-devel@gnu.org; Tue, 09 Apr 2013 06:33:41 -0400
Received: from mail-ee0-f53.google.com ([74.125.83.53]:54578)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPVru-0001Y5-OD
	for grub-devel@gnu.org; Tue, 09 Apr 2013 06:33:38 -0400
Received: by mail-ee0-f53.google.com with SMTP id c13so2724412eek.26
	for <grub-devel@gnu.org>; Tue, 09 Apr 2013 03:33:38 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent
	:x-gm-message-state;
	bh=bJPi3MCQGwvmIg/aPA/qjtjxsehj+Vi26qVGWIw5tjc=;
	b=X4PD4yA/52UgDjcf6oGS2nPzsxNmeHmObXqqg5hHgcdBE3wYXkmJYTvEDRUjnokBuo
	Ybxh5Ad3gtUBRhlSXpXkZLLNGnRz5bjwIfkjysDip8zOuz7gLdxSUEn/+E2mWbY0FRhy
	6eiWmAw0AXpuIk+IQzSPZN+YIlfmw6S7By0ce9JGTk8Rs+2A2avDo7xrH7l68m0cSPh6
	SYawkC+yjofm7MFimu6GFkEHtEENMx+5HiUsKKHsb87ay2zn4RUX1oJbfoT7owXZ5DVs
	fNo7Ty78Jd2hhZ+JLbVzpFwq9BpLmigS64RkXLHTBXkuWL9CO8Y8sXrmcLe9ldDt+DzU
	LfrA==
X-Received: by 10.15.61.8 with SMTP id h8mr58255378eex.33.1365503617887;
	Tue, 09 Apr 2013 03:33:37 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id bj2sm12367608eeb.1.2013.04.09.03.33.35
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Tue, 09 Apr 2013 03:33:36 -0700 (PDT)
Date: Tue, 9 Apr 2013 10:34:07 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/7] Initial support for ARMv7 architecture
Message-ID: <20130409103407.GV23069@rocoto.smurfnet.nu>
References: <CAF7UmSxf2JAP9tGmCrbxii6953nXjGFswie=ybUUbUO1N+fN=A@mail.gmail.com>
	<51635278.5040700@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <51635278.5040700@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQmo+hrMRsUtG3vH4Uvvhq5KSvKY1W3Cn5LEZzOLwQeC5nXGmSfdLbScioG47IAzaGSH6mZt
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.53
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
X-List-Received-Date: Tue, 09 Apr 2013 10:33:44 -0000

On Tue, Apr 09, 2013 at 01:27:52AM +0200, Vladimir '??-coder/phcoder' Serbinenko wrote:
> On 24.03.2013 18:01, Leif Lindholm wrote:
> >  
> > +  arm = grub-core/kern/arm/dl.c;
> > +
> 
> Missed this one. It's wrong. All tools are exactly the same on all
> platforms. The only thing that varies is tool availability but if the
> tool is available on too platforms it has to do exactly the same thing.

Yes, sorry, will fix in next rev.

/
    Leif

