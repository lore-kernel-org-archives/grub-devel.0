Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hOyw3-0001SE-5P
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 02:23:11 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41831)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1hOyw0-0001Qs-UW
	for grub-devel@gnu.org; Fri, 10 May 2019 02:23:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1hOyvz-0006BQ-78
	for grub-devel@gnu.org; Fri, 10 May 2019 02:23:08 -0400
Received: from mout.gmx.net ([212.227.17.22]:42241)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <scdbackup@gmx.net>) id 1hOyvx-0005vW-Bo
	for grub-devel@gnu.org; Fri, 10 May 2019 02:23:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
	s=badeba3b8450; t=1557469382;
	bh=FhLum92tkbL63lD+l4FhCuaXrEvvYnZcwNQx4WZZRyk=;
	h=X-UI-Sender-Class:Date:From:To:Subject:References:In-Reply-To;
	b=e96gVOjGvLeNggSHenYWvn5D2/pa8ydCAfpW6K/NrFyftiWrAH3Z3W0/Slvra172Z
	9z1yx+DJWr4x32J5GqXoptl9GSNMVsoWIl0r/BBsAOREeBIc7Z2JMOooY6QGfO8jA+
	HQrbxjL0X4cMTbWdheKI+FevVMm5fEBm/6TzTKcY=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from scdbackup.webframe.org ([79.222.46.132]) by mail.gmx.com
	(mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
	1M5wLT-1hN2CL1dQx-007Vf2 for <grub-devel@gnu.org>;
	Fri, 10 May 2019 08:23:02 +0200
Date: Fri, 10 May 2019 08:21:21 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Content-Type: text/plain; charset="utf-8"
References: <14893678539982599378@scdbackup.webframe.org>
In-Reply-To: <14893678539982599378@scdbackup.webframe.org>
Message-Id: <9287678441821258435@scdbackup.webframe.org>
X-Provags-ID: V03:K1:WunuII0jczOlfUEb9lJHRSHljK9HpHnl80xVQjTyNgQ95+/lzeY
	/GdOU4LCtS8rsiV0msmvZhO8GvlS+Hoeua4f49pUnhzDxNUp/aqX0SWmg+Zd+Hzzetg3Zgh
	ruBv3mkcpjSAaL+XRUWJhfXoq97ekpKOWdK8D8aMmTkTsGQBO3UG36dtr3wjpW87KUY6K07
	mM0T8idZEWIS+iqKzOrWQ==
X-UI-Out-Filterresults: notjunk:1;V03:K0:RLfdN6ADPug=:bx83jUv8nDfFhpXWBgP/in
	TQz8caFHkoFgEf+5DdrXtwhoahYTThl13xoj0J2bQ5tzGkdqGfxLtSLKous5isePqUUhrJXM7
	dF28lkPS29SXSkVlIlt/h+Aug4alMgR4dc0klq5UhV+fVgTVL/tsNYEMvuWvRDAVb9NMuryT7
	wx1PzGW8ywkEW8+pKiNQn9wX/QupbgyfxJTQS20FSG/dYiCY+AQCDPpuo5YIZm667EifS2jUi
	3C1qWbuiNyuyjNsD+emApGcO22/34G+8EaO44wBqmGprk3Hl722t6sxtUsCvWzO38Zv4eVF4H
	KRQU4tyjxUzWBdzz+vyGvfpfY5Yo4vxDWF8s1SOtscMsEh89Xuf552IB1urmz3UTUo8p2VfQN
	LGU+ppS21NRL1hMOrtH9OhKC+Z65Du5HE/0SWO6PxmG2ejTWlCCoiRgQfj1u+PR8FSqB8bHKj
	AY1awEU3mzVg/lLV7i34hIjPKI69v3IMJd3NmmjRkD7vWNF3g21xSKTvPf4a4Cdgi3/d4zTCg
	51VUZFda7RjQMvOChEN38u6nwLiYGNksPVstcdDjO8KTMOnM7qCmUe6z/euBIBheB+od3qzyQ
	k9zo4QXuYMY/0mXfH5AhhzcxIeRphyXNRvOEvo5J5+FsYE/RDLIoTt5o7J3Qg5USdnJYVsS5u
	m2NZHJAh7wLpoxKQJje737r45gX4MDqTZVclwIcWWj+nzi9rV1nk6i9EJDALMsyYZNvwretHN
	pFtwxOUE4xOoY0CEvxQCXPOn6CAj/6F7bxFMkAxX+M6DP7kdov8mqqYdq5wCpOwrgQ7ot0kCX
	DvEEcmZqZdfDKMMgQ4fUn4xlOlyjXLhCCaU0p1g3XaC9vAipoWr3KQnjBTF5JbLQk0of7ERyZ
	IAxRFMlNDbQWVFgf5F3a4hf13sICdk2Er39Vp6gdMg195P62IY1i8VUg0fdHs2lVQry4HyOx8
	LZr0NzrxIxg==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.22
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
X-List-Received-Date: Fri, 10 May 2019 06:23:09 -0000

Hi,

Chris Murphy wrote:
> [Microsoft image CCCOMA_X64FRE_JA-JP_DV9]
> 0000b040  91 ef 01 00 00 00 00 00  00 00 00 00 00 00 00 00  |........
> 0000b050  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |........
> 0000b060  88 00 00 00 00 00 01 00  07 02 00 00 00 00 00 00  |........

It comes to me that i forgot to ask for a look into the EFI partition
at 2048-bye block address 0x0207 = 519.
What do you get as hex dump of byte 1,062,912 to 1,063,423 ?


Have a nice day :)

Thomas


