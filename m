Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVqcp-0003RX-1V
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2017 21:14:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41375)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cVqcn-0003R4-03
	for grub-devel@gnu.org; Mon, 23 Jan 2017 21:14:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cVqcm-00015g-1h
	for grub-devel@gnu.org; Mon, 23 Jan 2017 21:14:20 -0500
Received: from mail-vk0-x22e.google.com ([2607:f8b0:400c:c05::22e]:33019)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthew.garrett@coreos.com>)
	id 1cVqcl-00015Z-TV
	for grub-devel@gnu.org; Mon, 23 Jan 2017 21:14:19 -0500
Received: by mail-vk0-x22e.google.com with SMTP id k127so103219589vke.0
	for <grub-devel@gnu.org>; Mon, 23 Jan 2017 18:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=9Fw7Ri7cCGvcaJCcKqaZjp6TA4dM7dxQqRTlF11F+kE=;
	b=BAnNUDZbXrmzGJYDbC4g4b40sc4OYLVqhK8W/deIrKLf/0lPQD3LrS6bqcvv4Iqzv0
	1dEPda8tu5w/YGvH7LyD75f2nEdNe7FopIB3Pb/BalP+pGnpqLWSXGnIt8eYf4gS8Wg/
	nlPXl+BeKQzYHUIEmNymLvQ6sNe3/HEUMg5Bk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=9Fw7Ri7cCGvcaJCcKqaZjp6TA4dM7dxQqRTlF11F+kE=;
	b=VzKAoVmVb3mT8tntjVdSHNZfBh6nMjPwOyNN5LqdX9hAYhxiDisaqpiZlOlYnbvOQn
	vbae8TC8pcfOlFKq0dl522eb3lrBE/lCk9pwfjxMZiMTtrGUMBFu4Wooh8LhUKsimRKP
	p4wLqElK9CzYA5UqfK8aqeEMCVW9hObrER81bE/BR+yhzZsdIbKHcxa4SqcHai3htoP8
	i6UFGlf5sKN5GMnfOf9rELyJ1OgTBCe1zYWoLg7xwGLFzFHU2PgJrgE2VUs34+/yQ0QZ
	p1sKs6PbCztliNOaCxoc2CsPqMrxT8+vU3lNUhPoDpbzPf8LsgjAL4flb0ZDdqhma1Wh
	xF2Q==
X-Gm-Message-State: AIkVDXIGePFVTFXQkaZwd9HRKtctLfihEU6hdW40KvPxq9gSAQ9jvAZbiJp3m8phk1e+eICRWCsi4Qa9Xu4J9MgY
X-Received: by 10.31.217.7 with SMTP id q7mr12120552vkg.32.1485224059098; Mon,
	23 Jan 2017 18:14:19 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.148.26 with HTTP; Mon, 23 Jan 2017 18:14:18 -0800 (PST)
In-Reply-To: <CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
References: <20170124003828.24762-1-mjg59@coreos.com>
	<CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
	<CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
From: Matthew Garrett <mjg59@coreos.com>
Date: Mon, 23 Jan 2017 18:14:18 -0800
Message-ID: <CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22e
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
X-List-Received-Date: Tue, 24 Jan 2017 02:14:21 -0000

On Mon, Jan 23, 2017 at 6:03 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Ok. Good. Still, can we use verifiers framework ? We can adjust it if
> needed. Also it's still post-release material

Where's the branch? I wasn't able to find it on Savannah.

