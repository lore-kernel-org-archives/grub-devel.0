Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nn8n9-0004z6-7t
	for mharc-grub-devel@gnu.org; Fri, 06 May 2022 20:59:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38582)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nn8n7-0004yY-U1
 for grub-devel@gnu.org; Fri, 06 May 2022 20:59:25 -0400
Received: from mail-vs1-xe33.google.com ([2607:f8b0:4864:20::e33]:40838)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nn8n5-0007bD-M1
 for grub-devel@gnu.org; Fri, 06 May 2022 20:59:25 -0400
Received: by mail-vs1-xe33.google.com with SMTP id y74so8744491vsy.7
 for <grub-devel@gnu.org>; Fri, 06 May 2022 17:59:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=R/pk3HogfFI8P3nYSwHI5J8iX7VYjwEtErD4D1OJhL4=;
 b=cdn5z8rAFZ5ffUvpP+LGmKxiSJzX84fH9JiUt0bo6n4qJiiXlPdeZRgoaox3DD+lfH
 BAgIbYUPggb2Rp8EVpppKo10LptMzHXBKv3PCC8VeniHJK5UeQYRsrBPiomWo5p94Jl+
 yYjju2sb82A7ZXR+FAJQFdq+kIHC/X/DWIo2eYPsWkjVFCeVIgIMVE22K+0RM6moVO6P
 bASm6vVLlgSwCjF9pGNpsdJqqsNc6k4wrYvMwKapa4s4vJePAhBmT7cSInwJ5e2Y+iSX
 wXzXCYn1FycupGeD4Vr11Q7HMFfVNnmZ3F01XX2jrnPXqg+5CwGTmySuV1iwhnHYqfKp
 Fe9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=R/pk3HogfFI8P3nYSwHI5J8iX7VYjwEtErD4D1OJhL4=;
 b=2EUtZdjLFSyGQ95a60drCgRYthYmFKltEhcPHrOkcYHJZ0p8VBDs8DuBRE46pf5ksM
 kaHHpA2ZxnSCeCcWQ+c9EyyVZCSs8f4uyiBYO7XARl3iSTqweORlmfOR4tGbMEdFyTo/
 0nQpkenjCDiARsEVxQ0sgtDWh2LpnUrlEcHGrEZwK0PTbGV28+tBdUVRZclshMH33RB3
 UVhFNOS5F/KRx+4OOXXvqQi3nO8Zb316x9Eo1Nl+krP3TRtTk9OVWraeMyF61+OdDv8H
 4gEGVpBUKkL8tOKZdmICTJ2okzxuIH7DURwhh0OdYKt79Y/5LWXwtpa/t+TTF//3mfSG
 18CA==
X-Gm-Message-State: AOAM532d6b2YA+7+xxN7gNOyILf7LeLehIL99J7sodtakA0EyanGdKSA
 NKRTKr7gp0o7qQ/IwRQOrMWUj+7JEDaJDtQU
X-Google-Smtp-Source: ABdhPJyLvUbBMnuB6kbW7eldH0s2919mVQz4lVbxvtahO15tQyKp24cY1jnPHrhRw9zyjp5Y1PE49w==
X-Received: by 2002:a05:6102:558f:b0:32d:7901:edcc with SMTP id
 dc15-20020a056102558f00b0032d7901edccmr2149644vsb.80.1651885162151; 
 Fri, 06 May 2022 17:59:22 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 f64-20020a1f1f43000000b0034e6f1fd058sm673555vkf.34.2022.05.06.17.59.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 May 2022 17:59:21 -0700 (PDT)
Date: Fri, 6 May 2022 19:59:15 -0500
From: Glenn Washburn <development@efficientek.com>
To: Gerd Hoffmann <kraxel@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] efi: Set text-mode console resolution to maximum supported
Message-ID: <20220506195915.2d4f9de3@crass-HP-ZBook-15-G2>
In-Reply-To: <20220506103952.butnu2lrlkcx6kue@sirius.home.kraxel.org>
References: <20220506094617.1258175-1-development@efficientek.com>
 <20220506103952.butnu2lrlkcx6kue@sirius.home.kraxel.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::e33;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe33.google.com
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
X-List-Received-Date: Sat, 07 May 2022 00:59:26 -0000

Hi Gerd,

Thanks for taking a look at the patch.

On Fri, 6 May 2022 12:39:52 +0200
Gerd Hoffmann <kraxel@redhat.com> wrote:

>   Hi,
>=20
> > On some buggy EFI firmwares, GRUB is started with the console resolution
> > set to the maximum but the output console EFI object has the mode set as
> > 0, which is the minimum supported mode of 80x25 characters. This causes
> > strange behavior at the GRUB shell where output can fill the screen, but
> > the prompt is at line 80 in the middle of the screen.
>=20
> This behavior might not be ideal, but it's clearly within the specs and
> not buggy.  What firmware do you talk about btw?

I have only a cursory understanding of the spec and fairly new to EFI.
Could you elaborate on which spec(s) and where this behavior is
described?=20

