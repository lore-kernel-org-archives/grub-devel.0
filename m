Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1isR60-00087J-Nb
	for mharc-grub-devel@gnu.org; Fri, 17 Jan 2020 07:51:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:44077)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <leif@nuviainc.com>) id 1isR5x-00086t-Q8
 for grub-devel@gnu.org; Fri, 17 Jan 2020 07:51:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <leif@nuviainc.com>) id 1isR5w-0002EE-Oq
 for grub-devel@gnu.org; Fri, 17 Jan 2020 07:51:25 -0500
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:55151)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <leif@nuviainc.com>) id 1isR5w-0002D3-9p
 for grub-devel@gnu.org; Fri, 17 Jan 2020 07:51:24 -0500
Received: by mail-wm1-x342.google.com with SMTP id b19so7311257wmj.4
 for <grub-devel@gnu.org>; Fri, 17 Jan 2020 04:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nuviainc-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:content-transfer-encoding:in-reply-to
 :user-agent; bh=E/Zn0oQMRoXSFoBvze4T5pP9uHzfBt/pSyCU4lCpli4=;
 b=Cm6pitKA/0v1DUO47ouqJS8Ua9KVgoeTtGILYWrfD+JfMh2D4aVLlyZGTS+jypCGkh
 Oc1zYywgaRj25k6HO1B8VQxUAPdVOTLEFIBeTwPGGV1XwalYb+LCvQI0VFiOIQGTw55k
 D0AGvfkmwVqjlnq0h2gD4KU7TZzkIdSckI4FdSxo2OpGGrkVvrqfQf4rGRh6ivpy+XoP
 c/Xkv2kKyPoGl2ZXtHynrultGZvGOE0Avb+zbW/qAFPA4t7Tmn8IPSkIpTawI7LWrJXe
 BI1M0X2cTkds4lEELwerea4jkjtcXW31h3ZV0YwWulqJUYoT7M1Ox1nclBUwsIoXuX/P
 D+Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:content-transfer-encoding
 :in-reply-to:user-agent;
 bh=E/Zn0oQMRoXSFoBvze4T5pP9uHzfBt/pSyCU4lCpli4=;
 b=osqYSYIYHDPnO48+6Qz4DSOceOJm364nj3Om1q7kePgObMhJpFphwU6fVi4nTw2c0j
 mkX9ltxNvjTgY6YcUxL+v+JiLZ/ahvDRFgKhChO8pahPOQYFI3XzXIUOGBHl2TnUaKDq
 Jg+cSIhsy55Jwz1zc8LjnN8c0IIMbmjPL8S3mq3C1VTt/8WKbNtJDS2siKsocKmG5mem
 SzfQdPCkdyrg1XCO8G8Ehz8KZ1JUB5vdc9KqA1qLqypqVb/SjUvgXuB8edl1kkyTBCey
 c5bADGbfTrZrLfcXQDf+h1MTdMOgRqcxtIeKDeX5LxMawWlhRYR2+OHOX9loEOFyA9mk
 aqpw==
X-Gm-Message-State: APjAAAX51/Svt/AKsZHOo7En4UfZmHtG0NKNmhQmL63T+X5rEl46AlSe
 3NUck/COUMrnn8VstkXjRtacqQ==
X-Google-Smtp-Source: APXvYqzcAuuFmbZT+YrwWIWgwMUmH6OE832MdHK515qKBp0yI111H2hP3OSvIx7zVTAN+22b9CnIew==
X-Received: by 2002:a7b:c00c:: with SMTP id c12mr4512734wmb.174.1579265483072; 
 Fri, 17 Jan 2020 04:51:23 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
 [2a00:1098:0:86:1000:23:0:2])
 by smtp.gmail.com with ESMTPSA id i8sm35027313wro.47.2020.01.17.04.51.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Jan 2020 04:51:22 -0800 (PST)
Date: Fri, 17 Jan 2020 12:51:21 +0000
From: Leif Lindholm <leif@nuviainc.com>
To: Atish Patra <Atish.Patra@wdc.com>
Cc: Alexander Graf <agraf@csgraf.de>, Chester Lin <clin@suse.com>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "daniel.kiper@oracle.com" <daniel.kiper@oracle.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Anup Patel <Anup.Patel@wdc.com>
Subject: Re: [EXTERNAL] Re: [PATCH 0/2] Implement a grub loader for RISC-V
 LINUX
Message-ID: <20200117125121.GG15141@bivouac.eciton.net>
References: <20200116102106.25136-1-clin@suse.com>
 <7c83c37a-dcf7-a45f-0d9a-bc0afa2d0841@csgraf.de>
 <58767C06-7D5E-4A7B-A5C0-B6D7C88FC572@wdc.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <58767C06-7D5E-4A7B-A5C0-B6D7C88FC572@wdc.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::342
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 17 Jan 2020 12:51:27 -0000

On Thu, Jan 16, 2020 at 13:14:39 +0000, Atish Patra wrote:
> > Thanks a lot for tackling this problem - it's been on the back
> burner for way too long :). Unfortunately this patch set loads grub
> via UEFI, but then does not execute Linux using the UEFI
> protocol. While that's a nice hack for starters, it severely limits
> the extensibility of the boot flow going forward.
>
> > IIRC either Anup or Atish wanted to work on a UEFI boot stub for
> > Linux. We could then just unify the ARM and RISC-V UEFI boot paths
> > in grub and use that common code to run Linux via the UEFI stub.
> 
> Yes. I am working on it. In fact, I got Linux kernel booting via
> bootefi command last week. I have tried to use as much as ARM stub
> code possible which will help in unifying them in future.
> 
> I am yet to add UEFI run time services. But I was thinking to post a
> RFC series with EFI stub code first and work on run time services
> after that. Let me know if you think that’s not a good idea.

Absolutely. Could you cc me when you send that to linux-efi list?

FWIW, I intend to get back to unifying the RISV-V linux loader back
into the one that started as the arm64 one. But I have recently
changed jobs, and there is some paperwork to sort out with the FSF.

Best Regards,

Leif

