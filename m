Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1asvwE-0003Fu-UM
	for mharc-grub-devel@gnu.org; Wed, 20 Apr 2016 13:29:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59008)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1asvwC-0003BE-Gj
	for grub-devel@gnu.org; Wed, 20 Apr 2016 13:29:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1asvwB-00025r-JB
	for grub-devel@gnu.org; Wed, 20 Apr 2016 13:29:16 -0400
Received: from mail-ig0-x22e.google.com ([2607:f8b0:4001:c05::22e]:37037)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1asvwB-00025C-Bq
	for grub-devel@gnu.org; Wed, 20 Apr 2016 13:29:15 -0400
Received: by mail-ig0-x22e.google.com with SMTP id g8so56069310igr.0
	for <grub-devel@gnu.org>; Wed, 20 Apr 2016 10:29:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=WmTNQxksg0kwk4nDbb7rG/dCCpg/1o5uIkNuzwG5TmA=;
	b=CY4i/nhdYmr+i+XbEpZwILidfjVe6jxCarlFvOJ8VPcXgprGWv7+5TpMpKs4yx7E5A
	0IFjU2UFtl/Y9nB8lYjeMXqzVqyRs0SSGBeQ+S2wMk0gckcQg5pGSjMcvMgYB0GMEuFS
	TgNg0vZxfaAmuRcAjc7tl5qjVNl4w+i7vn7J5lE81DZwMkD3Rxn8bzax71fimtE5HJFd
	pQ4WQR0vyP5ExG9qYYPenNu1TmmdZoleGXiaEGZbe9yuUa/OcV70PuVjSZQ3fMT6bA1D
	2hGdgud2tnEfC0NvCdJ59yEXzULW+KW1L1vfBFsHqW1gpJzGuCq/QfByvs/4DCd7hBDJ
	Ryrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=WmTNQxksg0kwk4nDbb7rG/dCCpg/1o5uIkNuzwG5TmA=;
	b=QyUQ1jeV/2yMH5t9xCieXMv0mYH43NLrdhTCnnySKVQqyK0z+o4nQJ/B0bmskd8y4a
	mf2R9kV+fhLn1P7DEKcbcoNWjKH+Nbm893s9Jmog6nyB2C4oKAkwHRILg3gWswBCwYoZ
	1TvioUchg6fhpUDX0oJcs3MAf5BD5w41j0muz9rd1yi4VvLRCESPg7z3y1CaUk6/YWHV
	prnypGiQoJOVi5hTkFwkb7g2A30+ZD3wHOCHfjJuWz/nrHMc41ebjTf0e0nT46uaXk0Z
	IqAWToOVawK/N1rYvSml8g2aX2fAfDip4o94RQ0MsHPhohimAOOqO/5DuOze4l4no3oX
	u4dQ==
X-Gm-Message-State: AOPr4FXC1UUAE8j05vnfR4Ji5K87afJ8oxe2KcZBHVk4ENQgc1pi/7t6sv+wNGNzXHq4/UcRYgXcLkiL2G5yjQ==
MIME-Version: 1.0
X-Received: by 10.50.13.74 with SMTP id f10mr5079950igc.55.1461173354550; Wed,
	20 Apr 2016 10:29:14 -0700 (PDT)
Received: by 10.107.6.145 with HTTP; Wed, 20 Apr 2016 10:29:14 -0700 (PDT)
In-Reply-To: <CAEaD8JNApcht7DHK8uCkrtj0Nrh4CRuRivBV7Y_sypQ-smpDTA@mail.gmail.com>
References: <CAA91j0VciCf-59GJAxohMvyzi4zudPuMSZi2dFkE3xOK27=80g@mail.gmail.com>
	<CAEaD8JNApcht7DHK8uCkrtj0Nrh4CRuRivBV7Y_sypQ-smpDTA@mail.gmail.com>
Date: Wed, 20 Apr 2016 21:29:14 +0400
Message-ID: <CAA91j0Upfy50RdCB9=8jmKw-Bou6Wf5u+1ELwwtHWzdj2Ee4Yw@mail.gmail.com>
Subject: Re: error: relocation 0x2 is not module-local on OS X 10.7 using
	native compiler
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::22e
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
X-List-Received-Date: Wed, 20 Apr 2016 17:29:17 -0000

On Wed, Apr 20, 2016 at 1:53 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> What is the target platform? What is the result of mcmodel=large check?
>

x86_64-efi and yes, check fails.

conftest.c:1: error: code model 'large' not supported in the 64 bit mode

I do not know if this is specific to Apple; but in this version Xcode
compiler is based on gcc 4.2:

i686-apple-darwin11-llvm-gcc-4.2 (GCC) 4.2.1 (Based on Apple Inc.
build 5658) (LLVM build 2336.11.00)

and the first version where large model is documented as working for
x86 is gcc 4.3. Our INSTALL says minimal requirement is gcc 4.1.

Note that run-time check did not necessary prevent module loading -
only if modules were more than 2GB apart.

So basically we need to either bump gcc version requirement, or relax
verifier check.

