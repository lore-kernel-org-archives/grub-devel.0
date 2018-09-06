Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxsEM-0000Uc-C7
	for mharc-grub-devel@gnu.org; Thu, 06 Sep 2018 07:13:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54056)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dpsmith.dev@gmail.com>) id 1fxsEI-0000SV-31
	for grub-devel@gnu.org; Thu, 06 Sep 2018 07:13:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dpsmith.dev@gmail.com>) id 1fxsEE-0003Xv-Dl
	for grub-devel@gnu.org; Thu, 06 Sep 2018 07:13:40 -0400
Received: from mail-ua1-x941.google.com ([2607:f8b0:4864:20::941]:41264)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <dpsmith.dev@gmail.com>)
	id 1fxsEE-0003TH-56
	for grub-devel@gnu.org; Thu, 06 Sep 2018 07:13:38 -0400
Received: by mail-ua1-x941.google.com with SMTP id h1-v6so8368722uao.8
	for <grub-devel@gnu.org>; Thu, 06 Sep 2018 04:13:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=yLI9Xit6+Jv8/cjp3Ar2Jab7adwD1t9kbJpzGzUHr4Y=;
	b=cIKAtNmEiVis9moehDNo4xLrVYpayxaKHLW6gKWX6ZDCfHc0f87FH631U0Xe1m8QgT
	pLF8G0xpRwXChqisaBcypdziqZJiWhhyXsSom6OnPm6F9L1zLZJZT0Xt3zm9So4ekWf0
	M8PI8ZEbGun6yeNakoAuhjQDBY9PUvA0rx5vEmFejA1Ahk3OniZAcUlI1xUHK1U1l3vv
	21L1w9xkZpS96XQ6palzd5zmoplkhqfIbRpHCji6914/R7a6u+QLPyfnWI7U6b2Iy6T0
	e/5KvSLWXUG46pccmr3VbhteBCAGFmf/QeZ+vvPxUTLrYC62s5C5ouGTM7rV6I7TSIY+
	BQ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=yLI9Xit6+Jv8/cjp3Ar2Jab7adwD1t9kbJpzGzUHr4Y=;
	b=S1GJX8lsCF8VS9YetgTwdKmEhZhzcr2xE3ZHFSfIw9oOwxFz17MkqcmLPNWBpl/hPZ
	hkifSgUR6IvJm1QvXydKwZXAdh8vSwKN2qsZnVhQ36wyC5YVbnaXUQLjbsywxdzxKH/w
	rbWcliW2KDLlzIsWGKqvkV5VX/hWT6Fj3F9wN69Jovqzx45MPpuqYxDg+aasJwjmSRtz
	kVzrLoofMIf5261xCnxgJ2nmCYNNdRd/c9xTtL4k6CtHqB7R+F4vwrdM1CcZMJfJwcyk
	t6rP7KASej9MZ1+ULHaPc0mmTKKkYIQMZst3t3bqtXVXwOEYVvZRi5aJlajRtOYUQX96
	7CWQ==
X-Gm-Message-State: APzg51D1KsBkLcmBpIZiocdYzK1hv0XYOoNpleZ7AE1lncT5SlQmTwiN
	632nNF23G4wEAIzxiw5CWrT+0cYblFE4cnCCq/v1WazF
X-Google-Smtp-Source: ANB0Vdb0Ezi+QwWQhCcSA5vn4YX8oFcemMNGlM3dE2yU6QJq1kFVXk/wTtEsTEqJ3tJksaJkbxNZ0Ry2WwBkl3vKu7E=
X-Received: by 2002:ab0:30a8:: with SMTP id b8-v6mr746769uam.169.1536232412022;
	Thu, 06 Sep 2018 04:13:32 -0700 (PDT)
MIME-Version: 1.0
References: <CAMtGqN93J+Psc0=e7rD471VgTbaVUoT9gsx-uhJ-6oZz9JW8uA@mail.gmail.com>
In-Reply-To: <CAMtGqN93J+Psc0=e7rD471VgTbaVUoT9gsx-uhJ-6oZz9JW8uA@mail.gmail.com>
From: Daniel Smith <dpsmith.dev@gmail.com>
Date: Thu, 6 Sep 2018 07:13:07 -0400
Message-ID: <CADAP9AW+8_xh2d9vn8ou0wJ-MYLJKEEo98RApKi2nL+Z0TBJFg@mail.gmail.com>
Subject: Re: Requirements to start Grub properly
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::941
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
X-List-Received-Date: Thu, 06 Sep 2018 11:13:43 -0000

On Wed, Aug 15, 2018 at 3:04 PM Jeremy Fields <fieldsjd@critical.com> wrote=
:
>
> Hello Grub developers;

Greetings Jeremy.

> I'm working on a project similar to Intel's trusted boot (tboot) project =
(1) that uses Intel's TXT features to call the special GETSEC[SENTER] instr=
uction. If I try to start Grub at any point after executing that instructio=
n, Grub loads in its minimal mode, cannot find any partitions, and has almo=
st no commands available. Grub works fine when utilizing AMD's equivalent s=
ecure kernel initialize (SKINIT) function.

I am glad to see others interested in using x86 late-launch
capabilities. I too am working on late launch in an effort to make it
more accessible across AMD and Intel, please see my presentation at
PSEC[1] and the project git repo[2] or in depth details. The project
is still in its infancy with my time split between code and
documentation but we have a goal to have an end-to-end capability
later this year. The part of the approach we are taking that might be
of interest to you is that we are working to enable grub to initiate
the late launch itself. I am not sure about your approach, but if you
think the approach we are taking would work for you, we would enjoy
more people/groups to join in.

[1] https://www.platformsecuritysummit.com/2018/speaker/smith/
[2] https://github.com/TrenchBoot/trenchboot

V/r,
Daniel P. Smith

