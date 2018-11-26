Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gR9hC-00034C-KD
	for mharc-grub-devel@gnu.org; Mon, 26 Nov 2018 00:44:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44887)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gR9hB-000346-9m
	for grub-devel@gnu.org; Mon, 26 Nov 2018 00:44:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gR9hA-0005K5-Js
	for grub-devel@gnu.org; Mon, 26 Nov 2018 00:44:33 -0500
Received: from mail-it1-x141.google.com ([2607:f8b0:4864:20::141]:35465)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthewgarrett@google.com>)
	id 1gR9hA-0005I5-F4
	for grub-devel@gnu.org; Mon, 26 Nov 2018 00:44:32 -0500
Received: by mail-it1-x141.google.com with SMTP id p197so200069itp.0
	for <grub-devel@gnu.org>; Sun, 25 Nov 2018 21:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=L1rLSq3Ybe8fZ9+OCNdqv3heklr45A8EyuO2mzgCEg8=;
	b=tLByBM/SLUhIDuBGM31KAwlwAF7a3ITVSONOu5AwU6J6rDUGA+eInUmLdz3BZ82sMo
	vNAIOzr7EmFfmgtaBQMT0OSB5Eqg5fC0pal9kwVcbDCtXeZttZXFM0ZKazZCthA4jPoI
	JnUMmXOqteBZrLQ4YlVdIGnTff1erKvrJXM6Tk0vO9c2vKWWRWeyqkVwxRq55RtxfPdX
	s7O1OuI12OjuFTOLwgqNA5HD+juzzmuUMPDOG86LlXJtQs7ng/vva6madb9VcFvaaxkw
	54G+PKKSE/nzEJsMxDRr8gUUvH3a/aqwQy1SL+31FzmMaVzbqLHLfcNTon7h4L0h1HwV
	9bHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=L1rLSq3Ybe8fZ9+OCNdqv3heklr45A8EyuO2mzgCEg8=;
	b=hpmEvsb2OP70HlASR7EQrOnJeG0LKH6stqCL74/nawXgOE+tnOHqkAdDiQ4JCa8/9E
	a1NVnYFjvfgxKvc7Pivmd6v2XkLadaycqwl0spuBvW/+qkpAbfEjwn352K2yREKMZsDZ
	sVsOzifhbbyx4WDfePoiJaOnJ83TsQ+2IzT2Bys2qZMkioGNUZGNRgaN9ld/HYbyYjfH
	fX8keLTcrYVgY+Pt5LP+d2I/W0JxuLOEAN7jb8tgJHn7Yjv8YWGpUS8A0+ul4tsvhNxG
	Nk2r+yxb7uIIMRLXjdSKNZMLnX6HZdo6b0rsN2p41YBOlzVNetHXe8W93T9xmi/BXNxJ
	DY6g==
X-Gm-Message-State: AA+aEWZQrWTBuhoBWbdwsJfcQbq5hVh6vqCdSwagqg039qoJuk3PcoxY
	d3SPMiZam0iRwKbn/ozHPAzz2u7HJCxLuTKXK171/w==
X-Google-Smtp-Source: AFSGD/VEWnA6rgC/S6Sz1R14ZODNU4bVuE29JSLbVWt5tXQH4FduN3+FA5SrIsTByQkSY1iJ2B4AAYEJXu3Z0mnR/bc=
X-Received: by 2002:a05:660c:b48:: with SMTP id
	m8mr21564695itl.114.1543211069978; 
	Sun, 25 Nov 2018 21:44:29 -0800 (PST)
MIME-Version: 1.0
References: <20181114232454.45350-1-matthewgarrett@google.com>
	<20181114232454.45350-2-matthewgarrett@google.com>
	<eee82a8a-d680-477e-34ba-6c3b44fff6ff@gmail.com>
	<CACdnJut=1Z=_qXWCLt4o9TDM+FM9VVK62Mi-D_33-HBbQXrH=w@mail.gmail.com>
In-Reply-To: <CACdnJut=1Z=_qXWCLt4o9TDM+FM9VVK62Mi-D_33-HBbQXrH=w@mail.gmail.com>
From: Matthew Garrett <mjg59@google.com>
Date: Mon, 26 Nov 2018 16:44:18 +1100
Message-ID: <CACdnJus_ORNs=pAdtefEjG8-u9Ppzz5A9QA8tU-c12hCxqfREA@mail.gmail.com>
Subject: Re: [PATCH V2 2/3] verifiers: Core TPM support
To: dpsmith.dev@gmail.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Philip Tricca <flihp@twobit.us>, dpsmith@apertussolutions.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::141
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
X-List-Received-Date: Mon, 26 Nov 2018 05:44:33 -0000

On Tue, Nov 20, 2018 at 10:59 AM Matthew Garrett <mjg59@google.com> wrote:
>
> On Mon, Nov 19, 2018 at 1:13 AM Daniel P. Smith <dpsmith.dev@gmail.com> wrote:
> >
> > It would be great if the TPM commands that are using EFI protocol and
> > exposed to TPM command module be name spaced under efi, e.g.
> > grub_efi_tpm_log_event. As I lay in a TIS implementation, I can mimic a
> > similar set of tis name spaced functions that can be #ifdef/#else (or
> > any other mechanism GRUB maintainer's would prefer) switched between EFI
> > and TIS.
>
> I'm a little confused - if it's #ifdefed then surely there's no
> namespace collision (because only one implementation can be built at
> once)? If the goal is to allow one binary to support multiple
> implementations then that's not impossible, but it's going to require
> runtime registration of TPM callbacks rather than simply namespacing
> stuff.

Hey Daniel - just wanted to check in on this?

