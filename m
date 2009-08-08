Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZkWF-0007JA-Tz
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 07:55:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZkWD-0007I2-LM
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:55:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZkW8-0007Es-Og
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:55:25 -0400
Received: from [199.232.76.173] (port=40664 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZkW8-0007Ej-Hk
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:55:20 -0400
Received: from mail-pz0-f197.google.com ([209.85.222.197]:37991)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MZkW7-00005V-7U
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:55:20 -0400
Received: by pzk35 with SMTP id 35so2143350pzk.24
	for <grub-devel@gnu.org>; Sat, 08 Aug 2009 04:55:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=ijH2J+zB/HkAV3Yo5BiV0FUSZgcXzhN5byrqQLmgapg=;
	b=lsyeWm4nMhKqm19yBfHYzycCqGbjFRKNrVV8fNGs8yZIbMlUP+g4eF5SbMfYkK8l9U
	p9WjecTG2wasMQcjtFAKtYaIgcBiplgKf4wUrFu2UTRIXqU6bLnX+6NY2qrgbkMRwMoz
	QOkk+GlAv0k2nIFvJa+UGvq+wFebvEKf52kkA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=t1Zsb1H1grgjX5yrdN5J9vTNZ2MHvgCjCTBgXMSTcpuND+b8itEzZxaq2BPrpcPdX3
	idPIVyvG/cofzsQosV9mGC6JzYAXphqlnjFI8sY8DXZF+k7ZKXT6b1+zyXpXZ27v/0Rj
	FRzzipU+S3M8v1bTReyXEuJX7beJudZYO6F3E=
Received: by 10.115.54.3 with SMTP id g3mr3320248wak.2.1249732517663;
	Sat, 08 Aug 2009 04:55:17 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.54.59])
	by mx.google.com with ESMTPS id j39sm3423610waf.45.2009.08.08.04.55.15
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 08 Aug 2009 04:55:16 -0700 (PDT)
Date: Sat, 8 Aug 2009 17:20:03 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20090808172003.62dabb4a@shiva.selfip.org>
In-Reply-To: <d7ead6de0908080334y5efc5c1dm124abbdd6734aa2a@mail.gmail.com>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
	<d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
	<5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
	<20090807113750.GL6695@thorin>
	<5277f7fa0908070457p4e417eb4ga09987f10f93f1cf@mail.gmail.com>
	<48f46e890908072025q53c652b1w649b96c6874fa1f4@mail.gmail.com>
	<20090808115706.4abe8c49@shiva.selfip.org>
	<d7ead6de0908080334y5efc5c1dm124abbdd6734aa2a@mail.gmail.com>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.16.1; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Sat, 08 Aug 2009 11:55:25 -0000

On Sat, 8 Aug 2009 12:34:12 +0200
"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> wrote:

> > I don't know if it is a coincident but your timing to share these
> > info is directly connected with my problem. I am presently trying
> > to collect some live iso in my usb stick and like to call those by
> > grub2. gparted is one of them. I have in mind to use gparted iso
> > but you have already mentioned that it can't be. Is there any other
> > work around within grub to cope with these type of iso ?
> It's not a question about grub but about initrd being or not being
> able to loopmount. Ask gparted live guys to add this feature to their
> scripts
> >

I'll do it.


