Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRXsJ-0001jz-7U
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2020 05:10:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38884)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <matorola@gmail.com>) id 1jRXsE-0001hl-V3
 for grub-devel@gnu.org; Thu, 23 Apr 2020 05:10:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <matorola@gmail.com>) id 1jRXsE-0007qX-CN
 for grub-devel@gnu.org; Thu, 23 Apr 2020 05:10:22 -0400
Received: from mail-ej1-x644.google.com ([2a00:1450:4864:20::644]:41825)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <matorola@gmail.com>)
 id 1jRXsD-0007jg-TO
 for grub-devel@gnu.org; Thu, 23 Apr 2020 05:10:22 -0400
Received: by mail-ej1-x644.google.com with SMTP id x1so4148146ejd.8
 for <grub-devel@gnu.org>; Thu, 23 Apr 2020 02:10:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=/4PEF7mtFZC1je0XbP9Qf+LYU9tuniZOU7+qsZpndN0=;
 b=YkcC+kiPWIux4BX6Cijo84ZVn7LxK3HFdupArc4TewDuz272z7IPtQ/Xhj05z+p6ks
 m49PlEGz2egZsggVFgckOIbh7/KCYTP/wmqdEPi/cPqf6Hu2YmS2VBicYY2OsJneVmbG
 /kIj2Qm2c2lG4Ncnklp3YhkPmGzD08S4NYpdwzMdG5F+G3eSMK7sg2ScIS4WaEmmL3+w
 qspJEfxya5RbWoVHz7xhwuAoRjIY/o862sA98yRSnQQrV38m16ZpQNQNkiY/kT+2fm7s
 utl5n2up+MSUjN/5ppp9G4HpllV2Eincnky0YtNVC2nJpPGVYcQl7vdqGGmf8UNzyc7x
 3piA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=/4PEF7mtFZC1je0XbP9Qf+LYU9tuniZOU7+qsZpndN0=;
 b=ZIJpOB0/CqoM16LDW5uatfSH++0weMRk0Big058ck9fUVePE/OhIfotjwv03csfM2l
 gaXfDvJRkN+XymtzYlOpNm796jxfbhBfRn5N0XjYWNRnLgF4g1FiwsWhAxe0hci+r5us
 M7A2cVLCzAr95XtC/RG+94QivwmKA9eYxxsZ7RcmVSo3qAwLQ8uugwJl2Kex2Y/c/35F
 W9otOYfux3j/5s8uZOIQOSj/ORra8+tN14qeoCfw31FSufggqCPuXl73If0rbLpHBYhl
 j5Z8dAqBZmQiY4+M5PLR1WdrfwNNhevcg5tHsYCHjrHFxnzGBZ0JJi6gBwssG6QmZAyW
 zGjg==
X-Gm-Message-State: AGi0PuZXo+bfb4LKjk3htWXIYWWqzFZn7bRqHBA5XXmNHvdFlrDGBGED
 yiBIw030AOyuuqdTBHssxTT0605RvVSgv0Vlp+fmZQ==
X-Google-Smtp-Source: APiQypKwyfF/VWTTMfZtkwZtI9zwrrTKFWaJEcAD7ChUAE+EGdheQm3Erw3EhVpK/uOhNcQ92cUa8C+Afe5gsYOkdvI=
X-Received: by 2002:a17:906:3048:: with SMTP id
 d8mr1843528ejd.97.1587633018282; 
 Thu, 23 Apr 2020 02:10:18 -0700 (PDT)
MIME-Version: 1.0
References: <20190730081105.GA19472@yogzotot>
 <c428d464-416c-4d2e-4d57-e7a26f8c69dd@physik.fu-berlin.de>
 <CADxRZqxsMWxdJDecGavZr4p0rNdhDEQ-shW=s0R1SNUUQcODEw@mail.gmail.com>
In-Reply-To: <CADxRZqxsMWxdJDecGavZr4p0rNdhDEQ-shW=s0R1SNUUQcODEw@mail.gmail.com>
From: Anatoly Pugachev <matorola@gmail.com>
Date: Thu, 23 Apr 2020 12:10:07 +0300
Message-ID: <CADxRZqyJms92WAFVdSWR-zBxFy4uC_xFZv0hbASLaZnASrv6RA@mail.gmail.com>
Subject: Re: [PATCH] Don't run f2fs test on systems with PAGE_SIZE > 4KB
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::644;
 envelope-from=matorola@gmail.com; helo=mail-ej1-x644.google.com
X-detected-operating-system: by eggs.gnu.org: Error: [-] PROGRAM ABORT :
 Malformed IPv6 address (bad octet value).
 Location : parse_addr6(), p0f-client.c:67
X-Received-From: 2a00:1450:4864:20::644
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
X-List-Received-Date: Thu, 23 Apr 2020 09:10:23 -0000

On Tue, Jul 30, 2019 at 3:10 PM Anatoly Pugachev <matorola@gmail.com> wrote:
>
> On Tue, Jul 30, 2019 at 1:00 PM John Paul Adrian Glaubitz
> <glaubitz@physik.fu-berlin.de> wrote:
> > On 7/30/19 10:11 AM, Anatoly Pugachev wrote:
> > > don't run f2fs test on systems with PAGE_SIZE > 4096 bytes.
> > > Since f2fs is not supported on this systems (can't mount f2fs filesystem).
> >
> > Some spelling fixes and re-phrasing suggestion:
> >
> > > Don't run f2fs tests on systems with PAGE_SIZE > 4096 bytes since f2fs
> > > is not supported on these systems and mounting a f2fs filesystems fails.
> >
> > And:
> >
> > +PAGE_SIZE=$(getconf PAGE_SIZE)
> > +F2FS_BLKSIZE=4096
> > +if [ $PAGE_SIZE > $F2FS_BLKSIZE ]; then
> > + printf "F2FS not supported on PAGE_SIZE(%d) != %d\n" $PAGE_SIZE $F2FS_BLKSIZE
> >           ^^^^
> >   I would write "f2fs" in lower case here for consistency with the rest of the script.
> >
> > + exit 77
> > +fi
>
> Adrian,
>
> thanks. Attached v2 patch.


Any chance this could be merged ? Thanks.

