Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noxrs-0000vj-Hk
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 21:43:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53774)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noxrq-0000vL-If
 for grub-devel@gnu.org; Wed, 11 May 2022 21:43:50 -0400
Received: from mail-vs1-xe36.google.com ([2607:f8b0:4864:20::e36]:38866)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noxro-0005zQ-61
 for grub-devel@gnu.org; Wed, 11 May 2022 21:43:50 -0400
Received: by mail-vs1-xe36.google.com with SMTP id q2so3754653vsr.5
 for <grub-devel@gnu.org>; Wed, 11 May 2022 18:43:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=/9wwOeKL5WlglauzB4CEpKtE4TCcErerApfK0KWqIdk=;
 b=46VPapFpXhrzvJnbyDos4mqux+3Jwp3J4VuiUh2Us9jzbKo+aUfnP+sabVPO4BgbYp
 /YAxHR6kWG5tGLwq9e4GJOVHB9W/69aijrhvJc1/8LzZD9voNoDnzLWc3lgaEIdsHC+X
 Fmh3nFcA+SbI5f19cwh6LatyeEnZypyd+wDfaTSVNA3sYYDmUL8uFIlTlkL2YDdmSmLm
 kSk1sXKK4f76DNTfLQ/2LL1jSEGP3+fvAduCr0Rp6soYSNSZHjMAzzrW7LfsfGM7puEn
 r4bwQX5v8CugmpS/7hh6GyjCTHd4bhfl8Tkle3qgml4PSoUnd4t4hU5VEbJJ+xytDlo+
 9C/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=/9wwOeKL5WlglauzB4CEpKtE4TCcErerApfK0KWqIdk=;
 b=Nehn1z9TjVLnGW64XEYQ05eBWF14fzjajqO8PwQ2oxWD4jFty1Ww00PzQaqpe7LisJ
 hJlI1/+Zqzfz4pDQ/wOS7ZAv4GBMlg8Uv1uLZXKABIOZTS13RdqDOvdYTF9fKMJ8/mKZ
 YViJb2gtDaEhHBJu0xCpRHWvYGvb9w5U/zKhz+jwLCXniG9C3WnHsCY75O5CkMRaVw2T
 0pcAaH95GXkvanecSt4an3Zl1zk4xENMzdo3kJzN7NugTpqRbEb6HB43DsGTa2KiJjTO
 dxzey1Y9yJujCJxsa40AqmgZSnsRiGqEf5AbY7xK7WiyBRqG95gaGTIR03kwAVpp51r1
 iGvg==
X-Gm-Message-State: AOAM532Q9MzpGI5g+YKQaZFwmfo2L8AIWMKxf5GP2c98GyG8+PPSROp5
 ByhxHX2dtZITlsP+9qhH9CdIxormfrduSzT6
X-Google-Smtp-Source: ABdhPJy5kfyGjzxOdbREc8rBQpDxc3MQPZDQQGCqD60EW4SfMWr3SRC8uFtc9eykMEQaTvNQ0nfPUQ==
X-Received: by 2002:a67:ee90:0:b0:32a:6b7f:777c with SMTP id
 n16-20020a67ee90000000b0032a6b7f777cmr15519809vsp.83.1652319825663; 
 Wed, 11 May 2022 18:43:45 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 c17-20020a67c411000000b0032d275e691csm420887vsk.28.2022.05.11.18.43.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 May 2022 18:43:45 -0700 (PDT)
Date: Wed, 11 May 2022 20:43:38 -0500
From: Glenn Washburn <development@efficientek.com>
To: Gerd Hoffmann <kraxel@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] efi: Set text-mode console resolution to maximum supported
Message-ID: <20220511204338.0b7dffa9@crass-HP-ZBook-15-G2>
In-Reply-To: <20220510115708.s2sd6kxmb5mlexov@sirius.home.kraxel.org>
References: <20220506094617.1258175-1-development@efficientek.com>
 <20220506103952.butnu2lrlkcx6kue@sirius.home.kraxel.org>
 <20220506195915.2d4f9de3@crass-HP-ZBook-15-G2>
 <20220510115708.s2sd6kxmb5mlexov@sirius.home.kraxel.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e36;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe36.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 12 May 2022 01:43:50 -0000

On Tue, 10 May 2022 13:57:08 +0200
Gerd Hoffmann <kraxel@redhat.com> wrote:

> On Fri, May 06, 2022 at 07:59:15PM -0500, Glenn Washburn wrote:
> > Hi Gerd,
> > 
> > Thanks for taking a look at the patch.
> > 
> > On Fri, 6 May 2022 12:39:52 +0200
> > Gerd Hoffmann <kraxel@redhat.com> wrote:
> > 
> > >   Hi,
> > > 
> > > > On some buggy EFI firmwares, GRUB is started with the console resolution
> > > > set to the maximum but the output console EFI object has the mode set as
> > > > 0, which is the minimum supported mode of 80x25 characters. This causes
> > > > strange behavior at the GRUB shell where output can fill the screen, but
> > > > the prompt is at line 80 in the middle of the screen.
> > > 
> > > This behavior might not be ideal, but it's clearly within the specs and
> > > not buggy.  What firmware do you talk about btw?
> > 
> > I have only a cursory understanding of the spec and fairly new to EFI.
> > Could you elaborate on which spec(s) and where this behavior is
> > described? 
> 
> Well, 80x25 is the only text mode which must be supported by the
> firmware.  Supporting larger modes is optional.
> 
> I think the firmware is also free to choose the default text mode,
> and the implementations I've seen so far seem to be conservative
> and use 80x25 or 80x50 by default even in case the screen is larger.

