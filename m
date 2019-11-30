Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ib7V2-0003RX-Ef
	for mharc-grub-devel@gnu.org; Sat, 30 Nov 2019 13:29:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43953)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <chris@colorremedies.com>) id 1ib7Uz-0003K0-DV
 for grub-devel@gnu.org; Sat, 30 Nov 2019 13:29:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <chris@colorremedies.com>) id 1ib6tF-0007HY-4r
 for grub-devel@gnu.org; Sat, 30 Nov 2019 12:50:47 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d]:40945)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <chris@colorremedies.com>)
 id 1ib6tD-0005I1-VU
 for grub-devel@gnu.org; Sat, 30 Nov 2019 12:50:41 -0500
Received: by mail-wr1-x42d.google.com with SMTP id c14so14195291wrn.7
 for <grub-devel@gnu.org>; Sat, 30 Nov 2019 09:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=0xsrwnMmjTHgK8gijKtz7IKHR0WNW2pIrADmv9+7PH4=;
 b=SJKN8bKc/M4aNnSsUoXBVBnbLhrt97FeQxYmDX5U7NHOpkSOCIjEWQUhmWtFc80k5R
 SxYWMaeXRlEjjRwVcmqCXncZdCxHyJuRMu53ZxgPakfZlGzk0VhgnqwwikPzKZo//lmy
 WmErde1w795NCJt1vmRQDd6GiaioKm55XWoBXf3GjwcVqjeRaEc+1bgPPQYopwrIg+C+
 v+7ORDMIE9MCgDNQSmpz6o/utyehf7TjCRGNVgzFnaiD/9/Jie1AIlC889q3WNQVXIC7
 HIZ54GhYaY3ZcWS91GYvDbnU8vMzDpPA2lC8JAQW/72FbLeeX0EJwYpVlQF6EFU8vOfJ
 B/NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=0xsrwnMmjTHgK8gijKtz7IKHR0WNW2pIrADmv9+7PH4=;
 b=iJD4shwywKJNXuf30wTUhyOXec4PYrPm9XyuXt73BE80vYAjoskvl06iC3OZoG9Rdr
 xxhMmRwgbgor01ZIqCctn0NlwlG1h6NxpWKDHsbUBJyWRtyAEys/eyP3wMlyxk5f5YEZ
 SZoqpJ3mOjzE5hM3I+n5JC/bPE+QkLYchrP9pg57V8I3oU9U4HYrgfXeMTgQKTT/OWPM
 T/zI4h1WjvqI2iDp/Lb4loj+q1CNvymw55rFRq+nd5PmA2WkT9Gp3sbp/LjREKk6qFmx
 vsG6kNjX34NKzkCWyM4hjc5er6HduHmgZJs6dwADucWbWa1jDPBZVPl31MVbFAi653sR
 nbEw==
X-Gm-Message-State: APjAAAWqDj3Fu0SRfzGMsDekGqlyXRPQchoj+c6VVtFJeA23xdalHoS7
 og+4aURv4/31xs3XHKFIwYA3ZXKXBroM5RFtQ3IoPQ==
X-Google-Smtp-Source: APXvYqxm6OzpWRjQAK4YKQ/WInGUIe701DD2FzHr8A8rpJPIC/Pst7JPxgETuRZcUYz32xCEWrPyE6XkZMGL7ZBMhRA=
X-Received: by 2002:adf:8426:: with SMTP id 35mr61334688wrf.262.1575136118820; 
 Sat, 30 Nov 2019 09:48:38 -0800 (PST)
MIME-Version: 1.0
References: <CAJCQCtQEgmhSmxgfZMjo0DrKVMPbqEyMisxM1gHuNHVPLfSNDA@mail.gmail.com>
In-Reply-To: <CAJCQCtQEgmhSmxgfZMjo0DrKVMPbqEyMisxM1gHuNHVPLfSNDA@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Sat, 30 Nov 2019 10:48:23 -0700
Message-ID: <CAJCQCtR6bkBu+KUCc5eghBTY25DtPwSZ8Ap54X84Bd-FcDew-Q@mail.gmail.com>
Subject: Re: phantom drives in GRUB on Apple Macbook Pro
To: Chris Murphy <lists@colorremedies.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::42d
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
X-List-Received-Date: Sat, 30 Nov 2019 18:29:43 -0000

On Sat, Nov 30, 2019 at 10:02 AM Chris Murphy <lists@colorremedies.com> wrote:
>
> Hardware:
> Macboo Pro 8,2 (2001)
> (1) Samsung SSD drive
> (1) internal DVD-ROM drive
> (2) USB 2, nothing external connected but built-in keyboard shows up
> as USB device
> (1) wired ethernet
> firmware,

[    0.000000] DMI: Apple Inc. MacBookPro8,2/Mac-94245A3940C91C80,
BIOS    MBP81.88Z.0050.B00.1804101331 04/10/18


-- 
Chris Murphy

