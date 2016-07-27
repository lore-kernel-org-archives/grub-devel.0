Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bSGak-0001CB-5Y
	for mharc-grub-devel@gnu.org; Wed, 27 Jul 2016 00:37:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45814)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bSGah-0001AR-4H
	for grub-devel@gnu.org; Wed, 27 Jul 2016 00:37:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bSGae-0007Sz-VX
	for grub-devel@gnu.org; Wed, 27 Jul 2016 00:37:06 -0400
Received: from mail-lf0-x22c.google.com ([2a00:1450:4010:c07::22c]:33886)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>)
	id 1bSGaZ-0007Rj-Uy; Wed, 27 Jul 2016 00:37:00 -0400
Received: by mail-lf0-x22c.google.com with SMTP id l69so18779318lfg.1;
	Tue, 26 Jul 2016 21:36:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=wgKRjvpWi0dGRm+8SLqKv42mJV3gSEHWJs93sXaGRiw=;
	b=Jf3D2VetwexZUn/G1Oc1aQgwgb3RwxPu+nVRpBPR4UOauMgChb3bO/3KWvroj5Q9Ck
	C53TE51YMl9Gxqlro0TgrJLezgGoXrexHLezujzErsBlFNZByZsp/9E3XG+8Yj6LTEsz
	DZWTr2RR0vMEeS1xi+LUI8o5FKTDRiNF6KYOYupaCEbFOckG+TED7vaCN5Od2o/AMNbg
	qEPkO++3RnP7XQmlCJGnC5aAYdleiSZkPyfKFzpjZblxH3WR3/ofSR5LIzWDb9BaCy0S
	RQ3OJD3HxM22rUMo+tsd8q9Om7F6nveTeOOikbNBzrsD5mV4TFL8PqCe6hMzZz33rRdU
	sLPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=wgKRjvpWi0dGRm+8SLqKv42mJV3gSEHWJs93sXaGRiw=;
	b=P6WZHLTBxuHQP01eS8QRufzXJJZ8ty3lvq5PCqRv8Hl/DW1bwDyLDS5C/l2uh75atR
	goQU848TnxpnDDWgFz986FZXnsSLUuMONBLMLRWN6jI+Osf5ZXipafd6+rDeynbbskqw
	aumTQXpltI4ElDUHRneQLz+1IXoPJyMgS3K9dgY8cljEFTOHXQBNLmfCd/rTt1YCuaKL
	TZ4wg0HGhcKAOmrMsLMQf1vyirDlImBdbk3juYU7Z80wT2BLUmz/uU4+NNDr2nz37vk2
	TU3WdhpdvVCnJYUZdaX/WlxhcmV9+UVbq9scbTTA1Cyb7AwP2q0NbRAuWDLCP7M+BfAt
	r77Q==
X-Gm-Message-State: AEkoouutFuPUYjpRPco4v9+UHItgw2QWmKD09rcFG3gUZTbvSINtzdBVwCTd5BMytkfswQ==
X-Received: by 10.25.23.99 with SMTP id n96mr11509414lfi.64.1469594218569;
	Tue, 26 Jul 2016 21:36:58 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231])
	by smtp.gmail.com with ESMTPSA id 29sm617205lfu.43.2016.07.26.21.36.57
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 26 Jul 2016 21:36:57 -0700 (PDT)
Subject: Re: video_checksum.c test failure
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <87oa61lmwq.fsf@gnu.org>
Cc: Jan Nieuwenhuizen <janneke@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <58541ba0-a177-f01c-a237-47827ffc4938@gmail.com>
Date: Wed, 27 Jul 2016 07:36:57 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <87oa61lmwq.fsf@gnu.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22c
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
X-List-Received-Date: Wed, 27 Jul 2016 04:37:08 -0000

13.07.2016 15:53, Ludovic Courtès пишет:
> Hello!
> 
> With 2.02~beta3 we’re experiencing the same test failure as described at
> <https://lists.gnu.org/archive/html/grub-devel/2013-11/msg00242.html>.
> This is in an environment that contains a bunch of UTF-8 locales and has
> LC_ALL=en_US.utf8, FWIW.
> 
> Any idea about what could be missing from our build environment, or
> additional info we could provide to investigate?
> 

It verifies exact content of video memory, which in particular depends
on exact fonts used as source of GRUB fonts (of course there could also
be some locale mismatch). So I am afraid this test can pass only on the
system used to generate this video memory content. I think we simply
should disable this test by default.

