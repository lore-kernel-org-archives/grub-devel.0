Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1krCKn-0001iN-5E
	for mharc-grub-devel@gnu.org; Sun, 20 Dec 2020 22:58:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39262)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1krCKl-0001iB-Ul
 for grub-devel@gnu.org; Sun, 20 Dec 2020 22:58:07 -0500
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130]:42222)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1krCKj-00059j-Ia
 for grub-devel@gnu.org; Sun, 20 Dec 2020 22:58:07 -0500
Received: by mail-lf1-x130.google.com with SMTP id b26so10868147lff.9
 for <grub-devel@gnu.org>; Sun, 20 Dec 2020 19:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=yU93NrlO0CQe9yHj7utJC6TCIHpRz0pLHs96EuHnOLA=;
 b=02qb5qJ2ZIjhEr7a/vYiXhtCwblxjd8OqO9rgunF0X8u9K/QvwpSlUlNl+WJwpKiqk
 pdvD/xU+Z/iUY3gJQWI9fiuc4NeH3DF3mzn9PDN8sNU7O9xf0cpUwF2c/K3mT4PNisRP
 5W0cNcmQm2jFNLHHqM5yPP68SNhHMJ5ppQwEg0KI9JTBKoxwPLgF5MPqZFrQp26NMtFA
 n4aoD7FGgvusyz32TeOiRpy0DqAYxrJfOQYOvQePPeP+fNaWGma4fFTSG7bLRrSj6oRz
 LBJkB1qj2xFzyW5ECCP5I+4Y7AN1A3qSnL16NgJ5Asv9Dinn829vHXMLK/r1d7FPmygc
 AdEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=yU93NrlO0CQe9yHj7utJC6TCIHpRz0pLHs96EuHnOLA=;
 b=o6Ra5nNj43utUsGtbqpyyUym0XoEwVWG9I3FVIuamlFuX5dKk6833df1r7K6hv3hwe
 BfsK6UJesZz9IEsrYZMxSjTCYu9jCeeoCqSc73EIAI+/R3RZ9wILw8Sw06DGJPyrZL2U
 0mVQtBhd1NM7Dn8ZGPMGEnnMmr5lVPkTSngxuHZt+1RVoSFvskmBbzOU1ptqjXXmEA+Z
 wb86956pGsTtmXf3jlN1pg5IZYGRGJOtnmSfT6l1OJanIf6PFLK8JbaO1Dj1ZPkV3bxk
 gNTY8ZTI3c+7DvI1nos+OjTFZ8dyO+T/Khg8LZDnBsW0yQWS7TrSwM3N0uJjg6fSDkQx
 OVfw==
X-Gm-Message-State: AOAM5303jxJ2kKiqdEAZyUWzDrOzF2Ehr2HjpPSvlClWSjY8drSP1cHk
 r+6wMCsG859EDS5n8L8OcDEJIw==
X-Google-Smtp-Source: ABdhPJzEht0SepBt8PBglnL8R6pHh2bh8QrwMMaIrKHj7jlU8343srP92usT48Odp6p3mi7c4QweVg==
X-Received: by 2002:a2e:9497:: with SMTP id c23mr6562274ljh.362.1608523082990; 
 Sun, 20 Dec 2020 19:58:02 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id v23sm2029054ljg.97.2020.12.20.19.58.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2020 19:58:02 -0800 (PST)
Date: Sun, 20 Dec 2020 21:57:51 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: failing tests on sparc64-ieee1275 target
Message-ID: <20201220215751.7a719bfb@crass-HP-ZBook-15-G2>
In-Reply-To: <f6736293-99e1-fd69-d75b-5e8bf4ef8716@physik.fu-berlin.de>
References: <20201219002902.4490b844@crass-HP-ZBook-15-G2>
 <f6736293-99e1-fd69-d75b-5e8bf4ef8716@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=development@efficientek.com; helo=mail-lf1-x130.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Mon, 21 Dec 2020 03:58:08 -0000

Hi Adrian,

On Sat, 19 Dec 2020 21:53:54 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> Hello!
> 
> On 12/19/20 7:29 AM, Glenn Washburn wrote:
> > I'm running the sparc tests and running into some odd failures. Is
> > anyone running these tests successfully? I've attached the
> > test-suite.log which shows a bash trace of each failing test. There
> > are many failing fs tests with hard errors, those can be ignored.
> > The last 4 tests are the pertinent ones. Also included are the qemu
> > output files. I'll discuss briefly each failing test below in the
> > order which they appear in the log file.
> 
> I don't think we're running the tests on anything besides x86 in
> Debian, but you can check the build logs here:
> 
> > https://buildd.debian.org/status/package.php?p=grub2&suite=sid
> 
> To view a build log, click on any entry in the "Status" column.

Who is "we" here? Debian maintainers for grub2? Thanks for this info.
Looking at the logs for amd64 and i386, the "make check" test are not
actually being run. Are those the tests that you're referring to? I'm I
missing it in the logs? To be clear, I have no issues building for
sparc64.

> FWIW, we're deploying GRUB on Debian/sparc64 without any issues both
> for installation media and hard disks. If you want, you can run the
> tests on real hardware through the GCC compile farm [1].
> 
> Adrian
> 
> > [1] https://gcc.gnu.org/wiki/CompileFarm

Thanks for this suggestion, its been mentioned before and seems like a
pretty cool project. However, I'm failing to see how it could be useful
here. My problem is with the "make check" tests which are setup to be
run in a virtual machine. I could do a build for sparc64 on the compile
farm, but how run I run the tests which require a grub boot? From what
I can tell, the compile farm doesn't allow testing of the boot of a
sparc64 machine. Without virtualization, that would require some kind
of kvm/serial access. How exactly are you thinking I could run the
tests on real hardware through the GCC compile farm?

Glenn

