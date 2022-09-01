Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTocs-00035M-1N
	for mharc-grub-devel@gnu.org; Thu, 01 Sep 2022 14:09:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49838)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <droidbittin@gmail.com>)
 id 1oTocq-00034V-PB
 for grub-devel@gnu.org; Thu, 01 Sep 2022 14:09:12 -0400
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035]:54143)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <droidbittin@gmail.com>)
 id 1oTocl-0005ah-LN
 for grub-devel@gnu.org; Thu, 01 Sep 2022 14:09:11 -0400
Received: by mail-pj1-x1035.google.com with SMTP id q3so14669186pjg.3
 for <grub-devel@gnu.org>; Thu, 01 Sep 2022 11:09:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=cc:to:subject:message-id:date:from:references:in-reply-to
 :mime-version:from:to:cc:subject:date;
 bh=2MCJ0VPO/DB63XGmrJXNl2NVaw2A3dSZNICgbFjiwQ8=;
 b=aeEkw1PdiBoAaPz2Xg11TB7npWE5JwWI9D8XP9G3T9BfekHLNDi3ZiDuReFZIbGhwM
 347LWPpZv/s+0mlr6Mn/zqjwhiZR6zNlqnwvFKuXC4CqK67HEUhb2iEFhAVF2iXLHDu4
 kG2x2+uXZF5qZdOkjZUbTwFSNYyeyi6B00aA4lcJDEFYGKg7su0n1IgZHTpQ+HklYTrm
 OEKgANkhABi9ud5damRPdaouP8OhNQ1+eFBY6S+mNa9ZF2vFxVq8ByZI7qMkNZSlXpxw
 hQagpEGvk4QywLRDKr21AMBISOhR8eOwMbK1PatKcrtRlIJL1iELrO6+gVo5h501ySx5
 3bLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:references:in-reply-to
 :mime-version:x-gm-message-state:from:to:cc:subject:date;
 bh=2MCJ0VPO/DB63XGmrJXNl2NVaw2A3dSZNICgbFjiwQ8=;
 b=41ilGAilVhEI284RhWMuZvueXbAkMxPHrG3t0L1P4BVr+sqCgH9V0MrmY6UqGWFCxQ
 yvHhbprzGMb6BBdIv4pZOhlNYiJiCYbshJw00crh77DUYGaFA/Fk3iPQ46AdO5jKRdjE
 GU/vkZFI9Fm/9iFwCdddobZzmQUvYeI6nkzKWejLv//h58BaY+wqxW2RKy/V04OGwNQP
 7VsJM++/SBYUKCEnEDfc5SLAp18ikSL5QHuXFtJJKIy223ni+8lqzSaRypQYXmI4m7g3
 rr1xONGUu9sEdOgpW8st+mK5stJfDPGn8XqC249ugZBEeWEw3taAQkk4L2vikWggisvP
 3Zgw==
X-Gm-Message-State: ACgBeo0vN93JwR8qpMJbXp0UQA6VZI6oywpKw9UEeOjrOX68MuizkG3/
 4lS20f4Hjd/MjSzCO5sd8oamZgNrSDyEu8PjTI21eEigfa0=
X-Google-Smtp-Source: AA6agR4DibU9Der7JS+OmsE+dcqAen0iCCWXFDNPxhVE6AqRzSp4TlJom0fbB0YcAXlLBJsgRyaQQzjpcT6RCQ4B6FA=
X-Received: by 2002:a17:902:b20a:b0:172:7385:ea63 with SMTP id
 t10-20020a170902b20a00b001727385ea63mr32150686plr.54.1662055744220; Thu, 01
 Sep 2022 11:09:04 -0700 (PDT)
MIME-Version: 1.0
Received: by 2002:a05:7022:612:b0:43:c853:4cf0 with HTTP; Thu, 1 Sep 2022
 11:09:03 -0700 (PDT)
In-Reply-To: <d423c383-50c0-6e20-bfd5-9e6df9d0e631@myiq.de>
References: <d423c383-50c0-6e20-bfd5-9e6df9d0e631@myiq.de>
From: Luna Jernberg <droidbittin@gmail.com>
Date: Thu, 1 Sep 2022 20:09:03 +0200
Message-ID: <CADo9pHgVed3TcE8pN9JFRRy1E5j+EettHVo=UafDYbMwhk9Ajg@mail.gmail.com>
Subject: Re: Slow(er) loading of Grub starting after commit 887f98f0d
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Marcel Langner <langner.marcel@myiq.de>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=droidbittin@gmail.com; helo=mail-pj1-x1035.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 01 Sep 2022 18:09:13 -0000

Have this problem too

On 9/1/22, Marcel Langner via Grub-devel <grub-devel@gnu.org> wrote:
> Hi,
> just subscribed coming from arch forum
> (https://bbs.archlinux.org/viewtopic.php?id=279006) to report slower
> loading of grub after commit 887f98f0d.
> The additional delay is around 20s and happens right after I get the
> message Slot 0 opened (as I have a luks encrypted partition) and after
> selecting a menu entry.
>  From what I have figured out already a new way of allocating memory
> more dynamically was introduced.
> So I played a bit with the code and figured out, that increasing the
> newly introduced DEFAULT_HEAP_SIZE speeds up the boot process again,
> until it has reached no noticeable change from before. At 2MB it was
> already faster loading, at 4MB I could not see any difference from
> before the change anymore.
>
> My guess is that the now additional calls to get the needed memory slows
> down the process. Not all users that reported in the arch forum seem to
> be impacted. I guess it depends on what modules they use and how much
> memory internally is used depending on what is individually configured
> and how (e.g. encryption, type of root fs...).
>
> I understood the former logic of allocation in a way that (if needed)
> either a maximum 1.6GB of memory is allocated or 1/4 of the installed
> memory. For my system the new code now starts at 1MB (instead of over
> 1GB) and needs to work its way up.
> This new way of allocating seems to try to not simply cancel if a hard
> coded allocation value fails but starts at a very low minimum and tries
> until the available system memory is really exhausted. So basically
> tries to also support lower memory situations better but assuming a
> minimum of 1MB.
> So far my understanding.
>
> Assuming my findings can be supported by you, maybe an adjusted
> allocation scheme where 1/4 of the available memory can be used as the
> default and if this is not 1MB one could still cancel and throw errors?
>
> Marcel
>
>

