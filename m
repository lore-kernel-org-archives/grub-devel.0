Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8p0F-0001KE-C6
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 12:32:43 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33048)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1h8p0D-0001K8-3Z
	for grub-devel@gnu.org; Tue, 26 Mar 2019 12:32:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1h8p0B-0007qm-WE
	for grub-devel@gnu.org; Tue, 26 Mar 2019 12:32:41 -0400
Received: from mail-oi1-x235.google.com ([2607:f8b0:4864:20::235]:40783)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bruce.dubbs@gmail.com>)
	id 1h8p0B-0007q2-K0
	for grub-devel@gnu.org; Tue, 26 Mar 2019 12:32:39 -0400
Received: by mail-oi1-x235.google.com with SMTP id 3so10419686oir.7
	for <grub-devel@gnu.org>; Tue, 26 Mar 2019 09:32:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-language:content-transfer-encoding;
	bh=/e8x/VRVWpcxtLznFvjwqYj7PoqeM53sdyn6WqY7SGg=;
	b=h2sxDvOKBpppM/eY3tkUTMlk5JErLbKMTdeOjOjW72IDGxcCDMhtFewKO2G6uG0mY5
	6g24qJBBTeM3cYulb7xZM3M1gExUuzQRqJ1L2Laj+wrJOdmo2tHRyKo81MMwF4GVL/vx
	n17T65ZxkVEGxMUwMvGx4lqx1hvjuyS+STesT/r42XIxzkTrqh0X9ELedvlTB68QmJJh
	73mXnycQUxLYomVKQdkRnMim8bN2OjSNNxXbRv7gYwUhrFM2p6H3EYoHyZs5rEGbLgPo
	gO+I4XHbXg6itdTOePB4aHdl8B82NxjhCXdvORe68DWeWjrqXY2qJG6vchdxwBNFWLg4
	VIRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-language:content-transfer-encoding;
	bh=/e8x/VRVWpcxtLznFvjwqYj7PoqeM53sdyn6WqY7SGg=;
	b=AEHFODcekMjUSb9ZYM2NctM5yyTJmMrot+ashOHRnQxje+yjNEfhsl09BakizPzVlc
	282cD/AEKCYVigPaRxI/0ufMfrAQJMYh7Sr9w9UjXO1d4UgW006hqmECL1h6KgT551db
	35SLzyUa64YF175e6KBxUflzG8VsWzjOdHQIR/XU845HfsskELURd5T2dGEyJ2kwjpIn
	xOIQ1FY1j+CGCZUpkwegAgAntn0k/5gAy++WLPULqaxDA71sYS9+ocAo/C/FmBBHXkto
	bLNqtgWDHfEzRPjxfzFXal/NKK15n61liIMgXZ9MfgkPQTg+O4l7XkDfydUyGkxW+u7u
	Xv+A==
X-Gm-Message-State: APjAAAUxMMXL3Vg3Sxbzlct5pyZ39eM2T7FEstrcunmQkROsPcCZlnj7
	HNM5k9qBvTCjtzBV9qUhHiw2R/jA
X-Google-Smtp-Source: APXvYqyp5QIPTNeDeAtmPlv0WiMNqXZT3BVuv6bEg1omvpCT4k01DTaNXOiA9TcUkjZwWEjoj2stKA==
X-Received: by 2002:aca:3ac5:: with SMTP id h188mr15398846oia.11.1553617957881;
	Tue, 26 Mar 2019 09:32:37 -0700 (PDT)
Received: from [192.168.0.84] (cpe-70-123-227-116.satx.res.rr.com.
	[70.123.227.116])
	by smtp.gmail.com with ESMTPSA id g1sm7750946otl.78.2019.03.26.09.32.36
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 26 Mar 2019 09:32:37 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Bruce Dubbs <bruce.dubbs@gmail.com>
Subject: GRUB version numbering.
Message-ID: <f82b1115-90ce-f2ba-7834-6455d05c66e1@gmail.com>
Date: Tue, 26 Mar 2019 11:32:36 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.5.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::235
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
X-List-Received-Date: Tue, 26 Mar 2019 16:32:42 -0000

I have been following the grub-devel list for many years.  It is my 
understanding that release of the next stable version of GRUB is imminent.

That is great.  grub-1.99 was in 2011, grub-2.00 in 2012, and grub-2.02 
in 2017.

May I suggest that the number of changes introduced in the last two 
years indicate a more substantive number bump.  Generally most open 
source packages have a numbering scheme in the form of major.minor.patch.

Would the changes introduced be sufficient to create the next stable 
version to be 3.0.0?  Or perhaps 2.1.0?  This would provide users an 
indication of the scope of the change just by looking at the version 
number. It would also encourage more rapid releases as new functionality 
is put into the package or bugs are fixed.

Don't get me wrong.  Packages can release too frequently from my 
perspective.  Indeed, the Linux kernel outputs about two 'stable' 
releases a week.  That is hardly 'stable'.  For a package like GRUB, a 
release every six months on a schedule would be ideal, but that may not 
be best for this package.

In any case, I appreciate and consideration you may give to this proposal.

   -- Bruce Dubbs
      linuxfromscratch.org

