Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ib7VI-0003Xz-CS
	for mharc-grub-devel@gnu.org; Sat, 30 Nov 2019 13:30:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43593)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <chris@colorremedies.com>) id 1ib7V4-0002iC-Q4
 for grub-devel@gnu.org; Sat, 30 Nov 2019 13:29:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <chris@colorremedies.com>) id 1ib6eC-0003s0-No
 for grub-devel@gnu.org; Sat, 30 Nov 2019 12:35:11 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434]:45410)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <chris@colorremedies.com>)
 id 1ib6eB-00018d-WF
 for grub-devel@gnu.org; Sat, 30 Nov 2019 12:35:08 -0500
Received: by mail-wr1-x434.google.com with SMTP id j42so12911677wrj.12
 for <grub-devel@gnu.org>; Sat, 30 Nov 2019 09:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=Ui3XdCXQLBjrWP3gaBTmOhZmsNE3hAhAypn7IfAy148=;
 b=ZNs3zC08dv1tQcDYhDRLNKU1jlylpXX0Lar212MglFzcjYZVI3NjxK5boDRo39b2ag
 1VdUmZzwUFBdP3kBRRjbbeY+Uo0tubkFCKftrmqHlPwm/OEvDEF16SCg3DCNU+quOiJ8
 vyCOwilry9saWd9j5seRiYn7W82VsmXk8LVWyc7F7hTR5U6pEmhjLD6ToUYkunu4kU2M
 pWOOIT47T7Q3CSSRYbij/2m7c1uc9D7Ebvelc24mEZp3R/Li+M5NaPVE1OTWTJmssQqa
 R3vtxocxbw8xD4CqPzRW+bgN6ekYlRNRDR4CvNHXB0f/EJcBMOjQ1ZPwWIb4kpabee5W
 KXgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=Ui3XdCXQLBjrWP3gaBTmOhZmsNE3hAhAypn7IfAy148=;
 b=dqFGPssJIZS5OF+xHWqKHp1ohd+T0Ic00uzOOz7euHYvXfGaPs44r7HrI8RKLtuWSU
 rOus46epR52xJWOMA/tiKbCvHIkIda8s9rhw/LWkcBVKDeRkqRHiV0cshhWG9BbFNGhV
 Fh0O09uKjkEX+5GxyjHgcpXm94XA+FKlqfJL8sUeQgTCptoP8+3hT1kOJBJ4cEbaDAFH
 +zPURO4kBB8NdSIaEA5XYm4dzK2fP1ID6QaJg1O/8ofD2dR4h/rRv8erUNZZ+tLc/QAh
 2a18v1k6NPiD1lbdCMjSvEse7XLUY8TbFH6KlGMcW36B8MbIAvKrH9BBJUa7DSXZL89Z
 zVRA==
X-Gm-Message-State: APjAAAXyVrh1sF4hbCO1M+/q0PbjhfjF5ErgEy00azVe4gMdjM8YzUeW
 xIGPAksIWtoT7IfZt2wOXoKacgk++R/kA2RRVgPIdA==
X-Google-Smtp-Source: APXvYqw/6K8IaOJRbCIOGcxRO4iaK0jx83FEZbr465Mw6RjhWxYkD7EIEx48+pcdu9S3u7vqWdWwJkmQ6BtpI4d7DfU=
X-Received: by 2002:adf:da52:: with SMTP id r18mr10168014wrl.167.1575135186249; 
 Sat, 30 Nov 2019 09:33:06 -0800 (PST)
MIME-Version: 1.0
References: <CAJCQCtQEgmhSmxgfZMjo0DrKVMPbqEyMisxM1gHuNHVPLfSNDA@mail.gmail.com>
In-Reply-To: <CAJCQCtQEgmhSmxgfZMjo0DrKVMPbqEyMisxM1gHuNHVPLfSNDA@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Sat, 30 Nov 2019 10:32:50 -0700
Message-ID: <CAJCQCtRwz41cCB8qPB2Yw3ncZVk=3OSZA8iWPiRzJ4xh8Pudaw@mail.gmail.com>
Subject: Re: phantom drives in GRUB on Apple Macbook Pro
To: Chris Murphy <lists@colorremedies.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::434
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
X-List-Received-Date: Sat, 30 Nov 2019 18:29:51 -0000

On Sat, Nov 30, 2019 at 10:02 AM Chris Murphy <lists@colorremedies.com> wrote:

> SSD partition layout:
> 1 FAT32 EFI system partition (unused)
> 2 APFS (macOS)
> 3 HFS+ (used as ESP by Fedora)
> 4 Btrfs, sysroot
> 5 swap
> 6 Btrfs, sysroot

I goofed that up a bit:
1 FAT32 EFI system partition, unused
2 APFS (macOS)
3 HFS+ (used as ESP by Fedora)
4 Btrfs, sysroot
5 Btrfs, sysroot
6 xfs, unused
7 swap, unused

> c. This system has been in this state before (months ago) and
> immediately after removing the 2nd btrfs device, the failure errors
> went away - although I'm still fairly sure the phantom GRUB hdX
> devices were present. Nevertheless I have no proof the two device
> Btrfs is related, and isn't just a coincidence.

I just did a 'btrfs dev rem' to remove the 2nd partition, reboot.
Errors at runtime are now gone. However, the phantom drives remain and
error persists (only when) using ls:

https://photos.app.goo.gl/pnMi2aozHGT1SdLDA


-- 
Chris Murphy

