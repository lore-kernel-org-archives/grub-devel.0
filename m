Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eBqUU-0003g7-21
	for mharc-grub-devel@gnu.org; Mon, 06 Nov 2017 18:07:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45593)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlhansen1234@gmail.com>) id 1eBqUR-0003fz-MH
	for grub-devel@gnu.org; Mon, 06 Nov 2017 18:07:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <carlhansen1234@gmail.com>) id 1eBqUQ-0008Nr-Q2
	for grub-devel@gnu.org; Mon, 06 Nov 2017 18:07:35 -0500
Received: from mail-qt0-x233.google.com ([2607:f8b0:400d:c0d::233]:43998)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <carlhansen1234@gmail.com>)
	id 1eBqUQ-0008Nb-LQ
	for grub-devel@gnu.org; Mon, 06 Nov 2017 18:07:34 -0500
Received: by mail-qt0-x233.google.com with SMTP id j58so13136941qtj.0
	for <grub-devel@gnu.org>; Mon, 06 Nov 2017 15:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=O8fUlh0uK7sgRgcKRrcRW/ygApfEC0JKSZ1khNYzZGg=;
	b=HPx7YuwwkWB5urPUHYgI+L31OWluuE+YW19i/VxY2e31gQYrM7Am6byHsbnEzo3lM/
	LTFQ06Ln8H/4Tlxer8Ihqi9l+nSWLrnCuYmxTYfafZCYSOGP8tW1rhStytKP5Ap/5qd9
	1fm+Xync2C+fnSp8jhE5TrTXUtBG67l0F2Z+Nxq5B+FTZi9xZx0QuOJGkHmj1OuOwT7N
	0huNWY2mEDB87yb+0UpFoW0FsviZIP2Djso21+r03zMRUJgBkeEo9m7LCYaiLutuFnko
	dgJTOxfzmwLcAKr4u9BO482iN3X8PaIcABnLBOmnNBt/EtU/lvOczXxKaQfPyaBD7p7K
	OIPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=O8fUlh0uK7sgRgcKRrcRW/ygApfEC0JKSZ1khNYzZGg=;
	b=L3Jem3jev7OTEd4Rj39y2xMZksZVIRfS36s6m976U3AQIi2i6zeGZoa1dg8BPV1wEE
	FRfYwl6YtCzONeOp2exyccth2FxfpyJL4mXYketiPf2qg6Yf9Xg/5cI3Vff2QRv069un
	RGh2MNvY4MGXu30b2czD20UmEW8ZT/S+8lyTtrMaQ4RxYtKry7jJPO1mSx0Y/oM0jAQ4
	DtfXF2k9JvsArB3bg3XycsbGZXL1CksN9o3OVQXEQiQAohVBCklP/XufX/FT/HJ5LDyy
	Bm0qxWmi04fUnchayQhcOTAHS7dGJyR9//X3gyeXVZgXxyfxhjEjLWlPq89lpRZT+Jxx
	cIRA==
X-Gm-Message-State: AMCzsaUrlzCSAuShk3fpt2mVzgexKjtsRdlm2Q7ybuPnR/gn4VOcj7Ws
	dIUAS0SSWw66R2hak+63jWBEbIloDxor3T3cQ7NAekFo
X-Google-Smtp-Source: ABhQp+TSxKE87wpe+X/4JWW7Y+In2n2k6yuRbNhPkydEZ2+Z3ZKmRqqqwrgbc9xh/f9FZp9V43n4SeGXvj24QjNNlBI=
X-Received: by 10.200.57.55 with SMTP id s52mr25978640qtb.129.1510009653986;
	Mon, 06 Nov 2017 15:07:33 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.24.184 with HTTP; Mon, 6 Nov 2017 15:07:13 -0800 (PST)
In-Reply-To: <CABSPGUxtTMWSH_=4iS97WKDgbxZ+2DxEYauDLBVgjnW=-TUqEw@mail.gmail.com>
References: <CABSPGUxtTMWSH_=4iS97WKDgbxZ+2DxEYauDLBVgjnW=-TUqEw@mail.gmail.com>
From: carl hansen <carlhansen1234@gmail.com>
Date: Mon, 6 Nov 2017 15:07:13 -0800
Message-ID: <CAHEkXCQ7ccEx04Crfo6sMcZh7Z+DcktoT-2Dc4GRmzCHz31G_w@mail.gmail.com>
Subject: Re: SOURCE CODE
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c0d::233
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
X-List-Received-Date: Mon, 06 Nov 2017 23:07:36 -0000

On Mon, Nov 6, 2017 at 5:13 AM, Ronak Shah <ronak3shah1@gmail.com> wrote:

> Can I know if I could get the source code and could you help me with it?
> Actually couldn't get the clear picture of what is there in those GitHub
> repositories, so wanted to contact you directly.


https://ftp.gnu.org/gnu/grub/

