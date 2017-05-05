Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d6Yyb-0007rw-9M
	for mharc-grub-devel@gnu.org; Fri, 05 May 2017 04:52:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58246)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d6YyZ-0007qt-E6
	for grub-devel@gnu.org; Fri, 05 May 2017 04:52:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d6YyY-00018v-IA
	for grub-devel@gnu.org; Fri, 05 May 2017 04:52:35 -0400
Received: from mail-it0-x230.google.com ([2607:f8b0:4001:c0b::230]:36574)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1d6YyY-00018M-Ca
	for grub-devel@gnu.org; Fri, 05 May 2017 04:52:34 -0400
Received: by mail-it0-x230.google.com with SMTP id o5so17655351ith.1
	for <grub-devel@gnu.org>; Fri, 05 May 2017 01:52:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=efBdgEiK+fv0kECThP4BotkmY0iGu/BEw9CB1iVrxi8=;
	b=YYq7AOkNejJfWb2wdc2RRF6MDurX6b9qchseXa0wxNuZEvnt7wKATfcSiPlkxDlfXI
	sXcUWwWYD/rYQC1X7pV8EtJ68cHBZhLYfGXPRRz+sByhbJNcYQWu8f9dhK7yO2uylgWS
	+H+UG+vW6QVTFoFOBRtv34CWtyHlAFFCNNMj0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=efBdgEiK+fv0kECThP4BotkmY0iGu/BEw9CB1iVrxi8=;
	b=hJCwfhdhKueYzXGBFnqhMktC9q0NG5lp2Ur9Oq3Y3/qGQPJpKHeFsyYlH/lu/IY+oT
	xYgVmDs0q4Rq+NFxwH42X22aL4GwmhUMxlk2Crqpl+T5doCtJGGPsexWaQjMcxGfHmP1
	zWcDmGTEWhHroGCFEUt/otTpiT7rYAnSz0pCsiyUpldI+TwDSQ9auB3yhwaPIiYw1uOt
	d9o/qzrt1KVqOhKqTaA1AfL9YBhrGaS5obVcmLe4r+UyO273bLSUVXFbBBxTo7VKjCH9
	5jnFHyg58B9KTo2YigK8HjJFHZw7NYan67XAL7hy72nbDdJKM0kFe6v79DjPXSv/OLgW
	Yxag==
X-Gm-Message-State: AN3rC/4+iA5jv9MU0x3Y1s/rWLh1ikaysYzn4L3w6lT4mjOqqBs3JirF
	hvDrcf7Q3lYIk8299yrNRFZmmHR+WTj9
X-Received: by 10.36.60.132 with SMTP id m126mr7217047ita.113.1493974352012;
	Fri, 05 May 2017 01:52:32 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.142.137 with HTTP; Fri, 5 May 2017 01:52:31 -0700 (PDT)
In-Reply-To: <20170504160050.GA9401@router-fw-old.local.net-space.pl>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170504160050.GA9401@router-fw-old.local.net-space.pl>
From: Fu Wei <fu.wei@linaro.org>
Date: Fri, 5 May 2017 16:52:31 +0800
Message-ID: <CADyBb7ssE0e0SWY+40C5+kqk81LixUEXyq9oJYdW5ekCG8EBXw@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] arm64, xen: add xen_boot support into grup-mkconfig
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, arvidjaar@gmail.com, 
	Vladimir Serbinenko <phcoder@gmail.com>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>, 
	Ian Campbell <Ian.Campbell@citrix.com>,
	Julien Grall <julien.grall@arm.com>, 
	xen-devel@lists.xensource.com, Jon Masters <jcm@redhat.com>, 
	Leif Lindholm <leif.lindholm@linaro.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 05 May 2017 08:52:36 -0000

Hi Daniel,

On 5 May 2017 at 00:00, Daniel Kiper <dkiper@net-space.pl> wrote:
> Hey,
>
> On Tue, May 02, 2017 at 03:06:24PM +0800, fu.wei@linaro.org wrote:
>> From: Fu Wei <fu.wei@linaro.org>
>>
>> This patchset add xen_boot support into grup-mkconfig for
>> generating xen boot entrances automatically
>>
>> Also update the docs/grub.texi for new xen_boot commands.
>
> Slowly recovering after long weekend in Poland.
> I will take a look at this probably next week.

OK, thanks, sorry for delay, I should post it long time ago.
Looking forward to your feedback!

>
> Daniel



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat

