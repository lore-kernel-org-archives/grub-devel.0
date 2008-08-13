Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KT5D4-00052S-BF
	for mharc-grub-devel@gnu.org; Tue, 12 Aug 2008 21:31:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KT5D2-00051o-Pu
	for grub-devel@gnu.org; Tue, 12 Aug 2008 21:31:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KT5Cz-000509-C7
	for grub-devel@gnu.org; Tue, 12 Aug 2008 21:31:32 -0400
Received: from [199.232.76.173] (port=46592 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KT5Cz-000506-0Y
	for grub-devel@gnu.org; Tue, 12 Aug 2008 21:31:29 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:25042)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KT5Cz-0004Hj-5B
	for grub-devel@gnu.org; Tue, 12 Aug 2008 21:31:29 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1316685tia.10
	for <grub-devel@gnu.org>; Tue, 12 Aug 2008 18:31:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=whUX9vnP3nWvzLP/biTRndwz/eEnzcoQHKqSoe/B9C0=;
	b=l9Od4K3eDgRHFgG72Z0h3N/wAVnk6sidCTvXLhxNH2JnFLRlnLMt9JVFiz9Rji+P4j
	J+PIRrAGz7cN/SqBgHZ3HsfqkM2W1yvmYFAIrGcGoE+q11q7zeYch0pAS1r1IC3483NR
	b3EntBjoY6DEmP0JQ9/Dpa8cBbmF6bGWDGarY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=bqWz08MP02+Py5ZysBgZeBHmBcgYCSkyELvpc3Vroji+RPzcIHDdrAWGx2YtbSu0Vu
	QyQqyFuusS5GVvNNlBqqPRy/N9AJbZnhZLmyQGj0oC419EjW4iAjBV8LgAwsNWaSb5xC
	J4yNRI1V9RTDeoOmyncV1OtFbKLxMMrQJiKR0=
Received: by 10.110.15.9 with SMTP id 9mr11869926tio.50.1218591085792;
	Tue, 12 Aug 2008 18:31:25 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 12 Aug 2008 18:31:25 -0700 (PDT)
Message-ID: <ca0f59980808121831g2fac7439rb98c8c15d510a00e@mail.gmail.com>
Date: Wed, 13 Aug 2008 09:31:25 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080812120753.3e5d447a@gibibit.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48a0e742.34062c0a.1348.ffffe488SMTPIN_ADDED@mx.google.com>
	<3AC91C9ADCBE4EBEA1EED0CCFBBA20E1@WINSERVER2008>
	<ca0f59980808111945j47d397d2x8700ec22ead43bf@mail.gmail.com>
	<20080812120753.3e5d447a@gibibit.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] add pkzip support for gzio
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
X-List-Received-Date: Wed, 13 Aug 2008 01:31:33 -0000

On Wed, Aug 13, 2008 at 3:07 AM, Colin D Bennett <colin@gibibit.com> wrote:
> On Tue, 12 Aug 2008 10:45:50 +0800
> Bean <bean123ch@gmail.com> wrote:
>
>> Also, it's better not to call gzio. I'm thinking about seperating the
>> deflate decompression routine and create a zlib like library, so that
>> the decoder can be used in both gzio, png and zipfs.
>
> Also, pure DEFLATE compression can be used to compress font data in the
> new font file format.  I postponed implementing font compression to
> wait for DEFLATE support.

Hi Colin,

Actually, I think you can use lzma. The encoder and decoder are both
inside /lib now, there is no need to use external library. Besides,
LZMA is much better than DEFLATE in compression ratio.

-- 
Bean


