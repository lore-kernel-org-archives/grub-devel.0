Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfZ66-00054X-6o
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 08:56:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfZ64-00052F-J6
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:56:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfZ5z-0004uV-MZ
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:56:28 -0400
Received: from [199.232.76.173] (port=51380 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfZ5z-0004uI-He
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:56:23 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:40410)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfZ5z-00017C-1r
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:56:23 -0400
Received: by ewy7 with SMTP id 7so2374694ewy.31
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 05:56:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=oCURYx5Lsj3pic/l0NHpLT/pN1dQzdArAonjN8WHeSI=;
	b=RF6b1d25Fk6U8tbQDQUxUcR2kkvhfmWvg0XZFKUqCB/Rb+c5+jr4bbrLIT6J92RpOX
	l05yGCkGXBf4VpLEkhYLEy6QMOCUPvTXy8+MUMiBMVXOIHV8JCphOtT+caKN87xKNOe1
	EJe0mu0SS5jUGful6o3AhpbZOLONDvL+TfIbc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=AcPQ37nEQLDIpMHe0HeXL+h/VIF3PbdX6d3tVdxvd7fSQcTznIsSHPEUVUjIWaGVog
	jwRCTJnxsqpgV04q7F2knqOvFvoPdehDMC7UxDNXhK49ubV+5GwjVsCI8m7ToXGfZ3Bg
	H61bzHS6RO4hdF7qYQOd3XIoKO9tZJuAyoPtA=
MIME-Version: 1.0
Received: by 10.210.56.2 with SMTP id e2mr5119687eba.31.1251118581881; Mon, 24 
	Aug 2009 05:56:21 -0700 (PDT)
In-Reply-To: <d7ead6de0908230456j2d45489ei96680a3927ae1952@mail.gmail.com>
References: <d7ead6de0908230456j2d45489ei96680a3927ae1952@mail.gmail.com>
Date: Mon, 24 Aug 2009 14:56:21 +0200
Message-ID: <d7ead6de0908240556m566b4257pd8f6c16281c0cafa@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Support --no-smp and --no-acpi for NetBSD
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Aug 2009 12:56:28 -0000

Committed as approved by Robert Millan for fast-track acception.

On Sun, Aug 23, 2009 at 1:56 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


