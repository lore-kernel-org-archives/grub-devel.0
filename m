Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6ekr-0004lI-SG
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2016 09:30:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60662)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c6eko-0004kn-Hm
	for grub-devel@gnu.org; Tue, 15 Nov 2016 09:30:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c6ekn-0008WQ-GS
	for grub-devel@gnu.org; Tue, 15 Nov 2016 09:30:30 -0500
Received: from mail-qk0-x232.google.com ([2607:f8b0:400d:c09::232]:35200)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c6ekn-0008WC-BX
	for grub-devel@gnu.org; Tue, 15 Nov 2016 09:30:29 -0500
Received: by mail-qk0-x232.google.com with SMTP id n204so136809808qke.2
	for <grub-devel@gnu.org>; Tue, 15 Nov 2016 06:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=z4yTdyy7u0eSBTN3ItxcmZfVUKEGLBHbUTdQqogd69Q=;
	b=rerzbHvpEpa0Y/aihM45O6y01Zo7gWjLPVxfay7wpoYSnRMP/aRTlbRnszHTQ45MMF
	v/yuI/dTeXD9IQhmgn/el2XzsmBOkEezE2fJ4JugfvRMp2EwfBMAK811YLx/gEuyK0ON
	1GNOo63V3Ub/L1Uqh/hAE2cZHDe3kl0xXtAxl7Bub1ulZTweI5cxg2DpZMFX1MC2ctvM
	VBWkxDhAeNAal7JxLsahjHg/sDORBk2Jc49nQ0ApagBV60ymoP1H+1zGZ8KRy4Kjl4Ee
	7KDUWxVZR2+hz9AtvstyjBCg+fszStA3p3BPd+BSgtULoN2+DlGdvOffGPBeIGaYe+Zi
	z+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=z4yTdyy7u0eSBTN3ItxcmZfVUKEGLBHbUTdQqogd69Q=;
	b=LReSP7u0an+3bns2bMS4zbUNjcKnKYeiWFAjNgoolhuhccm6T0JYv3xvCzXYuoCsWW
	EfA1DWyhSbHUVFJyv7F2l+OiMxv24X88lEgDFjGpicIMmWZ3B7vyl5f6qmumhKPIi/eO
	Yd8ZI5Eo9c/W6Aa3iJkUYzJP2iPzZBNVDu0mKL7Dsv2aDfoMSnYjmxiAKOUI7q5LvxUi
	2ep/CeClViDA2hUZY7L3OmbgJm89rsmyjclatBhCxz03OE4WO/3DUGknGoLkag/7Gk8V
	PDQ60qPcHC4vsk7C01t2Ec4b3QUqjEYbbYTOfxche2/mM09X28zsYTMeJjAB32NURmP5
	l/aQ==
X-Gm-Message-State: ABUngvfzt8ZZwSh7AzEg59FNBLy+cclMu89+BJE3VkSPuYc059CC4YVY0FQZN2ACikyEWbUrID63vtzAjSwKuw==
X-Received: by 10.55.36.204 with SMTP id k73mr25694125qkk.125.1479220228655;
	Tue, 15 Nov 2016 06:30:28 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.55.67 with HTTP; Tue, 15 Nov 2016 06:30:28 -0800 (PST)
In-Reply-To: <20161115132157.GD16470@router-fw-old.local.net-space.pl>
References: <CAFfisSxz7=6+3_45198omJRRO58Sa2aXX-dwguZToLHfrMyEBQ@mail.gmail.com>
	<20161115132157.GD16470@router-fw-old.local.net-space.pl>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Tue, 15 Nov 2016 17:30:28 +0300
Message-ID: <CAA91j0Xq+wzOM=Y=eESTbEnSDNujoy9oNw-nbTkDVmw8VXM8LQ@mail.gmail.com>
Subject: Re: Patch: Improve HTTP time by sending Connection:close
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: hufman@gmail.com
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::232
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
X-List-Received-Date: Tue, 15 Nov 2016 14:30:32 -0000

On Tue, Nov 15, 2016 at 4:21 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
> On Sat, Nov 12, 2016 at 09:26:17AM -0800, Walter Huf wrote:
>> GRUB's HTTP module declares support for HTTP/1.1, which defaults to
>> Connection:keepalive. At the end of the content, the server holds the TCP
>> connection open waiting for the next request.
>> It seems that grub_net_poll_cards() is watching for the HTTP module to set
>
> Do you have a feeling or are you sure? I think that we have to be sure here.
>

See http://savannah.gnu.org/bugs/?49531 which has more details.

>> net->stall, and otherwise waits the full 400ms GRUB_NET_INTERVAL to return
>> to processing. However, HTTP module only sets that flag in specific
>> conditions:
>>
>>    - parse_line detects that we are at the end of downloading a chunked
>>    Transfer-Encoding
>>    - http_err detects a problem with the underlying TCP connection
>>    - http_receive has queued 20 netbuffer packets for processing
>>
>> If the file is small and takes less than 20 packets, and the server is not
>> using chunked encoding, grub_net_poll_cards() will wait the full 400ms
>> before continuing to process and finish the file download.
>>
>> This patch sets Connection:close, which will tell the server to close the
>> connection as soon as it has finished sending the file. GRUB closes any
>> connections that are left open (in http_seek), so it does not change
>
> Why in http_seek? Is it correct or not?
>
>> performance. When the server disconnects, I think it triggers http_err and
>
> "I think" is too soft. You have to be sure here.
>
>> then quits out of grub_net_poll_cards early.
>
> Lack of SOB.
>

I must have missed it. Is it now required?

> Have you tested this patch with large/huge number of files to transfer? I have
> a feeling that it can slowdown whole transfer in such cases due to number of
> connects/disconnects. Maybe this feature should be conditional thing.
>

Currently grub will always establish new connection in http_open ->
http_establish, so it should not change anything from grub PoV, but
reduce amount of lingering connections on server. But I would really
like to explore another patch in above bug report - gracefully close
connection when we finished receive data. That said, this one does not
hurt as long as we do not reuse existing connection.

