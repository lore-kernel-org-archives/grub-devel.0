Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1as6BY-0004ek-He
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 06:13:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52971)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1as6BV-0004bZ-JT
	for grub-devel@gnu.org; Mon, 18 Apr 2016 06:13:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1as6BS-0003XQ-DV
	for grub-devel@gnu.org; Mon, 18 Apr 2016 06:13:37 -0400
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:38234)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <pete@akeo.ie>)
	id 1as6BS-0003XK-1z
	for grub-devel@gnu.org; Mon, 18 Apr 2016 06:13:34 -0400
Received: by mail-wm0-x231.google.com with SMTP id u206so116276921wme.1
	for <grub-devel@gnu.org>; Mon, 18 Apr 2016 03:13:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=subject:references:from:to:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=ckf+91A0DHJLaNZB1dYnVNiubeU8ntSvXWSUT8u17HU=;
	b=yuRmPOAEpLNe7IBn2dRYxbuQmDL/C76mqxtUlH310WaLhYA64mm5HZ8EwYHIYQPxkM
	MLifI7qLVeXUdUPNVlDSNI0s456ZgE4unT4x0b2hGFlsyw7ek6e8my+9aUyABZuEYs8Y
	BIJ3hYkFH5NmeHfu8jStzf3TjWdPV6JzeajRYYZIZ03N9EVDnhdZLFBVZpMgSF1qd0L7
	3Hr0YeptF6aFTc6tGiChmlu0/CV5vVINHOkAiiYJggwIurAQsg4O+snwfu2MuUh42713
	5PFjjjuWlRo3Nm5G4heNsfcl66JLanRR04K0rrTZyO7acYL9S4I49+hBSzuGF8FL4nmn
	xFQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:references:from:to:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=ckf+91A0DHJLaNZB1dYnVNiubeU8ntSvXWSUT8u17HU=;
	b=k9Sbn1C8eouUr66SKoKrm0Al8bw+znq8WLJL2cbbPr2RSkgOkrIL2kuNoQ0WDIynDb
	sUiPRst80dkXFfBKIfzXH4c0vgJgokMQGvHEF69ah/WXPg88obZQdLw6nZI7S21JXAxv
	jxWsjlPToK+FFDRQzgLcoMRV63lyHLbTE3Q7PpFDaK+uKVPwXZnb4dDYQY/H2Au5DDl6
	yO5O1oV08zajxT+eMCAtfBwVr+12Ux4Jh2GfZtEepIoF+yyGQN866HgXBClfEiz6zQdU
	sEnJ8XMjNrgkctxyaH5FiabZPqh7/RODBrNW9ivwbNJrtrTbzZQL+Ss7B4bFrzAft/NK
	whyA==
X-Gm-Message-State: AOPr4FUTHcCNK1Tau6iFQJfHpaSZtwtGNoyxbS0AIdOxXRBD99YBc22Nck+peTCeahPQuQ==
X-Received: by 10.28.172.132 with SMTP id v126mr18229121wme.28.1460974412638; 
	Mon, 18 Apr 2016 03:13:32 -0700 (PDT)
Received: from [192.168.0.10] (gge44-1-78-198-200-53.fbx.proxad.net.
	[78.198.200.53]) by smtp.googlemail.com with ESMTPSA id
	jq1sm1917182wjc.28.2016.04.18.03.13.31 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 18 Apr 2016 03:13:31 -0700 (PDT)
Subject: Re: [PATCH] fs: remove implicit compiler calls to memset/memcpy
References: <570A5AB8.7040901@akeo.ie>
	<CAEaD8JNm61wut+sFkc104FP0pj-Y8FVa_dzpjEgGbRikxZ6vZw@mail.gmail.com>
	<570A7632.1060209@akeo.ie>
	<CAEaD8JO2Yp3RTfNjjqReiHoi=eWxMzWG7qg9=7yBa+Ts0RtTJQ@mail.gmail.com>
From: Pete Batard <pete@akeo.ie>
To: grub-devel@gnu.org
Message-ID: <5714B34A.6050501@akeo.ie>
Date: Mon, 18 Apr 2016 12:13:30 +0200
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:38.0) Gecko/20100101
	Thunderbird/38.7.2
MIME-Version: 1.0
In-Reply-To: <CAEaD8JO2Yp3RTfNjjqReiHoi=eWxMzWG7qg9=7yBa+Ts0RtTJQ@mail.gmail.com>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Mon, 18 Apr 2016 10:13:39 -0000

On 2016.04.18 07:50, Vladimir 'phcoder' Serbinenko wrote:
> You can use asm to get around msvc limitations. Sth like
>
> .global memcpy
> memcpy:
>        jmp grub_memcpy

Yes I'm well aware I could try to create my own library (or equivalent) 
that redefines memcpy/memset, using some workaround to avoid the MSVC 
compiler error (if needed, I could create a compatible aliasing lib with 
gcc). But that's something I'd prefer to avoid because it's never that 
simple in the MSVC world, and I'm also compiling for multiple archs (x86 
and ARM, possibly more in the future), which makes assembly workarounds 
an annoyance. Besides, I already have to patch the GRUB source anyway, 
with some MSVC specific quirks (some of which I doubt you guys would 
like [1]), so adding some more to my current patch series to remove the 
implicits is not exactly a big deal. But of course, I sure wouldn't mind 
minimizing the amount of code I need to patch to use GRUB in my scope, 
which is the whole point of this submission.

> Where implicit memcpy is inserted is pretty much unpredictable

You're missing the purpose of my request. I'm not asking the GRUB 
project to do anything about predicting where memset/memcpy are going 
inserted, or even attempt to be preemptive about that in the future. I'm 
simply asking it to address the ones that were isolated with 100% 
accuracy (compiler flag to generate assembly with source + grep on said 
assembly) from using the current GRUB source in the specific context 
that I have.
There's no "predictive" component in what I am requesting here, not even 
an implied one.

So, in case that is the crux of the issue, should this patch be 
integrated, I am not asking any GRUB contributor to try to keep 
conscious of or try to identify potential implicits as they go about 
modifying fs or any other parts of the code. It is in fact of little 
consequence if someone comes in and breaks the applied implicits removal 
the day after it is applied, as I am using GRUB as a git submodule, 
therefore it'll remain tied to the specific git rev where it isn't 
broken. And if I try to update the submodule, and identify breakage, I 
will of course submit a new patch to this list as needed.

> and we're
> not going to maintain memcpy-free environment because of this

Again, this is not what I am asking. This is a simple "you scratch my 
back, I'll scratch yours" request, that, in a way, is pretty much akin 
to asking the GRUB project to add extra parenthesis in _very specific_ 
parts of source, to make it more palatable when these specific parts are 
used with compilers that are not officially supported by the project, 
and as a one-off thing (i.e. without asking for anyone to be tasked to 
maintaining that new parenthesis layout going forward).

If you want to say: "Well, we don't official support MSVC, so we're not 
going to pick a patch that is essentially aimed at improving MSVC 
support, especially if only applies to a limited set of sources", that's 
fine with me.
But please don't try to imply that the patch has a much larger scope 
than it actually does, as your justification for rejection, or that it 
is going to require any extra work/maintainance from GRUB contributors 
once applied.

Regards,

/Pete

[1] 
https://github.com/pbatard/efifs/blob/master/0001-GRUB-fixes-for-MSVC-compilation-part-1.patch#L366-L410

