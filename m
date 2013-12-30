Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxcC0-0007eg-OZ
	for mharc-grub-devel@gnu.org; Mon, 30 Dec 2013 07:43:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41297)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxcBt-0007du-Ku
	for grub-devel@gnu.org; Mon, 30 Dec 2013 07:43:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxcBm-0005MN-WE
	for grub-devel@gnu.org; Mon, 30 Dec 2013 07:43:29 -0500
Received: from mail-wi0-f171.google.com ([209.85.212.171]:45084)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxcBm-0005MD-Py
	for grub-devel@gnu.org; Mon, 30 Dec 2013 07:43:22 -0500
Received: by mail-wi0-f171.google.com with SMTP id bz8so16252349wib.16
	for <grub-devel@gnu.org>; Mon, 30 Dec 2013 04:43:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=43dBRJ2AoWI8PLvw9CZLwA+/0Id6gRIYsHi+ItqIkDc=;
	b=IS23pDV5g5zV1QsLrLqZfgX/E5m084MAJl5c20jpL7aGe1iA5OF85agzd7X0yR98AB
	aH37U+oSX2FB8Kj1yJcu0sGkvl4KVgA92cmPdIpFyPY5zkZiwBhNpzCNmEMYmPiZAtAm
	qYoBWuii1HRU6o6xfRpVWpzmy/oFn/nLp02k1riqG0jJ554vxTjK2iucHaadHGfzmDpA
	mICVjAIIlPsNfDG34hm5ce4ZkQyi4ARU0B0u0PFqGK1e8guHc3a5bCYd+z1xobaP2Q38
	sRVY0DlbZjF1yINDvUarNy+bxnQdz7s5Xsm4MO3ee8N+CyZOoA1jJKJZEeShEQTR0AK9
	s+Pw==
X-Gm-Message-State: ALoCoQkSi9dsafWuMtFN+9zfbYxPuwS8yzREoMb8a5JU682c6dQo2jMp24c0C3PXEKKOi5Dcx/iZ
X-Received: by 10.194.186.140 with SMTP id fk12mr2540087wjc.77.1388407401600; 
	Mon, 30 Dec 2013 04:43:21 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net. [46.235.226.95])
	by mx.google.com with ESMTPSA id hv3sm37102236wib.5.2013.12.30.04.43.20
	for <multiple recipients>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 30 Dec 2013 04:43:20 -0800 (PST)
Date: Mon, 30 Dec 2013 12:43:22 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: Re: aarch64: relocation 0x105 is not implemented yet.
Message-ID: <20131230124322.GE29433@bivouac.eciton.net>
References: <CAF7UmSxjGcM5EQ8emMAaoQ8f_Cb7Qrf51k5vkuQzAWS0Sj8qkg@mail.gmail.com>
	<1388294644.918.99.camel@opensuse.site>
	<CAF7UmSwUcPmAfjzunGQyt6gVkoM7yfVR5Vi3QVF_EfKTu_4i1g@mail.gmail.com>
	<CAF7UmSzi37e70uEt1c2b1Cnn9dO_MMcVaUNbjT7sgg-ZOhsyeA@mail.gmail.com>
	<CAF7UmSzB_Xz6KVQDf8+y3hExJjKmkW8VGu3ej0iqRUEsH76TZQ@mail.gmail.com>
	<1388325687.918.107.camel@opensuse.site>
	<CAF7UmSwS9ZnSGYXxcnTBg_EADGAhuY5zw7gS04xPVJCeXTbWWQ@mail.gmail.com>
	<1388343810.918.120.camel@opensuse.site>
	<20131230004008.GD29433@bivouac.eciton.net>
	<1388371508.918.122.camel@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1388371508.918.122.camel@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.171
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Mon, 30 Dec 2013 12:43:35 -0000

On Mon, Dec 30, 2013 at 06:45:08AM +0400, Andrey Borzenkov wrote:
> > Thanks, but lacking liblzma.so.5 and libdevmapper.so.1.03 - any chance
> > you could pass those across?
> 
> You can actually use your own user tools on any platform, but let's make
> it simple - here is standalone image:
> 
> https://dl.dropboxusercontent.com/u/25585681/grubaarch64.efi

Much appreciated.
I can successfully boot Linux on the ARMv8 Foundation model.

/
    Leif