Trying to make sense of your assertion, my inexperienced reading of
some relevant (but perhaps not all relevant) portions of the spec lead
me to conclude that this behavior may not violate the spec because the
spec isn't very clear on this. For instance, looking at the UEFI 2.9
version of the spec in section 12.4 on page 454 in table 12-4 "EFI
Cursor Location/Advance Rules" there is reference to "bottom of the
display". What is the display? Does being in a particular "mode" of
cols x rows dimensions encompass all the pixels of the physical screen?
If it doesn't, is the display all the pixels or just the ones being
used for the columns x rows character output of a particular mode?
Suppose that the display is just the pixels used by the particular
mode, then this firmware violates the spec by allowing LF characters to
advance the cursor past the end of the "display" and allow writing of
GRUB generated output there. On the other hand, if the "display" is all
pixels on the screen and the text mode may be a sub-rectangle of that,
then OutputString allows writing outside of the columns x rows of a
given mode, ie for the purposes of the cursor advance rules the firmware
is considering the whole screen as the display but SetCursorPosition()
is limited to a top-left section of the screen. So what would be the
point of having that behavior? Just to limit SetCursorPosition() to a
subset of the screen? May be you can enlighten me on the wisdom of
the spec here (are there some types of hardware displays where this is
useful?).

Another place the spec isn't clear is in section 2.4 at the end of page
450, it says "If the output device is not in a valid text mode at the
time of the EFI_BOOT_SERVICES.HandleProtocol() call, the device is to
indicate that its CurrentMode is =E2=80=931". But nowhere in the spec is
"CurrentMode" defined and a search of the PDF shows that as the only
instance of that string. If I were a betting person, I'd put my money
on "CurrentMode" being the "Mode" member of the struct defined above, or
ConsoleOut->Mode->Mode. It seems to me this is a bug/ambiguity in the
spec.

Looking at the last paragraph on 450 and assuming my guess above as to
the meaning of "CurrentMode", which I could be wrong about, I considered
that the paragraph could be used to justify this behavior. However,
ConsoleOut->Mode->Mode =3D=3D 0, not -1. So the console should be in 80x25
mode (which is kinda is). Its not clear to me that this is relevant
either because GRUB only ever calls EFI_BOOT_SERVICES.HandleProtocol()
on ia64 (not my architecture). So how does GRUB know whether ConsoleOut
is in a valid mode or not? Do we need to call HandleProtocol() on the
ConsoleOutHandle to trigger this? I would think not since ConOut is
support to already be a handle to this interface.

To be more verbose as to the issue I'm seeing, the computer boots to
GRUB with the display resolution at native, 1920x1080, but only uses
what appears to be the top left 800x600 pixels for the 80x25 text mode
_initially_. So running "lsmod", for instance, uses the full height of
the screen when outputing text and the screen starts scrolling at the
bottom of the screen. But when it finished the GRUB shell prompt is
about midway down from the top and typing overwrites some of lsmod
output. Then further output gets mangled with the previous output.
Going to a grub menu interface clears the screen, so I end up having to
exit the shell and re-enter it to get a non-mangled display. A video of
this would be worth million words.

If I set the mode to some other mode and then back to mode 0, which is
the mode its claims to start up in, then there appears to be a screen
resolution change to 640x480 with accompanying giant font with the
screen centered now instead of in the top left corner of the display.
I've yet to figure out a way to get the display back into the weird,
spec-compliant, mode that it starts out in. So if this is some
desirable mode, why can't I get back in to it? And why does it only
happen for default boot entries?

In my case, my firmware behavior seems like a clear bug, I have a hard
time believing that HP firmware devs would chose this behavior. Whether
it violates the spec or not is a separate issue (there can be bugs that
do not violate the spec). I've only seen this undesirable behavior only
manifest when booting a default boot entry. When I choose via the
firmware boot selection screen an EFI app to run and run the same GRUB
EFI app that exhibits the issue when run from default boot selection,
this does not manifest. I get the same behavior for the EDK2 EFI shell
app when it is used as the default boot app. Whether its called a bug
or spec-compliant mis-feature, the important point is that this is
undesirable behavior for GRUB users.

I considered that this may have to do with ConsoleOut and StandardError
being in different modes. It seems like this might be caused by
StandardError being in the maximum mode and ConsoleOut being in the
minimum mode, but it turns out that EFI_BOOT_SERVICES.StdErr is NULL.
This seems to violate the descriptions of StandardErrorHandle
and StdErr in section 4.3, page 95. Changing the mode of ConsoleOut and
not StandardError does nothing but improve the display out.

I'm also curious if anyone has seen issues with the largest area text
mode mode. Is there a problem with doing that this patch intends?
Ultimately, I think it would be nice to have a key sequence that
raises and lowers the mode so that if the largest mode is not usable
for some reason, the user has a blind way out. I've created another
patch to add a command called efitextmode, which is very similar to the
EFI Shell's "mode" command. But that doesn't solve the issue just
mentioned.

The firmware I'm looking at is from Hewlett-Packard for a Zbook G2 15.

> > +  /* Set text-mode resolution to maximum supported */
> > +  o =3D grub_efi_system_table->con_out;
> > +  for (i=3D0, columns_max=3D0, rows_max=3D0, mode_max=3D0; i < o->mode=
->max_mode; i++)
> > +    if (GRUB_EFI_SUCCESS =3D=3D efi_call_4 (o->query_mode, o, o->mode-=
>mode,
> > +                                       &columns, &rows)
> > +       && (columns_max * rows_max) < (columns * rows))
> > +      mode_max =3D i;
> > +
> > +  efi_call_2 (o->set_mode, o, mode_max);
>=20
> This is buggy.  It find the last entry in the mode list.  Which works by
> pure luck because that happens to be the entry you want have in case the
> list is sorted.

Yep, thanks, there's a reason that coding while driving is illegal in
many localities.

Glenn