That kind of surprises me. When in mode 80x25 or 80x50 is the display
not at its native resolution? For instance, when I put mine into 80x25,
the display is clearly not at its native resolution, and not even the
full physical screen is used, unlike at native resolution. The display
is in a box centered on the physical display and the character glyphs
are much larger and visibly more pixelated. In your experience, are
other firmwares at 80x25 using native resolution or like mine some lower
resolution? My surprise is that firmware authors would want the default
display to look like that (maybe they don't care because its not
considered user-facing). 

Another interesting thing I just found out is that the text is
displayed much faster in 80x25 mode. I have 4 available modes 80x25,
120x36, 128x40, and 240x80 (or there abouts, going off memory). To test
the speed, I'm cating a largish file, and doing a wall clock time. It
seems that speed scales proportionally to the mode area size, maybe
quadratically. So the max mode is much longer than the min mode, like
5-6 times longer. This despite the min mode writing more lines because
of line wrapping. When running with debug=all there are times I've had
to just reboot. So it seems I can't have the best of both worlds, a
large display and fast text output.

> > Trying to make sense of your assertion, my inexperienced reading of
> > some relevant (but perhaps not all relevant) portions of the spec lead
> > me to conclude that this behavior may not violate the spec because the
> > spec isn't very clear on this. For instance, looking at the UEFI 2.9
> > version of the spec in section 12.4 on page 454 in table 12-4 "EFI
> > Cursor Location/Advance Rules" there is reference to "bottom of the
> > display". What is the display? Does being in a particular "mode" of
> > cols x rows dimensions encompass all the pixels of the physical screen?
> > If it doesn't, is the display all the pixels or just the ones being
> > used for the columns x rows character output of a particular mode?
> 
> Typically text mode uses a windows centered on the GOP.  That is at
> least what standared edk2 is doing and also the behavior you can see
> when using ovmf in qemu.

I'm not sure I understand this. I assume by GOP you're referring to
UEFI's Graphics Output Protocol. But we're not using that here. Unless
you're saying that the GOP is used internally by the firmware for
some text modes.

> > To be more verbose as to the issue I'm seeing, the computer boots to
> > GRUB with the display resolution at native, 1920x1080, but only uses
> > what appears to be the top left 800x600 pixels for the 80x25 text mode
> > _initially_. So running "lsmod", for instance, uses the full height of
> > the screen when outputing text and the screen starts scrolling at the
> > bottom of the screen. But when it finished the GRUB shell prompt is
> > about midway down from the top and typing overwrites some of lsmod
> > output.
> 
> That sounds buggy indeed.  I've never seen such behavior on a graphical
> screen.  It sounds like the behavior I see when using efi shell on a
> serial console with the xterm having more lines than efi text mode.

Yes, I can imagine that being similar. I wonder if this can be detected
by setting the cursor position to the last row and first column,
calling OutputString() with the string "\n", then checking the current
cursor position in mode to see if its greater than the max line number
for this mode. If that works, keep writing "\n" until the current
cursor line number stops changing, then search for a mode with that
number of rows and set to that mode. I'm not sure I care to do the work
of writing and testing that though. So this might be a theoretical
exercise for the time being.

> > I'm also curious if anyone has seen issues with the largest area text
> > mode mode. Is there a problem with doing that this patch intends?
> 
> Hmm, good question.  Can't see problems offfhand, but you never know
> what corner cases people run into.
> 
> > Ultimately, I think it would be nice to have a key sequence that
> > raises and lowers the mode so that if the largest mode is not usable
> > for some reason, the user has a blind way out. I've created another
> > patch to add a command called efitextmode, which is very similar to the
> > EFI Shell's "mode" command. But that doesn't solve the issue just
> > mentioned.
> 
> Adding a command for that sounds like a better option, it's much easier
> for users to deal with it should this cause any problems because you
> only need to change the config file, not recompile the bootloader.

I was thinking both and. Its nice to automatically use the highest mode
because that should be the native resolution, so it will look nicer,
and more of the screen will be available. I'm not sure the common user
will even have an idea that the text mode can be changed. I certainly
didn't until a couple weeks ago when I stumbled on EFI Shell's "mode"
command. However, now I'm seeing that this is not an unambiguous win.
So I'm tending to agree with you for the patch in its current state. I
think it might be worth it if we could selectively run this code when
this specific bug is detected.

> The command could also accept 'min' and 'max' as argument (in addition
> to specific modes).

I like this idea. "min" seems unnecessary because that's always 0
according to the spec, but may be more user friendly. I'll add them
both.

Glenn

