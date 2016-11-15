Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6UhC-0005ZX-On
	for mharc-grub-devel@gnu.org; Mon, 14 Nov 2016 22:46:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44139)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c6UhB-0005ZQ-56
	for grub-devel@gnu.org; Mon, 14 Nov 2016 22:46:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c6Uh8-0006tI-3q
	for grub-devel@gnu.org; Mon, 14 Nov 2016 22:46:05 -0500
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:35599)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c6Uh7-0006sG-S6
	for grub-devel@gnu.org; Mon, 14 Nov 2016 22:46:02 -0500
Received: by mail-wm0-x229.google.com with SMTP id a197so139111824wmd.0
	for <grub-devel@gnu.org>; Mon, 14 Nov 2016 19:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=0eh8bD+eZ09ipAj6kMEAge779lPD3tXLPGSQD5QpTWo=;
	b=NfG6y3vPrKdU/UQ+7k3HSQswTqFtkjuLRMhXXvpoEVlnn/p9eb1ePBpbngJiV63v/U
	rDMIaygcGoHPnz8dnsiaPxayUFJ7VKk9I+D+Mp0v6bjlI6KsLMWvgzZ3p3i1d3h+MDGN
	sfHDi4nCorWsoZA9UymUxM2SR/jNDueCt4KY6hQT3vLcAb/AxsLWMT2U16+pFALdTD8P
	dUxKTNeszDLxbGtWhyXkzaG6ictS/fRi66VP1MQF9MTPfg+2HGG9Ifgab4W4gi0GNeGv
	QHt5sE3iz4/Qi0hDlG8fRV4hqtc1q4v735yFhtIjH6xT2hUWFzsvtDKJj3h5uZv8jmbz
	QR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=0eh8bD+eZ09ipAj6kMEAge779lPD3tXLPGSQD5QpTWo=;
	b=TdpDixK4lm3bigrHPwJZcAkIcXAn6b6k64pTKaotINL+r0hZvp2H2l7VdnmAQK/3cB
	DjoLIkzyOADlBy5RFj+0yl43gszJvY7ORMNHtlJBy4NGHj3RgFpyYzZuFxY22lIwENWC
	zT6nGlbLtffcNugya8tbH08WIut2lfAvpCCHNX3TLCYVqrSQz/fJhfmiCfwBsm5Z+zZs
	/LhwoMXLwgnI/Rod2O7uKv9SsGTD4R0fUtZoMA6CKKEyzl0LkcI966dCzMr/GXNY64un
	jqf+5vXDekWeJrGBrK1ASaK9DalLgRDRxIWnGxnBgbkAGlJPEyiVBgg1TRZwsS4+KyOY
	XUeQ==
X-Gm-Message-State: ABUngvfsrbiqNYLZmOeHEgYAoOIpLPTsUI2ucVVWefoC97HEETvwJauJMbpGhVvTS1A//Q==
X-Received: by 10.25.56.7 with SMTP id f7mr7921556lfa.17.1479181560400;
	Mon, 14 Nov 2016 19:46:00 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-55.pppoe.spdop.ru.
	[109.252.90.55])
	by smtp.gmail.com with ESMTPSA id g12sm885677lfg.28.2016.11.14.19.45.58
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 14 Nov 2016 19:45:59 -0800 (PST)
Subject: Re: powerpc-ieee1275 and grub-mkfont dependency
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20161108222359.mf2wanxahhajfwjh@raspberrypi-2.musicnaut.iki.fi>
	<20161109184654.GA30214@router-fw-old.local.net-space.pl>
	<20161109215200.mjtlexywyfnctqz4@raspberrypi-2.musicnaut.iki.fi>
	<CAA91j0URv_T8k39D-Z45ZdScvrwBE35_enJvioHU43acqc28uQ@mail.gmail.com>
	<20161114221318.ub2oow2yjkwe3s5e@raspberrypi-2.musicnaut.iki.fi>
Cc: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?= <phcoder@gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <bdbc20b7-ec98-4c96-ed8f-624d414c6c3b@gmail.com>
Date: Tue, 15 Nov 2016 06:45:58 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <20161114221318.ub2oow2yjkwe3s5e@raspberrypi-2.musicnaut.iki.fi>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Tue, 15 Nov 2016 03:46:05 -0000

15.11.2016 01:13, Aaro Koskinen пишет:
> Hi,
> 
> On Thu, Nov 10, 2016 at 04:53:23PM +0300, Andrei Borzenkov wrote:
>> I do not like it, sorry. If this platform supports framebuffer we
>> should build grub with framebuffer. If you do not (want to) use it -
>> fine, nobody forces you to do it. But on this path we get
>> proliferation of slightly different incompatible binaries in the wild.
> 
> What's then the point of having --disable-grub-mkfont (or any
> --disable/enable-* option)?
> 

Non of them change boot time code. They affect only user space tools.
User space varies greatly, some simply miss support for some features
(like having device-mapper libraries on native Windows build). But you
always get identical boot time code.

