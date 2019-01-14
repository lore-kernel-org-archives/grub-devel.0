Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gj88C-0000HI-4v
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2019 14:42:44 -0500
Received: from eggs.gnu.org ([209.51.188.92]:49357)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gj889-0000GI-Ir
	for grub-devel@gnu.org; Mon, 14 Jan 2019 14:42:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gj888-0003Zk-MY
	for grub-devel@gnu.org; Mon, 14 Jan 2019 14:42:41 -0500
Received: from mail-it1-x134.google.com ([2607:f8b0:4864:20::134]:35809)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthewgarrett@google.com>)
	id 1gj888-0003Wt-Ds
	for grub-devel@gnu.org; Mon, 14 Jan 2019 14:42:40 -0500
Received: by mail-it1-x134.google.com with SMTP id p197so1181007itp.0
	for <grub-devel@gnu.org>; Mon, 14 Jan 2019 11:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=zXbl8GT7U6lzhVaOydQgkCwSr9Du+OOnnQrG4eSe//Y=;
	b=XcoUPz3I6KlThEX9lgdhEcycxKKn2rMcCyiIRnHKI98dh10qN/ugrVPha3mnqCUcqQ
	OSJduNo3LWm3kJIilYBk0vwrq7zTRfWlMDz2NJ3Hpa6j6latZ+ViLgR57lAZFjdM/wlL
	A7VziJ6rzuYr3/hQQIFpQuyd94+U0Lqmtut43dyqfrsyt3K3YNJhOGs1CVlP8rNiTOhu
	K6ypWaVtvmqgzfUXeuC9OXuXNzEx9sMPBZv7KHI4QZsIWgt3wAb1yRdY1lVUug4R78cD
	B2wF/QbOAncIGZsFulhZtrdFp90wXKcY1Xh6ASysLAifR+7ljmLI5eCtJLQt7XtZa2zd
	7p6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=zXbl8GT7U6lzhVaOydQgkCwSr9Du+OOnnQrG4eSe//Y=;
	b=sW1ItjbqJUlxUepz0ukbltFLBEPJLAGhO2kKKAm1peaTd1Idwau6g7FD8PKUvNOza+
	CFXZ3U+5IdoeIwypyzZAus+ZvFnSjXYBnFLZ/fN5nAvaIvt1URgkLsruIxHAgEXuaMUg
	DG/+Yv/xO5pdWNhRyaYUNmFqUwelT4d8dDDWgtyaRod9vX2GwYpLLTjwmKTpDbGbMAj4
	oMUME+6j36k3/j2SBLXCWeVSat57zGn9fI9kyRrFYYNtwef4behSBGeZAgU509lk7mMX
	r3Pg2mjmjWR3BuXWjlP/pQJtyqtWiypL3MSnXfvN/fRt4jqXYCt0oadvf2T1T8hHYhC7
	a8tQ==
X-Gm-Message-State: AJcUukeL0dD47v2zudBsHcYoImC9BZ/gUTSkdbgDhV0Sjaqnj5k3KhxT
	F1h3Fm2tGjzlN/9TXA6mfgJzrFK0MYQXbi+IE8vW6EnmAlc=
X-Google-Smtp-Source: ALg8bN6GE8tN5tLqIp08FPQFE8f3vDsE5cE550QmiyL7ICd5Qt0DG5wRAlfvwrVYNsv1kFs6AifKZEKxN9lr9wqIOLg=
X-Received: by 2002:a02:1bc5:: with SMTP id 66mr47192jas.105.1547494952680;
	Mon, 14 Jan 2019 11:42:32 -0800 (PST)
MIME-Version: 1.0
References: <20190109141616.GC4954@akamai.com>
	<20190114111305.nzguqe5yyu4ujnb7@tomti.i.net-space.pl>
	<20190114140944.GE30574@akamai.com>
In-Reply-To: <20190114140944.GE30574@akamai.com>
From: Matthew Garrett <mjg59@google.com>
Date: Mon, 14 Jan 2019 11:42:21 -0800
Message-ID: <CACdnJusQW9YCjaw=abp_P1wxqLYT8c53+7_MPLYCOBZ7B3vxbg@mail.gmail.com>
Subject: Re: TPM/Verifiers testing bug?
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::134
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
X-List-Received-Date: Mon, 14 Jan 2019 19:42:42 -0000

On Mon, Jan 14, 2019 at 6:09 AM 'Max Tottenham' via mjg59
<mjg59@google.com> wrote:

> I went ahead and did some debugging. Below is a patch that seems to fix
> my problem. Although those calls to grub_efi_open_protocol() in the tpm
> module should probably check their return value and do something sane if
> 0x0 is returned.

LGTM.

