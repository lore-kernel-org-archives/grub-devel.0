Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n8aWL-0003iA-08
	for mharc-grub-devel@gnu.org; Fri, 14 Jan 2022 23:18:29 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35316)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n8aWK-0003i2-9O
 for grub-devel@gnu.org; Fri, 14 Jan 2022 23:18:28 -0500
Received: from [2607:f8b0:4864:20::f35] (port=43612
 helo=mail-qv1-xf35.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n8aWI-0001K0-5W
 for grub-devel@gnu.org; Fri, 14 Jan 2022 23:18:27 -0500
Received: by mail-qv1-xf35.google.com with SMTP id l13so10547637qvz.10
 for <grub-devel@gnu.org>; Fri, 14 Jan 2022 20:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=oTPdLqev5Gp5tq1dAMSabjJDGmerfDq6emGJ3/rNUt4=;
 b=Vdo/n738f3R1jEBz/ASjnRJk3qo92HaYK4WBSrEVZ5LH2e3Soo1TG6dTdMKjMfjaaj
 HIkXzlWHAUI8HytZ2fc4L4O27182go5nBujkpTebTQzQHURulCYOVIFyIMj9n6+pgvem
 l4YVSfdOUQW1pHmMWtfFAGAQHI5Yr8y0z7EyMe6seQ+pI2TvG+EBGXXONCXZHdMh/mkH
 kVCbQM6xA1obRiAiYDCiSl8ikd1v0n+q5Fwgeyzyi5UbprgN0UuWV3qYaKH9HEvsuzzZ
 77xS/eOui5VWUTEPV522MD+34aW7gYIzEBV9QyhvIMbooTd1E/MUfPJUYX2diO/YS4yc
 rIpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=oTPdLqev5Gp5tq1dAMSabjJDGmerfDq6emGJ3/rNUt4=;
 b=ijL6RYLsuAm1ShqiYMcAtjP9tpyTcr8K5gnLWQDdEhVxNabMY1WYEQetkKBv4Qyebf
 mkbeM8prSQz4H/2PDeUry32vIKbP825CBmSL4VprSwKrI80cOo6k7wjMkO0DxDJvW1MD
 43HwMA+BFDyUFddMpGTs4PDXhkhEX+MI10QWDl5aIwNkjWIcZqbZlUCP4EJcYCkURrdU
 D5eZCCWrvQuRl2pD+cu2xOegi3eW8QHOA9s6dHxCoqJipDNz1seRAI5sJWGFsg0Elwg7
 GBEli2QLr7ao9KCdJbdacED41aaahd6SdVwBqVwE9kwwp2cT0q9NwXqr4TjBnjekXP16
 yOmQ==
X-Gm-Message-State: AOAM530qp+Q2L5DGMFPBIHopdHl/dPiTKMpjAS2SAKPqg2ViadMh3QGa
 mgN/y4twFGN2iEHGxbHp54cusleIeEsFYg==
X-Google-Smtp-Source: ABdhPJx3i2IuPuT9TTEr4+HcePxBWtCXhbxJlcK9d5H7rjek88uYlHymnDUBjuVQ0eGar2lOMI+hzQ==
X-Received: by 2002:a05:6214:29ef:: with SMTP id
 jv15mr7730364qvb.124.1642220304540; 
 Fri, 14 Jan 2022 20:18:24 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id x16sm4758999qko.15.2022.01.14.20.18.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Jan 2022 20:18:24 -0800 (PST)
Date: Fri, 14 Jan 2022 22:15:08 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: grub-devel@gnu.org, Daniel Axtens <dja@axtens.net>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: Powerpc grub_func_test never exits
Message-ID: <20220114220939.40ead897@crass-HP-ZBook-15-G2>
In-Reply-To: <2b3d26be-2220-fd1c-ee42-2ab056f9bc8e@physik.fu-berlin.de>
References: <20220107183404.6f44d9ba@crass-HP-ZBook-15-G2>
 <4b8b0ee1-d953-ce0a-b60a-848f375b5298@physik.fu-berlin.de>
 <40540d53-56ea-b57a-f7c3-fdcffbebb5a1@physik.fu-berlin.de>
 <20220114155951.16569697@crass-HP-ZBook-15-G2>
 <2b3d26be-2220-fd1c-ee42-2ab056f9bc8e@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f35
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf35.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 15 Jan 2022 04:18:28 -0000

On Fri, 14 Jan 2022 23:05:01 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> Hi Glenn!
> 
> On 1/14/22 22:59, Glenn Washburn wrote:
> > On Fri, 14 Jan 2022 09:48:56 +0100
> >
> > Hi Adrian, thanks for testing this for me.
> 
> You're welcome!
>  
> >> On 1/14/22 09:45, John Paul Adrian Glaubitz wrote:
> >>> I have burnt the ISO to a CD-R now and booted my iBook G4 with it.
> >>>
> >>> It boots but gets stuck at "Welcome to GRUB!". I can hear CD-ROM access noises
> >>> from time to time but no changes on the screen so far. I'll let it running
> >>> for some time.
> >>
> >> OK, so the machine just shut itself off. There was no other output besides the
> >> message "Welcome to GRUB!", but I assume that is as expected and the tests run
> >> silently, then shut the machine off.
> >>
> >> So, it seems to work on real hardware.
> > 
> > I forgot the output gets sent to the serial port, so that's why you
> > don't see anything. That's good that it works (ie shuts itself down).
> > That leads me to believe there's a bug in PowerPC Open Firmware.
> 
> Ah, serial output indeed explains why I didn't see anything. The problem is that
> this is an iBook G4 which doesn't have a serial output I could use, so output
> to the framebuffer would be better.

Agreed, the ISO was created by the make check tests which output to
serial so it can see if the output was expected. I wouldn't want to
modify the ISO for your test (at least for the initial test) to make
sure that your results wouldn't be tainted by some change caused by
mucking with the ISO.

Glenn

