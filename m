Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j6IVY-0006Fu-5M
	for mharc-grub-devel@gnu.org; Mon, 24 Feb 2020 13:31:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58068)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <paul.dagnelie@delphix.com>) id 1j6IVU-0006FN-K4
 for Grub-devel@gnu.org; Mon, 24 Feb 2020 13:31:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <paul.dagnelie@delphix.com>) id 1j6IVT-0007sD-30
 for Grub-devel@gnu.org; Mon, 24 Feb 2020 13:31:04 -0500
Received: from mail-ua1-x942.google.com ([2607:f8b0:4864:20::942]:39122)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <paul.dagnelie@delphix.com>)
 id 1j6IVS-0007pQ-TT
 for Grub-devel@gnu.org; Mon, 24 Feb 2020 13:31:03 -0500
Received: by mail-ua1-x942.google.com with SMTP id 73so3580991uac.6
 for <Grub-devel@gnu.org>; Mon, 24 Feb 2020 10:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delphix.com; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=dt2NXgykavQP5p83EMFZFpXyAcmR6+cveh/Jhfd/ahE=;
 b=NYEfvJsuhISLJT3tS5VDU1y9fasv+AGJnHzo8ztUaVkTUZ5tUFN0u8xw+KczdG2lf2
 jvfssxxNblJRuXAFFTYPjKwqp79BYIU2OO1gkROZYVoBOCrpLt/NCc3bTuJ74r1NBt4i
 BUukce/FuZXpgopZXLL7cpPWGWA4AwBRMVYe4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=dt2NXgykavQP5p83EMFZFpXyAcmR6+cveh/Jhfd/ahE=;
 b=aiLZue1JSlXvrKmw61md6N0mahR/KbFV1ZVBTrgpkW1SNl/uRcHj8fTueGiz2hSBbG
 6mUR3+b8pn6undssnAY3mHVwlmY+APnJ4hP+2uyTGMLoIeeBvKeiiz8Kw8BPrwKYzuek
 HvcBrfB/9jG5FkPR525h+TpZoW54InmsQkggayPTMWp0YRzwJcSxhIYDITAcscTlh7sk
 SzK8rIYN9dCC0jBTDqP3EeBNFmO/Oz29ZMGZZB/bNqCsBWNYfSCfmZ8cjM8ARG8hvSqP
 SYYZkr5qOPzORR/iNSVwcUahvW+PGwNJqzQvqeAZ8bHk98FnaODJDu+691pLYPu9YLcM
 +0Nw==
X-Gm-Message-State: APjAAAVF3w0VczDDblRkZAcMb7aT/gCjnVgITApZ5Sv4uLOCK127dwtS
 iBfQoj5f9VdmcomV42jIcgJge19/n/4XudW72RLv5w==
X-Google-Smtp-Source: APXvYqw+RBNLqPPychvB6/9IPQ/Bb1Ho3dHyLLbILWSXnBOZ7BBWp7RB/vOXSIbAUXEQRoGSU/c0OwuQhvBTq0awAdc=
X-Received: by 2002:ab0:471a:: with SMTP id h26mr27044478uac.34.1582569062023; 
 Mon, 24 Feb 2020 10:31:02 -0800 (PST)
MIME-Version: 1.0
References: <CAJ-UWOfwYDB458WdvqEaFqyWt7v7eaSqJ5z58S8VOb9N7=AerA@mail.gmail.com>
 <20200224110247.nxmpvzzsv66ggnqc@tomti.i.net-space.pl>
In-Reply-To: <20200224110247.nxmpvzzsv66ggnqc@tomti.i.net-space.pl>
From: Paul Dagnelie <pcd@delphix.com>
Date: Mon, 24 Feb 2020 10:30:36 -0800
Message-ID: <CAJ-UWOeZU1B2TRhE5B7ZbKRQhB_DQN-92WdQ1S6RmsBsRy5UNw@mail.gmail.com>
Subject: Re: [PATCH] ZFS/other CoW FS save_env support
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Grub-devel@gnu.org, Matthew Ahrens <mahrens@delphix.com>, 
 Brian Behlendorf <behlendorf1@llnl.gov>,
 George Wilson <george.wilson@delphix.com>, 
 Sebastien Roy <sebastien.roy@delphix.com>, javierm@redhat.com,
 maciej.pijanowski@3mdeb.com, piotr.krol@3mdeb.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::942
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
X-List-Received-Date: Mon, 24 Feb 2020 18:31:06 -0000

On Mon, Feb 24, 2020 at 3:03 AM Daniel Kiper <dkiper@net-space.pl> wrote:
>
>
> Why "root" not "boot"?
That was a typo on my part; the code uses grub_guess_root_device to
find the devices backing the default grub directory, but in most
configurations, this should attempt to locate the boot filesystem
instead of the root. I was uncertain of a better way to consistently
determine the boot filesystem, and this portion of the code was copied
from another GRUB patch
(https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/grub2-grubenv-in-btrfs-header.patch?expand=1).

>
> Yes, please split the patch into smaller patches. Please do one logical
> change per patch.
>
> I quickly went through the patch and pointed things which I spotted at
> first sight. I will provide more comments when you split the patch into
> separate patches.
>
> Next time please CC following people too: javierm@redhat.com,
> maciej.pijanowski@3mdeb.com and piotr.krol@3mdeb.com.
Understood! I will post an updated version hopefully today or tomorrow.

>
> I think that you can drop parenthesis here. And please use NULL instead of 0.
Will do. In general, this was one of my questions about writing new
code in this code base. There are several things where I decided to go
with consistency with surrounding code instead of what would commonly
be preferred in modern coding standards or by the style guide (see
also, the block comment style you mentioned further down). Is there a
preference in this codebase against consistency when other
considerations are also relevant?



-- 
Paul Dagnelie

